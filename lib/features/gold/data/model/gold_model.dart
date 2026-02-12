import 'package:json_annotation/json_annotation.dart';

part 'gold_model.g.dart';

@JsonSerializable()
class GoldModel {
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "price")
  final double? price;
  @JsonKey(name: "symbol")
  final String? symbol;
  @JsonKey(name: "updatedAt")
  final String? updatedAt;
  @JsonKey(name: "updatedAtReadable")
  final String? updatedAtReadable;

  GoldModel({
    this.name,
    this.price,
    this.symbol,
    this.updatedAt,
    this.updatedAtReadable,
  });

  factory GoldModel.fromJson(Map<String, dynamic> json) {
    return _$GoldModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$GoldModelToJson(this);
  }
}
