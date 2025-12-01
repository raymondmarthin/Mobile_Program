import 'package:flutter/material.dart';
import 'login_page.dart';
import 'session_manager.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[
          50], // Ganti warna latar belakang agar konsisten dengan LoginPage
      appBar: AppBar(
        title: const Text(
          "Home",
          style: TextStyle(
              fontFamily: 'Roboto',
              fontWeight: FontWeight.bold), // Font yang konsisten
        ),
        backgroundColor:
            Colors.blue, // Gunakan warna yang sama dengan login page
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await SessionManager.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: FutureBuilder<String?>(
          future: SessionManager.getUsername(),
          builder: (context, snapshot) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 80, color: Colors.green),
                const SizedBox(height: 20),
                Text(
                  "Selamat Datang!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors
                        .blue[800], // Gunakan warna biru tua untuk konsistensi
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  snapshot.data ?? "User", // Nama user akan ditampilkan
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    await SessionManager.logout();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.blue, // Warna tombol logout sesuai dengan tema
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 24),
                  ),
                  child: const Text(
                    "Logout",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
