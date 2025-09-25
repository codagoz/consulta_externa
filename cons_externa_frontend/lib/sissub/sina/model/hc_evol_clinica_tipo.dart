import 'package:json_annotation/json_annotation.dart';
import 'package:sissub_commons/sissub/common/dto/base_m.dart';

abstract class HcEvolClinicaTipo extends BaseM {
  String? tipoRegistroId = "00000000-0000-0000-0000-000000000000";
  String? tipoRegistroDesc = "";

  @JsonKey(includeToJson: false, includeFromJson: false)
  bool? isEditing = false;

  HcEvolClinicaTipo({
    super.id,
  });
}
