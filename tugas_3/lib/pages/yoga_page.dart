//Nama : Ganisha Surapanno
//NIM : 825230064
//Kelas : Sistem Informasi B

import 'package:flutter/material.dart';

class Yoga extends StatelessWidget{
  const Yoga({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Yoga"),
          backgroundColor: const Color(0xFFFFCCBC),
          elevation: 0,

          // leading: IconButton(
          //   icon: const Icon(Icons.arrow_back, color: Colors.black87),
          //   onPressed: () {
          //     Navigator.pop(context);
          //   },
          // ),
            // Mengganti tombol kembali kustom di sebelah kiri AppBar
            leading: IconButton(
              // Ganti ikon sesuai keinginan Anda
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.black87,
                size: 24,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              tooltip: 'Kembali',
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
                                  "YOGA",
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

                    const SizedBox(height: 20),

                    // Grid Menu
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                        child: GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          children: [
                            buildMenuCard("Mountain Pose", "(Tadasana)", "https://gotyoga.com/wp-content/uploads/2017/10/Mountain-pose-1-1.png"),
                            buildMenuCard("Downward-Facing Dog", "(Adho Mukha Svanasana)", "https://www.yogaclassplan.com/wp-content/uploads/2021/06/downward-facingdog.png"),
                            buildMenuCard("Warrior II", "(Virabhadrasana II)", "https://www.rishikulyogshalarishikesh.com/blog/wp-content/uploads/2025/02/Virabhadrasana-1024x926.png"),
                            buildMenuCard("Child's Pose", "(Balasana)", "https://www.yogaclassplan.com/wp-content/uploads/2021/06/childspose.png"),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    //text contact us
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Have a problem? ",
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              // TODO: Tambahkan aksi saat "Contact Us" di-klik
                              // Misalnya: pindah ke halaman kontak, atau membuka link
                              print("Contact Us tapped!");
                            },
                            child: Text(
                              "Contact Us",
                              style: TextStyle(
                                color: Colors.deepOrange.shade400, // Warna agar menonjol
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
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


  static Widget buildMenuCard(String title, String subtitle, String imageUrl) {
    return InkWell(
      onTap: () {
        print("$title card tapped!");
      },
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
            //mengganti image.asset menjadi image.network
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                imageUrl, // Gunakan URL dari parameter
                height: 70,
                width: 70,
                fit: BoxFit.cover,
                // Menambahkan loading builder agar ada indikator saat loading
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                // Menambahkan error builder jika gambar gagal dimuat
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error, size: 40, color: Colors.red);
                },
              ),
            ),
            const SizedBox(height: 10),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}