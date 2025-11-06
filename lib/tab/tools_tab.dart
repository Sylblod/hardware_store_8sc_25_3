import 'package:hardware_store_8sc_25_3/utils/tools_tile.dart';
import 'package:flutter/material.dart';

class ToolsTab extends StatelessWidget {
  
  // <<< CAMBIO 1: AÑADIR LA FUNCIÓN DE CALLBACK onAddToCart >>>
  final void Function(double) onAddToCart;

  // Hacer el constructor constante si es posible, o adaptarlo si no (aquí es mejor no constante)
  ToolsTab({super.key, required this.onAddToCart});
  // <<< FIN CAMBIO 1 >>>
  
  // Lista de herramientas
  final List toolOnSale = [
        //Nombre, Precio, Color, Ruta de Imagen, Proveedor
        ['Martillo', '100', Colors.grey, "lib/images/hammer.png", 'Truper'],
        ['Taladro', '800', Colors.orange, "lib/images/drill.png", 'DeWalt'],
        ['Cinta Métrica', '95', Colors.blueGrey, "lib/images/tape_measure.png", 'Stanley'],
        ['Destornillador', '89', Colors.yellow, "lib/images/screwdriver.png", 'Klein'],
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // Se encarga de acomodar 
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.4,
      ),

      // Cuantos elementos tendrá
      itemCount: toolOnSale.length,

      itemBuilder: (context, index){
        return ToolsTile(
          // <<< CAMBIO 2: PASAR LA FUNCIÓN onAddToCart AL TILE >>>
          onAddToCart: onAddToCart, 
          // <<< CAMBIO 3: RENOMBRAR LAS PROPIEDADES AL USAR EL TILE >>>
          itemName: toolOnSale[index][0],
          itemPrice: toolOnSale[index][1],
          itemColor: toolOnSale[index][2],
          itemImagePath: toolOnSale[index][3],
          itemProvider: toolOnSale[index][4],
        );
      }
    );
  }
}