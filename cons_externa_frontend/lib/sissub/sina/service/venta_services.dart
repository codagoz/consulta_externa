import 'package:consulta_externa/sissub/sina/service/grap_ql_config.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class VentaServices {
  static GraphQLConfig graphQLConfig = GraphQLConfig();
  GraphQLClient client = graphQLConfig.clientToQuery();

  String ventaServiciosSave() => r'''
      mutation saveProduccionServicio($inputAfiliacion:AfiliacionInputTypesInput!)
      {
          saveAfiliacion(inputAfiliacion: $inputAfiliacion){
            id,
            nit,
            nombre,
          }
      }
''';
}
