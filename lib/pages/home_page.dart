import 'package:flutter/material.dart';
import '../models/Item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data dummy dengan foto, stok, rating
  List<Item> get items => const [
    Item(
      name: 'Sabun Mandi"',
      price: 8000,
      image: 'assets/images/sabun_Mandi.jpg',
      stock: 5,
      rating: 4.8,
    ),
    Item(
      name: 'Shampoo',
      price: 70000,
      image: 'assets/images/shampo.jpg',
      stock: 12,
      rating: 4.5,
    ),
    Item(
      name: 'Pasta Gigi',
      price: 6000,
      image: 'assets/images/pasta gigi.jpg',
      stock: 8,
      rating: 4.7,
    ),
    Item(
      name: 'Minyak Goreng 1L',
      price: 30000,
      image: 'assets/images/minyak_G.jpg',
      stock: 9,
      rating: 4.3,
    ),
    Item(
      name: 'Gula Pasir 1kg',
      price: 12000,
      image: 'assets/images/Gula.jpg',
      stock: 5,
      rating: 4.2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Belanja Elektronik'),
        centerTitle: true,
      ),

      // GRIDVIEW
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.60,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];

                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, '/item', arguments: item);
                    },
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // FOTO PRODUK
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.asset(
                              item.image,
                              height: 300,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Nama & Harga
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Rp ${item.price}",
                                  style: const TextStyle(
                                    color: Colors.teal,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Rating + Stok
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Colors.orange,
                                    ),
                                    Text(item.rating.toString()),
                                  ],
                                ),
                                Text("Stok: ${item.stock}"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // FOOTER NAMA + NIM
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              'Seaaa - 707012400034',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}