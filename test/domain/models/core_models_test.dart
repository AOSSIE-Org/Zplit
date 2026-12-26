import 'package:flutter_test/flutter_test.dart';
import 'package:zplit/core/database/tables/transactions_table.dart';
import 'package:zplit/domain/models/balance/balance_model.dart';
import 'package:zplit/domain/models/group/group_model.dart';
import 'package:zplit/domain/models/transaction/transaction_model.dart';
import 'package:zplit/domain/models/user/user_model.dart';
import 'package:zplit/domain/models/wallet/wallet_details.dart';

void main() {
  test('UserModel copies nullable profile fields by value', () {
    const user = UserModel(
      publicKey: 'alice',
      displayName: 'Alice',
      defaultCurrency: 'INR',
      profilePicture: 'profile.png',
    );

    expect(user.copyWith(), user);
    expect(user.copyWith(profilePicture: null).profilePicture, isNull);
    expect(user.profilePicture, 'profile.png');
  });

  test('GroupModel compares members by value and exposes a read-only list', () {
    final group = GroupModel(id: 'group', name: 'Trip', users: ['alice']);

    expect(group.copyWith(users: ['alice']), group);
    expect(() => group.users.add('bob'), throwsUnsupportedError);
    expect(group.copyWith(users: ['bob']).users, ['bob']);
    expect(group.users, ['alice']);
  });

  test('TransactionModel retains BigInt amounts when changing status', () {
    final transaction = TransactionModel(
      id: 'transaction',
      fromUserPublicKey: 'alice',
      toUserPublicKey: 'bob',
      amount: BigInt.parse('9007199254740993'),
      currency: 'INR',
      status: TransactionStatus.unsigned,
      createdAt: DateTime.utc(2026),
    );

    final updated = transaction.copyWith(status: TransactionStatus.signed);

    expect(updated.amount, transaction.amount);
    expect(updated.status, TransactionStatus.signed);
    expect(transaction.status, TransactionStatus.unsigned);
  });

  test('BalanceModel copies balances without changing their currency', () {
    final balance = BalanceModel(
      userPublicKey: 'alice',
      netAmount: -100,
      currency: 'INR',
      updatedAt: DateTime.utc(2026),
    );

    expect(balance.copyWith(), balance);
    final updated = balance.copyWith(netAmount: 0);
    expect(updated.netAmount, 0);
    expect(updated.currency, 'INR');
  });

  test('WalletDetails compares and copies the public address by value', () {
    const wallet = WalletDetails(address: 'address');

    expect(wallet.copyWith(), wallet);
    expect(
      wallet.copyWith(address: 'another address').address,
      'another address',
    );
  });
}
