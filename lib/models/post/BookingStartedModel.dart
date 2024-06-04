import 'log_code_model.dart';

class BookingStartedModel {
  final int? paymentid;
  final String? bookingid;

  BookingStartedModel({
    this.paymentid,
    this.bookingid,
  });

  // Factory constructor to create an instance from a JSON object
  factory BookingStartedModel.fromJson(Map<String, dynamic> json) {
    return BookingStartedModel(
      paymentid: json['paymentid'] as int?,
      bookingid: json['_bookingid'] as String?,
    );
  }

  // Method to convert the model instance to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'paymentid': paymentid,
      '_bookingid': bookingid,
    };
  }
}

class BookingStartedApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingStartedApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingStartedApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingStartedApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  BookingStartedModel? get bookingStartedData {
    final dynamic value = response[1][0];
    print('value in model ${value}');
    if (value == null) {
      return null;
    } else {
      return BookingStartedModel.fromJson(value);
    }
  }
}
