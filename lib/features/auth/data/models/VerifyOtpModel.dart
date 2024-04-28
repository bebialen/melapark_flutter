class VerifyOtpModel {
  VerifyOtpModel({
      this.status, 
      this.response,});

  VerifyOtpModel.fromJson(dynamic json) {
    status = json['Status'];
    if (json['Response'] != null) {
      response = [];
      json['Response'].forEach((v) {
        response?.add(Response.fromJson(v) as List<Response>);
      });
    }
  }
  bool? status;
  List<List<Response>>? response;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Status'] = status;
    if (response != null) {
      map['Response'] = response?.map((v) => v.toList());
    }
    return map;
  }

}

class Response {
  Response({
      this.logcode, 
      this.logmsg,});

  Response.fromJson(dynamic json) {
    logcode = json['_logcode'];
    logmsg = json['_logmsg'];
  }
  int? logcode;
  String? logmsg;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_logcode'] = logcode;
    map['_logmsg'] = logmsg;
    return map;
  }

}