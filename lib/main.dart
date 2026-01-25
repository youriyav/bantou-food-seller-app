import 'package:innov/core/constants/color.dart';
import 'package:innov/core/constants/constant_app.dart';
import 'package:innov/provider/auth.provider.dart';
import 'package:flutter/material.dart';
import 'package:innov/provider/cart.provider.dart';
import 'package:innov/provider/menu.provider.dart';
import 'package:innov/router.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
Future<void>  main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(
    //const ProjectDashboardApp()
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => CartProvider()),
          ChangeNotifierProvider(create: (_) => MenuProvider()), // Add this

        ],
        child: const ProjectDashboardApp(),
      ),
  );
}

class ProjectDashboardApp extends StatelessWidget {
  const ProjectDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: router);
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Dashboard'),
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Overview',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                children: const [
                  Expanded(child: StatCard(title: 'Projects', value: '12')),
                  SizedBox(width: 12),
                  Expanded(child: StatCard(title: 'Tasks', value: '86')),
                  SizedBox(width: 12),
                  Expanded(child: StatCard(title: 'Completed', value: '48')),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Active Projects',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              const ProjectList(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: const [
          DrawerHeader(
            decoration: BoxDecoration(color: primary),
            child: Text(
              appName,
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(leading: Icon(Icons.dashboard), title: Text('Dashboard')),
          ListTile(leading: Icon(Icons.folder), title: Text('Projects')),
          ListTile(leading: Icon(Icons.check_circle), title: Text('Tasks')),
          ListTile(leading: Icon(Icons.people), title: Text('Team')),
          ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
          ListTile(leading: Icon(Icons.settings), title: Text('Se déconnecter')),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;

  const StatCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectList extends StatelessWidget {
  const ProjectList({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'name': 'Mobile App Redesign', 'progress': 0.7},
      {'name': 'Backend API', 'progress': 0.45},
      {'name': 'Website Landing Page', 'progress': 0.9},
    ];

    return Column(
      children: projects
          .map(
            (project) => Card(
          child: ListTile(
            title: Text(project['name'] as String),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: LinearProgressIndicator(
                value: project['progress'] as double,
              ),
            ),
            trailing: Text(
              '${((project['progress'] as double) * 100).toInt()}%',
            ),
          ),
        ),
      )
          .toList(),
    );
  }
}