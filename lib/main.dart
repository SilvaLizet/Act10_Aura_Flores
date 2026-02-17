import 'package:flutter/material.dart';

void main() {
  runApp(const MiTiendaFlores());
}

class MiTiendaFlores extends StatelessWidget {
  const MiTiendaFlores({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aura - Floreria',
      theme: ThemeData(primaryColor: const Color.fromARGB(255, 193, 154, 245)),
      home: const ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. BARRA DE NAVEGACIÓN SUPERIOR
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 193, 154, 245),
        title: const Text(
          "Aura",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ), // EDITAR: Icono buscar
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_rounded),
          ), // EDITAR: Icono perfil
          IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart)),
          // EDITAR: Icono carrito
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 2. SECCIÓN DE IMAGEN PRINCIPAL
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.grey[200],
              child: Image.network(
                'https://raw.githubusercontent.com/SilvaLizet/imagenes_floreria_6J_2026/refs/heads/main/ramo.jpg', // EDITAR: URL de tu imagen de flores
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 3. TÍTULO Y PRECIO
                  const Text(
                    "Ensueño Primaveral – Elegancia en Tonos Pastel", // EDITAR: Nombre del producto
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "\$370.00 MXN", // EDITAR: Precio
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Divider(height: 30),
                  // 4. DESCRIPCION DEL PRODUCTO
                  const Text(
                    "Descripción",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Cautiva los sentidos con nuestra exclusiva selección de flores frescas, diseñada para transmitir ternura y sofisticación.", // EDITAR: Texto largo
                    style: TextStyle(color: Colors.grey, height: 1.5),
                  ),

                  // 5. Agregar al carrito
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 193, 154, 245), // EDITAR: Color del botón
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text(
                        "Agregar al carrito",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  // 6. SELECTORES
                  const SizedBox(height: 20),
                  ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: Color.fromARGB(255, 193, 154, 245),
                    ), // EDITAR: Icono ubicación
                    title: const Text("Juárez"), // EDITAR: Ciudad
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ListTile(
                    leading: const Icon(
                      Icons.calendar_today,
                      color: Color.fromARGB(255, 193, 154, 245),
                    ), // EDITAR: Icono calendario
                    title: const Text("Jueves 9 de Abril"), // EDITAR: Fecha
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
