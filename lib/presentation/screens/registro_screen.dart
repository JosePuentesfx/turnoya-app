import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/validators.dart';
import '../../domain/entities/usuario.dart';
import '../viewmodels/auth_viewmodel.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  final _password = TextEditingController();
  final _confirmar = TextEditingController();
  final _vm = AuthViewModel();
  TipoPerfil _perfil = TipoPerfil.cliente;

  Future<void> _registrar() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await _vm.registrar(
      nombre: _nombre.text,
      correo: _correo.text,
      password: _password.text,
      perfil: _perfil,
    );
    if (ok && mounted) {
      final destino = _perfil == TipoPerfil.negocio ? AppRoutes.agendaNegocio : AppRoutes.home;
      Navigator.pushNamedAndRemoveUntil(context, destino, (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ListenableBuilder(
          listenable: _vm,
          builder: (context, _) => Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Tipo de cuenta', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SegmentedButton<TipoPerfil>(
                  segments: const [
                    ButtonSegment(value: TipoPerfil.cliente, label: Text('Cliente')),
                    ButtonSegment(value: TipoPerfil.negocio, label: Text('Negocio')),
                  ],
                  selected: {_perfil},
                  onSelectionChanged: (s) => setState(() => _perfil = s.first),
                ),
                const SizedBox(height: 16),
                if (_vm.error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_vm.error!, style: const TextStyle(color: Colors.red)),
                  ),
                TextFormField(
                  controller: _nombre,
                  validator: Validators.nombre,
                  decoration: const InputDecoration(labelText: 'Nombre completo'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _correo,
                  validator: Validators.correo,
                  decoration: const InputDecoration(labelText: 'Correo electrónico'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _password,
                  validator: Validators.password,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Contraseña'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _confirmar,
                  validator: (v) => Validators.confirmarPassword(v, _password.text),
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Confirmar contraseña'),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _vm.cargando ? null : _registrar,
                  child: const Text('Crear cuenta'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
