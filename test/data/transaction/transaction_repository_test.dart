import 'package:drift/drift.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zplit/core/database/app_database.dart';
import 'package:zplit/core/database/tables/transactions_table.dart';
import 'package:zplit/data/transaction/transaction_repository.dart';

import '../../core/databases/test_database.dart';

// Dummy signing key (the number 1), so acceptTransaction can sign in tests.
final _testPrivateKey = '0x${'1'.padLeft(64, '0')}';

void main() {
  group('TransactionRepositoryImpl', () {
    late AppDatabase db;
    late TransactionRepositoryImpl repo;

    setUp(() async {
      FlutterSecureStorage.setMockInitialValues({
        'evm_private_key': _testPrivateKey,
      });
      db = createTestDb();
      repo = TransactionRepositoryImpl(
        transactionsDao: db.transactionsDao,
        balancesDao: db.balancesDao,
      );
      for (final pk in ['pk_me', 'pk_friend']) {
        await db.usersDao.upsert(
          UsersTableCompanion(
            publicKey: Value(pk),
            displayName: Value(pk),
            defaultCurrency: const Value('INR'),
          ),
        );
      }
    });

    tearDown(() => db.close());

    Future<int?> friendBalance() async {
      final row = await db.balancesDao.getByPublicKeyAndCurrency(
        'pk_friend',
        'INR',
      );
      return row?.netAmount;
    }

    test('accepting the same transaction twice counts it once', () async {
      await repo.receiveIncoming(
        id: 'tx_1',
        fromUserPublicKey: 'pk_friend',
        toUserPublicKey: 'pk_me',
        amount: BigInt.from(100),
        currency: 'INR',
      );

      await repo.acceptTransaction(transactionId: 'tx_1');
      await repo.acceptTransaction(transactionId: 'tx_1');

      expect(await friendBalance(), 100);
    });

    test('a repeated "accepted" ack counts the transaction once', () async {
      await db.transactionsDao.insert(
        TransactionsTableCompanion(
          id: const Value('tx_1'),
          fromUserPublicKey: const Value('pk_me'),
          toUserPublicKey: const Value('pk_friend'),
          amount: Value(BigInt.from(100)),
          currency: const Value('INR'),
          status: const Value(TransactionStatus.unsigned),
        ),
      );

      for (var i = 0; i < 3; i++) {
        await repo.applyRemoteAck(transactionId: 'tx_1', outcome: 'accepted');
      }

      expect(await friendBalance(), -100);
    });
  });
}
