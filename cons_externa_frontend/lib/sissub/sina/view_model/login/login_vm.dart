import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/view_model/base_vm.dart';

class LoginVM extends BaseVm {
  void login(String user, String password) {
    showMessage(msgType: MessageInfo.errorMessage, msg: "Error");
  }

  @override
  void initData() {
    // TODO: implement initData
  }
}
