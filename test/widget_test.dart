// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:parkochi/main.dart';
import 'package:parkochi/models/post/editProfileDetailsResponseModel.dart';

void main() {
  test('EditProfileDetailsResponseModel should parse from JSON correctly', () {
    final jsonString = '{"Status":true,"Response":[[{"_logcode":1050,"_logmsg":"profile saved successfully"}],{"fieldCount":0,"affectedRows":0,"insertId":0,"serverStatus":34,"warningCount":0,"message":"","protocol41":true,"changedRows":0}]}';
    final jsonData = jsonDecode(jsonString);

    final responseModel = EditProfileDetailsResponseModel.fromJson(jsonData);

    expect(responseModel.status, true);
    expect(responseModel.logCodes.length, 1);
    expect(responseModel.logCodes.first.logCode, 1050);
    expect(responseModel.logCodes.first.logMsg, "profile saved successfully");
    expect(responseModel.serverStatus.serverStatus, 34);
  });
}