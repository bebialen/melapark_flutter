import 'log_code_model.dart';

class VerifyOtpModel {
  VerifyOtpModel({
    required this.status,
    required this.response,
    required this.logCode,
  });

  final bool? status;
  final List<Response> response;
  final int logCode;

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpModel(
      status: json["Status"],
      logCode: (json['Response'][0][0]['_logcode']),
      response: json["Response"] == null
          ? []
          : List<Response>.from(json["Response"]!.map((x) => x)),
    );
  }
}

class Response {
  Response({
    required this.logcode,
    required this.logmsg,
    required this.token,
  });

  final int? logcode;
  final String? logmsg;
  final String? token;

  factory Response.fromJson(Map<String, dynamic> json) {
    return Response(
      logcode: json["_logcode"],
      logmsg: json["_logmsg"],
      token: json["_token"],
    );
  }
}

class AdditionalResponse {
  AdditionalResponse({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  final int? fieldCount;
  final int? affectedRows;
  final int? insertId;
  final int? serverStatus;
  final int? warningCount;
  final String? message;
  final bool? protocol41;
  final int? changedRows;

  factory AdditionalResponse.fromJson(Map<String, dynamic> json) {
    return AdditionalResponse(
      fieldCount: json["fieldCount"],
      affectedRows: json["affectedRows"],
      insertId: json["insertId"],
      serverStatus: json["serverStatus"],
      warningCount: json["warningCount"],
      message: json["message"],
      protocol41: json["protocol41"],
      changedRows: json["changedRows"],
    );
  }
}
