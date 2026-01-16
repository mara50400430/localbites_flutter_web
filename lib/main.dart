import 'package:flutter/material.dart';
import 'screens/restaurant_list_screen.dart';

void main() {
  runApp(const LocalBitesApp());
}

class LocalBitesApp extends StatelessWidget {
  const LocalBitesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LocalBites Lite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
  primarySwatch: Colors.orange,
  fontFamily: 'Poppins', // add this
),


      home: const RestaurantListScreen(),
    );
  }
  
}
