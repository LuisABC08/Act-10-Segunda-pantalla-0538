import 'package:flutter/material.dart';

void main() {
  runApp(const EasyDietApp());
}

class EasyDietApp extends StatelessWidget {
  const EasyDietApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EasyDiet - Crear Cuenta',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        // Color verde lima principal
        primaryColor: const Color(0xFFC0FF00), 
      ),
      home: const PantallaCrearCuenta(),
    );
  }
}

class PantallaCrearCuenta extends StatelessWidget {
  const PantallaCrearCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Aquí iría la lógica para volver
          },
        ),
        title: const Text(
          'Crear Cuenta',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const SizedBox(height: 40),
            
            // Campo: Nombre y Apellido
            _buildInputField(
              label: 'Nombre y Apellido',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 20),
            
            // Campo: Correo Electrónico
            _buildInputField(
              label: 'Correo Electrónico',
              icon: Icons.email_outlined,
            ),
            const SizedBox(height: 20),
            
            // Campo: Contraseña
            _buildInputField(
              label: 'Contraseña',
              icon: Icons.lock_outline,
              isPassword: true,
            ),
            const SizedBox(height: 20),
            
            // Campo: Confirmar Contraseña
            _buildInputField(
              label: 'Confirmar Contraseña',
              icon: Icons.lock_outline,
              isPassword: true,
            ),
            
            const SizedBox(height: 40),
            
            // Botón Registrarse (Verde Lima)
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC0FF00),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Acción al registrarse
                },
                child: const Text(
                  'Registrarse',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Texto inferior
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '¿Ya tienes una cuenta? ',
                  style: TextStyle(color: Colors.white54),
                ),
                GestureDetector(
                  onTap: () {
                    // Volver al login
                  },
                  child: const Text(
                    'Iniciar Sesión',
                    style: TextStyle(
                      color: Color(0xFFC0FF00),
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para crear los campos de texto estilizados
  Widget _buildInputField({
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        obscureText: isPassword,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(color: Colors.white38, fontSize: 14),
          prefixIcon: Icon(icon, color: Colors.white38, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}