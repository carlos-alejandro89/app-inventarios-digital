class Inventarioproducto {
  final int inventarioId;
  final String codigo;
  final String producto;
  final String empaque;
  final String imagen;
  final String codigoBarras;
  final double fisico;
  final double sistema;
  final double pCompra;
  final double pVenta;

  Inventarioproducto(
      {required this.inventarioId,
      required this.codigo,
      required this.producto,
      required this.empaque,
      required this.imagen,
      required this.codigoBarras,
      required this.fisico,
      required this.sistema,
      required this.pCompra,
      required this.pVenta});

  factory Inventarioproducto.fromJson(Map<String, dynamic> json) {
    return Inventarioproducto(
        inventarioId: json['INVENTARIO_ID'],
        codigo: json['CODIGO'],
        producto: json['PRODUCTO'],
        empaque: json['EMPAQUE'],
        imagen: json['IMAGEN'],
        codigoBarras: json['COD_BARRAS'],
        fisico: (json['FISICO'] <= 0) ? 0.00 : (json['FISICO']).toDouble(),
        sistema: (json['SISTEMA'] <= 0) ? 0.00 : (json['SISTEMA']).toDouble(),
        pCompra: (json['PCOMPRA'] <= 0) ? 0.00 : (json['PCOMPRA']).toDouble(),
        pVenta: (json['PVENTA'] <= 0) ? 0.00 : (json['PVENTA']).toDouble());
  }
}
