import 'package:sissub_commons/sissub/common/model/message/message_string_m.dart';
import 'package:http/http.dart' as http;
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'dart:convert';

import '../model/message/sugerencia_message_m.dart';
import '../token/afiliados_tks.dart';

class AfiliadosServices {
  Future<MessageStringM> sendSuggest(SugerenciaMessageM suggest) async {
    var body = suggest.toJson();
    final response = await http.post(Uri.parse(AfiliadosWsTks.sugerencias),
        body: body, encoding: Encoding.getByName("utf-8"));
    if (response.statusCode == 200) {
      var datos = MessageStringM.fromJson(json.decode(response.body));
      var typeMessage = datos.typeMsg;
      if (typeMessage == MessageInfo.errorMessage) {
        throw Exception(datos.message);
      }
      return datos;
    } else {
      throw Exception(response.body);
    }
  }
}
