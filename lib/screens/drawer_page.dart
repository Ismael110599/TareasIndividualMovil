import 'package:flutter/material.dart';

class DrawerPage extends StatelessWidget {
  const DrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drawer derecho'),
        actions: [
          Builder(
            builder:
                (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Text(
                'Opciones',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            const ListTile(leading: Icon(Icons.home), title: Text('Inicio')),
            const ListTile(leading: Icon(Icons.person), title: Text('Perfil')),
            const ListTile(
              leading: Icon(Icons.settings),
              title: Text('Configuraciones'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.api),
              title: const Text('API REST'),
              onTap: () {
                Navigator.pop(context); // Cierra el drawer
                Navigator.pushNamed(context, '/api');
              },
            ),
          ],
        ),
      ),
      body: const Center(child: Text('Contenido principal')),
    );
  }
}
