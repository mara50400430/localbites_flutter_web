import '../models/restaurant.dart';

final List<Restaurant> restaurants = [
  Restaurant(
    name: 'Mama T Kitchen',
    description: 'Traditional Basotho meals made with love.',
    image: 'assets/images/mama_kitchen.jpg',
    menu: [
      {'item': 'Papa & Beef', 'price': 45, 'image': 'assets/images/papa_beef.jpg'},
      {'item': 'Samp & Beans', 'price': 35, 'image': 'assets/images/samp_beans.jpg'},
    ],
  ),
  Restaurant(
    name: 'FastBites',
    description: 'Quick and tasty fast food.',
    image: 'assets/images/fastbites.jpg',
    menu: [
      {'item': 'Burger', 'price': 50, 'image': 'assets/images/burger.jpg'},
      {'item': 'Chips', 'price': 25, 'image': 'assets/images/chips.jpg'},
    ],
  ),
  Restaurant(
    name: 'Healthy Eats',
    description: 'Fresh and healthy meals.',
    image: 'assets/images/healthy_eats.jpg',
    menu: [
      {'item': 'Salad', 'price': 40, 'image': 'assets/images/salad.jpg'},
      {'item': 'Smoothie', 'price': 30, 'image': 'assets/images/smoothie.jpg'},
    ],
  ),
];
