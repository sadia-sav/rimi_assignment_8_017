import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_rimi/converter_page.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color babyPink = Color(0xFFFFC0CB);
  static const Color babyPinkAccent = Color(0xFFFFB6C1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: babyPink,
        foregroundColor: Colors.white,
        title: const Text("Welcome"),
        actions: const [
          Icon(Icons.settings),
          SizedBox(width: 10),
          Icon(Icons.logout),
          SizedBox(width: 10),
        ],
      ),

      drawer: NavigationDrawer(
        children: [
          const DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text("Rimi Sadia"),
              accountEmail: Text("rimisadia18@gmail.com"),
            ),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
            },
            leading: const Icon(Icons.home, color: babyPinkAccent),
            title: const Text("Home"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            leading: const Icon(Icons.person, color: babyPinkAccent),
            title: const Text("Profile"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ConverterPage()),
              );
            },
            leading: const Icon(Icons.currency_exchange, color: babyPinkAccent),
            title: const Text("Converter"),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Happy you're here! Feel free to look around",
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 20),

            // Elevated Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFEBF0), // very light baby pink
                foregroundColor: Colors.black,
                fixedSize: const Size(120, 45),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Explore"),
            ),

            const SizedBox(height: 20),

            // Text Button
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFFFF0F4),
                foregroundColor: Colors.black,
                fixedSize: const Size(120, 45),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Let's Go"),
            ),

            const SizedBox(height: 20),

            // Outlined Button
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: babyPinkAccent),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("More"),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
