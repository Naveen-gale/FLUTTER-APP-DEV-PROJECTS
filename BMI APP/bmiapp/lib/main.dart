import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'BMI Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final wController = TextEditingController();
  final fController = TextEditingController();
  final inController = TextEditingController();
  String result = "";
  Color resultColor =
      Colors.white; // Added a color variable for the result text

  // Function to determine the BMI category
  String _getBmiCategory(double bmi) {
    if (bmi < 18.5) {
      resultColor = Colors.blue;
      return " (Underweight)";
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      resultColor = Colors.green;
      return " (Normal weight) 👍";
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      resultColor = Colors.orange;
      return " (Overweight)";
    } else {
      resultColor = Colors.red;
      return " (Obesity)";
    }
  }

  void _calculateBmi() {
    var wt = wController.text.trim();
    var ft = fController.text.trim();
    var inch = inController.text.trim();

    if (wt.isNotEmpty && ft.isNotEmpty && inch.isNotEmpty) {
      try {
        var iwt = double.parse(wt);
        var ift = double.parse(ft);
        var iinch = double.parse(inch);

        // BMI Calculation Logic
        var tInch = (ift * 12) + iinch; // Total inches
        var tCm = tInch * 2.54; // Total centimeters
        var tM = tCm / 100; // Total meters
        var bmi = iwt / (tM * tM); // BMI formula: weight(kg) / height(m)^2

        String category = _getBmiCategory(bmi); // Get category and set color

        setState(() {
          result = "Your BMI is ${bmi.toStringAsFixed(2)}$category";
        });
      } catch (e) {
        setState(() {
          result = "Invalid input: Please enter valid numbers.";
          resultColor = Colors.redAccent;
        });
      }
    } else {
      setState(() {
        result = "Please fill all the inputs";
        resultColor = Colors.yellow;
      });
    }
  }

  // Helper method for TextField decoration on dark theme
  InputDecoration _buildInputDecoration(String labelText, IconData icon) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.white54),
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.white54),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.deepPurple, width: 2.0),
      ),
      // Set the background fill color for the TextField for contrast (optional)
      fillColor: Colors.grey.shade900,
      filled: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: Colors.black, // Dark background
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                "BMI Calculator",
                style: TextStyle(
                  fontFamily:
                      "Lobster", // Ensure "Lobster" font is available or remove/replace
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Weight Input
            TextField(
              controller: wController,
              decoration: _buildInputDecoration(
                "Enter your weight (kg)",
                Icons.line_weight,
              ),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white), // Input text color
            ),
            const SizedBox(height: 15),

            // Height (feet) Input
            TextField(
              controller: fController,
              decoration: _buildInputDecoration(
                "Enter your height (feet)",
                Icons.height,
              ),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white), // Input text color
            ),
            const SizedBox(height: 15),

            // Height (inches) Input
            TextField(
              controller: inController,
              decoration: _buildInputDecoration(
                "Enter your height (inches)",
                Icons.height,
              ),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white), // Input text color
            ),
            const SizedBox(height: 20),

            // Calculate Button
            ElevatedButton(
              onPressed: _calculateBmi, // Call the new function
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, // Button background color
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Calculate BMI",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30), // Increased spacing
            // Result Text
            Text(
              result,
              style: TextStyle(
                fontSize: 22,
                color: resultColor, // Use the dynamically set color
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
