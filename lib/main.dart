import 'package:flutter/material.dart';

void main() {
  runApp(MiJugueteriaApp());
}

class MiJugueteriaApp extends StatelessWidget {
  const MiJugueteriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Juguetería Morada',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const ListaProductosScreen(),
    );
  }
}

class ListaProductosScreen extends StatelessWidget {
  const ListaProductosScreen({super.key});

  // Datos de ejemplo para las 5 tarjetas
  final List<Map<String, String>> productos = const [
    {
      'nombre': 'Oso de Peluche',
      'descripcion': 'Un suave y tierno oso de peluche de 1 metro de altura, color miel.',
      'imagen': 'https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/osito.jfif',
    },
    {
      'nombre': 'Carro de Control Remoto',
      'descripcion': 'Vehículo todoterreno de alta velocidad con batería recargable.',
      'imagen': 'https://raw.githubusercontent.com/RuizIvette/imagenes-para-flutter-6-I-fecha-11feb-26/refs/heads/main/terreneitor.jpg',
    },
    {
      'nombre': 'Set de Bloques',
      'descripcion': 'Caja con 500 piezas para armar castillos y figuras increíbles.',
      'imagen': 'https://raw.githubusercontent.com/RuizIvette/imagenes-para-flutter-6-I-fecha-11feb-26/refs/heads/main/bloques.jpg',
    },
    {
      'nombre': 'Muñeca Articulada',
      'descripcion': 'Incluye accesorios de moda y un set de peinado profesional.',
      'imagen': 'https://raw.githubusercontent.com/RuizIvette/imagenes-para-flutter-6-I-fecha-11feb-26/refs/heads/main/mu%C3%B1ecafashon.jpg',
    },
    {
      'nombre': 'Rompecabezas',
      'descripcion': '1000 piezas con acabado brillante que brilla en la oscuridad.',
      'imagen': 'https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/rompe.jfif',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Juguetería Ivette 6I', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.purple[700],
        centerTitle: true,
      ),
      backgroundColor: Colors.purple[50], // Fondo suave morado
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final producto = productos[index];
          return TarjetaProducto(
            nombre: producto['nombre']!,
            descripcion: producto['descripcion']!,
            urlImagen: producto['imagen']!,
          );
        },
      ),
    );
  }
}

class TarjetaProducto extends StatelessWidget {
  final String nombre;
  final String descripcion;
  final String urlImagen;

  const TarjetaProducto({
    super.key,
    required this.nombre,
    required this.descripcion,
    required this.urlImagen,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Imagen a la izquierda con bordes redondeados
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                urlImagen,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                // Manejo de error si la imagen no carga
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 100,
                  height: 100,
                  color: Colors.purple[100],
                  child: const Icon(Icons.toys, color: Colors.purple),
                ),
              ),
            ),
            const SizedBox(width: 16), // Espacio entre imagen y texto
            
            // Textos a la derecha
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nombre,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[900],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    descripcion,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.purple[400],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis, // Corta el texto si es muy largo
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}