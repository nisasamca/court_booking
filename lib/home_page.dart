import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Fungsi format harga (Rp dengan titik)
  String formatPrice(int value) {
    return "Rp ${value.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => "${m[1]}.",
    )}/hour";
  }

  // Data court (dinamis)
  final List<Map<String, dynamic>> courts = [
    {
      "image": "assets/images/CourtA.png",
      "name": "Futsal Court A",
      "detail": "Indoor • Air Conditioned",
      "rating": 4.8,
      "price": 50000
    },
    {
      "image": "assets/images/courtB.png",
      "name": "Basketball Court B",
      "detail": "Outdoor • Premium Floor",
      "rating": 4.7,
      "price": 75000
    },
    {
      "image": "assets/images/courtC.png",
      "name": "Badminton Court C",
      "detail": "Indoor • Wooden Floor",
      "rating": 4.9,
      "price": 45000
    },
    {
      "image": "assets/images/courtD.png",
      "name": "Tennis Court D",
      "detail": "Outdoor • Hard Surface",
      "rating": 4.6,
      "price": 80000
    },
    {
      "image": "assets/images/courtE.png",
      "name": "Volleyball Court E",
      "detail": "Indoor • Synthetic Floor",
      "rating": 4.5,
      "price": 60000
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'Sports Courts',
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        itemCount: courts.length,
        itemBuilder: (context, index) {
          final court = courts[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.asset(
                    court['image'],
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Konten
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nama & Rating
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              court['name'],
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            court['rating'].toString(),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Detail
                      Text(
                        court['detail'],
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // Harga & Tombol
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            formatPrice(court['price']),
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black87,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                '/package_duration',
                                arguments: {
                                  "name": court['name'],
                                  "price": court['price'],
                                  "rating": court['rating'],
                                  "image": court['image'],
                                },
                              );
                            },
                            child: const Text("Select"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
