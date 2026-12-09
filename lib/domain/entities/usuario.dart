enum TipoPerfil { cliente, negocio }

class Usuario {
  final String id;
  final String nombre;
  final String correo;
  final TipoPerfil perfil;
  final String? negocioId;

  const Usuario({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.perfil,
    this.negocioId,
  });
}
