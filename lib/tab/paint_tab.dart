import 'package:hardware_store_8sc_25_3/utils/paint_tile.dart';
import 'package:flutter/material.dart';

class PaintTab extends StatelessWidget {
  
  // <<< CAMBIO 1: AÑADIR LA FUNCIÓN DE CALLBACK onAddToCart >>>
  final void Function(double) onAddToCart;

  // Hacer el constructor constante si es posible, o adaptarlo
  PaintTab({super.key, required this.onAddToCart});
  // <<< FIN CAMBIO 1 >>>
  
  // Lista de pintura (nombres de variables renombrados a 'paintOnSale')
  final List paintOnSale=[
        //Nombre, Precio, Color, Ruta de Imagen, Proveedor
        ['Pintura Blanca 1L', '180', Colors.grey, "lib/images/paint_can_white.png", 'Comex'], 
        ['Brocha Estándar', '55', Colors.brown, "lib/images/paint_brush.png", 'Corona'],
        ['Rodillo Antigoteo', '90', Colors.green, "lib/images/paint_roller.png", 'Truper'],
        ['Disolvente Universal', '75', Colors.lightBlue, "lib/images/thinner.png", 'Resistol'],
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
      itemCount: paintOnSale.length,

      itemBuilder: (context, index){
        return PaintTile(
          // <<< CAMBIO 2: PASAR LA FUNCIÓN onAddToCart AL TILE >>>
          onAddToCart: onAddToCart, 
          // <<< CAMBIO 3: RENOMBRAR LAS PROPIEDADES AL USAR EL TILE >>>
          itemName: paintOnSale[index][0],
          itemPrice: paintOnSale[index][1],
          itemColor: paintOnSale[index][2],
          itemImagePath: paintOnSale[index][3],
          itemProvider: paintOnSale[index][4],
        );
      }
    );
  }
}