import 'package:flutter/material.dart';

class Pestana1Screen extends StatelessWidget {
  const Pestana1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pestaña 1')),
      body: const Center(child: Text('Contenido Pestaña 1')),
    );
  }
}
