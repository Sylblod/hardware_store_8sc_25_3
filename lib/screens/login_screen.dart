import 'package:flutter/material.dart';
// Asegúrate de que esta ruta sea correcta para tu home_page.dart
import 'home_page.dart'; // <<< CAMBIO CLAVE: Importamos la pantalla de destino

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // *** INICIO: CAMBIO CLAVE - Controladores de Texto ***
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // *** FIN: CAMBIO CLAVE - Controladores de Texto ***

  final FocusNode myFocusNode = FocusNode();
  final FocusNode myFocusNode2 = FocusNode();
  final FocusNode myFocusNode3 = FocusNode();
  final FocusNode myFocusNode4 = FocusNode();

  @override
  void initState() {
    super.initState();
    // ELIMINADA la lógica del listener que controlaba la animación al perder el foco.
  }

  @override
  void dispose() {
    // *** INICIO: CAMBIO CLAVE - Desechar controladores ***
    emailController.dispose();
    passwordController.dispose();
    // *** FIN: CAMBIO CLAVE - Desechar controladores ***
    myFocusNode.dispose();
    myFocusNode2.dispose();
    myFocusNode3.dispose();
    myFocusNode4.dispose();
    super.dispose();
  }

  bool _isHidden = true;

  void _togglePasswordView() {
    setState(() {
      _isHidden = !_isHidden;
    });
  }

  // <<< CAMBIO CLAVE: Lógica de Login (Admin Hardcodeado) >>>
  void loginClick() {
    // Credenciales de prueba
    const String adminEmail = "admin@gmail.com";
    const String adminPassword = "123";

    if (emailController.text == adminEmail && passwordController.text == adminPassword) {
      // Éxito: Navegar a HomePage
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      // Fracaso: Mostrar un mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Credenciales incorrectas. Prueba admin@gmail.com / 123"),
          backgroundColor: Color.fromARGB(255, 235, 120, 50), // Color de alerta de ferretería
        ),
      );
    }
  }
  // <<< FIN CAMBIO CLAVE >>>

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width,
                height: 200,
                child: Center(
                  child: Icon(
                    Icons.hardware,
                    size: 100,
                    color: Colors.grey[700],
                  ),
                ),
              ),

              const SizedBox(height: 10),
              // CAMBIO CLAVE: Asignamos el controlador
              TextField(
                controller: emailController, 
                focusNode: myFocusNode2,
                autofocus: true,
                onTap: () {
                  myFocusNode2.requestFocus();
                },
                onChanged: (value) {
                  // Lógica eliminada de Rive
                },
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: const Icon(Icons.mail),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              // CAMBIO CLAVE: Asignamos el controlador
              TextField(
                controller: passwordController, 
                focusNode: myFocusNode,
                autofocus: true,
                onTap: () {
                  myFocusNode.requestFocus();
                },
                onChanged: (value) {
                  // Lógica eliminada de Rive
                },
                obscureText: _isHidden,
                decoration: InputDecoration(
                  hintText: 'Password',
                  suffixIcon: GestureDetector(
                    onTap: _togglePasswordView,
                    child: Icon(
                      _isHidden ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              
              const SizedBox(height: 10),
              SizedBox(
                width: size.width,
                child: const Text(
                  "Forgot password?",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              MaterialButton(
                // <<< CAMBIO CLAVE: Llamamos a la función de login >>>
                onPressed: loginClick, 
                // <<< FIN CAMBIO CLAVE >>>
                color: Colors.blueGrey[800],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minWidth: size.width,
                height: 50,
                child: const Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        color: Color.fromARGB(255, 235, 120, 50),
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}