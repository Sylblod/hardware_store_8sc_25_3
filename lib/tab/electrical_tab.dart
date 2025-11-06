import 'package:hardware_store_8sc_25_3/utils/electrical_tile.dart';
import 'package:flutter/material.dart';

class ElectricalTab extends StatelessWidget {
  
  // <<< CAMBIO 1: AÑADIR LA FUNCIÓN DE CALLBACK onAddToCart >>>
  final void Function(double) onAddToCart;
  
  // Hacer el constructor constante si es posible, o adaptarlo
  ElectricalTab({super.key, required this.onAddToCart});
  // <<< FIN CAMBIO 1 >>>

  // Lista de electricidad (nombres de variables renombrados a 'electricalOnSale')
  final List electricalOnSale=[
        //Nombre, Precio, Color, Ruta de Imagen, Proveedor
        ['Cable Calibre 14', '250', Colors.red, "lib/images/wire_roll.png", 'Condumex'], 
        ['Interruptor Sencillo', '65', Colors.blue, "lib/images/switch.png", 'Schneider'],
        ['Cinta Aislante', '35', Colors.green, "lib/images/tape_insulation.png", '3M'],
        ['Multímetro Digital', '450', Colors.orange, "lib/images/multimeter.png", 'Fluke'],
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
      itemCount: electricalOnSale.length,

      itemBuilder: (context, index){
        return ElectricalTile(
          // <<< CAMBIO 2: PASAR LA FUNCIÓN onAddToCart AL TILE >>>
          onAddToCart: onAddToCart, 
          // <<< CAMBIO 3: RENOMBRAR LAS PROPIEDADES AL USAR EL TILE >>>
          itemName: electricalOnSale[index][0],
          itemPrice: electricalOnSale[index][1],
          itemColor: electricalOnSale[index][2],
          itemImagePath: electricalOnSale[index][3],
          itemProvider: electricalOnSale[index][4],
        );
      }
    );
  }
}