import 'package:flutter/material.dart';

void main() {
  runApp(CompueduApp());
}

class CompueduApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "COMPUEDU",
      home: HomeScreen(),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 1: INICIO
// ----------------------------------------------------
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("COMPUEDU - Inicio"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade300, Colors.blue.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Bienvenido a COMPUEDU\nPlataforma Educativa",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CoursesScreen()),
              );
            },
            child: Text("Ver Cursos"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
            child: Text("Perfil"),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 2: CURSOS
// ----------------------------------------------------
class CoursesScreen extends StatelessWidget {
  final List<String> cursos = [
    "Introducción a la Computación",
    "Lógica de Programación",
    "Mantenimiento de Equipos",
    "Redes Básicas",
    "Bases de Datos",
    "Flutter Básico",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cursos COMPUEDU")),
      body: ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.book, size: 30),
                SizedBox(width: 10),
                Expanded(
                  child: Text(cursos[index], style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 3: PERFIL (Formulario)
// ----------------------------------------------------
class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Perfil del Usuario")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Correo",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InfoUserScreen(
                      nombre: nombreController.text,
                      correo: emailController.text,
                    ),
                  ),
                );
              },
              child: Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 4: INFORMACIÓN DEL USUARIO (NUEVA)
// ----------------------------------------------------
class InfoUserScreen extends StatelessWidget {
  final String nombre;
  final String correo;

  InfoUserScreen({required this.nombre, required this.correo});

  final List<String> cursosInscritos = [
    "Lógica de Programación",
    "Flutter Básico",
    "Redes Nivel 1",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Información del Usuario")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Datos del Usuario",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Text("Nombre: $nombre", style: TextStyle(fontSize: 18)),
            Text("Correo: $correo", style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),

            Text(
              "Cursos en los que estás inscrito:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: cursosInscritos.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 8),
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, size: 28),
                        SizedBox(width: 10),
                        Text(
                          cursosInscritos[index],
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Información adicional:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "Bienvenido a COMPUEDU, aquí podrás gestionar tu estudio, revisar tus cursos y ver tu progreso.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
