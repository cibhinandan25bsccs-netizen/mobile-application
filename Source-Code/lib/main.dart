import 'package:flutter/material.dart';

import 'app/app.dart';
import 'state/auth_controller.dart';
import 'state/train_tail_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = TrainTailController();
  final authController = AuthController();
  await Future.wait([controller.init(), authController.init()]);
  runApp(
    TrainTailApp(
      controller: controller,
      authController: authController,
    ),
  );
}
