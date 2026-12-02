import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'routing/router.dart';

class MomentumApp extends StatelessWidget {
  const MomentumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: router(context.read()));
  }
}