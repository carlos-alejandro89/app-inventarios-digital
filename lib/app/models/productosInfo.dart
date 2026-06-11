class Productosinfo {
  final int productoId;
  final int empaqueId;
  final String codigo;
  final String producto;
  final String empaque;
  final String linea;
  final double precioCosto;
  final double precioPublico;
  final double precioInsumos;
  final double descuento;
  final String codigoBarras;
  final String imageProduct;

  Productosinfo(
      {required this.productoId,
      required this.empaqueId,
      required this.codigo,
      required this.producto,
      required this.empaque,
      required this.linea,
      required this.precioCosto,
      required this.precioPublico,
      required this.precioInsumos,
      required this.descuento,
      required this.codigoBarras,
      required this.imageProduct
      });

  factory Productosinfo.fromJson(Map<String, dynamic> jsonInfo) {
    return Productosinfo(
        productoId: jsonInfo['PRODUCTO_ID'],
        empaqueId: jsonInfo['EMPAQUE_ID'],
        codigo: jsonInfo['CODIGO'],
        producto: jsonInfo['PRODUCTO'],
        empaque: jsonInfo['EMPAQUE'],
        linea: jsonInfo['LINEA'],
        precioCosto: (jsonInfo['PRECIO_COSTO']).toDouble(),
        precioPublico: (jsonInfo['PRECIO_PUBLICO']).toDouble(),
        precioInsumos: (jsonInfo['PRECIO_INSUMOS']).toDouble(),
        descuento: (jsonInfo['DESCUENTO']).toDouble(),
        codigoBarras: jsonInfo['COD_BARRAS'],
        imageProduct: jsonInfo['IMAGEN']
        );
  }
}
