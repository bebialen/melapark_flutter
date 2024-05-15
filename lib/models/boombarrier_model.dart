import 'boombarrier_model.dart';

class BoomBarrierModel{
  String token;
  String bookingId;

  BoomBarrierModel({required this.token,required this.bookingId});

  factory BoomBarrierModel.fromJson(Map<String, dynamic> json) {
    return BoomBarrierModel(
      token: json['token'],
      bookingId: json['bookingid'],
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

  factory BoomBarrierApiResponse.fromJson(Map<String, dynamic> json) {
    return BoomBarrierApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<BoomBarrierModel> get BoomBarrierModel {
    final List<dynamic> detailsJson = response[1];
    return detailsJson.map((json) => BoomBarrierModel.fromJson(json)).toList();
  }
}

