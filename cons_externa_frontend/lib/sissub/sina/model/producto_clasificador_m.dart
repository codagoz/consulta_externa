import 'package:sissub_commons/sissub/common/dto/base_m.dart';

import 'clasificador_det_m.dart';

class ProductoClasificadorListM extends BaseM {
  /// <summary>
  /// Nombre del producto
  /// </summary>
  String? nombre;

  /// <summary>
  /// Codigo del producto
  /// </summary>
  String? codigo;

  /// <summary>
  /// Composicion del producto
  /// </summary>
  String? composicion;

  /// <summary>
  /// Si esta activo
  /// </summary>
  bool? activo;

  /// <summary>
  /// Nombre de la forma framaceutica
  /// </summary>
  ClasificadorDetM? formaFarmaceutica;

  /// <summary>
  /// Codigo atq
  /// </summary>
  String? codigoAtq;

  String? tipoProducto;

  /// <summary>
  /// Para saber si el producto es restringido o no
  /// </summary>
  bool? usoRestringido;
  bool? ConVenc;
  int? productoBaseId;
  double? precioProdBase;
  double? precioPromedio;

  ClasificadorDetListM() {}
}
