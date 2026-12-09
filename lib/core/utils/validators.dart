class Validators {
  static String? nombre(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Escribe tu nombre';
    if (t.length < 3) return 'Mínimo 3 caracteres';
    return null;
  }

  static String? correo(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Escribe tu correo electrónico';
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(t)) return 'Ingresa un correo válido';
    return null;
  }

  static String? password(String? v) {
    final t = v ?? '';
    if (t.isEmpty) return 'Escribe tu contraseña';
    if (t.length < 8) return 'Mínimo 8 caracteres';
    if (!RegExp(r'[A-Za-z]').hasMatch(t) || !RegExp(r'\d').hasMatch(t)) {
      return 'Debe incluir letras y números';
    }
    return null;
  }

  static String? confirmarPassword(String? v, String original) {
    if ((v ?? '').isEmpty) return 'Confirma tu contraseña';
    if (v != original) return 'Las contraseñas no coinciden';
    return null;
  }
}
