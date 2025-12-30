import 'package:flutter/material.dart';
import '../data/lowongan_data.dart';

class LowonganPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: lowonganList.length,
      itemBuilder: (context, index) {
        final item = lowonganList[index];
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['posisi']!,
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text(item['perusahaan']!),
                Text(item['lokasi']!),
                SizedBox(height: 6),
                Chip(
                  label: Text(item['tipe']!),
                  backgroundColor: Color(0xFF6A5AE0).withOpacity(0.1),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
