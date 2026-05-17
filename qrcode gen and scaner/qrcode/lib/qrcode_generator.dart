import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrcodeGenerator extends StatefulWidget {
  const QrcodeGenerator({super.key});

  @override
  QrcodeGeneratorState createState() => QrcodeGeneratorState();
}

class QrcodeGeneratorState extends State<QrcodeGenerator> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate QR Code")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Input field
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Enter text for QR code",
                  ),
                  onChanged: (value) {
                    setState(() {}); // Update QR code when text changes
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Use QrImageView instead of QrImage
              if (controller.text.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: QrImageView(
                    data: controller.text,
                    version: QrVersions.auto,
                    size: 200.0,
                  ),
                ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(
                  onPressed: () {},
                  child: const Text("Generate"))
            ],
          ),
        ),
      ),
    );
  }
}
