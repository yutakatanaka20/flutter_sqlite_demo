import 'package:sqflite/sqflite.dart';

// 5. インスタンスを一個だけ作り、以降これを使い回していく
final data = _Data();

class _Data {
  _Data();

  // 1. このクラスはdbというプロパティを持つ
  // （ここでは宣言してるだけで値をまだ代入していない）
  late final Database db;

  // 2. この関数を呼び出すことでdbプロパティが設定される
  Future<void> initDatabase() async {
    db = await openDatabase('./database.db'); // dbプロパティを設定
    // テーブルを作る
    await db.execute(
      'CREATE TABLE IF NOT EXISTS Counter (id INTEGER PRIMARY KEY, value INTEGER);'
    );
    // 押した回数を記録するデータを登録
    await db.execute(
      'INSERT OR IGNORE INTO Counter VALUES (0, 0);'
    );
  }

  // 3. dbプロパティを使ってデータベースから押した回数データを取得
  Future<String> getValue() async {
    final value = await db.rawQuery(
      'SELECT value FROM Counter WHERE id = 0'
    );
    return value[0]['value'].toString();
  }

  // 4. dbプロパティを使ってデータを更新（押した回数を+1する）
  Future<void> updateValue() async {
    await db.execute('UPDATE Counter SET value = value + 1 WHERE id =0;');
  }
}
