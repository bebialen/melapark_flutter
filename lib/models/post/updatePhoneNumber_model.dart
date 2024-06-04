//UpdatePhone Number

class UpdatePhoneNumberResponse {
  final bool status;
  final List<dynamic> response;

  UpdatePhoneNumberResponse({required this.status, required this.response});

  factory UpdatePhoneNumberResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePhoneNumberResponse(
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

  List<LogCode> get logCodes {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson.map((json) => LogCode.fromJson(json)).toList();
  }

  ServerStatus get serverStatus {
    final dynamic serverStatusJson = response[1];
    return ServerStatus.fromJson(serverStatusJson);
  }
}

class LogCode {
  final int logCode;
  final String logMsg;

  LogCode({required this.logCode, required this.logMsg});

  factory LogCode.fromJson(Map<String, dynamic> json) {
    return LogCode(
      logCode: json['_logcode'],
      logMsg: json['_logmsg'],
    );
  }
}

class ServerStatus {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  ServerStatus({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  factory ServerStatus.fromJson(Map<String, dynamic> json) {
    return ServerStatus(
      fieldCount: json['fieldCount'],
      affectedRows: json['affectedRows'],
      insertId: json['insertId'],
      serverStatus: json['serverStatus'],
      warningCount: json['warningCount'],
      message: json['message'],
      protocol41: json['protocol41'],
      changedRows: json['changedRows'],
    );
  }
}
