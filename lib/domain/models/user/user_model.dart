import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String publicKey,
    required String displayName,
    String? cryptoAddress,
    String? profilePicture,
    required String defaultCurrency,
  }) = _UserModel;
}
