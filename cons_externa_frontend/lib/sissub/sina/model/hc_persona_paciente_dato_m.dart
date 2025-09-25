import 'package:consulta_externa/sissub/sina/model/entidad_dato_m.dart';
import 'package:json_annotation/json_annotation.dart';
import 'hc_evol_clinica_tipo.dart';
part 'hc_persona_paciente_dato_m.g.dart';

@JsonSerializable()
class PerPersonaPacienteNaturalM extends HcEvolClinicaTipo {
  String? nombre;
  String? apPaterno;
  String? apMaterno;
  String? entidadId = "-1";
  EntidadDatoM? entidad;
  String? lugarNacimientoId;
  String? docIdentidad;
  String? docIdentidadComp;
  String? docIdentidadExpId;
  String? sexoId;
  DateTime? fechaNac;
  String? dirParticular;
  String? codigoHc;
  String? tipoSangreId;
  String? tipoSangreDesc;
  List<String>? medCondicionMedica;

  PerPersonaPacienteNaturalM();
  PerPersonaPacienteNaturalM.Empty();
  PerPersonaPacienteNaturalM.PerPersonaPacienteM({
    super.id,
    this.entidad,
    this.apPaterno,
    this.apMaterno,
    this.entidadId,
    this.lugarNacimientoId,
    this.docIdentidad,
    this.docIdentidadComp,
    this.docIdentidadExpId,
    this.sexoId,
    this.fechaNac,
    this.dirParticular,
    this.codigoHc,
    this.tipoSangreId,
    this.medCondicionMedica,
  });

  static String toStaticString(PerPersonaPacienteNaturalM prdSev) {
    return "${prdSev.apPaterno} ${prdSev.apMaterno} ${prdSev.nombre}";
  }

  /// Connect the generated [_$PerPersonaNaturalM] function to the `fromJson`
  /// factory.
  factory PerPersonaPacienteNaturalM.fromJson(Map<String, dynamic> json) =>
      _$PerPersonaPacienteNaturalMFromJson(json);

  /// Connect the generated [_$PerPersonaNaturalM] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$PerPersonaPacienteNaturalMToJson(this);
}
