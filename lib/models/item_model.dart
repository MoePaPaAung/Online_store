import 'package:json_annotation/json_annotation.dart';

part 'item_model.g.dart';

@JsonSerializable()
class ItemModel {
  final int? id;
  final List<String>? images;
  final double? price;
  final String? brand;
  final String? model;
  final String? category;
  final int? discountPercentage;

  ItemModel(
    this.id,
    this.images,
    this.price,
    this.brand,
    this.model,
    this.category,
    this.discountPercentage,
  );

  factory ItemModel.fromJson(Map<String, dynamic> json) => _$ItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$ItemModelToJson(this);
}
