import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../../core/constants/constants.dart';
import 'package:winpark/features/booking/data/models/parkingspace.dart';
part 'parkingspace_api_service.g.dart';

@RestApi(baseUrl:parkingspaceAPIBaseUrl)
abstract class ParkingspaceAPIService {
  factory ParkingspaceAPIService(Dio dio) = _ParkingspaceAPIService;

@GET('/usr_getdashboarddetails')
  Future<HttpResponse<List<ParkingspaceModel>>> getParkingspace({
    @Query("token") String ? token,
    @Query("lat") String ? lat,
    @Query("lng") String ? lng,
    });
}