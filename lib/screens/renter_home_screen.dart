import 'package:flutter/material.dart';
import 'car_details_screen.dart';

class RenterHomeScreen extends StatelessWidget {
  const RenterHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = [
      {
        "name": "Toyota Axio",
        "price": "MK 45,000/day",
        "location": "Lilongwe",
        "image":
            "https://images.unsplash.com/photo-1549924231-f129b911e442?w=800",
      },
      {
        "name": "Honda Fit",
        "price": "MK 35,000/day",
        "location": "Area 25",
        "image":
            "https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800",
      },
      {
        "name": "Toyota Fortuner",
        "price": "MK 90,000/day",
        "location": "Blantyre",
        "image":
            "https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?w=800",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rhyno"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Available Cars",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          TextField(
            decoration: InputDecoration(
              hintText: "Search cars by name or location",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 20),

          ...cars.map((car) {
            return Card(
              margin: const EdgeInsets.only(bottom: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CarDetailsScreen(
                        name: car["name"]!,
                        price: car["price"]!,
                        location: car["location"]!,
                      ),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      car["image"]!,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            car["name"]!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                size: 16,
                                color: Colors.blue,
                              ),
                              const SizedBox(width: 4),
                              Text(car["location"]!),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Text(
                            car["price"]!,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
