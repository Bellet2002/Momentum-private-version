import 'package:flutter/material.dart';
import 'app.dart';
import 'package:provider/provider.dart';
import 'config/dependencies.dart';

void main() {
  runApp(
    MultiProvider(
      providers: providersMock,
      child: const MomentumApp(),
    ),
  );
}