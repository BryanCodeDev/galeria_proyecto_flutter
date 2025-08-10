import 'package:flutter/material.dart';

class GaleriaV0 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _withScrollView = false;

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
      body: _withScrollView ? _buildWithScrollView() : _buildWithoutScrollView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _withScrollView = !_withScrollView;
          });
        },
        child: Icon(_withScrollView ? Icons.warning : Icons.check),
        backgroundColor: _withScrollView ? Colors.green : Colors.red,
      ),
    );
  }

  Widget _buildWithoutScrollView() {
    return Column(
      children: [
        // Fila superior con 2 imágenes
        Row(
          children: [
            Expanded(
              child: Container(
                height: 200,
                margin: EdgeInsets.all(4),
                color: Colors.grey[300],
                child: Center(
                  child: Container(
                    width: 150,
                    height: 150,
                    child: Image.network(
                      'https://picsum.photos/150/150?random=1',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 200,
                margin: EdgeInsets.all(4),
                color: Colors.grey[300],
                child: Center(
                  child: Container(
                    width: 150,
                    height: 150,
                    child: Image.network(
                      'https://picsum.photos/150/150?random=2',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        // Fila inferior con 2 contenedores
        Row(
          children: [
            Expanded(
              child: Container(
                height: 150,
                margin: EdgeInsets.all(4),
                color: Colors.grey[300],
                child: Container(
                  margin: EdgeInsets.all(20),
                  height: 30,
                  color: Colors.blue,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 150,
                margin: EdgeInsets.all(4),
                color: Colors.grey[300],
                child: Container(
                  margin: EdgeInsets.all(20),
                  height: 30,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
        // Contenido adicional que causa overflow
        Container(
          height: 100,
          color: Colors.red[100],
          child: Center(
            child: Text(
              'Este contenido causa OVERFLOW\n(franja amarilla)',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.red[800],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Container(
          height: 100,
          color: Colors.orange[100],
          child: Center(
            child: Text('Más contenido que no cabe'),
          ),
        ),
      ],
    );
  }

  Widget _buildWithScrollView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Fila superior con 2 imágenes
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 200,
                  margin: EdgeInsets.all(4),
                  color: Colors.grey[300],
                  child: Center(
                    child: Container(
                      width: 150,
                      height: 150,
                      child: Image.network(
                        'https://picsum.photos/150/150?random=1',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 200,
                  margin: EdgeInsets.all(4),
                  color: Colors.grey[300],
                  child: Center(
                    child: Container(
                      width: 150,
                      height: 150,
                      child: Image.network(
                        'https://picsum.photos/150/150?random=2',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Fila inferior con 2 contenedores
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 150,
                  margin: EdgeInsets.all(4),
                  color: Colors.grey[300],
                  child: Container(
                    margin: EdgeInsets.all(20),
                    height: 30,
                    color: Colors.blue,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 150,
                  margin: EdgeInsets.all(4),
                  color: Colors.grey[300],
                  child: Container(
                    margin: EdgeInsets.all(20),
                    height: 30,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
          // Contenido adicional ahora con scroll
          Container(
            height: 100,
            color: Colors.green[100],
            child: Center(
              child: Text(
                '✅ CORREGIDO con SingleChildScrollView\nYa no hay overflow',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.green[800],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Container(
            height: 100,
            color: Colors.blue[100],
            child: Center(
              child: Text('Contenido adicional visible'),
            ),
          ),
        ],
      ),
    );
  }
}