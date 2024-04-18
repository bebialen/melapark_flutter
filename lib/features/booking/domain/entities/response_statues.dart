import 'package:equatable/equatable.dart';

class ResponseStatusEntity extends Equatable {
  final bool status;

  const ResponseStatusEntity({required this.status});

  @override
  List<Object?> get props => [status];
}
