import 'package:equatable/equatable.dart';

/// A titled block of recommendation bullet points.
///
/// [ordered] switches the bullets between a numbered list (heart "For
/// individuals who…") and plain dot bullets (the lungs/immune blocks).
class RecommendationBlock extends Equatable {
  const RecommendationBlock({
    required this.title,
    required this.bullets,
    this.ordered = false,
  });

  final String title;
  final List<String> bullets;
  final bool ordered;

  factory RecommendationBlock.fromJson(Map<String, dynamic> json) {
    return RecommendationBlock(
      title: json['title'] as String? ?? '',
      ordered: json['ordered'] as bool? ?? false,
      bullets: (json['bullets'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic e) => e as String)
          .toList(growable: false),
    );
  }

  @override
  List<Object?> get props => <Object?>[title, bullets, ordered];
}
