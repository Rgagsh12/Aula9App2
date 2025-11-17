import 'package:aula6/screens/settingspage.dart';
import 'package:flutter/material.dart';

class MyBottomNavegation extends StatefulWidget {
  const MyBottomNavegation({super.key});

  @override
  State<MyBottomNavegation> createState() => _MyBottomNavegationState();
}

class _MyBottomNavegationState extends State<MyBottomNavegation> {
  int _index = 0; 

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (i) {
        setState(() {
          _index = i;
          switch(_index) {
            case 1: Navigator.push(
              context, 
              MaterialPageRoute(
                builder: (context) => 
                MySettingsPage(
                title: "Configurações"
                )
              )
            );
          }
        }); 
      },
      currentIndex: _index,
      backgroundColor: const Color.fromARGB(255, 145, 236, 148),
      selectedItemColor: Colors.green,
      unselectedItemColor: const Color.fromARGB(255, 22, 78, 0),
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.mail, color: Colors.green,),
          label: "Contato",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings, color: Colors.green,),
          label: "Configuração",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person, color: Colors.green,),
          label: "Perfil",
        ),
      ],
    );
  }
}