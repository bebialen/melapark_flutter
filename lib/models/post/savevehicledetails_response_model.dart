//Save Vehicle details

import 'package:parkochi/models/post/log_code_model.dart';

class SaveVehicleDetailsResponse {
  final bool status;
  final List<dynamic> response;

  SaveVehicleDetailsResponse({required this.status, required this.response});

  factory SaveVehicleDetailsResponse.fromJson(Map<String, dynamic> json) {
    return SaveVehicleDetailsResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<LogCode> get logCodes {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson.map((json) => LogCode.fromJson(json)).toList();
  }

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  ServerStatus get serverStatus {
    final dynamic serverStatusJson = response[1];
    return ServerStatus.fromJson(serverStatusJson);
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

// class SaveVehicleDetailsResponse {
//   final bool status;
//   final List<dynamic> response;
//   // final ResponseDetails details;
//
//   SaveVehicleDetailsResponse({
//     required this.status,
//     required this.response,
//     // required this.details,
//   });
//
//   factory SaveVehicleDetailsResponse.fromJson(Map<String, dynamic> json) {
//     return SaveVehicleDetailsResponse(
//       status: json['Status'],
//       response: List<dynamic>.from(json['Response']),
//     );
//   }
//
//   List<Map<String, dynamic>> get logCodes {
//     return response[0];
//   }
// }

//delete vehicle details

// class DeleteVehicleDetailsResponse {
//   final bool status;
//   final List<dynamic> response;
//
//   // final ResponseDetails details;
//
//   DeleteVehicleDetailsResponse({
//     required this.status,
//     required this.response,
//     // required this.details,
//   });
//
//   factory DeleteVehicleDetailsResponse.fromJson(Map<String, dynamic> json) {
//     return DeleteVehicleDetailsResponse(
//       status: json['Status'],
//       response: List<dynamic>.from(json['Response']),
//       // details: ResponseDetails.fromJson(json['Response'].last),
//     );
//   }
//
//   List<LogCode> get logCodes {
//     final List<dynamic> logCodesJson = response[0];
//     return logCodesJson.map((json) => LogCode.fromJson(json)).toList();
//     // return response[0];
//   }
//
//   int get logCode {
//     final List<dynamic> logCodesJson = response[0];
//     return logCodesJson
//         .map((json) => LogCode.fromJson(json))
//         .toList()[0]
//         .logCode;
//   }
//
//   ServerStatus get serverStatus {
//     final dynamic serverStatusJson = response[1];
//     return ServerStatus.fromJson(serverStatusJson);
//   }
// }
//   class ServerStatus {
//   final int fieldCount;
//   final int affectedRows;
//   final int insertId;
//   final int serverStatus;
//   final int warningCount;
//   final String message;
//   final bool protocol41;
//   final int changedRows;
//
//   ServerStatus({
//   required this.fieldCount,
//   required this.affectedRows,
//   required this.insertId,
//   required this.serverStatus,
//   required this.warningCount,
//   required this.message,
//   required this.protocol41,
//   required this.changedRows,
//   });
//
//   factory ServerStatus.fromJson(Map<String, dynamic> json) {
//   return ServerStatus(
//   fieldCount: json['fieldCount'],
//   affectedRows: json['affectedRows'],
//   insertId: json['insertId'],
//   serverStatus: json['serverStatus'],
//   warningCount: json['warningCount'],
//   message: json['message'],
//   protocol41: json['protocol41'],
//   changedRows: json['changedRows'],
//   );
//   }
//
//
//   }
