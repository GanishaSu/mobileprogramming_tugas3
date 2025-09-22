//Nama : Ganisha Surapanno
//NIM : 825230064
//Kelas : Sistem Informasi B


import 'package:flutter/material.dart';


// --- Model Data (Bisa diletakkan di file terpisah) ---
class Exercise {
  final String name;
  final String duration;
  final String imageUrl;

  const Exercise ({
    required this.name,
    required this.duration,
    required this.imageUrl,
  });
}


class Exercises extends StatelessWidget{
  const Exercises({super.key});

  // Ganti daftar exercises lama Anda dengan yang ini

  final List<Exercise> exercises = const [
    Exercise(
      name: 'Push Up',
      duration: '3 sets x 12 reps',
      imageUrl: 'https://i.ytimg.com/vi/M2avll-yrtE/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLCcf77Gi3tqUmnv05erv_CRw05JTA',
    ),
    Exercise(
      name: 'Squat',
      duration: '3 sets x 15 reps',
      imageUrl: 'https://www.pro-trainer.co.uk/the-king-of-exercises/squats',
    ),
    Exercise(
      name: 'Plank',
      duration: '3 sets x 60 detik',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTzKiHW6m5_-twIE_PQzeor5gk9kb0GOI8V3w&s',
    ),
    Exercise(
      name: 'Jumping Jacks',
      duration: '3 sets x 30 detik',
      imageUrl: 'https://www.researchgate.net/profile/Mohammed-Abou-Elmagd/publication/341734848/figure/fig1/AS:896516470362114@1590757591713/Sample-of-Jumping-Jacks-Exercise-4_Q320.jpg',
    ),
    Exercise(
      name: 'Lunges',
      duration: '3 sets x 10 reps (per kaki)',
      imageUrl: 'https://images.squarespace-cdn.com/content/v1/5ffcea9416aee143500ea103/1638425716168-GMKJB64MCPI0R9FWOB2U/Dumbbell%2BLunges.jpeg',
    ),
    Exercise(
      name: 'Burpees',
      duration: '3 sets x 10 reps',
      imageUrl: 'https://cdn.shopify.com/s/files/1/0701/9950/9207/files/atl_20200407190441_149_480x480.jpg?v=1722398712',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Exercises"),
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
                                  "EXERCISES",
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

                    //Listview
                    Expanded(
                      child: ListView.builder(
                        itemCount: exercises.length,
                        itemBuilder: (context, index) {
                          final exercise = exercises[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            elevation: 3,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(12),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  exercise.imageUrl,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                exercise.name,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(exercise.duration),
                              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Anda memilih ${exercise.name}')),
                                );
                              },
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