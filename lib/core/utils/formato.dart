class Formato {
  static const List<String> _dias = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
  static const List<String> _meses = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
  ];

  static String diaCorto(DateTime d) => _dias[d.weekday - 1];

  static String fechaCorta(DateTime d) =>
      '${_dias[d.weekday - 1]} ${d.day.toString().padLeft(2, '0')} ${_meses[d.month - 1]} ${d.year}';

  static String hora(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  static String precio(double p) => '\$${p.toStringAsFixed(2)}';
}
