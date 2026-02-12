import 'package:json_annotation/json_annotation.dart';

part 'silver_model.g.dart';

@JsonSerializable()
class SilverModel {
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

  SilverModel({
    this.name,
    this.price,
    this.symbol,
    this.updatedAt,
    this.updatedAtReadable,
  });

  factory SilverModel.fromJson(Map<String, dynamic> json) {
    return _$SilverModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$SilverModelToJson(this);
  }
}
