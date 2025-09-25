class Entidad {
  late String id;
  String? nombre;

  Entidad({required this.id, this.nombre});

  Entidad.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nombre = json['nombre'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['nombre'] = nombre;
    return data;
  }
}
