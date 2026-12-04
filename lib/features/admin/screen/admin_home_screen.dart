import 'package:material_ui/material_ui.dart';
import 'package:restaurante_dora/core/constans/app_colors.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel Administrador'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: () {
            Navigator.popUntil(context, (r) => r.isFirst);
          }),
        ],
      ),
      body: _currentIndex == 0 ? _buildDashboard() : _placeholder(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.menu_book), label: 'Menú'),
          NavigationDestination(icon: Icon(Icons.people), label: 'Usuarios'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Reportes'),
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Resumen del día',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.6,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _statCard('Ventas hoy', '\$1.250.000',
                  Icons.attach_money, AppColors.success),
              _statCard('Pedidos', '87', Icons.receipt_long, AppColors.primary),
              _statCard('Mesas activas', '12/20', Icons.table_restaurant,
                  AppColors.warning),
              _statCard('Personal', '8 activos', Icons.badge, AppColors.secondary),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Acciones rápidas',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _actionTile('Agregar producto', Icons.add_circle_outline),
          _actionTile('Gestionar mesas', Icons.table_bar),
          _actionTile('Ver pedidos en curso', Icons.timelapse),
          _actionTile('Configuración', Icons.settings),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold)),
          Text(title,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textLight)),
        ],
      ),
    );
  }

  Widget _actionTile(String title, IconData icon) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  Widget _placeholder() => const Center(child: Text('Próximamente'));
}