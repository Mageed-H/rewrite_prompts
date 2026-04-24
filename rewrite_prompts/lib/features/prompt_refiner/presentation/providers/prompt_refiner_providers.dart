import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/prompt_remote_datasource.dart';
import '../../domain/entities/prompt_entity.dart';
import '../../domain/usecases/refine_prompt_usecase.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );
  dio.interceptors.add(_RetryInterceptor(dio));
  ref.onDispose(dio.close);
  return dio;
});

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(dio: ref.watch(dioProvider)),
);

final promptRemoteDataSourceProvider = Provider<PromptRemoteDataSource>(
  (ref) => PromptRemoteDataSource(apiClient: ref.watch(apiClientProvider)),
);

final refinePromptUseCaseProvider = Provider<RefinePromptUseCase>(
  (ref) => RefinePromptUseCase(dataSource: ref.watch(promptRemoteDataSourceProvider)),
);

final promptRefinerProvider =
    AutoDisposeAsyncNotifierProvider<PromptRefinerNotifier, PromptEntity?>(
  PromptRefinerNotifier.new,
);

class PromptRefinerNotifier extends AutoDisposeAsyncNotifier<PromptEntity?> {
  @override
  FutureOr<PromptEntity?> build() => null;

  Future<void> refine(String prompt, {String? style}) async {
    final text = prompt.trim();
    if (text.isEmpty) {
      state = AsyncError(
        Exception('empty_prompt'),
        StackTrace.current,
      );
      return;
    }
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final useCase = ref.read(refinePromptUseCaseProvider);
      return useCase(text, style: style);
    });
  }

  void clear() {
    state = const AsyncData(null);
  }
}

/// Retries idempotent failures (timeouts, connection errors, 5xx, 429).
class _RetryInterceptor extends Interceptor {
  _RetryInterceptor(this._dio);

  final Dio _dio;

  static bool _shouldAttemptRetry(DioException err) {
    final code = err.response?.statusCode;
    if (code == 429) {
      return true;
    }
    if (code != null && code >= 500) {
      return true;
    }
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.connectionError;
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (!_shouldAttemptRetry(err)) {
      handler.next(err);
      return;
    }
    final opts = err.requestOptions;
    final attempt = (opts.extra['__retry'] as int?) ?? 0;
    if (attempt >= AppConstants.maxHttpRetries) {
      handler.next(err);
      return;
    }
    opts.extra['__retry'] = attempt + 1;
    await Future<void>.delayed(Duration(milliseconds: 200 * (1 << attempt)));
    try {
      final response = await _dio.fetch<dynamic>(opts);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}
