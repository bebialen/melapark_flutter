import 'package:flutter_bloc/flutter_bloc.dart';

enum SwitchEvent { Toggle }

class MapSwitchBloc extends Bloc<SwitchEvent, bool> {
  MapSwitchBloc(bool initialState) : super(initialState) {
    on<SwitchEvent>((event, emit) {
      if (event == SwitchEvent.Toggle) {
        emit(!state); // Toggle the current state
      }
    });
  }
}
