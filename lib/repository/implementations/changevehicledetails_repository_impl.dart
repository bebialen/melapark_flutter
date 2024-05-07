// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:winpark/core/constants/notificationconstants.dart';
// import 'package:winpark/core/resources/data_state.dart';
// import 'package:winpark/data_sources/bookings_api_service.dart';
// import 'package:winpark/models/post/ChangeVehicleDetailsResponseModel.dart';
// import '../../models/get_vehicledetails_model.dart';
// import '../changevehicledetails_repository.dart';
//
// class ChangeVehicleDetailsRepositoryImpl
//     implements ChangeVehicleDetailsRepository {
//   final BookingsService _ChangeVehicleDetailsApiService;
//   Map<String, dynamic> requestBody = {
//     "token": Token,
//     // "fullname": nameController.text,
//     // "imgurl": pickedImageFile,
//     // "email": emailController.text,
//     // "address": "random one",
//   };
//   ChangeVehicleDetailsRepositoryImpl(this._ChangeVehicleDetailsApiService);
//   @override
//   Future<DataState<ChangeVehicleDetailsResponse>> changeVehicleDetails() async {
//     try {
//       final httpResponse =
//           await _ChangeVehicleDetailsApiService.saveVehicleDetails(requestBody);
//       if (httpResponse.response.statusCode == HttpStatus.ok) {
//         return DataSuccess(httpResponse.data as ChangeVehicleDetailsResponse);
//       } else {
//         return DataFailed(DioException(
//             error: httpResponse.response.statusMessage,
//             requestOptions: httpResponse.response.requestOptions,
//             response: httpResponse.response,
//             type: DioExceptionType.badResponse));
//       }
//     } on DioException catch (e) {
//       return DataFailed(e);
//     }
//   }
// }
//
//
//
//
//
//
//
//
//
//
