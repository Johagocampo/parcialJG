import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'registro_screen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CounterJG'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),

      /// 🔹 DRAWER
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Center(
                child: Text('Menú', style: TextStyle(fontSize: 20)),
              ),
            ),

            ListTile(
              title: const Text('Inicio'),
              leading: const Icon(Icons.home),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            Divider(),

            /// REGISTRO 👇
            ListTile(
              title: const Text('Registro'),
              leading: const Icon(Icons.app_registration),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegistroScreen(),
                  ),
                );
              },
            ),

            /// LOGIN 👇
            ListTile(
              title: const Text('Login'),
              leading: const Icon(Icons.login),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),

      /// 🔹 CONTADOR (lo que ya tenías)
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              'Click${counter == 1 ? '' : 's'}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      /// 🔹 BOTONES
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            icon: Icons.refresh_outlined,
            nombre: 'Reset',
            onpressed: () {
              setState(() {
                counter = 0;
              });
            },
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icon: Icons.plus_one_outlined,
            nombre: 'Aumentar',
            onpressed: () {
              setState(() {
                counter++;
              });
            },
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icon: Icons.exposure_minus_1_rounded,
            nombre: 'Disminuir',
            onpressed: () {
              setState(() {
                if (counter > 0) counter--;
              });
            },
          ),
        ],
      ),
    );
  }
}

/// 🔹 BOTÓN PERSONALIZADO
class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onpressed;
  final String nombre;

  const _CustomButton({
    required this.icon,
    this.onpressed,
    required this.nombre,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      tooltip: nombre,
      onPressed: onpressed,
      child: Icon(icon),
    );
  }
}
