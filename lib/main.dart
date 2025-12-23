import 'package:flutter/material.dart';
import 'pages/item_page.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const BelanjaApp());
}

class BelanjaApp extends StatelessWidget {
  const BelanjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Belanja',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/item': (context) => const ItemPage(),
      },
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
    );
  }
}

// import 'package:belanja/pages/home_page.dart';
// import 'package:belanja/pages/item_page.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const BelanjaApp());
// }

// class BelanjaApp extends StatelessWidget {
//   const BelanjaApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'contoh navigasi Belanja',
//       debugShowCheckedModeBanner: false,
//       initialRoute: '/',
//       routes: {
//         '/': (context) => const HomePage(),
//         '/item': (context) => const ItemPage(),
//       },
//       theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
//     );
//   }
// }
