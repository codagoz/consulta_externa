import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class ShowDocumento {
  Future openFile({required String url, String? fileName}) async {
    final file = await downloadFile(url, fileName);

    // if (file == null) return;
    // OpenFile.open(file.path);
  }

  Future<File?> downloadFile(String url, String? fileName) async {
    final appStore = await getTemporaryDirectory();
    final file = File('${appStore.path}/$fileName');

    try {
      var urlParma = Uri.parse(url);
      var response = await http
          .get(urlParma, headers: {'Content-Type': 'application/pdf'});

      // var data =
      // final response = await Dio().get(url,
      //     options: Options(
      //         responseType: ResponseType.bytes,
      //         followRedirects: false,
      //         receiveTimeout: 0));

      final raf = file.openSync(mode: FileMode.write);
      raf.writeFromSync(response.bodyBytes);
      await raf.close();

      return file;
    } catch (error) {
      return null;
    }

    // final raf = file
  }
}
