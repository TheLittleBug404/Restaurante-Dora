import 'package:material_ui/material_ui.dart';
import 'package:restaurante_dora/core/constans/app_colors.dart';
class CashHomeScreen extends StatelessWidget {
  const CashHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mesas = List.generate(20, (i) => {
          'num': i + 1,
          'estado': ['Libre', 'Ocupada', 'Por cobrar'][i % 3],
        });

    return Scaffold(
      appBar: AppBar(title: const Text('Mesas')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: mesas.length,
          itemBuilder: (_, i) {
            final m = mesas[i];
            final estado = m['estado'] as String;
            final color = estado == 'Libre'
                ? AppColors.success
                : estado == 'Ocupada'
                    ? AppColors.primary
                    : AppColors.warning;

            return Container(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color, width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.table_restaurant, color: color, size: 36),
                  const SizedBox(height: 6),
                  Text('Mesa ${m['num']}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(estado,
                      style: TextStyle(fontSize: 12, color: color)),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}