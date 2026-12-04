import 'package:material_ui/material_ui.dart';
import 'package:restaurante_dora/core/constans/app_colors.dart';
import 'package:restaurante_dora/features/auth/screens/login_screen/login_screen.dart';

class RoleSelector extends StatelessWidget {
  final UserRole selected;//enum
  final ValueChanged<UserRole> onChanged;//funcion ?

  const RoleSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  static const _roles = {
    UserRole.cliente: {'label': 'Clientes', 'icon': Icons.person_2_outlined},
    UserRole.administrador: {'label': 'Administrador', 'icon': Icons.admin_panel_settings_outlined},
    UserRole.cocina: {'label': 'Cocina', 'icon': Icons.kitchen_outlined},
    UserRole.caja: {'label': 'Caja', 'icon': Icons.dinner_dining_outlined},
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Seleccione tu rol",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _roles.entries.map((entrada){
            final isSelected = entrada.key == selected;
            return ChoiceChip(
              avatar: Icon(
                entrada.value['icon'] as IconData,
                size: 18,
                color: isSelected
                  ?AppColors.surface
                  : AppColors.primary,
              ),
              label: Text(
                entrada.value['label'] as String
              ),
              selected: isSelected,
              onSelected: (_) => onChanged(entrada.key),
              selectedColor: AppColors.primary,
              labelStyle: TextStyle(
                color: isSelected
                  ? AppColors.surface
                  : AppColors.textDark,
                fontWeight: FontWeight.w500
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}