import 'package:flutter/material.dart';

class TabsPage extends StatelessWidget {
  const TabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tabs en AppBar'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Locales'),
              Tab(text: 'Nacionales'),
              Tab(text: 'Internacionales'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('Contenido Local')),
            Center(child: Text('Contenido Nacional')),
            Center(child: Text('Contenido Internacional')),
          ],
        ),
      ),
    );
  }
}
