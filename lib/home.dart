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
      if (current >= previous) {
        consumption = current - previous;
        bill = consumption * electricity.price;
      } else {
        consumption = 0;
        bill = 0;
      }

      calculated = true;
    });
  }


  void resetValues() {
    setState(() {
      previousController.clear();
      currentController.clear();

      consumption = 0;
      bill = 0;
      calculated = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;

    if (MediaQuery.of(context).orientation ==
        Orientation.landscape) {
      screenWidth = screenWidth * 0.8;
    }

    return Scaffold(

      appBar: AppBar(
        title: const Text('GenTrack'),
        centerTitle: true,
        backgroundColor: const Color(0xFF173B65),
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            onPressed: resetValues,
            icon: const Icon(Icons.restore),
            tooltip: 'Reset readings',
          ),
        ],
      ),

      body: Container(
        color: const Color(0xFFF3F6FA),

        child: Center(
          child: SizedBox(
            width: screenWidth * 0.9,

            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 20),

                  const Text(
                    'Generator Management',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.electrical_services,
                        color: Colors.green,
                        size: 35,
                      ),
                      title: const Text('Generator Status'),
                      subtitle: const Text('Active'),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.bolt,
                        color: Colors.orange,
                        size: 35,
                      ),
                      title: Text(electricity.name),
                      subtitle: Text(
                        '\$${electricity.price} per kWh',
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Previous Meter Reading',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: previousController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter previous reading',
                      prefixIcon: Icon(Icons.speed),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    'Current Meter Reading',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: currentController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter current reading',
                      prefixIcon: Icon(Icons.speed),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 25),


                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: calculateBill,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF173B65),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(15),
                      ),
                      child: const Text(
                        'Calculate Bill',
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),


                  if (calculated)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const Text(
                              'Bill Summary',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),


                            Text(
                              'Electricity Consumption: '
                                  '$consumption kWh',
                              style: const TextStyle(fontSize: 16),
                            ),

                            const SizedBox(height: 15),


                            Text(
                              'Estimated Bill: '
                                  '\$${bill.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF173B65),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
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
