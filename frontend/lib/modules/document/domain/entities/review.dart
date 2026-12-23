import 'package:json_annotation/json_annotation.dart';
part 'review.g.dart';

@JsonSerializable()
class Review {
  final String? status;
  final String? reviewedBy;

  Review({
    this.status,
    this.reviewedBy,
  });

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}
