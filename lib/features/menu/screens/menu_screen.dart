import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: AppColors.oxfordBlue,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuCard(
              context,
              'Provedores',
              Icons.business,
              () => Navigator.pushNamed(context, '/providers'),
            ),
            // Añadir más opciones
            _buildMenuCard(
              context,
              'opcion 2',
              Icons.settings,
              () {
                // Gestionar accion de opcion
              },
            ),
            _buildMenuCard(
              context,
              'opcion 3',
              Icons.account_balance_wallet,
              () {
                // Gestionar accion de opcion
              },
            ),
            _buildMenuCard(
              context,
              'opcion 4',
              Icons.info,
              () {
                // Gestionar accion de opcion
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return Card(
      color: AppColors.platinum,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: AppColors.oxfordBlue),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.oxfordBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}