import 'package:get/get.dart';

class SessionManager extends GetxService {
  final _userId = Rxn<int>();
  final _userName = Rxn<String>();
  final _userRole = Rxn<String>();

  int? get userId => _userId.value;
  String? get userName => _userName.value;
  String? get userRole => _userRole.value;

  bool get isLoggedIn => _userId.value != null;

  Future<void> login(int id, String name, String role) async {
    _userId.value = id;
    _userName.value = name;
    _userRole.value = role;
  }

  void logout() {
    _userId.value = null;
    _userName.value = null;
    _userRole.value = null;
  }
}
