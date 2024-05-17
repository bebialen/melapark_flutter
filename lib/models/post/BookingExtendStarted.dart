class BookingExtendStartedModel {
  final int? paymentid;

  BookingExtendStartedModel({
    this.paymentid,
  });

  // Factory constructor to create an instance from a JSON object
  factory BookingExtendStartedModel.fromJson(Map<String, dynamic> json) {
    return BookingExtendStartedModel(
      paymentid: json['paymentid'] as int?,
    );
  }

  // Method to convert the model instance to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'paymentid': paymentid,
    };
  }
}

class BookingExtendStartedApiResponse {
  final bool status;
  final int logCode;
  final List<dynamic> response;

  BookingExtendStartedApiResponse({
    required this.status,
    required this.response,
    required this.logCode,
  });

  factory BookingExtendStartedApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingExtendStartedApiResponse(
      status: json['Status'],
      logCode: (json['Response'][0][0]['_logcode']),
      response: List<dynamic>.from(json['Response']
      ),
    );
  }

  BookingExtendStartedModel? get BookingExtendStartedData {
    final dynamic value = response[1][0];
    print('value in model ${value}');
    if (value == null) {
      return null;
    } else {
      return BookingExtendStartedModel.fromJson(value);
    }
  }

}
