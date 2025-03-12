import 'package:flutter_dotenv/flutter_dotenv.dart';

const String countryQuery = 'us';
const String categoryQuery = 'general';
const String termsNConditionBaseUrl = 'https://csml.in';
const String termsNConditions =
    '$termsNConditionBaseUrl/privacy_policy/privacy_policy.html';
const String appTitle = 'Csml Parkochi';

const String elvictoBaseUrl = 'https://pubapi.winpark.elvicto.in';
// const String elvictoBaseUrl = 'http://65.1.43.170:7707';  //Url for encryption


String get razorpayapikey => dotenv.env['RAZORPAY_API_KEY'] ?? '';
String get razorpaysecretkey => dotenv.env['RAZORPAY_SECRET_KEY'] ?? '';
String get mapApiKey => dotenv.env['MAP_API_KEY'] ?? '';



