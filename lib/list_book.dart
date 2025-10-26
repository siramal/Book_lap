import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'paket_durasi.dart';
import 'detail_lapangan.dart';

final List<Map<String, dynamic>> courts = [
  {
    'image': "assets/images/lap1.png",
    'title': "Futsal Court A",
    'subtitle': "Indoor • Air Conditioned",
    'rating': 4.8,
    'price': "Rp 50.000",
    'priceValue': 50000,
  },
  {
    'image': "assets/images/lap2.png",
    'title': "Basketball Court B",
    'subtitle': "Outdoor • Premium Floor",
    'rating': 4.7,
    'price': "Rp 75.000",
    'priceValue': 75000,
  },
  {
    'image': "assets/images/lap3.png",
    'title': "Badminton Court C",
    'subtitle': "Indoor • Wooden Floor",
    'rating': 4.9,
    'price': "Rp 45.000",
    'priceValue': 45000,
  },
  {
    'image': "assets/images/lap4.png",
    'title': "Tennis Court D",
    'subtitle': "Outdoor • Hard Surface",
    'rating': 4.6,
    'price': "Rp 80.000",
    'priceValue': 80000,
  },
  {
    'image': "assets/images/lap5.png",
    'title': "Volleyball Court E",
    'subtitle': "Indoor • Synthetic Floor",
    'rating': 4.5,
    'price': "Rp 60.000",
    'priceValue': 60000,
  },
];

class ListBook extends StatelessWidget {
  const ListBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sports Court",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: ListView.builder(
          itemCount: courts.length,
          itemBuilder: (context, index) {
            final item = courts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailLapangan(court: item),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(16),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        child: Image.asset(
                          item['image'],
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item['title'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 18),
                                    const SizedBox(width: 4),
                                    Text(
                                      item['rating'].toString(),
                                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item['subtitle'],
                              style: GoogleFonts.poppins(color: Colors.grey[600]),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item['price'],
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PaketDurasi(court: item),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                                  ),
                                  child: Text(
                                    "Select",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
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
    );
  }
}
