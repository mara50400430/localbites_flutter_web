import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({super.key, required this.restaurant});

  @override
  State<RestaurantDetailScreen> createState() =>
      _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  final Map<String, int> cart = {};
  bool isFavorite = false;

  int get totalItems => cart.values.fold(0, (sum, qty) => sum + qty);

  double get totalPrice {
    double sum = 0;
    widget.restaurant.menu.forEach((item) {
      final qty = cart[item['item']] ?? 0;
      sum += (item['price'] as double) * qty;
    });
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // HEADER IMAGE
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                backgroundColor: Colors.orange,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.redAccent,
                    ),
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    widget.restaurant.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        widget.restaurant.image,
                        fit: BoxFit.cover,
                      ),
                      Container(color: Colors.black26),
                    ],
                  ),
                ),
              ),

              // CONTENT
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFFF3E0), Colors.white],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // INFO CHIPS
                      Row(
                        children: [
                          _infoChip(Icons.star, '4.6'),
                          const SizedBox(width: 10),
                          _infoChip(Icons.timer, '25–30 min'),
                          const SizedBox(width: 10),
                          _infoChip(Icons.delivery_dining, 'Free'),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // DESCRIPTION
                      Text(
                        widget.restaurant.description,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 24),

                      const Text(
                        'Menu',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // MENU ITEMS
                      ...List.generate(widget.restaurant.menu.length, (index) {
                        final item = widget.restaurant.menu[index];
                        final qty = cart[item['item']] ?? 0;

                        return AnimatedContainer(
                          duration: Duration(milliseconds: 300 + index * 100),
                          curve: Curves.easeOut,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // LARGER IMAGE
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: item['image'] != null
                                    ? Image.asset(
                                        item['image'],
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                      )
                                    : const Icon(Icons.fastfood, size: 50),
                              ),
                              const SizedBox(width: 16),
                              // Item name and subtitle
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      item['item'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      'Fresh & tasty',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                              // Quantity selector
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline,
                                        color: Colors.orange),
                                    onPressed: qty > 0
                                        ? () {
                                            setState(() {
                                              cart[item['item']] = qty - 1;
                                            });
                                          }
                                        : null,
                                  ),
                                  Text('$qty',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  IconButton(
                                    icon:
                                        const Icon(Icons.add_circle, color: Colors.orange),
                                    onPressed: () {
                                      setState(() {
                                        cart[item['item']] = qty + 1;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // PLACE ORDER BAR
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: totalItems == 0
                    ? null
                    : () {
                        _showCartSummaryDialog();
                      },
                child: Text(
                  totalItems == 0 ? 'Add items to cart' : 'Place Order ($totalItems)',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // CART SUMMARY DIALOG
  void _showCartSummaryDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Order Summary'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: [
                ...widget.restaurant.menu
                    .where((item) => (cart[item['item']] ?? 0) > 0)
                    .map((item) {
                  final qty = cart[item['item']]!;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${item['item']} x $qty'),
                        Text('M${(item['price'] * qty).toStringAsFixed(2)}'),
                      ],
                    ),
                  );
                }),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('M${totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Order placed successfully 🍽️ ($totalItems items)'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                setState(() {
                  cart.clear();
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Confirm Order'),
            ),
          ],
        );
      },
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.orange),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
