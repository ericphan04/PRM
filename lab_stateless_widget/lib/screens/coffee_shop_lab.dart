import 'package:flutter/material.dart';

class CoffeeShopLab extends StatefulWidget {
  const CoffeeShopLab({super.key});

  @override
  State<CoffeeShopLab> createState() => _CoffeeShopLabState();
}

class _CoffeeShopLabState extends State<CoffeeShopLab> {
  // Menu data structure: quantities stored in a map
  final Map<String, int> _quantities = {
    'Coffee': 0,
    'Milk Tea': 0,
    'Cake': 0,
  };

  // Prices for each item
  final Map<String, double> _prices = {
    'Coffee': 2.00,
    'Milk Tea': 3.50,
    'Cake': 2.50,
  };

  // Image URLs for each menu item
  final Map<String, String> _imageUrls = {
    'Coffee': 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=150&h=150&fit=crop',
    'Milk Tea': 'https://images.unsplash.com/photo-1541658016709-82535e94bc69?w=150&h=150&fit=crop',
    'Cake': 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=150&h=150&fit=crop',
  };

  // Icon fallbacks if offline
  final Map<String, IconData> _fallbackIcons = {
    'Coffee': Icons.local_cafe_rounded,
    'Milk Tea': Icons.local_drink_rounded,
    'Cake': Icons.cake_rounded,
  };

  double get _totalPrice {
    double total = 0.0;
    _quantities.forEach((item, qty) {
      total += qty * (_prices[item] ?? 0.0);
    });
    return total;
  }

  int get _totalItems {
    int total = 0;
    _quantities.forEach((_, qty) {
      total += qty;
    });
    return total;
  }

  void _updateQuantity(String item, int delta) {
    setState(() {
      final current = _quantities[item] ?? 0;
      final newValue = current + delta;
      if (newValue >= 0) {
        _quantities[item] = newValue;
      }
    });
  }

  void _resetOrder() {
    setState(() {
      _quantities.updateAll((key, value) => 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Shop Ordering'),
        actions: [
          if (_totalItems > 0)
            IconButton(
              icon: const Icon(Icons.delete_sweep_rounded, color: Color(0xFFEF4444)),
              onPressed: _resetOrder,
              tooltip: 'Reset Order',
            ),
        ],
      ),
      body: Column(
        children: [
          // Banner area
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: const Color(0xFF1E293B),
            child: const Row(
              children: [
                Icon(Icons.coffee_maker_rounded, color: Color(0xFFF59E0B), size: 28),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nexus Coffee Bar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Select your favorites and checkout below',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Menu list (Widget composition)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: _quantities.keys.map((item) {
                return CoffeeMenuItem(
                  name: item,
                  price: _prices[item] ?? 0.0,
                  imageUrl: _imageUrls[item] ?? '',
                  fallbackIcon: _fallbackIcons[item] ?? Icons.restaurant_menu,
                  quantity: _quantities[item] ?? 0,
                  onIncrement: () => _updateQuantity(item, 1),
                  onDecrement: () => _updateQuantity(item, -1),
                );
              }).toList(),
            ),
          ),

          // Real-time calculation bottom sheet (Stateful UI checkout)
          _buildCheckoutSummary(),
        ],
      ),
    );
  }

  Widget _buildCheckoutSummary() {
    final double total = _totalPrice;
    final bool hasItems = _totalItems > 0;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, -4),
          )
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Cost summary breakdown
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Order Total:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFCBD5E1),
                  ),
                ),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: hasItems ? const Color(0xFFF59E0B) : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Checkout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: hasItems ? _showOrderReceipt : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  disabledBackgroundColor: const Color(0xFF334155),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.shopping_bag_rounded),
                    const SizedBox(width: 8),
                    Text(
                      hasItems ? 'Place Order ($_totalItems Items)' : 'Select items to order',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOrderReceipt() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF334155), width: 1),
          ),
          title: const Row(
            children: [
              Icon(Icons.receipt_long_rounded, color: Color(0xFFF59E0B)),
              SizedBox(width: 10),
              Text(
                'Order Receipt',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Thank you for ordering at Nexus Coffee Bar! Here is your bill:',
                style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
              ),
              const SizedBox(height: 16),
              const Divider(color: Color(0xFF334155)),
              ..._quantities.entries.where((e) => e.value > 0).map((e) {
                final double cost = e.value * (_prices[e.key] ?? 0.0);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${e.key} x ${e.value}',
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Text(
                        '\$${cost.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Divider(color: Color(0xFF334155)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Grand Total',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '\$${_totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Color(0xFFF59E0B),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _resetOrder();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Order placed successfully! Order reset.'),
                    backgroundColor: const Color(0xFF10B981),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              child: const Text(
                'Close & Reset',
                style: TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Composed Widget representing a menu item (Concepts: Widget composition)
class CoffeeMenuItem extends StatelessWidget {
  final String name;
  final double price;
  final String imageUrl;
  final IconData fallbackIcon;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CoffeeMenuItem({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.fallbackIcon,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: quantity > 0 ? const Color(0xFFF59E0B).withValues(alpha: 0.5) : const Color(0xFF334155),
          width: quantity > 0 ? 1.5 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Item Image with rounded corners
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: 70,
                    height: 70,
                    color: const Color(0xFF0F172A),
                    child: const Center(child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 70,
                    height: 70,
                    color: const Color(0xFF0F172A),
                    child: Icon(fallbackIcon, color: const Color(0xFFF59E0B), size: 28),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),

            // Item Name & Price Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${price.toStringAsFixed(2)} each',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),

            // Quantity Selector Buttons
            Row(
              children: [
                // Minus button
                _buildQuantityBtn(
                  icon: Icons.remove_rounded,
                  onPressed: quantity > 0 ? onDecrement : null,
                  isDisabled: quantity == 0,
                ),
                
                // Quantity text
                Container(
                  constraints: const BoxConstraints(minWidth: 32),
                  alignment: Alignment.center,
                  child: Text(
                    '$quantity',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: quantity > 0 ? Colors.white : const Color(0xFF64748B),
                    ),
                  ),
                ),

                // Plus button
                _buildQuantityBtn(
                  icon: Icons.add_rounded,
                  onPressed: onIncrement,
                  isDisabled: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityBtn({
    required IconData icon,
    required VoidCallback? onPressed,
    required bool isDisabled,
  }) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isDisabled ? const Color(0xFF0F172A).withValues(alpha: 0.5) : const Color(0xFF6366F1).withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(
          color: isDisabled ? const Color(0xFF334155).withValues(alpha: 0.5) : const Color(0xFF6366F1).withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        iconSize: 18,
        icon: Icon(icon),
        color: isDisabled ? const Color(0xFF475569) : const Color(0xFF818CF8),
        onPressed: onPressed,
      ),
    );
  }
}
