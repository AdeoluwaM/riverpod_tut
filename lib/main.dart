import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_simplified/provider.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Riverpod Simplified'),
        backgroundColor: Colors.indigo,
        elevation: 1,
      ),
      body: Center(
        child: ListView(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Text('Username'),
                Consumer(
                  builder: (context, ref, child) => ref
                      .watch(userProvider)
                      .when(
                        data: (String value) {
                          return Text(value);
                        },
                        error: (Object error, StackTrace stackTrace) {
                          return Text('Error');
                        },
                        loading: () =>
                            CircularProgressIndicator(color: Colors.indigo),
                      ),
                ),
                SizedBox(height: 100),
                // Text('Counter'),
                Consumer(
                  builder: (context, ref, child) {
                    return Text(
                      "Basic: " + ref.watch(counterController).toString(),
                    );
                  },
                ),
                SizedBox(height: 100),
                Text('Fake Database'),
                SizedBox(height: 100),
                Consumer(
                  builder: (context, ref, child) => ElevatedButton(
                    onPressed: () {
                      // context.read(counterController).add();
                      ref.read(counterController.notifier).add();
                    },
                    child: Text('Add'),
                  ),
                ),
                SizedBox(height: 10),
                Consumer(
                  builder: (context, ref, child) =>
                  ElevatedButton(
                    onLongPress: () {ref.read(counterController.notifier).add();},
                    onPressed: () {
                      ref.read(counterController.notifier).subtract();
                    },
                    child: Text('Subtract'),
                  ),
                ),
                SizedBox(height: 100),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
