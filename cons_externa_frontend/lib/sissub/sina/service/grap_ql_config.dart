import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLConfig {
  final HttpLink httpLink = HttpLink('http://localhost:32775/graphql');

  GraphQLClient clientToQuery() => GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()), link: httpLink);
}
