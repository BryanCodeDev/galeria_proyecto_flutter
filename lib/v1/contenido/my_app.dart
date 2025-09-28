import 'package:flutter/material.dart';

class MyAppV1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: GaleriaScreen(),
    );
  }
}

class GaleriaScreen extends StatelessWidget {
  final List<String> imagenes = [
    'https://picsum.photos/200/200?random=1', // Perro
    'https://picsum.photos/200/200?random=2', // Río/cascada
    'https://picsum.photos/200/200?random=3', // Paisaje marino
    'https://picsum.photos/200/200?random=4', // Formación rocosa
    'https://picsum.photos/200/200?random=5', // Ciudad
    'https://picsum.photos/200/200?random=6', // Montañas
    'https://picsum.photos/200/200?random=7', // Bosque
    'https://picsum.photos/200/200?random=8', // Playa
    'https://picsum.photos/200/200?random=9', // Arquitectura
    'https://picsum.photos/200/200?random=10', // Animales
    'https://picsum.photos/200/200?random=11', // Flores
    'https://picsum.photos/200/200?random=12', // Comida
    'https://picsum.photos/200/200?random=13', // Tecnología
    'https://picsum.photos/200/200?random=14', // Arte
    'https://picsum.photos/200/200?random=15', // Música
    'https://picsum.photos/200/200?random=16', // Deportes
    'https://picsum.photos/200/200?random=17', // Viajes
    'https://picsum.photos/200/200?random=18', // Naturaleza
    'https://picsum.photos/200/200?random=19', // Abstracto
    'https://picsum.photos/200/200?random=20', // Vintage
    'https://picsum.photos/200/200?random=21', // Minimalista
    'https://picsum.photos/200/200?random=22', // Colorido
    'https://picsum.photos/200/200?random=23', // Blanco y negro
    'https://picsum.photos/200/200?random=24', // Texturas
    'https://picsum.photos/200/200?random=25', // Patrones
    'https://picsum.photos/200/200?random=26', // Geometría
    'https://picsum.photos/200/200?random=27', // Espacio
    'https://picsum.photos/200/200?random=28', // Urbano
    'https://picsum.photos/200/200?random=29', // Rural
    'https://picsum.photos/200/200?random=30', // Abstracto 2
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter layout demo'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: Colors.grey[200],
        child: GridView.builder(
          padding: EdgeInsets.all(8.0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
            childAspectRatio: 1.0,
          ),
          itemCount: imagenes.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4.0),
              ),
              padding: EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4.0),
                  child: Image.network(
                    imagenes[index],
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}