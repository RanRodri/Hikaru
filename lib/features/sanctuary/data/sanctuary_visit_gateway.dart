import '../../../core/backend/amplify_graphql.dart';
import '../domain/sanctuary_clock.dart';

/// Sends finished visits with the same hand-written GraphQL as the ritual.
abstract class SanctuaryVisitGateway {
  /// True when the backend stored [visit]. False leaves it in the local queue.
  Future<bool> create(SanctuaryVisitDraft visit);
}

class AmplifySanctuaryVisitGateway implements SanctuaryVisitGateway {
  const AmplifySanctuaryVisitGateway();

  static const AmplifyGraphQL _api = AmplifyGraphQL('sanctuary');

  static const String _create =
      r'mutation CreateVisit($input: CreateSanctuaryVisitInput!) { '
      r'createSanctuaryVisit(input: $input) { id } }';

  @override
  Future<bool> create(SanctuaryVisitDraft visit) async {
    final userId = await _api.currentUserId();
    if (userId == null) return false;
    final data = await _api.mutate(_create, {
      'input': {...visit.toJson(), 'userId': userId},
    });
    return data?['createSanctuaryVisit'] != null;
  }
}
