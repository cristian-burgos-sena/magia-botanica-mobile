import 'package:flutter/material.dart';

void main() {
  runApp(const MagiaBotanicaApp());
}

class MagiaBotanicaApp extends StatelessWidget {
  const MagiaBotanicaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magia Botánica',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌿 Magia Botánica'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¡Bienvenida al Asistente de Jardinería!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildFeatureCard(
              '📱 Catálogo de Plantas',
              'Explora nuestro catálogo de plantas',
              Icons.arrow_forward,
              onTap: () {
                _showComingSoon(context);
              },
            ),
            _buildFeatureCard(
              '💧 Calculadora de Riego',
              'Calcula cuándo regar tus plantas',
              Icons.arrow_forward,
              onTap: () {
                _showComingSoon(context);
              },
            ),
            _buildFeatureCard(
              '⏰ Recordatorios',
              'Programa cuidados para tus plantas',
              Icons.arrow_forward,
              onTap: () {
                _showComingSoon(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(String title, String subtitle, IconData icon, {VoidCallback? onTap}) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('¡Próximamente! Estamos desarrollando esta función 🌱'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}