import '../models/experience.dart';
import '../services/api_client.dart';

class OnboardingRepository {
  final ApiClient apiClient;
  OnboardingRepository(this.apiClient);

  Future<List<Experience>> getExperiences() async {
    final response = await apiClient.fetchExperiences();
    final data = response.data["data"]["experiences"];
    // Handle both direct list and wrapped data object
    final list = data is List
        ? data
        : (data is Map<String, dynamic> ? (data['data'] as List? ?? []) : []);
    return list
        .map((e) => Experience.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
