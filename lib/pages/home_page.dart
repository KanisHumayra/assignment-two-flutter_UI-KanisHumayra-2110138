import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/action_card.dart';
import '../widgets/transaction_item.dart';
import '../widgets/transaction_title.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppHeader(),
                  const SizedBox(height: 24),
                  const Text(
                    'Home',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E2432),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5F46E5), Color(0xFF4C35D9)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Balance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                            Icon(
                              Icons.account_balance_wallet_outlined,
                              color: Colors.white,
                              size: 22,
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          '\$8,945.32',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          height: 1,
                          color: Colors.white24,
                        ),
                        const SizedBox(height: 14),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Savings: \$5,500',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Last 30 days: +\$300',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    children: [
                      Expanded(
                        child: ActionCard(
                          title: 'Transfer',
                          icon: Icons.swap_vert,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ActionCard(
                          title: 'Pay Bills',
                          icon: Icons.receipt_long,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ActionCard(
                          title: 'Invest',
                          icon: Icons.trending_up,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const TransactionTitle(),
                  const SizedBox(height: 16),
                  const TransactionItem(
                    icon: Icons.movie,
                    title: 'Netflix Subscription',
                    subtitle: 'Entertainment • Today',
                    amount: '\$19.99',
                    isIncome: false,
                  ),
                  const TransactionItem(
                    icon: Icons.local_cafe,
                    title: 'Coffee Shop',
                    subtitle: 'Food & Drink • Today',
                    amount: '\$4.50',
                    isIncome: false,
                  ),
                  const TransactionItem(
                    icon: Icons.attach_money,
                    title: 'Salary Deposit',
                    subtitle: 'Income • Yesterday',
                    amount: '\$3500.00',
                    isIncome: true,
                  ),
                  const TransactionItem(
                    icon: Icons.local_grocery_store,
                    title: 'Grocery Store',
                    subtitle: 'Shopping • Yesterday',
                    amount: '\$55.80',
                    isIncome: false,
                  ),
                  const TransactionItem(
                    icon: Icons.shopping_cart,
                    title: 'Amazon Purchase',
                    subtitle: 'Shopping • 2 days ago',
                    amount: '\$120.45',
                    isIncome: false,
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