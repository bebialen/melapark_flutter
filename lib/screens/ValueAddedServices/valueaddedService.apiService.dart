import 'package:dio'
    '/dio.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routeDetails.model.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routes.model.dart';
import 'package:retrofit/retrofit.dart';
part 'valueaddedService.apiService.g.dart';



const dummyUrl = "https://gtfs-elvicto.free.beeceptor.com";

@RestApi(baseUrl: dummyUrl)
abstract class VASService {
  factory VASService(Dio dio) = _VASService;

  @GET('/api/routes')
  Future<HttpResponse<List<RouteModel>>> getRoutes();
  @GET('/api/trips/Route_1/stops')
  Future<HttpResponse<RouteDetailsResponse>> getRouteDetails();

}
