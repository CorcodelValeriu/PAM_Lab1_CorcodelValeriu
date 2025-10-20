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
      title: 'Calculator TVA',
      home: const TvaCalculatorPage(),
    );
  }
}

class TvaCalculatorPage extends StatefulWidget {
  const TvaCalculatorPage({super.key});

  @override
  State<TvaCalculatorPage> createState() => _TvaCalculatorPageState();
}

class _TvaCalculatorPageState extends State<TvaCalculatorPage> {
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _tvaController = TextEditingController();
  String _result = "";

  void _calculateFinalPrice() {
    final String priceText = _priceController.text.replaceAll(',', '.');
    final String tvaText = _tvaController.text;

    if (priceText.isEmpty || tvaText.isEmpty) {
      setState(() {
        _result = "Introdu prețul și TVA-ul!";
      });
      return;
    }

    final double? price = double.tryParse(priceText);
    final double? tva = double.tryParse(tvaText);

    if (price == null || tva == null) {
      setState(() {
        _result = "Valorile introduse trebuie să fie numere!";
      });
      return;
    }

    if (price <= 0 || tva <= 0) {
      setState(() {
        _result = "Prețul și TVA-ul trebuie să fie valori pozitive!";
      });
      return;
    }

    if (tva != 5 && tva != 8 && tva != 20) {
      setState(() {
        _result = "TVA permis doar: 5, 8 sau 20%";
      });
      return;
    }

    final double finalPrice = price + price*(tva/100);
    setState(() {
      _result = "Preț final: ${finalPrice.toStringAsFixed(2)} lei";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 20,
                    bottom: MediaQuery
                        .of(context)
                        .viewInsets
                        .bottom + 20,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            "Calculator TVA",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 30),

                          // Card inputuri
                          Card(
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Preț fără TVA:",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    controller: _priceController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text("Introduceți TVA (5, 8, 20):",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    controller: _tvaController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          ElevatedButton(
                            onPressed: _calculateFinalPrice,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurpleAccent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 50, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            child: const Text("Calculează"),
                          ),

                          const SizedBox(height: 40),

                          Expanded(
                            child: Center(
                              child: Text(
                                _result,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}