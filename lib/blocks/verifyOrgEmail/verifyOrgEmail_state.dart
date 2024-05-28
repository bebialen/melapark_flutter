import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/notification_model.dart';
import 'package:winpark/models/verifyOrgEmail.dart';

abstract class RemoteVerifyOrgEmailState extends Equatable {
  final VerifyEmailModel? verifyOrgEmailApiResponse;
  final DioException? error;
  const RemoteVerifyOrgEmailState({this.verifyOrgEmailApiResponse, this.error});

  @override
  List<Object> get props => [verifyOrgEmailApiResponse!, error!];
}

class RemoteVerifyOrgEmailLoading extends RemoteVerifyOrgEmailState {
  const RemoteVerifyOrgEmailLoading();
}

class RemoteVerifyOrgEmailDone extends RemoteVerifyOrgEmailState {
  const RemoteVerifyOrgEmailDone(VerifyEmailModel verifyOrgEmail)
      : super(verifyOrgEmailApiResponse: verifyOrgEmail);
}

class RemoteVerifyOrgEmailError extends RemoteVerifyOrgEmailState {
  const RemoteVerifyOrgEmailError(DioException error) : super(error: error);
}
