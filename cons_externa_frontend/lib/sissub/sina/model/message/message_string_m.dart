import 'message_base_m.dart';

class MessageStringM extends MessageBaseM<String> {
  MessageStringM({required int typeMsg, required String message})
      : super(typeMsg, message, "");
  MessageStringM.C2(
      {required int typeMsg, required String message, String? data})
      : super(typeMsg, message, data);

  // now create converter

  factory MessageStringM.fromJson(Map<String, dynamic> responseData) {
    return MessageStringM.C2(
        typeMsg: responseData['TypeMsg'] ?? "0",
        message: responseData['Message'] ?? "",
        data: responseData['Data'] ?? "");
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> map = {
      'typeMsg': typeMsg.toString(),
      'message': message.toString(),
      'data': data?.trim()
    };
    return map;
  }
}
