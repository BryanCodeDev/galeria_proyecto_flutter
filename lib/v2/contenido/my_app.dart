import 'package:flutter/material.dart';

class MyAppV2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galeria con GridView y ListView',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: GaleriaScreen(),
    );
  }
}

class GaleriaScreen extends StatefulWidget {
  @override
  _GaleriaScreenState createState() => _GaleriaScreenState();
}

class _GaleriaScreenState extends State<GaleriaScreen> {
  bool _isGridView = true;

  // Lista de 6 imágenes específicas como en la guía
  final List<String> imagenes = [
    'https://picsum.photos/400/300?random=1', // Mujer con bufanda roja
    'https://picsum.photos/400/300?random=2', // Formación rocosa/arte rupestre
    'https://picsum.photos/400/300?random=3', // Río/cascada con rocas
    'https://picsum.photos/400/300?random=4', // Paisaje nevado con árboles
    'https://picsum.photos/400/300?random=5', // Rueda de bicicleta
    'https://picsum.photos/400/300?random=6', // Atardecer en el agua
  ];

  @override
  Widget build(BuildContext context) {
    // Detectar si es pantalla grande
    final bool isLargeScreen = MediaQuery.of(context).size.width > 768;

    return Scaffold(
      appBar: AppBar(
        title: Text('Galeria con GridView y ListView'),
        backgroundColor: Colors.blue,
        leading: isLargeScreen ? null : Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
          if (!isLargeScreen)
            Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu_open),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
        ],
      ),
      drawer: isLargeScreen ? null : _buildDrawer(),
      endDrawer: isLargeScreen ? _buildDrawer() : null,
      body: isLargeScreen
          ? _buildLargeScreenLayout()
          : _buildSmallScreenLayout(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _isGridView = !_isGridView;
          });
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildLargeScreenLayout() {
    return Row(
      children: [
        // Contenido principal (galería)
        Expanded(
          child: _isGridView ? _buildGridView() : _buildListView(),
        ),
        // Sidebar fijo a la derecha
        Container(
          width: 280,
          child: _buildDrawerContent(),
        ),
      ],
    );
  }

  Widget _buildSmallScreenLayout() {
    return _isGridView ? _buildGridView() : _buildListView();
  }

  Widget _buildDrawerContent() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Header verde del drawer
          Container(
            height: 120,
            width: double.infinity,
            color: Colors.green[700],
            padding: EdgeInsets.only(left: 20, top: 40, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sena CBA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Bienvenidos',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          // Items del menú
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  _buildDrawerItem(Icons.home, 'Inicio'),
                  _buildDrawerItem(Icons.calendar_today, 'Tiendas'),
                  _buildDrawerItem(Icons.shopping_cart, 'Promociones'),
                  _buildDrawerItem(Icons.people, 'Categorías'),
                  _buildDrawerItem(Icons.email, 'email'),
                  _buildDrawerItem(Icons.contact_support, 'Soporte'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: _buildDrawerContent(),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title) {
    return Container(
      child: ListTile(
        leading: Icon(
          icon, 
          color: Colors.grey[600],
          size: 20,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 2),
        onTap: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  Widget _buildGridView() {
    return Container(
      color: Colors.white,
      child: GridView.builder(
        padding: EdgeInsets.all(4.0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas = 3 filas para 6 imágenes
          crossAxisSpacing: 2.0,
          mainAxisSpacing: 2.0,
          childAspectRatio: 1.2, // Aspecto rectangular como en la imagen
        ),
        itemCount: imagenes.length,
        itemBuilder: (context, index) {
          return Container(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(0), // Sin bordes redondeados
              child: Image.network(
                imagenes[index],
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey[300],
                    child: Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Icon(Icons.error),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildListView() {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        padding: EdgeInsets.all(8.0),
        itemCount: imagenes.length,
        itemBuilder: (context, index) {
          return Container(
            height: 80,
            margin: EdgeInsets.symmetric(vertical: 2.0),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  child: Image.network(
                    imagenes[index],
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Imagen ${index + 1}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Galería ${index + 1}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              child: Icon(
                Icons.menu, 
                color: Colors.grey[600],
                size: 24,
              ),
              alignment: Alignment.center,
            ),
          ),
          Expanded(
            child: Container(
              child: Icon(
                Icons.search, 
                color: Colors.grey[600],
                size: 24,
              ),
              alignment: Alignment.center,
            ),
          ),
        ],
      ),
    );
  }
}