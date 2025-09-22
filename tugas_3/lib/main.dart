//Nama : Ganisha Surapanno
//NIM : 825230064
//Kelas : Sistem Informasi B


import 'package:flutter/material.dart';
import 'package:tugas_3/pages/register_page.dart';
import 'package:tugas_3/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registrasi',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home: const RegisterPage(),
      initialRoute: '/',
      onGenerateRoute: (settings){
        switch(settings.name){
          case '/' :
            return MaterialPageRoute(builder: (_) => const RegisterPage());
          case '/home' :
            final args = settings.arguments as RegistrationData;
            return MaterialPageRoute(builder: (_) =>  HomeScreen(data: args));
          default :
            return MaterialPageRoute(builder: (_) => Scaffold(
              body: Center(child: Text('Unknown Route : ${settings.name}')),
            ),
            );
        }
      },
    );
  }
}


