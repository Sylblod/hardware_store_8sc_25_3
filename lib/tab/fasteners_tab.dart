import 'package:hardware_store_8sc_25_3/utils/fasteners_tile.dart';
import 'package:flutter/material.dart';

class FastenersTab extends StatelessWidget {
  
  // <<< CAMBIO 1: AÑADIR LA FUNCIÓN DE CALLBACK onAddToCart >>>
  final void Function(double) onAddToCart;
  
  // Hacer el constructor constante si es posible, o adaptarlo
  FastenersTab({super.key, required this.onAddToCart});
  // <<< FIN CAMBIO 1 >>>

  // Lista de fijaciones (nombres de variables renombrados a 'fastenersOnSale')
  final List fastenersOnSale=[
        //Nombre, Precio, Color, Ruta de Imagen, Proveedor
        ['Tornillo Madera', '15', Colors.brown, "lib/images/wood_screw.png", 'Fischer'], 
        ['Caja de Clavos', '50', Colors.blueGrey, "lib/images/nails_box.png", 'Hillman'],
        ['Tuerca Hexagonal', '5', Colors.grey, "lib/images/hex_nut.png", 'Stanley'],
        ['Anclaje de Pared', '25', Colors.blue, "lib/images/wall_anchor.png", 'Rawlplug'],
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
      itemCount: fastenersOnSale.length,

      itemBuilder: (context, index){
        return FastenersTile(
          // <<< CAMBIO 2: PASAR LA FUNCIÓN onAddToCart AL TILE >>>
          onAddToCart: onAddToCart, 
          // <<< CAMBIO 3: RENOMBRAR LAS PROPIEDADES AL USAR EL TILE >>>
          itemName: fastenersOnSale[index][0],
          itemPrice: fastenersOnSale[index][1],
          itemColor: fastenersOnSale[index][2],
          itemImagePath: fastenersOnSale[index][3],
          itemProvider: fastenersOnSale[index][4],
        );
      }
    );
  }
}