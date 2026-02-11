import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:metal/core/dl/sl.dart';
import 'package:metal/core/helper/bloc_observer.dart';
import 'package:metal/metal_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future.wait([setup()]);
  Bloc.observer = MyBlocObserver();
  runApp(const MetalApp());
}
