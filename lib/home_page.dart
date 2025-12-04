import 'package:flutter/material.dart';
import 'assignment6.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset("images/flutter.jpg", fit: BoxFit.cover),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Let's enjoy the", style: TextStyle(fontSize: 28, color: Colors.white)),
                      SizedBox(height: 6),
                      Text("Beautiful", style: TextStyle(fontSize: 38, color: Colors.white, fontWeight: FontWeight.bold)),
                      Text("World", style: TextStyle(fontSize: 38, color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const Spacer(),

                // Bottom buttons
                Container(
                  padding: const EdgeInsets.all(25),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                  ),
                  child: Column(
                    children: [
                      _button("Sign In", Colors.tealAccent.shade400, Colors.black, () {}),
                      const SizedBox(height: 12),
                      _button("Create an account", Colors.deepOrangeAccent, Colors.black, () {}),
                      const SizedBox(height: 15),
                      GestureDetector(
                        onTap: () => Navigator.push(
                            context, MaterialPageRoute(builder: (_) => const Assignment6())),
                        child: const Text("Skip", style: TextStyle(color: Colors.white70, fontSize: 16)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Button widget
  Widget _button(String text, Color bg, Color textColor, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(text, style: TextStyle(color: textColor, fontSize: 18)),
      ),
    );
  }
}
