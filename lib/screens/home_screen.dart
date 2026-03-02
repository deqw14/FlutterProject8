import 'package:flutter/material.dart';
import '../app_router.dart';
import 'details_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const Center(child: Text('Головна сторінка', style: TextStyle(fontSize: 20))),
    const ProfileScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Project8 Home')),
      body: Column(
        children: [
          Expanded(child: _tabs[_currentIndex]),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                CustomButton(
                  text: 'Перехід по класу (Details)',
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DetailsScreen(data: 'Перехід на віджет по імені класу'),
                      ),
                    );
                    if (result != null) _showSnackBar(result);
                  },
                ),
                const SizedBox(height: 12),
                CustomButton(
                  text: 'Іменована навігація (Details)',
                  onPressed: () async {
                    final result = await Navigator.pushNamed(
                      context,
                      AppRouter.detailsRoute,
                      arguments: {'data': 'Перехід на віджет по "іменованій навігації"'},
                    );
                    if (result != null) _showSnackBar(result);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  void _showSnackBar(dynamic message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Отримано: $message'), behavior: SnackBarBehavior.floating),
    );
  }
}