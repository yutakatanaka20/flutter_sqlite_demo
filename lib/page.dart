import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'db/db.dart';
import 'provider/counter.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Flutter Demo Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            // ↓Consumerの中ではFutureProviderを参照するのに必要なWidgetRefが使える
            Consumer(
              builder: (context, ref, child) {
                final provider = ref.watch(futureProvider); // 参照
                return provider.when(
                  loading: () => CircularProgressIndicator(),
                  data: (config) => Text(
                    config, // configには取得できたデータが後から入る
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  error: (err, stack) => Text('$err'),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Consumer(
        builder: (context, ref, child) => FloatingActionButton(
          onPressed: () async {
            // dataインスタンスのupdateValueメソッドを使って押した回数を+1する
            await data.updateValue();
            // FutureProviderを再構築
            ref.invalidate(futureProvider);
          },
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        )
      )
    );
  }
}
