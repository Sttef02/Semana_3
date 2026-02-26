import 'package:flutter/material.dart';
import './widgets/CustomCart.dart';
import './widgets/UsuarioCart.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          /////// Recomendacion: Siempre ANTES del titulo
          leading: Text("", style: TextStyle(fontSize: 18, color: Colors.white)),
            
          //title: const Text('AppBar Demo'),
          actions: <Widget> [
            IconButton(onPressed: () {}, icon: Icon(Icons.menu),
            ),
              IconButton(onPressed: () {}, icon: Icon(Icons.radio_button_checked),
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.circle),
            ),
          ],
          ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, 
            children: [
              const SizedBox(height: 20),
              
              const Center(
                child: Text("Explore Categories", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ),
              
              const SizedBox(height: 50),

              const Text("Información personal", style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.normal)
              ),

          UsuarioCard(
            title: "Usuario 2930", 
            subtitle: "Juan Pérez",
            text: "usuario@ejemplo.com",
            image: Image(image: NetworkImage("https://cdn-icons-png.flaticon.com/512/6073/6073873.png"))),

          Expanded(
            child: Column(
              children: [
                CustomCard(
                  title: "Card 1", 
                  subtitle: "Subtitle 1", 
                  icon: Icons.access_alarm,
                ),
                CustomCard(
                  title: "Card 2", 
                  subtitle: "Subtitle 2", 
                  icon: Icons.account_balance,
                ),
                CustomCard(
                  title: "Card 3", 
                  subtitle: "Subtitle 3", 
                  icon: Icons.ad_units,
                ),
              ],
            ),
          )
        ],
      ),
      
    ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: 1,
          selectedItemColor: Colors.black,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.circle),label:''),
            BottomNavigationBarItem(icon: Icon(Icons.circle),label:''),
            BottomNavigationBarItem(icon: Icon(Icons.circle), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.circle),label:''),
          ],
        ),
      ),
    );
  }
}
