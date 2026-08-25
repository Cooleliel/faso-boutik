import 'package:faso_boutik/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//** Point d'entrée de l'application Faso Boutik */
void main() {
  runApp(const ProviderScope(child: FasoBoutikApp()));
}
