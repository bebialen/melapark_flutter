import '../../models/bookings.dart';

import './../../../../../core/constants/constants.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'bookings_api_service.g.dart';



@RestApi(baseUrl: parkingspaceAPIBaseUrl)
abstract class BookingsService {
  factory BookingsService(Dio dio) = _BookingsService;

  @GET('/api/usr_getcurbooking')
  Future<HttpResponse<List<BookingsModel>>> getCurrentBookings({
    @Query("token") String? token,
   //implementing query parameters
  });
}
