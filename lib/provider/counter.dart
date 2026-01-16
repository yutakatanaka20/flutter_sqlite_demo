import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../db/db.dart';

// dataインスタンスのgetValueメソッドを使って押した回数データを取得したいが、
// getValueはFutureを返すので、表示するにはFutureProviderが必要

final futureProvider = FutureProvider<String>(
  (_) => data.getValue()
);
