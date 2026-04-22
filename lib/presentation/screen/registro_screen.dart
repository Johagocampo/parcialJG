import 'package:flutter/material.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();

  Map<String, dynamic> usuario = {'nombre': '', 'correo': '', 'password': ''};

  List<Map<String, dynamic>> usuarios = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro Usuario')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// FORMULARIO
            Card(
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      /// NOMBRE
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Nombre',
                          prefixIcon: Icon(Icons.person),
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) => usuario['nombre'] = value,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingrese un nombre';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 10),

                      /// CORREO
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Correo',
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) => usuario['correo'] = value,
                        validator: (value) {
                          if (value == null || !value.contains('@')) {
                            return 'Correo inválido';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 10),

                      /// PASSWORD
                      TextFormField(
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: Icon(Icons.lock),
                          border: OutlineInputBorder(),
                        ),
                        onSaved: (value) => usuario['password'] = value,
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Mínimo 6 caracteres';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      ElevatedButton.icon(
                        onPressed: _guardarUsuario,
                        icon: Icon(Icons.save),
                        label: Text('Guardar'),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            /// LISTA DE USUARIOS
            Expanded(
              child: ListView.builder(
                itemCount: usuarios.length,
                itemBuilder: (context, index) {
                  final user = usuarios[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(user['nombre'][0].toUpperCase()),
                      ),
                      title: Text(user['nombre']),
                      subtitle: Text(user['correo']),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          setState(() {
                            usuarios.removeAt(index);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _guardarUsuario() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Formulario inválido')));
      return;
    }

    _formKey.currentState!.save();

    setState(() {
      usuarios.add(Map.from(usuario));
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Usuario guardado')));

    _formKey.currentState!.reset();
  }
}
