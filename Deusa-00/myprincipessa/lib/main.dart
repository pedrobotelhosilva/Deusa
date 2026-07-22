import 'package:flutter/material.dart';
import 'app.dart';
import 'components/web_refresh_guard.dart';
import 'package:flutter/rendering.dart';

void main() {
	debugRepaintRainbowEnabled = true;
	ensureStartsAtLogin();
	runApp(const App());
}

