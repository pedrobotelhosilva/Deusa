#!/bin/bash
# Flutter Web + Firebase Hosting (42 goinfre)

set -e

BASE_DIR="/goinfre/$USER"
FLUTTER_VERSION="3.35.4"
FLUTTER_URL="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz"

NODE_VERSION="20.18.0"
NODE_URL="https://nodejs.org/dist/v$NODE_VERSION/node-v$NODE_VERSION-linux-x64.tar.xz"

FLUTTER_DIR="$BASE_DIR/flutter"
NODE_DIR="$BASE_DIR/node"
NPM_GLOBAL="$BASE_DIR/.npm-global"

ZSHRC="$HOME/.zshrc"

log() { echo -e "$1"; }

safe_unlink_or_backup() {
    local p="$1"

    if [ -L "$p" ]; then
        rm -f "$p"
        return
    fi

    if [ -e "$p" ]; then
        mv "$p" "${p}.bak_$(date +%s)"
    fi
}

create_folders() {
    mkdir -p "$BASE_DIR" "$NPM_GLOBAL"
}

link_caches() {
    safe_unlink_or_backup "$HOME/.pub-cache"
    safe_unlink_or_backup "$HOME/.flutter"
    safe_unlink_or_backup "$HOME/.dart-tool"
    safe_unlink_or_backup "$HOME/.npm-global"

    ln -sfn "$BASE_DIR/.pub-cache"  "$HOME/.pub-cache"
    ln -sfn "$BASE_DIR/.flutter"    "$HOME/.flutter"
    ln -sfn "$BASE_DIR/.dart-tool"  "$HOME/.dart-tool"
    ln -sfn "$NPM_GLOBAL"           "$HOME/.npm-global"
}

setup_env() {
    create_folders

    mkdir -p "$BASE_DIR/.pub-cache" "$BASE_DIR/.flutter" "$BASE_DIR/.dart-tool"

    export FLUTTER_ROOT="$FLUTTER_DIR"
    export PATH="$FLUTTER_ROOT/bin:$PATH"

    export NPM_CONFIG_PREFIX="$NPM_GLOBAL"
    export PATH="$NPM_GLOBAL/bin:$PATH"
    export PATH="$NODE_DIR/bin:$PATH"

    export CHROME_EXECUTABLE="/usr/bin/google-chrome"
    [ -x "$CHROME_EXECUTABLE" ] || export CHROME_EXECUTABLE="/usr/bin/chromium-browser"
    [ -x "$CHROME_EXECUTABLE" ] || export CHROME_EXECUTABLE="/usr/bin/chromium"

    link_caches

    if ! grep -q "Flutter Web + Firebase (42 goinfre setup)" "$ZSHRC"; then
        cat <<EOL >> "$ZSHRC"

# >>> Flutter Web + Firebase (42 goinfre setup) >>>
export FLUTTER_ROOT="/goinfre/\$USER/flutter"
export PATH="\$FLUTTER_ROOT/bin:\$PATH"

export NPM_CONFIG_PREFIX="/goinfre/\$USER/.npm-global"
export PATH="/goinfre/\$USER/.npm-global/bin:\$PATH"
export PATH="/goinfre/\$USER/node/bin:\$PATH"

export CHROME_EXECUTABLE="/usr/bin/google-chrome"
[ -x "\$CHROME_EXECUTABLE" ] || export CHROME_EXECUTABLE="/usr/bin/chromium-browser"
[ -x "\$CHROME_EXECUTABLE" ] || export CHROME_EXECUTABLE="/usr/bin/chromium"
# <<< Flutter Web + Firebase <<<
EOL
        log "✅ ~/.zshrc atualizado."
    fi
}

install_flutter() {
    setup_env

    if [ -d "$FLUTTER_DIR/bin" ]; then
        log "ℹ️ Flutter já existe em $FLUTTER_DIR"
    else
        log "==> Instalando Flutter..."
        cd "$BASE_DIR"
        wget -q --show-progress "$FLUTTER_URL" -O flutter.tar.xz
        tar -xf flutter.tar.xz
        rm flutter.tar.xz
        log "✅ Flutter instalado em $FLUTTER_DIR"
    fi

    flutter config --enable-web >/dev/null 2>&1 || true
}

install_node_and_firebase() {
    setup_env

    if [ ! -x "$NODE_DIR/bin/node" ]; then
        log "==> Instalando Node..."
        cd "$BASE_DIR"
        wget -q --show-progress "$NODE_URL" -O node.tar.xz
        tar -xf node.tar.xz
        rm node.tar.xz

        rm -rf "$NODE_DIR"
        mv "node-v$NODE_VERSION-linux-x64" "$NODE_DIR"
        log "✅ Node instalado em $NODE_DIR"
    else
        log "ℹ️ Node já existe em $NODE_DIR"
    fi

    if ! command -v firebase >/dev/null 2>&1; then
        log "==> Instalando Firebase CLI..."
        npm i -g firebase-tools
        log "✅ Firebase CLI instalado"
    else
        log "ℹ️ Firebase CLI já existe"
    fi
}

build_web() {
    setup_env
    flutter config --enable-web >/dev/null 2>&1 || true
    flutter build web --release
    log "✅ Build: build/web"
}

ensure_firebase_spa_rewrite() {
    if [ -f "firebase.json" ]; then
        return
    fi

    cat > firebase.json <<'JSON'
{
  "hosting": {
    "public": "build/web",
    "ignore": ["firebase.json", "**/.*", "**/node_modules/**"],
    "rewrites": [
      { "source": "**", "destination": "/index.html" }
    ]
  }
}
JSON
}

deploy() {
    setup_env

    if ! command -v firebase >/dev/null 2>&1; then
        log "❌ Firebase CLI não instalado. Rode a opção 2."
        exit 1
    fi

    build_web
    ensure_firebase_spa_rewrite

    if [ ! -f ".firebaserc" ]; then
        log "❌ Falta .firebaserc. Rode uma vez dentro do projeto:"
        log "   firebase login"
        log "   firebase init hosting"
        log "   public: build/web"
        log "   SPA: Yes"
        exit 1
    fi

    firebase deploy
    log "✅ Deploy concluído."
}

clean() {
    log "⚠️ Vai remover Flutter/Node/Firebase do goinfre e links do HOME."
    read -p "Tem certeza? (y/N): " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        rm -rf "$FLUTTER_DIR" "$NODE_DIR" "$NPM_GLOBAL" \
               "$BASE_DIR/.pub-cache" "$BASE_DIR/.flutter" "$BASE_DIR/.dart-tool"

        rm -f "$HOME/.pub-cache" "$HOME/.flutter" "$HOME/.dart-tool" "$HOME/.npm-global"
        log "✅ Removido."
    else
        log "Cancelado."
    fi
}

log "=============================="
log " Flutter Web + Firebase (42)"
log "=============================="
log "1) Instalar Flutter"
log "2) Instalar Node + Firebase CLI"
log "3) Build Web (release)"
log "4) Deploy Firebase (build + deploy)"
log "5) Limpar tudo"
log "0) Sair"
log "=============================="

read -p "Escolha uma opção: " opt
case $opt in
    1) install_flutter ;;
    2) install_node_and_firebase ;;
    3) build_web ;;
    4) deploy ;;
    5) clean ;;
    0) log "Saindo..." ;;
    *) log "❌ Opção inválida" ;;
esac

