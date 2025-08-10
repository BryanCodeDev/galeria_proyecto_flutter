import 'package:flutter/material.dart';
import 'v0/galeria_v0.dart';
import 'v1/galeria_v1.dart';  
import 'v2/galeria_v2.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Proyecto Galería - 3 Versiones',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Proyecto Galería'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Selecciona una versión de la Galería',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            _buildVersionCard(
              context,
              'Galería V0',
              'Scaffold básico con desbordamiento y corrección',
              Icons.photo,
              Colors.red,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GaleriaV0()),
              ),
            ),
            SizedBox(height: 20),
            _buildVersionCard(
              context,
              'Galería V1',
              'Separación de lógica en archivos',
              Icons.photo_library,
              Colors.orange,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GaleriaV1()),
              ),
            ),
            SizedBox(height: 20),
            _buildVersionCard(
              context,
              'Galería V2',
              'Galería ampliada de hasta 30+ imágenes',
              Icons.collections,
              Colors.green,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GaleriaV2()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVersionCard(BuildContext context, String title, String description, 
      IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}