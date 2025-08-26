import 'package:shared_preferences/shared_preferences.dart';

class SharedPreference {
  SharedPreferences? _sharedPreferences;

  Future<SharedPreferences?> getSingleInstance()async {
    if(_sharedPreferences==null){
      _sharedPreferences =
          await SharedPreferences.getInstance();
      return _sharedPreferences;

    }
    return _sharedPreferences;
  }

}