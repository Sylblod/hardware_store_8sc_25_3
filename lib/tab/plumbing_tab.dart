import 'package:hardware_store_8sc_25_3/utils/plumbing_tile.dart';
import 'package:flutter/material.dart';

class PlumbingTab extends StatelessWidget {
  
  // <<< CAMBIO 1: AÑADIR LA FUNCIÓN DE CALLBACK onAddToCart >>>
  final void Function(double) onAddToCart;
  
  // Hacer el constructor constante si es posible, o adaptarlo
  PlumbingTab({super.key, required this.onAddToCart});
  // <<< FIN CAMBIO 1 >>>

  // Lista de fontanería (renombrada y con colores corregidos de la lista anterior)
  final List plumbingOnSale = [
        //Nombre, Precio, Color, Ruta de Imagen, Proveedor
        ['Tubo PVC 1"', '120', Colors.grey, "lib/images/pvc_pipe.png", 'Cresline'], 
        // El color para el codo debe ser un color de Flutter, como Colors.blue.
        ['Codo 90 Grados', '45', Colors.blue, "lib/images/pipe_elbow.png", 'Rotoplas'],
        // El color para la cinta selladora debe ser un color de Flutter, como Colors.teal.
        ['Cinta Selladora', '20', Colors.teal, "lib/images/teflon_tape.png", 'Oatey'],
        // El color para el grifo debe ser un color de Flutter, como Colors.yellow.
        ['Grifo Jardín', '150', Colors.yellow, "lib/images/garden_faucet.png", 'Urrea'],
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
      itemCount: plumbingOnSale.length,

      itemBuilder: (context, index){
        return PlumbingTile(
          // <<< CAMBIO 2: PASAR LA FUNCIÓN onAddToCart AL TILE >>>
          onAddToCart: onAddToCart, 
          // <<< CAMBIO 3: RENOMBRAR LAS PROPIEDADES AL USAR EL TILE >>>
          itemName: plumbingOnSale[index][0],
          itemPrice: plumbingOnSale[index][1],
          itemColor: plumbingOnSale[index][2],
          itemImagePath: plumbingOnSale[index][3],
          itemProvider: plumbingOnSale[index][4],
        );
      }
    );
  }
}