import 'package:evently/models/user_model.dart';
import 'package:flutter/material.dart';

class CurrentAuthProvider extends ChangeNotifier {
  UserModel? userModel;
  setCurrentUser(UserModel user) {
    userModel = user;
    notifyListeners();
  }

  void removeFavEvent(String id) {
    userModel?.favEvents?.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
