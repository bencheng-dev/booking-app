import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_models.freezed.dart';
part 'owner_models.g.dart';

@freezed
abstract class ClosedDate with _$ClosedDate {
  const factory ClosedDate({required String date, required String reason}) = _ClosedDate;

  factory ClosedDate.fromJson(Map<String, dynamic> json) => _$ClosedDateFromJson(json);
}

/// What the owner edits in the shop form.
@freezed
abstract class ShopInput with _$ShopInput {
  const factory ShopInput({
    required String name,
    required String description,
    required String address,
    required String phone,
    required String timezone,
    required int slotMinutes,
  }) = _ShopInput;

  factory ShopInput.fromJson(Map<String, dynamic> json) => _$ShopInputFromJson(json);
}
