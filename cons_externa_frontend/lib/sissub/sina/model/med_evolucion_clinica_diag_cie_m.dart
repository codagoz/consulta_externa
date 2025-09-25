import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'med_evolucion_clinica_diag_cie_m.g.dart';

@JsonSerializable()
class MedEvolucionClinicaDiagCieM extends BaseM {
  String? medDiagnosticoCieDesc;
  String? medDiagnosticoCieId;
  String? medEvolucionClinicaId;
  bool? activo;
  String? creadorDesc;
  DateTime? creadorFecha;
  String? creadorId;
  String? modificadorDesc;
  DateTime? modificadorFecha;
  String? modificadorId;
  MedEvolucionClinicaDiagCieM({
    this.activo,
    this.medDiagnosticoCieDesc,
    this.medDiagnosticoCieId,
    this.medEvolucionClinicaId,
    this.creadorId,
    this.creadorDesc,
    this.creadorFecha,
    this.modificadorId,
    this.modificadorDesc,
    this.modificadorFecha,
  });

  MedEvolucionClinicaDiagCieM.empty();

  /// Connect the generated [_$HcEvolClinicaM] function to the `fromJson`
  /// factory.
  factory MedEvolucionClinicaDiagCieM.fromJson(Map<String, dynamic> json) =>
      _$MedEvolucionClinicaDiagCieMFromJson(json);

  /// Connect the generated [_$HcEvolClinicaM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$MedEvolucionClinicaDiagCieMToJson(this);

  static String toStaticString(MedEvolucionClinicaDiagCieM? option) {
    if (option == null) {
      return "";
    }
    return "${option.medDiagnosticoCieDesc}";
  }
}
