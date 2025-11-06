import 'package:flutter/material.dart';




class ElectricalTile extends StatelessWidget {

  // <<< CAMBIO 1: RENOMBRAMIENTO DE VARIABLES A TERMINOLOGÍA DE FERRETERÍA >>>
  final String itemName;
  final String itemPrice;
  final dynamic itemColor;//
  final String itemImagePath;
  final String itemProvider;
  
  // <<< CAMBIO 2: AÑADIR CALLBACK PARA EL CARRITO >>>
  final void Function(double) onAddToCart;

 
  const ElectricalTile({
    super.key, 
    required this.itemName, 
    required this.itemPrice, 
    required this.itemColor, 
    required this.itemImagePath, 
    required this.itemProvider,
    required this.onAddToCart, // Añadir al constructor
  });
  // <<< FIN CAMBIO 1 y 2 >>>

  @override
  Widget build(BuildContext context) {
    // Definimos el color naranja de la ferretería para el botón 'Add'
    Color primaryColor = const Color.fromARGB(255, 235, 120, 50);

    return Padding(
      padding: const EdgeInsets.all(12.0),
      // <<< CAMBIO 3: RENOMBRAMIENTO DE VARIABLES EN EL USO >>>
      child: Container(
        decoration: BoxDecoration(color: itemColor[50], borderRadius: BorderRadius.circular(24.0)),
        child: Column(children: [
          //Precio
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: itemColor[100],
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    topRight: Radius.circular(24)
                  )
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 18,
                ),
                child: Text(
                  "\$$itemPrice",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: itemColor[800],
                  ),
                ),
              ),
              
            
          ],),
      
          //Imagen del producto
          Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 12),
                child: Image.asset(itemImagePath),
              ),
              //nombre del producto
          Text(
            itemName,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
            //proveedor del producto
          Text(
            itemProvider,
            style: TextStyle(color: Colors.grey[600]),
          ),
            //Botones
          //favorite
          
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // <<< CAMBIO 4: COLOR DEL ÍCONO FAVORITO A NARANJA >>>
                Icon(Icons.favorite, color: primaryColor),  
                TextButton(
                  onPressed: (){
                    // <<< CAMBIO 5: LLAMAR AL CALLBACK onAddToCart >>>
                    // Usa el callback que pasamos desde HomePage para actualizar el estado.
                    onAddToCart(double.parse(itemPrice));
                  }, 
                  child: Text(
                    'Add', // Mantengo 'Add' por simplicidad, puedes traducirlo a 'Añadir'
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: primaryColor, // Usar color de ferretería
                      decoration: TextDecoration.underline,
                    ),
                  )),
                
              ],
            ),
          )
          
        ],
      
        ),
      ),
    );
  }
}