import 'package:flutter/material.dart';

class CounterLab extends StatefulWidget {
  const CounterLab({super.key});

  @override
  State<CounterLab> createState() => _CounterLabState();
}

class _CounterLabState extends State<CounterLab> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic text color based on condition (Concepts: Conditional UI rendering)
    final Color counterTextColor = _counter > 10 ? const Color(0xFFEF4444) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Enhanced Counter'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Info Banner (Conditional UI rendering example 1)
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _counter > 10 ? 1.0 : 0.0,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFEF4444).withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Color(0xFFEF4444), size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Warning: Value exceeds 10!',
                        style: TextStyle(
                          color: Color(0xFFEF4444),
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Counter Display Box
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 320),
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: _counter > 10 ? const Color(0xFFEF4444).withValues(alpha: 0.5) : const Color(0xFF334155),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _counter > 10
                          ? const Color(0xFFEF4444).withValues(alpha: 0.15)
                          : Colors.black.withValues(alpha: 0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'CURRENT VALUE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64748B),
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Counter Display Text (Dynamic styling)
                    Text(
                      '$_counter',
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.bold,
                        color: counterTextColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _counter % 2 == 0 ? 'EVEN NUMBER' : 'ODD NUMBER',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFCBD5E1),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),

              // Control Buttons (+, -, Reset) (Concepts: Column/Row & setState)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Decrement Button (-)
                  _buildControlBtn(
                    icon: Icons.remove_rounded,
                    color: const Color(0xFF3B82F6),
                    onPressed: _decrement,
                    tooltip: 'Decrement',
                  ),
                  const SizedBox(width: 20),

                  // Reset Button
                  _buildControlBtn(
                    icon: Icons.refresh_rounded,
                    color: const Color(0xFF64748B),
                    onPressed: _reset,
                    tooltip: 'Reset',
                  ),
                  const SizedBox(width: 20),

                  // Increment Button (+)
                  _buildControlBtn(
                    icon: Icons.add_rounded,
                    color: const Color(0xFF10B981),
                    onPressed: _increment,
                    tooltip: 'Increment',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControlBtn({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    required String tooltip,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.4), width: 1.5),
      ),
      child: IconButton(
        onPressed: onPressed,
        iconSize: 28,
        color: color,
        tooltip: tooltip,
        icon: Icon(icon),
        padding: const EdgeInsets.all(16),
      ),
    );
  }
}
