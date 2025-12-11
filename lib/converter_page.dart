import 'package:flutter/material.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  TextEditingController controller = TextEditingController();
  String? errorText;
  double result = 0;

  // baby pink color constant
  static const Color babyPink = Color(0xFFFFC0CB);

  void convert() {
    String text = controller.text.trim();

    if (text.isEmpty) {
      errorText = "Please enter an amount";
      result = 0;
    } else {
      // safe parse
      final value = double.tryParse(text);
      if (value == null) {
        errorText = "Enter a valid number";
        result = 0;
      } else {
        errorText = null;
        // example conversion rate (USD -> BDT)
        result = value * 121.64;
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: babyPink,
        title: const Text("Currency Converter"),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          height: 520,
          child: Card(
            color: babyPink.withOpacity(0.95),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("USD ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                    Icon(Icons.swap_horiz),
                    Text(" BDT", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                  ],
                ),

                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: TextField(
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    controller: controller,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.monetization_on),
                      labelText: "Amount (USD)",
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                      ),
                      errorText: errorText,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                ElevatedButton(
                  onPressed: convert,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  ),
                  child: const Text("Convert"),
                ),

                const SizedBox(height: 20),

                Text(
                  errorText == null ? "BDT ${result.toStringAsFixed(2)}" : "BDT 0.00",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),

                const SizedBox(height: 12),

                Text(
                  "Tip: rate used ₹121.64 (example)",
                  style: TextStyle(fontSize: 12, color: Colors.grey[800]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
