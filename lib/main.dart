import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Peduli Clone",
      theme: ThemeData(
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: SafeArea(
        child: Column(
          children: [
            // Bagian atas kartu profil
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    "Ivan",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text("NIK 1234 5678 9123 4567",
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Dizinkan untuk bepergian",
                      style: TextStyle(color: Colors.green),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text("Hasil test terakhir"),
                          const SizedBox(height: 4),
                          const Text("PCR - Negatif",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const TestResultPage()),
                                );
                              },
                              child: const Text("Lihat hasil"))
                        ],
                      ),
                      Column(
                        children: [
                          const Text("Status vaksinasi"),
                          const SizedBox(height: 4),
                          const Text("Booster - Moderna",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                          TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const VaccinePage()),
                                );
                              },
                              child: const Text("Lihat sertifikat"))
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),

            // Menu shortcut
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _menuItem(context, Icons.airplane_ticket, "Buat EHAC",
                              const EhacFormPage()),
                          _menuItem(context, Icons.card_travel,
                              "Riwayat perjalanan", const TravelHistoryPage()),
                          _menuItem(context, Icons.local_hospital,
                              "Telemedicine", const TelemedicinePage()),
                          _menuItem(context, Icons.favorite,
                              "Fasilitas Kesehatan", const HospitalPage()),
                          _menuItem(context, Icons.insert_chart, "Hasil Tes",
                              const TestResultPage()),
                          _menuItem(context, Icons.map, "Cari Faskes / vaksin",
                              const SearchFaskesPage()),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text("Riwayat check-in",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      _historyItem(context, "Gandaria City Mall",
                          "Hari ini • 2 jam lalu"),
                      _historyItem(context, "Grand Indonesia",
                          "Kemarin • 13:50 WIB"),
                      _historyItem(context, "Central Park",
                          "25 Juli 2022 • 19:32 WIB"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const TravelHistoryPage()));
          } else if (index == 1) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const EhacFormPage()));
          } else if (index == 2) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ProfilePage()));
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner, size: 32),
            label: "Check-in",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
      BuildContext context, IconData icon, String title, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }

  Widget _historyItem(BuildContext context, String place, String time) {
    return ListTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CheckInDetailPage(place: place)),
        );
      },
      title: Text(place, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(time),
      trailing: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => CheckOutPage(location: place)),
          );
        },
        child: const Text("Check-out"),
      ),
    );
  }
}

//
// ==== HALAMAN DETAIL ===
//

// Halaman EHAC form
class EhacFormPage extends StatelessWidget {
  const EhacFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Buat EHAC")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: "Nama")),
            TextField(decoration: const InputDecoration(labelText: "NIK")),
            TextField(decoration: const InputDecoration(labelText: "Tujuan")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: const Text("Kirim EHAC")),
          ],
        ),
      ),
    );
  }
}

// Halaman Riwayat perjalanan
class TravelHistoryPage extends StatelessWidget {
  const TravelHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Perjalanan")),
      body: ListView(
        children: const [
          ListTile(
            title: Text("Jakarta - Bandung"),
            subtitle: Text("20 Agustus 2023"),
          ),
          ListTile(
            title: Text("Bandung - Yogyakarta"),
            subtitle: Text("15 Juli 2023"),
          ),
        ],
      ),
    );
  }
}

// Halaman Telemedicine
class TelemedicinePage extends StatelessWidget {
  const TelemedicinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Telemedicine")),
      body: const Center(
        child: Text("Fitur konsultasi dokter online coming soon..."),
      ),
    );
  }
}

// Halaman Fasilitas Kesehatan
class HospitalPage extends StatelessWidget {
  const HospitalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fasilitas Kesehatan")),
      body: ListView(
        children: const [
          ListTile(title: Text("RS Cipto Mangunkusumo")),
          ListTile(title: Text("RS Fatmawati")),
          ListTile(title: Text("RSUP Persahabatan")),
        ],
      ),
    );
  }
}

// Halaman Hasil Tes
class TestResultPage extends StatelessWidget {
  const TestResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hasil Tes")),
      body: ListView(
        children: const [
          ListTile(
              title: Text("PCR - Negatif"), subtitle: Text("20 Agustus 2023")),
          ListTile(
              title: Text("Antigen - Negatif"),
              subtitle: Text("12 Agustus 2023")),
        ],
      ),
    );
  }
}

// Halaman Sertifikat Vaksin
class VaccinePage extends StatelessWidget {
  const VaccinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sertifikat Vaksin")),
      body: const Center(
        child: Text("Sertifikat Vaksin Booster - Moderna"),
      ),
    );
  }
}

// Halaman Cari Faskes
class SearchFaskesPage extends StatelessWidget {
  const SearchFaskesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cari Fasilitas Kesehatan")),
      body: ListView(
        children: const [
          ListTile(title: Text("Puskesmas Kuningan")),
          ListTile(title: Text("RS Pondok Indah")),
          ListTile(title: Text("Klinik Kimia Farma")),
        ],
      ),
    );
  }
}

// Halaman Detail Check-in
class CheckInDetailPage extends StatelessWidget {
  final String place;
  const CheckInDetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Check-in")),
      body: Center(child: Text("Detail check-in di $place")),
    );
  }
}

// Halaman Check-out
class CheckOutPage extends StatelessWidget {
  final String location;
  const CheckOutPage({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Check-out")),
      body: Center(child: Text("Anda berhasil check-out dari $location")),
    );
  }
}

// Halaman Profile
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: const Center(
        child: Text("Ini halaman profil user"),
      ),
    );
  }
}
