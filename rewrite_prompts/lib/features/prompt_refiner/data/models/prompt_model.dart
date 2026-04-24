class PromptModel {
  PromptModel({
    required this.id,
    required this.originalPrompt,
    required this.refinedPrompt,
    required this.createdAt,
    this.style,
  });

  final String id;
  final String originalPrompt;
  final String refinedPrompt;
  final DateTime createdAt;
  final String? style;

  factory PromptModel.fromJson(Map<String, dynamic> json) {
    final createdRaw = json['created_at'];
    DateTime createdAt;
    if (createdRaw is String) {
      createdAt = DateTime.tryParse(createdRaw)?.toLocal() ?? DateTime.now();
    } else {
      createdAt = DateTime.now();
    }

    final id = json['request_id'] as String? ??
        'local-${DateTime.now().millisecondsSinceEpoch}';

    return PromptModel(
      id: id,
      originalPrompt: json['original_prompt'] as String? ?? '',
      refinedPrompt: json['refined_prompt'] as String? ?? '',
      createdAt: createdAt,
      style: json['style'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'original_prompt': originalPrompt,
      'refined_prompt': refinedPrompt,
      'created_at': createdAt.toIso8601String(),
      'style': style,
    };
  }
}
