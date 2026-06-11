class Inventarios {
  final int inventarioId;
  final String nombreCentro;
  final double totalInventario;
  final double totalConteo;

  Inventarios(
      {required this.inventarioId,
      required this.nombreCentro,
      required this.totalInventario,
      required this.totalConteo});

  factory Inventarios.fromJson(Map<String, dynamic> json) {
    return Inventarios(
        inventarioId: json['INVENTARIO_ID'],
        nombreCentro: json['NOMBRE_CENTRO'],
        totalInventario: json['TOTAL_SISTEMA'],
        totalConteo: (json['TOTAL_CONTEO'] == 0) ? 0.00 : json['TOTAL_CONTEO']);
  }
}
