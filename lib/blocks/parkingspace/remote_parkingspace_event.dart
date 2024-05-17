abstract class RemoteParkingspacesEvent {
  const RemoteParkingspacesEvent();
}

class GetParkingspaces extends RemoteParkingspacesEvent {
  final String lat;
  final String lng;
  const GetParkingspaces(this.lat, this.lng);
}
