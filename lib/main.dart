import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'db/db.dart';
import 'page.dart';

// ポイント
// a. openDatabaseした変数を（クラスのプロパティとして）使い続ける
// b. データベースから取得したデータを表示するためにFutureProviderを設置

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await data.initDatabase(); // dataインスタンスのdbプロパティが設定される
  runApp(
    ProviderScope(
      child:  const MyApp()
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}
