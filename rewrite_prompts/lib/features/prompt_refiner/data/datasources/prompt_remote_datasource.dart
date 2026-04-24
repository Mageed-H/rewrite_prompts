import '../../../../core/network/api_client.dart';
import '../models/prompt_model.dart';

class PromptRemoteDataSource {
  PromptRemoteDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  Future<PromptModel> refinePrompt(String prompt, {String? style}) async {
    final response = await _apiClient.postJson(
      '/refine',
      data: {
        'prompt': prompt,
        if (style != null && style.trim().isNotEmpty) 'style': style.trim(),
      },
    );
    return PromptModel.fromJson(response);
  }
}
