import 'package:flutter/material.dart';
import '../data/lamaran_data.dart';

class LamaranPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: lamaranList.length,
      itemBuilder: (context, index) {
        final item = lamaranList[index];
        return Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: EdgeInsets.only(bottom: 16),
          child: ListTile(
            title: Text(item['posisi']!,
                style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(item['perusahaan']!),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(item['status']!,
                    style: TextStyle(
                        color: item['status'] == 'Diterima'
                            ? Colors.green
                            : Colors.orange)),
                Text(item['tanggal']!,
                    style: TextStyle(fontSize: 11)),
              ],
            ),
          ),
        );
      },
    );
  }
}
