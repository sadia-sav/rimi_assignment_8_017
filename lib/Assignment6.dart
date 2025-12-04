import 'package:flutter/material.dart';
import 'home_page.dart';

class Assignment6 extends StatelessWidget {
  const Assignment6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            color: const Color(0xff6C63FF), // Updated top background to purple
          ),

          // Bottom dark band with page indicators and Start Tour
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 100,
            child: Container(
              color: const Color(0xff1B1B2F), // Dark navy color
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Row(
                children: [
                  Row(
                    children: [
                      _indicator(true),
                      const SizedBox(width: 6),
                      _indicator(false),
                      const SizedBox(width: 6),
                      _indicator(false),
                    ],
                  ),
                  const Spacer(),
                  const Text(
                    "Start Tour",
                    style: TextStyle(
                        color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("Traveller's",
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w400)),
                            SizedBox(height: 5),
                            Text("Name",
                                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: const NetworkImage(
                          "https://i.pravatar.cc/150?img=12", // Free avatar placeholder
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "We focus on helping first-time or inexperienced travelers.",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 30),

                  // Cards section
                  Expanded(
                    child: ListView(
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _card(Icons.airplane_ticket_outlined, Colors.deepPurple, "Tickets",
                            "Book flights easily with Flexify", const Color(0xffEDE7F6)),
                        const SizedBox(height: 20),
                        _card(Icons.hotel, Colors.indigo, "Hotels", "Find ideal hotels at great prices",
                            const Color(0xffE3F2FD)),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: () => Navigator.push(
                              context, MaterialPageRoute(builder: (_) => const HomePage())),
                          child: _card(Icons.explore_outlined, Colors.green, "Adventure",
                              "Book tours, adventures, activities", const Color(0xffE8F5E9)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Card widget
  Widget _card(IconData icon, Color color, String title, String desc, Color bg) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 32, color: color),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(desc, style: const TextStyle(fontSize: 14, color: Colors.black54)),
            ]),
          ),
        ],
      ),
    );
  }

  // Page indicator
  Widget _indicator(bool active) {
    return Container(
      width: active ? 16 : 6,
      height: 6,
      decoration: BoxDecoration(color: active ? Colors.white : Colors.white54, borderRadius: BorderRadius.circular(3)),
    );
  }
}
