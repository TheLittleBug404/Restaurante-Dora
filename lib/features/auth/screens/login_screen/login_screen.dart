import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:restaurante_dora/core/constans/app_colors.dart';
import 'package:restaurante_dora/core/constans/app_text.dart';
import 'package:restaurante_dora/features/admin/screen/admin_home_screen.dart';
import 'package:restaurante_dora/features/auth/screens/login_screen/widgets/role_selector.dart';
import 'package:restaurante_dora/features/cash/screen/cash_home_screen.dart';
import 'package:restaurante_dora/features/client/client_home_screen.dart';
import 'package:restaurante_dora/features/kitchen/cocina_home_screen.dart';

enum UserRole { cliente, cocina, administrador, caja }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  UserRole _selectedRole = UserRole.cliente;
  bool _obscure = true;
  String usuario = "";

  @override
  void initState(){
    super.initState();
    log("Mostrando usuario al iniciar login :::> $usuario");
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      usuario = _emailController.text;
      log("Mostrar usuario : $usuario");
      Widget home;
      switch (_selectedRole) {
        case UserRole.cliente:
          home = const ClientHomeScreen();
          break;
        case UserRole.cocina:
          home = const CocinaHomeScreen();
          break;
        case UserRole.administrador:
          home = const AdminHomeScreen();
          break;
        case UserRole.caja:
          home = const CashHomeScreen();
          break;
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => home),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      size: 70,
                      color: AppColors.surface,
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  AppText.bienvenido,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  AppText.inicioSesion,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: AppColors.textLight),
                ),
                const SizedBox(height: 30),
                RoleSelector(
                  selected: _selectedRole,
                  onChanged: (role) => setState(() => _selectedRole = role),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: AppText.correo,
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (valor) {
                    log("Valor : $valor");
                    if (valor == null || valor.trim().isEmpty) {
                      return 'Ingrese su correo electrónico';
                    }

                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                        .hasMatch(valor.trim())) {
                      return 'Ingrese un correo electrónico válido';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passController,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: AppText.contrasena,
                    prefixIcon: const Icon(Icons.lock_clock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure
                          ? Icons.visibility_off
                          : Icons.visibility,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure), 
                    ),
                  ),
                  validator: (v) => (v == null ||v.length <6)
                    ? 'Minino 6 caracteres'
                    : null,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: (){}, 
                    child: const Text(AppText.olvidasteContrasena)
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _login,
                  child: const Text(AppText.inicioSesion),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(AppText.noTienesCuenta),
                    TextButton(
                      onPressed: (){}, 
                      child: const Text(AppText.registrate)
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
