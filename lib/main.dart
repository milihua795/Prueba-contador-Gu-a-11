import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const HazbinCounterApp());
}

class HazbinCounterApp extends StatelessWidget {
  const HazbinCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hazbin Counter',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        textTheme: GoogleFonts.creepsterTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: const HazbinHomePage(),
    );
  }
}

class HazbinHomePage extends StatefulWidget {
  const HazbinHomePage({super.key});

  @override
  State<HazbinHomePage> createState() => _HazbinHomePageState();
}

class _HazbinHomePageState extends State<HazbinHomePage>
    with SingleTickerProviderStateMixin {
  int _counter = 0;
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
      _controller.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Letras góticas/calidas con sombra
  Widget gothicText(String text, double fontSize, {Color color = Colors.redAccent}) {
    return Text(
      text,
      style: GoogleFonts.creepster(
        fontSize: fontSize,
        color: color,
        shadows: const [
          Shadow(
            offset: Offset(2, 2),
            blurRadius: 3,
            color: Colors.orange,
          ),
          Shadow(
            offset: Offset(-2, -2),
            blurRadius: 3,
            color: Colors.yellow,
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo
          Positioned.fill(
            child: Image.asset(
              'assets/images/husk.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Overlay para oscurecer y destacar letras
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          // Contenido
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                gothicText('Hazbin Counter', 50),
                const SizedBox(height: 20),
                gothicText('You have pushed the button:', 22, color: Colors.orangeAccent),
                const SizedBox(height: 20),
                ScaleTransition(
                  scale: _animation,
                  child: gothicText('$_counter', 100, color: Colors.redAccent),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _incrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 10,
                  ),
                  child: gothicText('+', 50, color: Colors.yellow),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
