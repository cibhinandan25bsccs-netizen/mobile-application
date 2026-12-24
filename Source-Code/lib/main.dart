import 'package:flutter/material.dart';

import 'app/app.dart';
import 'state/train_tail_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = TrainTailController();
  await controller.init();
  runApp(TrainTailApp(controller: controller));
}
