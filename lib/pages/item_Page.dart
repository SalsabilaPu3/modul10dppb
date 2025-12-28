import 'package:flutter/material.dart';
import '../models/Item.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as Item;

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FOTO
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  item.image,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Nama
            Text(
              item.name,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),

            // Harga
            Text(
              "Rp ${item.price}",
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w600, color: Colors.teal),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),
                Text("${item.rating}   "),
                Text("Stok: ${item.stock}"),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Deskripsi:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'AYO BELI BELANJA Seaaa.',
            ),

            const Spacer(),

            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}