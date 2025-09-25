import 'package:consulta_externa/sissub/sina/providers/auth_service.dart';
import 'package:sissub_commons/sissub/common/shared/message_info.dart';
import 'package:sissub_commons/sissub/common/view_model/base_vm.dart';
import '../../service/login_services.dart';
import '../view/login_v.dart';

class LoginVM extends BaseVm<LoginPageState> {
  late LoginServices logService;

  @override
  void initData() {
    // TODO: implement initData
  }
  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      showMessage(
          msgType: MessageInfo.errorMessage,
          msg: "El nombre de usuario y la clave deben contener datos.");
    }
    var login = await AuthService().login(username, password);
    if (login) {}
  }
}
