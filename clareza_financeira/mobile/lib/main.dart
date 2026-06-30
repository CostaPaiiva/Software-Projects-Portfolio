import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clareza_financeira/app.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const MyApp(),
    ),
  );
}
