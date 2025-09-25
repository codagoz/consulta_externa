import 'package:sissub_commons/sissub/common/shared/message_info.dart';

class MessageBaseM<T> {
  int typeMsg = MessageInfo.infoMessage;
  late T? data;
  String message = "";

  MessageBaseM(this.typeMsg, this.message, this.data) {
    message = message;
  }
  // now create converter
}
