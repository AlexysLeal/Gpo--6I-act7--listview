import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Fondo azul elegante profundo
        backgroundColor: const Color(0xFF0A0E21), 
        
        // --- APPBAR ESTILO NETFLIX ---
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text(
            'Netflix',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          leading: const Icon(Icons.movie_filter, color: Colors.white),
          actions: [
            IconButton(icon: const Icon(Icons.search, color: Colors.white), onPressed: () {}),
            IconButton(icon: const Icon(Icons.cast, color: Colors.white), onPressed: () {}),
            IconButton(icon: const Icon(Icons.account_box, color: Colors.blue), onPressed: () {}),
          ],
        ),

        // --- BODY CON LISTVIEW ---
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _tarjetaMenu(
              'Notificaciones', 
              'Alertas de estrenos y cuenta', 
              Icons.notifications_active,
              const Color(0xFFE91E63), // Rosa vibrante
            ),
            _tarjetaMenu(
              'Mi Perfil', 
              'Editar nombre y avatar', 
              Icons.person,
              const Color(0xFF00BCD4), // Cian
            ),
            _tarjetaMenu(
              'Seguridad', 
              'Privacidad y contraseñas', 
              Icons.lock,
              const Color(0xFF4CAF50), // Verde esmeralda
            ),
            _tarjetaMenu(
              'Métodos de Pago', 
              'Gestionar suscripción y tarjetas', 
              Icons.credit_card,
              const Color(0xFFFFC107), // Ámbar
            ),
            _tarjetaMenu(
              'Configuración', 
              'Idioma y reproducción', 
              Icons.settings,
              const Color(0xFF9C27B0), // Púrpura
            ),
          ],
        ),
      ),
    );
  }

  // Función para las tarjetas con colores dinámicos
  Widget _tarjetaMenu(String titulo, String subtitulo, IconData icono, Color colorAcento) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      child: Card(
        // Fondo de tarjeta ligeramente más claro que el fondo de la app
        color: const Color(0xFF1D1E33), 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          // Borde sutil del color de la categoría
          side: BorderSide(color: colorAcento.withOpacity(0.4), width: 1),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          // LEADING: Icono con el color específico
          leading: CircleAvatar(
            backgroundColor: colorAcento.withOpacity(0.2),
            child: Icon(icono, color: colorAcento),
          ),
          // TÍTULO Y SUBTÍTULO
          title: Text(
            titulo,
            style: const TextStyle(
              color: Colors.white, 
              fontWeight: FontWeight.bold
            ),
          ),
          subtitle: Text(
            subtitulo,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          // TRAILING: Flecha clásica
          trailing: Icon(
            Icons.arrow_forward_ios, 
            color: colorAcento.withOpacity(0.7), 
            size: 18
          ),
          onTap: () {
            // Acción aquí
          },
        ),
      ),
    );
  }
}