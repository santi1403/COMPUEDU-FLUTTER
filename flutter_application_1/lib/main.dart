import 'package:flutter/material.dart';

void main() {
  runApp(const CompueduApp());
}

// ----------------------------------------------------
// CONFIGURACIÓN GLOBAL
// ----------------------------------------------------
class CompueduApp extends StatelessWidget {
  const CompueduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "COMPUEDU Pro",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3F51B5), // Indigo
          secondary: const Color(0xFF009688), // Teal
          background: const Color(0xFFF5F7FA),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        // Eliminé el CardTheme global para evitar conflictos y errores
      ),
      home: const HomeScreen(),
    );
  }
}

// ----------------------------------------------------
// MODELO DE DATOS
// ----------------------------------------------------
class Curso {
  final String titulo;
  final String descripcion;
  final String contenidoLargo; // NUEVO: Descripción detallada
  final IconData icono;
  final Color color;
  final double progreso;

  const Curso({
    required this.titulo,
    required this.descripcion,
    required this.contenidoLargo,
    required this.icono,
    required this.color,
    required this.progreso,
  });
}

// DATOS FALSOS
final List<Curso> listaCursos = [
  const Curso(
    titulo: "Lógica de Programación",
    descripcion: "Aprende algoritmos desde cero.",
    contenidoLargo:
        "En este curso dominarás los fundamentos del pensamiento lógico. Aprenderás sobre variables, bucles, condicionales y estructuras de datos. Ideal para quienes nunca han escrito una línea de código.",
    icono: Icons.code,
    color: Colors.orange,
    progreso: 0.8,
  ),
  const Curso(
    titulo: "Flutter Profesional",
    descripcion: "Crea apps móviles nativas.",
    contenidoLargo:
        "Pasa de cero a experto en Flutter. Aprenderás a crear interfaces hermosas, gestionar estados con Provider y Riverpod, y conectar tu app a bases de datos reales.",
    icono: Icons.flutter_dash,
    color: Colors.blue,
    progreso: 0.4,
  ),
  const Curso(
    titulo: "Bases de Datos SQL",
    descripcion: "Domina MySQL y PostgreSQL.",
    contenidoLargo:
        "Los datos son el petróleo del siglo XXI. Aprende a diseñar, consultar y optimizar bases de datos relacionales para aplicaciones empresariales escalables.",
    icono: Icons.storage,
    color: Colors.teal,
    progreso: 0.1,
  ),
  const Curso(
    titulo: "Redes y Seguridad",
    descripcion: "Protege infraestructuras TI.",
    contenidoLargo:
        "Conoce los protocolos TCP/IP, configuración de routers y principios de ciberseguridad para proteger redes corporativas contra ataques modernos.",
    icono: Icons.security,
    color: Colors.redAccent,
    progreso: 0.0,
  ),
];

// ----------------------------------------------------
// PANTALLA 1: INICIO
// ----------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Hola, Crack 👋",
                          style: TextStyle(
                              fontSize: 16, color: Colors.grey.shade600)),
                      const Text("Vamos a aprender",
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const CircleAvatar(
                      child: Icon(Icons.person), backgroundColor: Colors.blue),
                ],
              ),
              const SizedBox(height: 30),

              // Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3F51B5), Color(0xFF5C6BC0)],
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 10))
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(10)),
                            child: const Text("Nuevo",
                                style: TextStyle(color: Colors.white)),
                          ),
                          const SizedBox(height: 10),
                          const Text("Curso de IA",
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          const SizedBox(height: 5),
                          const Text("Disponible ahora",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                    const Icon(Icons.rocket_launch,
                        size: 60, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Botones menú
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _MenuBtn(
                    icon: Icons.grid_view_rounded,
                    label: "Cursos",
                    color: Colors.blue,
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CoursesScreen())),
                  ),
                  _MenuBtn(
                    icon: Icons.person,
                    label: "Perfil",
                    color: Colors.orange,
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ProfileScreen())),
                  ),
                  _MenuBtn(
                      icon: Icons.settings,
                      label: "Ajustes",
                      color: Colors.purple,
                      onTap: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _MenuBtn(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 90,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5))
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 5),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 2: LISTA DE CURSOS
// ----------------------------------------------------
class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Explorar Cursos")),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: listaCursos.length,
        itemBuilder: (context, index) {
          final curso = listaCursos[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5))
              ],
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                // AQUÍ ESTÁ LA MAGIA: NAVEGAMOS AL DETALLE
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseDetailScreen(curso: curso),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    Hero(
                      tag: curso.titulo,
                      child: Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: curso.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Icon(curso.icono, size: 30, color: curso.color),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(curso.titulo,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          Text(curso.descripcion,
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey.shade600)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios,
                        size: 16, color: Colors.grey),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 3: DETALLE DEL CURSO (¡ESTO ES LO NUEVO!)
// ----------------------------------------------------
class CourseDetailScreen extends StatelessWidget {
  final Curso curso;

  const CourseDetailScreen({super.key, required this.curso});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // APPBAr QUE SE ENCOGE (SliverAppBar)
          SliverAppBar(
            expandedHeight: 250.0,
            floating: false,
            pinned: true, // Esto hace que la barra se quede pegada arriba
            backgroundColor: curso.color,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(curso.titulo,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      shadows: [Shadow(blurRadius: 10, color: Colors.black45)])),
              background: Container(
                color: curso.color,
                child: Center(
                  child: Hero(
                    tag: curso.titulo, // Animación de vuelo conecta aquí
                    child: Icon(curso.icono, size: 100, color: Colors.white30),
                  ),
                ),
              ),
            ),
          ),

          // CONTENIDO DEL CURSO
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges
                  Row(
                    children: [
                      Chip(
                          label: const Text("Certificado incluido"),
                          backgroundColor: Colors.blue.shade50),
                      const SizedBox(width: 10),
                      Chip(
                          label: const Text("Online"),
                          backgroundColor: Colors.green.shade50),
                    ],
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Acerca de este curso",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    curso.contenidoLargo,
                    style: TextStyle(
                        fontSize: 16, height: 1.5, color: Colors.grey.shade800),
                  ),
                  const SizedBox(height: 30),

                  const Text(
                    "Tu Progreso",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: curso.progreso,
                    minHeight: 10,
                    backgroundColor: Colors.grey.shade300,
                    color: curso.color,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  Text("${(curso.progreso * 100).toInt()}% completado",
                      style: const TextStyle(color: Colors.grey)),

                  const SizedBox(height: 50),

                  // BOTÓN DE ACCIÓN
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: curso.color,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text("¡Continuando curso de ${curso.titulo}!")),
                        );
                      },
                      child: const Text("Continuar Aprendiendo",
                          style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// PANTALLA 4: PERFIL
// ----------------------------------------------------
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mi Perfil")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const CircleAvatar(
                radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 20),
            TextField(
              controller: _nombreController,
              decoration: const InputDecoration(
                  labelText: "Nombre", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                  labelText: "Correo", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () {}, child: const Text("Guardar Cambios")),
          ],
        ),
      ),
    );
  }
}