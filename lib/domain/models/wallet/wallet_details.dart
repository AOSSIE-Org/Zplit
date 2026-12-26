import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_details.freezed.dart';

@freezed
abstract class WalletDetails with _$WalletDetails {
  const factory WalletDetails({required String address}) = _WalletDetails;
}
