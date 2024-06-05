import 'post/log_code_model.dart';

class BoomBarrierModel {
  String token;
  String bookingId;

  BoomBarrierModel({
    required this.token,
    required this.bookingId,
  });

  factory BoomBarrierModel.fromJson(Map<String, dynamic> json) {
    return BoomBarrierModel(
      token: json['token'],
      bookingId: json['bookingid'], // Corrected key
    );
  }
}

class BoomBarrierApiResponse {
  final bool status;
  final List<dynamic> response;

  BoomBarrierApiResponse({
    required this.status,
    required this.response,
  });

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  factory BoomBarrierApiResponse.fromJson(Map<String, dynamic> json) {
    return BoomBarrierApiResponse(
      status: json['status'], // Corrected key
      response: List<dynamic>.from(json['response']), // Corrected key
    );
  }

  List<BoomBarrierModel> getBoomBarrierModels() {
    // Renamed method to avoid conflicts
    final List<dynamic> detailsJson = response;
    return detailsJson.map((json) => BoomBarrierModel.fromJson(json)).toList();
  }
}
