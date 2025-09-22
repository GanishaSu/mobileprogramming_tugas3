//Nama : Ganisha Surapanno
//NIM : 825230064
//Kelas : Sistem Informasi B


import 'package:flutter/material.dart';

class MedicalTip {
  final String title;
  final String description;
  final IconData icon;
  final Color iconColor;

  const MedicalTip({
    required this.title,
    required this.description,
    required this.icon,
    this.iconColor = Colors.blue,
  });
}


class MedicalTips extends StatelessWidget{
  const MedicalTips({super.key});


  final List<MedicalTip> medicalTips = const [
    MedicalTip(
      title: 'Minum Air yang Cukup',
      description: 'Pastikan tubuh terhidrasi dengan minum setidaknya 8 gelas air setiap hari untuk fungsi tubuh yang optimal.',
      icon: Icons.local_drink,
      iconColor: Colors.lightBlue,
    ),
    MedicalTip(
      title: 'Tidur Berkualitas 7-9 Jam',
      description: 'Tidur yang cukup membantu pemulihan tubuh, meningkatkan konsentrasi, dan menjaga kesehatan mental.',
      icon: Icons.nightlight_round,
      iconColor: Colors.deepPurple,
    ),
    MedicalTip(
      title: 'Sarapan Sehat',
      description: 'Jangan lewatkan sarapan. Awali hari dengan makanan bergizi untuk memberikan energi dan meningkatkan metabolisme.',
      icon: Icons.breakfast_dining,
      iconColor: Colors.orange,
    ),
    MedicalTip(
      title: 'Olahraga Teratur',
      description: 'Lakukan aktivitas fisik minimal 30 menit setiap hari, seperti berjalan kaki, berlari, atau bersepeda.',
      icon: Icons.directions_run,
      iconColor: Colors.green,
    ),
    MedicalTip(
      title: 'Kelola Stres',
      description: 'Cari cara sehat untuk mengatasi stres seperti meditasi, yoga, atau melakukan hobi yang Anda sukai.',
      icon: Icons.self_improvement,
      iconColor: Colors.pink,
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Medical Tips"),
          backgroundColor: const Color(0xFFFFCCBC), // Optional: Samakan warna dengan background
          elevation: 0, // Optional: Hilangkan bayangan agar menyatu


          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () {
              // Fungsi ini akan menutup halaman saat ini dan kembali ke halaman sebelumnya
              Navigator.pop(context);
            },
          ),
        ),

        body: Stack(
          children: [
            //Background Peach
            Container(
              height: MediaQuery.of(context).size.height  * 0.30,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFCCBC), Color(0xFFFFAB91)], // peach/orange
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            //Background Putih
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.70,
                color: Colors.white,
              ),
            ),
            //Tampilan Utama
            SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children:  [
                    //Header
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: const [
                                Text(
                                  "MEDICAL TIPS",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'roboto',
                                    fontSize: 35,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,

                                  ),
                                ),
                                Text(
                                  "Buat rencana diet anda sesuai dengan keinginan",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'roboto',
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,

                                  ),
                                ),
                              ]
                          ),
                        ],
                      ),
                    ),

                    //Searchbar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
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


                    Expanded(
                      child: ListView.builder(
                        itemCount: medicalTips.length,
                        itemBuilder: (context, index) {
                          final tip = medicalTips[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            elevation: 3,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                              leading: CircleAvatar(
                                radius: 25,
                                backgroundColor: tip.iconColor.withOpacity(0.15),
                                child: Icon(
                                  tip.icon,
                                  color: tip.iconColor,
                                  size: 28,
                                ),
                              ),
                              title: Text(
                                tip.title,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 5.0),
                                child: Text(tip.description),
                              ),
                              onTap: () {}, // Bisa ditambahkan aksi nanti
                            ),
                          );
                        },
                      ),
                    ),

                    //Tombol Kembali Bawah
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: SizedBox(
                        width: double.infinity, // Membuat tombol selebar layar
                        child: ElevatedButton(
                          onPressed: () {
                            // Aksi untuk kembali ke halaman sebelumnya
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrange.shade400, // Warna tombol
                            padding: const EdgeInsets.symmetric(vertical: 16), // Membuat tombol lebih tinggi
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25), // Sudut melengkung
                            ),
                            elevation: 4, // Efek bayangan
                          ),
                          child: const Text(
                            "Kembali ke Home",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white, // Warna teks
                            ),
                          ),
                        ),
                      ),
                    ),



                  ],
                )
            )
          ],
        )
    );


  }
}