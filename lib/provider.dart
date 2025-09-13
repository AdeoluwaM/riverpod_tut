import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database.dart';
import 'package:state_notifier/state_notifier.dart';

// get user state for the app
final userProvider = FutureProvider<String>((ref) async {
  return ref.read(databaseProvider).getUserData();
});

// counter state notifier for the app
final counterController = StateNotifierProvider<CounterNotifier, int>((ref) => CounterNotifier());

class CounterNotifier extends StateNotifier<int>{
  CounterNotifier() : super(0);

  void add () {
    state = state + 1;
  }

  void subtract () {
    state = state - 1;
  }
}


final counterAsyncController = StateNotifierProvider<CounterAsyncNotifier, AsyncValue<int>>((ref) => CounterAsyncNotifier());

class CounterAsyncNotifier extends StateNotifier<AsyncValue<int>>{
  CounterAsyncNotifier() : super(AsyncValue.data(0));

  void add () {
    state.whenData((value) {state = AsyncValue.data(value + 1);});
  }

  void subtract () {
    state.whenData((value) {state = AsyncValue.data(value - 1);});
  }
}