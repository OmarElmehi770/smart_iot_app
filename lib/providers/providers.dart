import 'package:flutter_riverpod/flutter_riverpod.dart';

class recievedNotifier extends StateNotifier<String>{
  recievedNotifier(): super(''); //initial value
}

final recievedProvider=StateNotifierProvider<recievedNotifier,String>((ref){
  return recievedNotifier();
});