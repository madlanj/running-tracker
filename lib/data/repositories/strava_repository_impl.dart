import '../../domain/repositories/strava_repository.dart';
import '../datasources/strava_api_client.dart';

class StravaRepositoryImpl implements StravaRepository {
  final StravaApiClient _apiClient;

  StravaRepositoryImpl([StravaApiClient? apiClient])
      : _apiClient = apiClient ?? StravaApiClient();

  @override
  Future<bool> isAuthenticated() async {
    return await _apiClient.hasValidToken();
  }

  @override
  Future<void> authorizeWithStrava() async {
    await _apiClient.authorizeWithStrava();
  }

  @override
  Future<StravaRunSummary?> fetchLatestRunForDate(DateTime date) async {
    return await _apiClient.fetchRunForDate(date);
  }

  @override
  Future<void> disconnect() async {
    await _apiClient.clearAuth();
  }

  @override
  Future<void> saveCredentials({required String clientId, required String clientSecret}) async {
    await _apiClient.saveCredentials(clientId: clientId, clientSecret: clientSecret);
  }

  @override
  Future<Map<String, String>> getCredentials() async {
    return await _apiClient.getCredentials();
  }

  @override
  Future<String?> getAthleteName() async {
    return await _apiClient.getAthleteName();
  }
}
