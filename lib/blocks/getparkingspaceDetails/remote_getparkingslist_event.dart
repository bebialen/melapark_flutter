abstract class RemoteGetParkingsListEvent {
  const RemoteGetParkingsListEvent();
}

class GetParkingsList extends RemoteGetParkingsListEvent {

  final String token;
  final String lat;
  final String lng;
  final String orgId;

  const GetParkingsList(this.token,this.lat,this.lng,this.orgId);
}