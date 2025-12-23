import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key});

  // dummy data barang
  List<Item> get items => const [
    Item(name: 'Sabun Mandi', price: 5000),
    Item(name: 'Shampoo', price: 12000),
    Item(name: 'Pasta Gigi', price: 8000),
    Item(name: 'Minyak Goreng 1L', price: 18000),
    Item(name: 'Gula Pasir 1Kg', price: 15000),
  ];

  final List<String> images = const [
    'assets/images/ayam.jpg',
    'assets/images/bayi.jpg',
    'assets/images/indomie.jpg',
    'assets/images/kucing.jpg',
    'assets/images/lele.jpg',
  ];

  final List<int> stok = [82, 101, 98, 74, 63];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[100],
        title: Text(
          'Daftar Barang',
          style: TextStyle(color: Colors.purple[900]),
        ),
      ),

      body: Column(
        children: [
          // GridView
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final item = items[index];

                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/item', arguments: item);
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.asset(
                            images[index],
                            height: 155,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),

                              Text(
                                "Rp ${item.price}",
                                style: TextStyle(color: Colors.purple[400]),
                              ),
                              const SizedBox(height: 6),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: const [
                                      Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 18,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        "4.8",
                                        style: TextStyle(fontSize: 13),
                                      ),
                                    ],
                                  ),

                                  // Stok di kanan
                                  Text(
                                    "Stok: ${stok[index]}",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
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
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                const ColoredBox(
                  color: Colors.grey,
                  child: SizedBox(height: 1, width: double.infinity),
                ),
                const SizedBox(height: 6),
                Text(
                  'Nabil  - 707012400054',
                  style: TextStyle(color: Colors.purple, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../models/item.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   List<Item> get items => const [
//         Item(name: 'sabun mandi', price: 5000),
//         Item(name: 'shampoo', price: 12000),
//         Item(name: 'pasta gigi', price: 8000),
//         Item(name: 'minyak goreng', price: 18000),
//         Item(name: 'gula pasir 1kg', price: 15000),
//       ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('daftar Belanja'),
//         centerTitle: true,
//       ),
//       body: ListView.builder(
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final item = items[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             child: InkWell(
//               onTap: () {
//                 Navigator.pushNamed(
//                   context,
//                   '/item',
//                   arguments: item,
//                 );
//               },
//               child: ListTile(
//                 title: Text(item.name),
//                 subtitle: Text('Rp ${item.price}'),
//                 trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }