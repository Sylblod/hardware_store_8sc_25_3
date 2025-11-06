import 'package:hardware_store_8sc_25_3/utils/my_tab.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart'; 
import '../tab/tools_tab.dart'; 
import '../tab/fasteners_tab.dart';
import '../tab/electrical_tab.dart';
import '../tab/paint_tab.dart';
import '../tab/plumbing_tab.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});
  
  @override
  State<HomePage> createState() => _HomePageState();
}

// >>> ELIMINADAS LAS VARIABLES Y FUNCIÓN DE AQUÍ:
// double prize=0.0;
// int items=0;
// void precio(double price) { ... }


class _HomePageState extends State<HomePage> {
  // <<< CAMBIO 1: MOVER ESTADO DEL CARRITO DENTRO DEL STATE >>>
  double prize = 0.0;
  int items = 0;

  // <<< CAMBIO 2: FUNCIÓN CON setState() >>>
  // Esta función ahora actualiza el estado y redibuja la pantalla.
  void addToCart(double price) {
      setState(() {
        prize += price;
        items += 1;
      });
      debugPrint('Cart updated: $items items, total \$${prize.toStringAsFixed(2)}');
  }
  // <<< FIN CAMBIO 2 >>>


// Lista de pestañas para FERRETERÍA
List<Widget> myTabs = [
  // NOTA: Debes crear estos iconos en 'lib/icons/'
  const MyTab(iconPath: 'lib/icons/1.png', label: 'Herramientas'),
  const MyTab(iconPath: 'lib/icons/2.png', label: 'Fijaciones'),
  const MyTab(iconPath: 'lib/icons/3.png', label: 'Electricidad'),
  const MyTab(iconPath: 'lib/icons/4.png', label: 'Pintura'),
  const MyTab(iconPath: 'lib/icons/5.png', label: 'Fontanería'),
];


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Icon(
            Icons.menu,
            color: Colors.blueGrey[800],),
            actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: PopupMenuButton<String>(
                icon: Icon(
                  Icons.person,
                  color: Colors.blueGrey[800],
                ),
                onSelected: (String result) {
                  if (result == 'logout') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  }
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem<String>(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout, color: Color.fromARGB(255, 235, 120, 50)),
                        SizedBox(width: 8),
                        Text('Cerrar sesión', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),  
            ],
          ),
          body: Column(
            children: [
              //Texto principal
              Padding(
                padding: EdgeInsets.only(left: 24.0),
                child: Row(
                  children: [
                    Text('Quiero ',
                      style: TextStyle(
                        fontSize: 24,
                      ),
                    ),
                    Text('encontrar',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
      
              //Pestañas (tabBar)
              TabBar(tabs: myTabs),
              
              //Contenido de pestañas (tabBarView)
              Expanded(
                child: TabBarView(
                  children: [
                    // <<< CAMBIO 3: PASAR LA FUNCIÓN addToCart A CADA PESTAÑA >>>
                    ToolsTab(onAddToCart: addToCart),     
                    FastenersTab(onAddToCart: addToCart),
                    ElectricalTab(onAddToCart: addToCart),
                    PaintTab(onAddToCart: addToCart),
                    PlumbingTab(onAddToCart: addToCart),
                  ],
                ),
              ),
      
              //Carrito de compras
              Container(
                color: Colors.white,
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            // El carrito ahora usa las variables de estado actualizadas
                            Text(' $items Items | \$${prize.toStringAsFixed(2)}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                          Text('Gastos de envío incluidos', style: TextStyle( fontSize: 12),)
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 235, 120, 50),
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      onPressed: (){}, 
                      child: const Text(
                        'Ver carrito',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),))

                ],),
              )
            ],
          ),
      ),
    );
  }
}