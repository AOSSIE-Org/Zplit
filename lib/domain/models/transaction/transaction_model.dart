import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zplit/core/database/tables/transactions_table.dart';

part 'transaction_model.freezed.dart';

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    required String fromUserPublicKey,
    required String toUserPublicKey,
    required BigInt amount,
    required String currency,
    required TransactionStatus status,
    String? description,
    String? tag,
    required DateTime createdAt,
    String? senderSignature,
    String? receiverSignature,
  }) = _TransactionModel;
}
