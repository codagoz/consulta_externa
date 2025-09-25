import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';
part 'med_diagnostico_cie_m.g.dart';

@JsonSerializable()
class MedDiagnosticoCieM extends BaseM {
  String? codigo = "";
  String? descripcion = "";
  String? padreId = "";
  List<String>? path = List.empty(growable: true);
  String? versionId = "";
  String? versionDesc = "";

  MedDiagnosticoCieM(
      {this.codigo,
      this.descripcion,
      this.padreId,
      this.path,
      this.versionId,
      this.versionDesc});

  MedDiagnosticoCieM.empty();

  /// Connect the generated [_$MedDiagnosticoCieM] function to the `fromJson`
  /// factory.
  factory MedDiagnosticoCieM.fromJson(Map<String, dynamic> json) =>
      _$MedDiagnosticoCieMFromJson(json);

  /// Connect the generated [_$MedDiagnosticoCieM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$MedDiagnosticoCieMToJson(this);

  static String toStaticString(MedDiagnosticoCieM? option) {
    if (option == null) {
      return "";
    }
    return "${option.codigo} ${option.descripcion}";
  }
}
