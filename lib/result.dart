import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {

  final double consumption;
  final double bill;

  const ResultPage({
    super.key,
    required this.consumption,
    required this.bill,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(' Result'),
        centerTitle: true,
        backgroundColor: const Color(0xFF173B65),
        foregroundColor: Colors.white,
      ),

      body: Container(
        width: double.infinity,
        color: const Color(0xFFF3F6FA),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.receipt_long,
                size: 70,
                color: Color(0xFF173B65),
              ),

              const SizedBox(height: 20),

              const Text(
                'Bill Summary',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.electric_meter,
                    color: Colors.orange,
                    size: 35,
                  ),
                  title: const Text('Electricity Consumption'),
                  subtitle: Text(
                    '$consumption kWh',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.attach_money,
                    color: Colors.green,
                    size: 35,
                  ),
                  title: const Text('Estimated Bill'),
                  subtitle: Text(
                    '\$${bill.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF173B65),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF173B65),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                  child: const Text(
                    'Back to Home',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
