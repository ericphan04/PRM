import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter UI Labs'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.primary.withValues(alpha: 0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.dashboard_rounded, color: Colors.white, size: 28),
                        SizedBox(width: 10),
                        Text(
                          'Lab Workspace',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Explore a curated collection of StatelessWidget and StatefulWidget lab assignments featuring premium modern layouts and real-time state updates.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Section 1: Stateless Labs
              _buildSectionHeader(
                context, 
                title: 'StatelessWidget Labs', 
                subtitle: 'Static, structural, and layout UI design',
                color: Colors.indigoAccent
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '1. Personal Profile Card',
                description: 'A sleek personal card showing profile picture, bio, details, and interactive contact buttons.',
                route: '/profile_card',
                icon: Icons.person_pin_rounded,
                iconColor: Colors.blueAccent,
                concepts: ['CircleAvatar', 'Column', 'Row', 'Container', 'Icon'],
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '2. Business Card App',
                description: 'A premium static corporate card featuring company branding, employee details, and styling.',
                route: '/business_card',
                icon: Icons.contact_mail_rounded,
                iconColor: Colors.tealAccent,
                concepts: ['Layout widgets', 'Padding/Margin', 'Text styling'],
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '3. Simple Product Display',
                description: 'A reusable product listing component with image, tags, pricing details, and actionable feedback.',
                route: '/product_display',
                icon: Icons.shopping_bag_rounded,
                iconColor: Colors.orangeAccent,
                concepts: ['Reusable widgets', 'Card UI', 'Images', 'UI styling'],
              ),
              const SizedBox(height: 28),

              // Section 2: Stateful Labs
              _buildSectionHeader(
                context, 
                title: 'StatefulWidget Labs', 
                subtitle: 'Dynamic rendering and interactive state updates',
                color: Colors.amberAccent
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '1. Enhanced Counter App',
                description: 'Stateful counter supporting increment, decrement, and reset with custom boundary styling.',
                route: '/counter',
                icon: Icons.add_circle_outline_rounded,
                iconColor: Colors.purpleAccent,
                concepts: ['StatefulWidget', 'setState', 'Conditional Rendering'],
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '2. Background Color Changer',
                description: 'Dynamic container background changer with multi-color palette triggers and random generation.',
                route: '/color_changer',
                icon: Icons.palette_rounded,
                iconColor: Colors.pinkAccent,
                concepts: ['State management', 'AnimatedContainer', 'Randomization'],
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '3. Student Information Form',
                description: 'Form collecting student name, ID, class, and dynamically outputting entries in a custom summary.',
                route: '/student_form',
                icon: Icons.assignment_ind_rounded,
                iconColor: Colors.cyanAccent,
                concepts: ['TextEditingController', 'Dynamic UI', 'Inputs'],
              ),
              const SizedBox(height: 12),
              _buildLabCard(
                context,
                title: '4. Coffee Shop Ordering App',
                description: 'Shop ordering menu with incremental selections, state tracking, and total calculations.',
                route: '/coffee_shop',
                icon: Icons.coffee_rounded,
                iconColor: Colors.amber,
                concepts: ['Coffee ordering', 'Real-time Math', 'Widget composition'],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, {required String title, required String subtitle, required Color color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 24,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12.0, top: 4),
          child: Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLabCard(
    BuildContext context, {
    required String title,
    required String description,
    required String route,
    required IconData icon,
    required Color iconColor,
    required List<String> concepts,
  }) {
    return Card(
      elevation: 0,
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF334155), width: 1),
      ),
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: iconColor, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF94A3B8),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Color(0xFF64748B),
                    size: 16,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(color: Color(0xFF334155), height: 1),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: concepts.map((concept) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: const Color(0xFF334155), width: 0.8),
                    ),
                    child: Text(
                      concept,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: Color(0xFFCBD5E1),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
