import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'payment.dart';

class OrderCourt extends StatelessWidget {
  final Map<String, dynamic> court;
  final int? total;
  final String? duration;
  final int? grandTotal;
  final String? address;
  final DateTime? date;

  const OrderCourt({
    super.key,
    required this.court,
    this.total,
    this.duration,
    this.grandTotal,
    this.address,
    this.date,
  });

  // Format angka ke Rupiah
  static String formatRupiah(int value) {
    return 'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  // Format tanggal
  String formatDate(DateTime date) {
    return "${date.day}-${date.month}-${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    final title = court['title'] ?? 'Order Court';
    final pricePerHour = court['priceValue'] ?? 50000;
    final durasi = duration != null ? int.tryParse(duration!.split(' ')[0]) ?? 1 : 1;
    final subtotal = pricePerHour * durasi;
    final currentDate = date ?? DateTime.now();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Info Lapangan
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: court['image'] != null
                              ? Image.asset(
                                  court['image'],
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                )
                              : Container(
                                  width: 80,
                                  height: 80,
                                  color: Colors.grey[300],
                                ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                court['title'] ?? '',
                                style: GoogleFonts.poppins(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                court['subtitle'] ?? '',
                                style: GoogleFonts.poppins(
                                    fontSize: 14, color: Colors.grey[600]),
                              ),
                              if (address != null) ...[
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.location_on,
                                        size: 16, color: Colors.orange),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        address!,
                                        style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.grey[800]),
                                      ),
                                    ),
                                  ],
                                ),
                              ]
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Detail Booking with colorful rows
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildRow(
                          "Date",
                          formatDate(currentDate),
                          icon: Icons.calendar_today,
                          color: Colors.blue.shade50,
                        ),
                        const SizedBox(height: 8),
                        _buildRow(
                          "Duration",
                          duration ?? '-',
                          icon: Icons.access_time,
                          color: Colors.green.shade50,
                        ),
                        const SizedBox(height: 8),
                        _buildRow(
                          "Price per Hour",
                          formatRupiah(pricePerHour),
                          icon: Icons.monetization_on,
                          color: Colors.yellow.shade50,
                        ),
                        const SizedBox(height: 8),
                        _buildRow(
                          "Subtotal",
                          formatRupiah(subtotal),
                          icon: Icons.calculate,
                          color: Colors.orange.shade50,
                        ),
                        const SizedBox(height: 8),
                        _buildRow(
                          "Total Price",
                          total != null ? formatRupiah(total!) : formatRupiah(subtotal),
                          icon: Icons.payment,
                          color: Colors.purple.shade50,
                        ),
                        if (grandTotal != null) ...[
                          const SizedBox(height: 8),
                          _buildRow(
                            "Grand Total",
                            formatRupiah(grandTotal!),
                            icon: Icons.star,
                            color: Colors.pink.shade50,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Tombol Proceed
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Payment(
                            court: court,
                            grandTotal: grandTotal ?? total ?? subtotal,
                            duration: duration,
                            date: currentDate,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Proceed to Payment',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper method for colorful row
  Widget _buildRow(String label, String value,
      {required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[700], size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[800]),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
