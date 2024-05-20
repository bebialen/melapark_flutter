import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';

import '../../../../../blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';

class VehicleNumberTextField extends StatelessWidget {
  final TextEditingController controller1;
  final TextEditingController controller2;
  final TextEditingController controller3;

  const VehicleNumberTextField({
    Key? key,
    required this.controller1,
    required this.controller2,
    required this.controller3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RemoteSaveVehicleDetailsBloc _saveVehicleDetailsBloc = BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);
    final _formKey = GlobalKey<FormState>();

    return BlocBuilder<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.fromLTRB(0, 0, 165, 10),
                child: Text('Vehicle Number'),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      onChanged: (val) {
                        context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo(val));
                      },
                      controller: controller1,
                      maxLength: 4,
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: booking_grey200,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: background_black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: booking_green),
                        ),
                      ),
                      validator: (value) {
                        if (_saveVehicleDetailsBloc.vehno!=null && _saveVehicleDetailsBloc.vehno!='') {
                          return 'Form 1 cannot be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      onChanged: (val) {
                        context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo2(val));
                      },
                      controller: controller2,
                      maxLength: 2,
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: booking_grey200,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: background_black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: green),
                        ),
                      ),
                      validator: (value) {
                        if (_saveVehicleDetailsBloc.vehno2!=null && _saveVehicleDetailsBloc.vehno!='') {
                          // print('it Works');
                          return null;

                        }
                        return 'Form 2 cannot be empty';
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      onChanged: (val) {
                        context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo3(val));
                      },
                      controller: controller3,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      decoration: InputDecoration(
                        filled: true,
                        counterText: '',
                        fillColor: booking_grey200,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: background_black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: green_light),
                        ),
                      ),
                      validator: (value) {
                        if (_saveVehicleDetailsBloc.vehno3!=null && _saveVehicleDetailsBloc.vehno!='') {
                          return 'Form 3 cannot be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
