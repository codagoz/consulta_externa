class ProveedorM {
  int derivacionDetId;
  int proveedorId;
  String proveedorDesc;
  bool isSelected;

  ProveedorM(
      {required this.derivacionDetId,
      required this.proveedorDesc,
      required this.proveedorId,
      required this.isSelected});

  factory ProveedorM.fromJson(Map<String, dynamic> responseData) {
    return ProveedorM(
        proveedorId: responseData['ProveedorId'],
        derivacionDetId: responseData['DerivacionDetId'] ?? 0,
        proveedorDesc: responseData['ProveedorDesc'] ?? '',
        isSelected: false);
  }
}
