import '../core/constants/app_constants.dart';
import '../core/network/api_client.dart';
import '../models/partner.dart';
import 'mock_data.dart';

/// Partner profile data source.
abstract class PartnerRepository {
  Future<Partner> fetchProfile();
  Future<void> setAvailability({required bool online});
}

class ApiPartnerRepository implements PartnerRepository {
  ApiPartnerRepository(this._api);
  final ApiClient _api;

  @override
  Future<Partner> fetchProfile() => _api.get(
        ApiEndpoints.partnerProfile,
        parser: (json) => Partner.fromJson((json as Map)['data'] as Map<String, dynamic>),
      );

  @override
  Future<void> setAvailability({required bool online}) =>
      _api.patch<void>(ApiEndpoints.partnerAvailability, data: {'is_online': online},
          parser: (_) {});
}

/// Offline demo data source used until the backend is wired up.
class MockPartnerRepository implements PartnerRepository {
  @override
  Future<Partner> fetchProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return MockData.demoPartner;
  }

  @override
  Future<void> setAvailability({required bool online}) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
}
