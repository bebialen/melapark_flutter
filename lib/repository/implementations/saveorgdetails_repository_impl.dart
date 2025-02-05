import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/models/post/saveOrgDetailsModel.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';
import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../saveorgdetails_repository.dart';

class SaveOrgDetailsRepositoryImpl implements SaveOrgDetailsRepository {
  final BookingsService _SaveOrgDetailsApiService;

  SaveOrgDetailsRepositoryImpl(this._SaveOrgDetailsApiService);
  @override
  Future<DataState<SaveOrgDetailsApiResponse>> saveOrgDetails(String? orgid,
      String? email, String? empid, int? compid, int? edit, int? id) async {
    final token = await SharedPreferencesHelper.getLoginToken();
    try {
      final httpResponse = await _SaveOrgDetailsApiService.saveOrgDetails(
          token: token,
          orgid: orgid,
          email: email,
          empid: empid,
          compid: compid,
          edit: edit,
          id: id);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
