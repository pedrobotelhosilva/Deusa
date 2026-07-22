import 'package:flutter/material.dart';
import '../routes.dart';

Future<void> resetToLogin() async {
  final ctx = navKey.currentContext;
  if (ctx == null) return;

  navKey.currentState?.pushNamedAndRemoveUntil('/login', (r) => false);
}

