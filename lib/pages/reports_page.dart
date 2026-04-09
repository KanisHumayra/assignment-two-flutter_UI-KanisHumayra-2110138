import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/expense_progress_row.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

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
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppHeader(),
                  const SizedBox(height: 12),

                  const Text(
                    'Monthly Spending Report',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E2432),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.08),
                          blurRadius: 20,
                          offset: Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Total Expenses (Last 30 days)',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          '-\$1,270.00',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE53935),
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Up 12% from last month',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFFE53935),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.08),
                          blurRadius: 20,
                          offset: Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Spending Breakdown',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 18),

                        ExpenseProgressRow(
                          category: 'Food & Drink',
                          amount: '\$450.00',
                          percent: 35,
                          color: Color(0xFFE53935),
                        ),
                        ExpenseProgressRow(
                          category: 'Shopping',
                          amount: '\$320.00',
                          percent: 25,
                          color: Color(0xFF5F46E5),
                        ),
                        ExpenseProgressRow(
                          category: 'Housing',
                          amount: '\$280.00',
                          percent: 22,
                          color: Color(0xFFF6A623),
                        ),
                        ExpenseProgressRow(
                          category: 'Transport',
                          amount: '\$150.00',
                          percent: 12,
                          color: Color(0xFF2E7D32),
                        ),
                        ExpenseProgressRow(
                          category: 'Other',
                          amount: '\$70.00',
                          percent: 6,
                          color: Color(0xFF9E9D24),
                        ),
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