//Nama : Ganisha Surapanno
//NIM : 825230064
//Kelas : Sistem Informasi B


import 'package:flutter/material.dart';
import 'register_page.dart';
import 'dietplan_page.dart';
import 'exercise_page.dart';
import 'medicaltips_page.dart';
import 'yoga_page.dart';

// class HomePage extends StatelessWidget{
//   final RegistrationData data;
//   const HomePage({super.key, required this.data});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Welcome')),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Registrasi Berhasil',
//                   style: Theme.of(context).textTheme.headlineSmall),
//               const SizedBox(height: 12),
//
//               Text('Nama : ${data.nama}'),
//
//               const SizedBox(height: 12),
//
//               Text('Nama : ${data.email}'),
//
//               const SizedBox(height: 12),
//
//               Text('Nama : ${data.city}'),
//
//               const SizedBox(height: 12),
//
//               Text('Nama : ${data.nama}'),
//
//               const SizedBox(height: 12),
//
//               Text('Nama : ${data.nama}'),
//             ],
//           ),
//         ),
//       ),
//
//     );
//   }
// }
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }

class HomeScreen extends StatelessWidget {
  final RegistrationData data;
  const HomeScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack( // 🔹 perubahan: ganti jadi Stack
        children: [
          // 🔹 perubahan: Background atas (peach/orange)
          Container(
            height: MediaQuery.of(context).size.height * 0.50, // 45% layar
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFCCBC), Color(0xFFFFAB91)], // peach/orange
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 🔹 perubahan: Background bawah (putih)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.50,
              color: Colors.white,
            ),
          ),

          // 🔹 perubahan: Konten utama diletakkan di atas background
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Greeting
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Good Morning",
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          // SizedBox(height: 5),
                          Text(
                            "${data.nama}",
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const Icon(Icons.menu, size: 28, color: Colors.black54),
                    ],
                  ),
                ),

                // Search Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    height: 50, // 🔹 perubahan: langsung atur tinggi di sini
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        icon: Icon(Icons.search, color: Colors.black54),
                        hintText: "Search",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Grid Menu
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      children: [
                        buildMenuCard("Diet Plan", "🍔", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const DietPlan()),
                          );
                        }),
                        buildMenuCard("Exercises", "🤸", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const Exercises()),
                          );
                        }),
                        buildMenuCard("Medical Tips", "💊", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MedicalTips()),
                          );
                        }),
                        buildMenuCard("Yoga", "🧘", () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const Yoga()),
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                // Bottom Navigation
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 4,
                        offset: const Offset(0, -2),
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      BottomNavItem(icon: Icons.calendar_today, label: "Today"),
                      BottomNavItem(icon: Icons.settings, label: "Settings", isActive: true,),
                      BottomNavItem(icon: Icons.calendar_month, label: "Tomorrow"),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk card menu
  static Widget buildMenuCard(String title, String emoji, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Bottom Navigation Item
class BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const BottomNavItem({
    super.key,
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? Colors.orange : Colors.black87;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: color,
          ),
        )
      ],
    );
  }
}
