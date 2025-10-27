import 'package:flutter/material.dart';
import 'home_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _dibatalkan = false;

  void _hapusAkunSnackBar() {
    _dibatalkan = false;

    final snackBar = SnackBar(
      content: const Text('Apakah Anda ingin menghapus akun?'),
      duration: const Duration(seconds: 4),
      backgroundColor: Colors.redAccent,
      action: SnackBarAction(
        label: 'BATAL',
        textColor: Colors.white,
        onPressed: () {
          _dibatalkan = true;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Dibatalkan.'),
              backgroundColor: Colors.grey,
              duration: Duration(seconds: 2),
            ),
          );
        },
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);

    Future.delayed(const Duration(seconds: 4), () {
      if (!_dibatalkan) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Akun berhasil dihapus.'),
            backgroundColor: Colors.redAccent,
            duration: Duration(seconds: 2),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(),
              onPressed: _hapusAkunSnackBar,
              child: const Text('Hapus Akun'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
              child: const Text('Kembali ke Home Page'),
            ),
          ],
        ),
      ),
    );
  }
}
