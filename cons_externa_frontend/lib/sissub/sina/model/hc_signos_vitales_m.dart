import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';

part 'hc_signos_vitales_m.g.dart';

@JsonSerializable()
class HcSignosVitalesM extends BaseM {
  DateTime? fecha;

  double? peso;

  double? frecuenciaCardiaca;

  String? fecuenciaRespiratoria;

  String? edad;

  double? talla;

  bool? temperatura;

  double? presionArterialSistolica;

  double? presionArterialDiastolica;

  HcSignosVitalesM();

  HcSignosVitalesM.empty();

  /// Connect the generated [_$HcSignosVitalesM] function to the `fromJson`
  /// factory.
  factory HcSignosVitalesM.fromJson(Map<String, dynamic> json) =>
      _$HcSignosVitalesMFromJson(json);

  /// Connect the generated [_$HcSignosVitalesM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$HcSignosVitalesMToJson(this);

  static toStaticString(HcSignosVitalesM recetaDet) {
    return "${recetaDet.peso} ${recetaDet.frecuenciaCardiaca} ${recetaDet.fecuenciaRespiratoria} ${recetaDet.edad} ${recetaDet.talla} ${recetaDet.temperatura} ${recetaDet.presionArterialSistolica} ${recetaDet.presionArterialDiastolica}";
  }
}
