abstract class RemoteGetParkingsListEvent {
  const RemoteGetParkingsListEvent();
}

class GetParkingsList extends RemoteGetParkingsListEvent {
  final String lat;
  final String lng;
  final String orgId;

  const GetParkingsList(this.lat, this.lng, this.orgId);
}
