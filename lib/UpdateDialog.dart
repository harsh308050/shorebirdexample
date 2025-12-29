import 'dart:io';

import 'package:flutter/material.dart';
import 'releaseUpdateChecker.dart';

class UpdateDialog extends StatefulWidget {
  const UpdateDialog({super.key});

  @override
  State<UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends State<UpdateDialog> {
  final Checker checker = Checker();
  bool updating = false;
  bool updated = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'New Update!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const Text(
                'A new update is available!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              if (!updated)
                ElevatedButton(
                  onPressed: updating
                      ? null
                      : () {
                          updating = true;
                          setState(() {});
                          checker.downloadUpdate();
                          updated = true;
                          updating = false;
                          setState(() {});
                        },
                  child: Text(updating ? 'Updating...' : 'Update Now'),
                ),

              if (updated)
                ElevatedButton(
                  onPressed: () {
                    exit(0);
                  },
                  child: const Text('Restart Now'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
