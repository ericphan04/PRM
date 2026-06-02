import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangerLab extends StatefulWidget {
  const ColorChangerLab({super.key});

  @override
  State<ColorChangerLab> createState() => _ColorChangerLabState();
}

class _ColorChangerLabState extends State<ColorChangerLab> {
  Color _backgroundColor = const Color(0xFF0F172A);
  String _colorName = 'Slate Blue (Default)';
  String _hexValue = '#0F172A';

  final Random _random = Random();

  void _changeColor(Color color, String name) {
    setState(() {
      _backgroundColor = color;
      _colorName = name;
      _hexValue = '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
    });
  }

  void _generateRandomColor() {
    final int r = _random.nextInt(256);
    final int g = _random.nextInt(256);
    final int b = _random.nextInt(256);
    final Color randomColor = Color.fromARGB(255, r, g, b);
    
    // Check if there is a close matches for primary colors, else label as Random
    String name = 'Random Custom';
    if (r > 200 && g < 50 && b < 50) {
      name = 'Crimson/Red';
    } else if (r < 50 && g > 200 && b < 50) {
      name = 'Lime/Green';
    } else if (r < 50 && g < 50 && b > 200) {
      name = 'Royal/Blue';
    }

    _changeColor(randomColor, name);
  }

  @override
  Widget build(BuildContext context) {
    // Determine whether to use light/dark text based on background brightness
    final Color contentColor = ThemeData.estimateBrightnessForColor(_backgroundColor) == Brightness.dark
        ? Colors.white
        : Colors.black87;
    final Color subtitleColor = ThemeData.estimateBrightnessForColor(_backgroundColor) == Brightness.dark
        ? const Color(0xFF94A3B8)
        : Colors.black54;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Background Color Changer'),
        foregroundColor: contentColor,
        backgroundColor: _backgroundColor.withValues(alpha: 0.85),
      ),
      // AnimatedContainer for smooth background color changes
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        color: _backgroundColor,
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Info display card
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  decoration: BoxDecoration(
                    color: contentColor == Colors.white 
                        ? Colors.black.withValues(alpha: 0.3) 
                        : Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: contentColor.withValues(alpha: 0.15), 
                      width: 1.5
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'CURRENT COLOR',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: subtitleColor,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _colorName,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: contentColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _hexValue,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.w600,
                          color: contentColor.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Palette controls
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFF334155), width: 1),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'SELECT PALETTE COLOR',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Three primary color buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildColorBtn(
                            label: 'Red',
                            btnColor: const Color(0xFFEF4444),
                            onTap: () => _changeColor(const Color(0xFFEF4444), 'Vibrant Red'),
                          ),
                          _buildColorBtn(
                            label: 'Green',
                            btnColor: const Color(0xFF10B981),
                            onTap: () => _changeColor(const Color(0xFF10B981), 'Emerald Green'),
                          ),
                          _buildColorBtn(
                            label: 'Blue',
                            btnColor: const Color(0xFF3B82F6),
                            onTap: () => _changeColor(const Color(0xFF3B82F6), 'Dodger Blue'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Divider(color: Color(0xFF334155), height: 1),
                      const SizedBox(height: 20),
                      // Random Color Extension Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _generateRandomColor,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ).copyWith(
                            // Adding a gradient background using a custom decoration
                            backgroundColor: WidgetStateProperty.all(Colors.transparent),
                          ),
                          icon: const Icon(Icons.casino_rounded, color: Colors.white),
                          label: Ink(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Container(
                              alignment: Alignment.center,
                              child: const Text(
                                'Generate Random Color',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorBtn({required String label, required Color btnColor, required VoidCallback onTap}) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: btnColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
