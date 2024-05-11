abstract class PrebookDetailsEvent {
  const PrebookDetailsEvent();
}

class GetPrebookDetails extends PrebookDetailsEvent {
  final String parkingSpaceId;
  GetPrebookDetails({required this.parkingSpaceId});
}
