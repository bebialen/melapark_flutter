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
