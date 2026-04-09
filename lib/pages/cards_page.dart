import 'package:flutter/material.dart';
import '../widgets/app_header.dart';

class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
  child: Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 430),
      child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16), // 🔥 FIXED TOP SPACE
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppHeader(),

                  const SizedBox(height: 8), // 🔥 SMALL GAP

                  const Text(
                    'My Cards',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E2432),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF13203A), Color(0xFF0B1224)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(width: 44, height: 32),
                            Text('BANK', style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        SizedBox(height: 24),
                        Text(
                          '4567 **** **** 1234',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('KANIS HUMAYRA',
                                style: TextStyle(color: Colors.white)),
                            Text('12/28',
                                style: TextStyle(color: Colors.white)),
                          ],
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ACTION BUTTONS
                  const Row(
                    children: [
                      Expanded(child: _CardActionButton(icon: Icons.close, label: 'Block')),
                      SizedBox(width: 12),
                      Expanded(child: _CardActionButton(icon: Icons.credit_card, label: 'Details')),
                      SizedBox(width: 12),
                      Expanded(child: _CardActionButton(icon: Icons.info, label: 'Limit')),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Linked Accounts',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        CircleAvatar(child: Text('S')),
                        SizedBox(width: 10),
                        Expanded(child: Text('Shared Savings')),
                        Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CardActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _CardActionButton({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: Color(0xFF5F46E5)),
          const SizedBox(height: 6),
          Text(label),
        ],
      ),
    );
  }
}