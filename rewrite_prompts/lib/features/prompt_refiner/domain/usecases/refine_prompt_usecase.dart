import '../../data/datasources/prompt_remote_datasource.dart';
import '../entities/prompt_entity.dart';

class RefinePromptUseCase {
  final PromptRemoteDataSource _dataSource;

  RefinePromptUseCase({required PromptRemoteDataSource dataSource})
      : _dataSource = dataSource;

  Future<PromptEntity> call(String prompt, {String? style}) async {
    final model = await _dataSource.refinePrompt(prompt, style: style);
    return PromptEntity(
      id: model.id,
      originalPrompt: model.originalPrompt,
      refinedPrompt: model.refinedPrompt,
      createdAt: model.createdAt,
      style: model.style,
    );
  }
}