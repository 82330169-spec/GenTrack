import 'package:flutter/material.dart';
import 'item.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final previousController = TextEditingController();
  final currentController = TextEditingController();

  double consumption = 0;
  double bill = 0;
  bool calculated = false;


  void calculateBill() {
    double previous =
        double.tryParse(previousController.text) ?? 0;

    double current =
        double.tryParse(currentController.text) ?? 0;

    setState(() {
      calculated = true;

      if (current >= previous) {
        consumption = current - previous;
        bill = consumption * electricity.price;
      } else {
        consumption = 0;
        bill = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),

      appBar: AppBar(
        title: const Text(
          'GenTrack',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF173B65),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Page title
            const Text(
              'Generator Management',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173B65),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Monitor your electricity consumption',
              style: TextStyle(
                fontSize: 14,
                color: Colors.blueGrey,
              ),
            ),

            const SizedBox(height: 25),


            Card(
              color: Colors.white,
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Row(
                  children: [

                    const Icon(
                      Icons.electrical_services,
                      color: Color(0xFF173B65),
                      size: 35,
                    ),

                    const SizedBox(width: 15),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Generator Status'),
                          SizedBox(height: 5),
                          Text(
                            'Active',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),


            Card(
              color: Colors.white,
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Row(
                  children: [

                    const Icon(
                      Icons.bolt,
                      color: Colors.orange,
                      size: 35,
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Electricity Price'),
                          const SizedBox(height: 5),
                          Text(
                            '\$${electricity.price.toStringAsFixed(2)} / kWh',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF173B65),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Meter readings
            const Text(
              'Meter Readings',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173B65),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Previous Reading',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: previousController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter previous reading',
                prefixIcon: const Icon(Icons.speed),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'Current Reading',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: currentController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter current reading',
                prefixIcon: const Icon(Icons.electric_meter),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 25),


            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: calculateBill,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF173B65),
                  foregroundColor: Colors.white,
                ),

                child: const Text(
                  'Calculate Bill',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 25),


            if (calculated)
              Card(
                color: Colors.white,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(18),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        'Bill Summary',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF173B65),
                        ),
                      ),

                      const Divider(height: 25),

                      Text(
                        'Electricity Consumption: '
                            '${consumption.toStringAsFixed(2)} kWh',
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Estimated Bill',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.blueGrey,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        '\$${bill.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    previousController.dispose();
    currentController.dispose();
    super.dispose();
  }
}
