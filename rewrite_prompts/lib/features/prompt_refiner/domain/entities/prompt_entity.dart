class PromptEntity {
  final String id;
  final String originalPrompt;
  final String refinedPrompt;
  final DateTime createdAt;
  final String? style;

  PromptEntity({
    required this.id,
    required this.originalPrompt,
    required this.refinedPrompt,
    required this.createdAt,
    this.style,
  });

  PromptEntity copyWith({
    String? id,
    String? originalPrompt,
    String? refinedPrompt,
    DateTime? createdAt,
    String? style,
  }) {
    return PromptEntity(
      id: id ?? this.id,
      originalPrompt: originalPrompt ?? this.originalPrompt,
      refinedPrompt: refinedPrompt ?? this.refinedPrompt,
      createdAt: createdAt ?? this.createdAt,
      style: style ?? this.style,
    );
  }
}