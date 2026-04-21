import 'package:flutter/material.dart';

class MisionScreen extends StatelessWidget {
  const MisionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Misión')),
      body: const Center(
        child: Text(
          'Nuestra misión es ofrecer una aplicación simple y eficiente para gestionar conteos de manera rápida e intuitiva.',
        ),
      ),
    );
  }
}
