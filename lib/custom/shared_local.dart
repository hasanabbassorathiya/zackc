import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class SharedLocal {
  //Get  Facelock Status

  Future<bool> readFaceLockStatus() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("faceLockStatus") ?? false;
  }

  //Write  Facelock Status

  Future<void> storeFaceLockStatus(bool status) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("faceLockStatus", status);
    log("******* Face lock ==> ${prefs.getBool("faceLockStatus")} ***********");
  }

  //Get  FingerPrint Status

  Future<bool> readFingerPrintStatus() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("fingerPrintStatus") ?? false;
  }

  //Write  FingerPrint Status

  Future<void> storeFingerPrintStatus(bool status) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("fingerPrintStatus", status);
    log("******* Finger Print status ==> ${prefs.getBool("fingerPrintStatus")} ***********");
  }

  Future<void> getLoginData(String email, String username) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("email", email);
    prefs.setString("username", username);
    log("Log in data added successfully");
  }

  Future<String> getEmailID() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString("email") ?? '';
  }

  Future<String> getUserName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString("username") ?? '';
  }

  Future<int> getTimerValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getInt("lockTime") ?? 3600;
  }

  Future<void> storeTimerString(int value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt("lockTime", value);
    log("*******Timer String ==> ${prefs.getInt("lockTime")} ***********");
  }
}
