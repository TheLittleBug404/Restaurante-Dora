import 'package:material_ui/material_ui.dart';
import 'package:restaurante_dora/core/constans/app_colors.dart';

class CocinaHomeScreen extends StatelessWidget {
  const CocinaHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pedidos = [
      {'id': '#001', 'mesa': 3, 'items': '2 Hamburguesas, 1 Coca-Cola', 'estado': 'Nuevo'},
      {'id': '#002', 'mesa': 5, 'items': '1 Pizza, 2 Ensaladas', 'estado': 'Preparando'},
      {'id': '#003', 'mesa': 8, 'items': '3 Pastas', 'estado': 'Nuevo'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos en Cocina')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: pedidos.length,
        itemBuilder: (_, i) {
          final p = pedidos[i];
          final isNew = p['estado'] == 'Nuevo';
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Pedido ${p['id']}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Chip(
                        label: Text(p['estado'] as String),
                        backgroundColor: isNew
                            ? AppColors.primary.withValues(alpha: 0.15)
                            : AppColors.warning.withValues(alpha: 0.15),
                        labelStyle: TextStyle(
                          color: isNew ? AppColors.primary : AppColors.warning,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Mesa ${p['mesa']}',
                      style: const TextStyle(color: AppColors.textLight)),
                  const SizedBox(height: 8),
                  Text(p['items'] as String),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      if (isNew)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            child: const Text('Iniciar preparación'),
                          ),
                        )
                      else
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.success),
                            onPressed: () {},
                            child: const Text('Marcar listo'),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}