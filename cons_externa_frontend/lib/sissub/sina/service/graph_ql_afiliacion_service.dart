import 'package:consulta_externa/sissub/sina/model/items_afiliados.dart';
import 'package:consulta_externa/sissub/sina/model/producto_servicio_m.dart';
import 'package:consulta_externa/sissub/sina/service/grap_ql_config.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sissub_commons/sissub/common/model/archivo.dart';

class GraphQLAfiliacionService {
  static GraphQLConfig graphQLConfig = GraphQLConfig();
  GraphQLClient client = graphQLConfig.clientToQuery();
  //QUERIES
  String querySave() => r'''
      mutation saveProduccionServicio($inputAfiliacion:AfiliacionInputTypesInput!)
      {
          saveAfiliacion(inputAfiliacion: $inputAfiliacion){
            id,
            nit,
            nombre,
          }
      }
''';
//END QUIERIES

  Future<List<ProductoServicioListM>> buscarAfiliados(
      {required int skip, required int take, required String param}) async {
    try {
      QueryResult result = await client.query(
        QueryOptions(
          fetchPolicy: FetchPolicy.noCache,
          document: gql("""
           query buscarPrdServicio(\$skip:Int!,\$take:Int!,\$param:String!) {
            buscarAfiliados(skip:\$skip,take:\$take,param:\$param)
            {
              pageInfo{
              hasNextPage,
              hasPreviousPage
              },
              totalCount,
              items{
                id,
                fechaAfiliacion,
                fechaFinVigencia,
                fechaFinAtencion,
                fechaFinAtencionCesantia,
                codigoMatricula,
                persona{
                  id,
                  fechaNac
                  docIdentidad,
                  entidad{
                    id,
                    nombre,
                  },
                  apPaterno,
                  apMaterno,
                }
              }              
            }
           }
            """),
          variables: {'skip': skip, 'take': take, 'param': param},
        ),
      );

      if (result.hasException) {
        throw Exception(result.exception);
      }
      Map<String, dynamic>? res = result.data?['buscarAfiliados'];
      if (res == null || res.isEmpty) {
        return [];
      }
      List<ProductoServicioListM> lista =
          ProductoServicioListM.fromJson(res).items;
      return lista;
    } catch (error) {
      return throw Exception(error);
    }
  }

  //Search for affiliate headline
  Future<List<ProductoServicioListM>> searchForAffiliateHeadline(
      {required String param}) async {
    try {
      QueryResult result = await client.query(
        QueryOptions(
          fetchPolicy: FetchPolicy.noCache,
          document: gql("""
           query buscarAfiliadoTitular(\$param:String!) {
            buscarAfiliadoTitular(param:\$param)
            {
                id,
                codigoMatricula,
                persona{
                  id,
                  entidad{
                    id,
                    nombre,
                  },
                  apPaterno,
                  apMaterno,
                }
                    
            }
           }
            """),
          variables: {'param': param},
        ),
      );

      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List<dynamic> res = result.data?['buscarAfiliadoTitular'];

        if (res.isEmpty) {
          return [];
        }

        List<ProductoServicioListM> lista = res
            .map((e) =>
                ProductoServicioListM.fromJson(e as Map<String, dynamic>))
            .toList();

        return lista;

        //return [];
      }
    } catch (error) {
      return throw Exception(error);
    }
  }

  Stream<List<ItemsAfiliados>> buscarAfiliadosV2(
      {required int skip, required int take, required String param}) async* {
    try {
      QueryResult result = await client.query(
        QueryOptions(
          fetchPolicy: FetchPolicy.noCache,
          document: gql("""
           query buscarAfiliados(\$skip:Int!,\$take:Int!,\$param:String!) {
            buscarAfiliados(skip:\$skip,take:\$take,param:\$param)
            {
              pageInfo{
              hasNextPage,
              hasPreviousPage
              },
              totalCount,
              items{
                codigoMatricula,
                persona{
                  id,
                  persona{
                    id,
                    nombre,
                  },
                  apPaterno,
                  apMaterno,
                  
                }
              }              
            }
           }
            """),
          variables: {'skip': skip, 'take': take, 'param': param},
        ),
      );

      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        Map<String, dynamic>? res = result.data?['buscarAfiliados'];

        if (res == null || res.isEmpty) {
          throw Exception("Datos vacios");
        }

        // Afiliados lista = Afiliados.fromJson(res);

        // yield lista.items;

        //return [];
      }
    } catch (error) {
      throw Exception(error);
    }
  }

//END METHODS GET

//METHOS POST,PUT,DELETE
  Future<List<Archivo>> getArchivos({required String afiliadoId}) async {
    try {
      QueryResult result = await client.query(
        QueryOptions(
          fetchPolicy: FetchPolicy.noCache,
          document: gql("""
           query buscarArchivosDeAfilidos(\$afiliadoId:UUID!) {
            buscarArchivosDeAfilidos(origeId:\$afiliadoId)
            {
             id,
              nombre,
              url     
            }
           }
            """),
          variables: {'afiliadoId': afiliadoId},
        ),
      );

      if (result.hasException) {
        throw Exception(result.exception);
      } else {
        List<dynamic> res = result.data?['buscarArchivosDeAfilidos'];

        if (res.isEmpty) {
          return [];
        }

        List<Archivo> lista = res
            .map((e) => Archivo.fromJson(e as Map<String, dynamic>))
            .toList();

        return lista;

        //return [];
      }
    } catch (error) {
      return throw Exception(error);
    }
  }

//END METHODS POST
}
