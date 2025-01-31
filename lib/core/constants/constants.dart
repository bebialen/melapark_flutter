import 'package:flutter_dotenv/flutter_dotenv.dart';

const String countryQuery = 'us';
const String categoryQuery = 'general';
const String termsNConditionBaseUrl = 'https://elvicto.in';
const String termsNConditions =
    '$termsNConditionBaseUrl/privacy_policy/privacy_policy.html';
const String appTitle = 'Elvicto Winpark';
const String elvictoBaseUrl = 'https://pubapi.winpark.elvicto.in';
//const String elvictoBaseUrl = 'http://13.127.162.249:7713';

String get razorpayapikey => dotenv.env['RAZORPAY_API_KEY'] ?? '';
String get razorpaysecretkey => dotenv.env['RAZORPAY_SECRET_KEY'] ?? '';
String get mapApiKey => dotenv.env['MAP_API_KEY'] ?? '';



