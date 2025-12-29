import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shorebirddemo/counter.dart';
import 'releaseUpdateChecker.dart';
import 'UpdateDialog.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final Checker checker = Checker();
  @override
  void initState() {
    super.initState();

    checkForUpdate();
  }

  Future<void> checkForUpdate() async {
    final isAvailable = await checker.isUpdateAvailable();
    if (isAvailable) {
      showModalBottomSheet(
        context: context,
        isDismissible: false,
        enableDrag: false,
        builder: (context) => const UpdateDialog(),
      );
    } else {
      Future.delayed(const Duration(seconds: 3), () {
        Navigator.of(
          context,
        ).pushReplacement(MaterialPageRoute(builder: (context) => Counter()));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Text(
          'Splash Screen',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
