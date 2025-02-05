import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:parkochi/blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import 'package:parkochi/blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';
import '../../../../../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../../../../../blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import '../../../../../models/get_vehicledetails_model.dart';
import '../widgets/drop_down.dart';
import '../widgets/vehicle_number_textfield.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ChangeVehicleDetailsWidget extends StatefulWidget {
  final VehicleResponse? vehicleDetailsApiResponse;
  final GlobalKey<FormState> formKey;
  final Function onSelectVehicle;
  final Function onDeselectVehicle;
  final Function onSelectVehicleSave;
  final Function onDeselectVehicleSave;


  ChangeVehicleDetailsWidget({
    Key? key,
    this.vehicleDetailsApiResponse,
    required this.formKey,
    required this.onSelectVehicle,
    required this.onDeselectVehicle,
    required this.onSelectVehicleSave,
    required this.onDeselectVehicleSave,
  }) : super(key: key);

  @override
  _ChangeVehicleDetailsWidgetState createState() => _ChangeVehicleDetailsWidgetState();
}

class _ChangeVehicleDetailsWidgetState extends State<ChangeVehicleDetailsWidget> {
  int selectedVehicleIndex = -1;
  bool showBottomWidget = false;
  bool resetValue = false;
  late TextEditingController controller1;
  late TextEditingController controller2;
  late TextEditingController controller3;

  @override
  void initState() {
    super.initState();
    controller1 = TextEditingController();
    controller2 = TextEditingController();
    controller3 = TextEditingController();


    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.vehicleDetailsApiResponse?.vehicles.isEmpty ?? true) {
        setState(() {
          widget.onDeselectVehicle();
          widget.onSelectVehicleSave();
          showBottomWidget = true;
        });
      }
    });
  }

  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();
    controller3.dispose();
    super.dispose();
  }

  void resetFields() {
    controller1.clear();
    controller2.clear();
    controller3.clear();
    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehType(null));
    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSegment(null));
  }


  @override
  Widget build(BuildContext context) {
    var currentLocale = Localizations.localeOf(context);
    RemoteSaveVehicleDetailsBloc saveVehDetailsBloc = BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);

    return Column(
      children: [
        const SizedBox(height: 10),
        if (widget.vehicleDetailsApiResponse?.vehicles.isNotEmpty ?? false)
          Center(
            child: Text(
              AppLocalizations.of(context)!.vehSel,
              style: TextStyle(
                fontFamily: 'Segoe UI',
                color: Theme.of(context).secondaryHeaderColor,
              ),
            ),
          ),
        RawScrollbar(
          minThumbLength: 0.5,
          mainAxisMargin: 4,
          thumbColor: Colors.grey,
          radius: Radius.circular(4),
          thickness: 3,
          controller: ScrollController(),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(
                widget.vehicleDetailsApiResponse!.vehicles.length,
                    (index) {
                  final vehicle = widget.vehicleDetailsApiResponse!.vehicles[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 0, left: 14),
                    child: Column(
                      children: [
                        const SizedBox(height: 5),
                        GFButton(
                          onPressed: () {
                            widget.onSelectVehicle();
                            widget.onSelectVehicleSave();
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisEdit(1));
                            context.read<RemoteDeleteVehicleDetailsBloc>().add(OnChangeId(vehicle.id));
                            context.read<RemoteGetVehicleDetailsBloc>().add(const getVehicleDetails());
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehType(vehicle.vehicleType));
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSegment(vehicle.segment));
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeIsPrimary(vehicle.isPrimary));
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisOwner(vehicle.isOwner));
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehNo(vehicle.vehicleNo));
                            context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSaveId(vehicle.id));

                            setState(() {
                              showBottomWidget = true;
                              controller1.text = vehicle.vehicleNo ?? '';
                              controller2.text = vehicle.vehicleNo?.substring(4, 5) ?? '';
                              controller3.text = vehicle.vehicleNo?.substring(5) ?? '';
                              selectedVehicleIndex = index;
                            });
                          },
                          text: vehicle.vehicleNo?.toUpperCase() ?? '',
                          textStyle: TextStyle(
                            fontFamily: 'Montserrat',
                            color: selectedVehicleIndex == index
                                ? Colors.white
                                : Theme.of(context).buttonTheme.colorScheme!.primary,
                          ),
                          shape: GFButtonShape.pills,
                          type: selectedVehicleIndex == index ? GFButtonType.solid : GFButtonType.outline,
                          borderShape: StadiumBorder(
                            side: BorderSide(
                              color: selectedVehicleIndex == index
                                  ? Theme.of(context).buttonTheme.colorScheme!.primary
                                  : Theme.of(context).buttonTheme.colorScheme?.background as Color,
                            ),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          color: selectedVehicleIndex == index
                              ? Theme.of(context).buttonTheme.colorScheme!.primary
                              : Theme.of(context).scaffoldBackgroundColor,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        if (widget.vehicleDetailsApiResponse?.vehicles.isNotEmpty ?? false)
          InkWell(
            highlightColor: Colors.grey,
            splashColor: Colors.grey,
            onTap: () {
              widget.onDeselectVehicle();
              widget.onSelectVehicleSave();
              context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSaveId(0));

              resetFields();
              // context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehType(null));
              // context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSegment(null));


              setState(() {

                controller1.clear();
                controller2.clear();
                controller3.clear();
                selectedVehicleIndex = -1;
                showBottomWidget = true;
                resetValue = true;
              });
            },
            child: Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    color: Theme.of(context).splashColor,
                    onPressed: () {
                      widget.onDeselectVehicle();
                      widget.onSelectVehicleSave();
                      context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSaveId(0));
                      resetFields();

                      // context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehType(null));
                      // context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSegment(null));
                      context.read<RemoteGetVehicleDetailsBloc>().add(const getVehicleDetails());

                      setState(() {
                        controller1.clear();
                        controller2.clear();
                        controller3.clear();
                        selectedVehicleIndex = -1;
                        showBottomWidget = true;
                        resetValue = true;
                      });
                    },
                    icon: const Icon(Icons.add),
                  ),
                  Text(
                    AppLocalizations.of(context)!.addVehicle,
                    style: TextStyle(
                      fontFamily: 'Segoe UI',
                      fontSize: currentLocale.languageCode == 'ta'
                          ? 11
                          : currentLocale.languageCode == 'ml'
                          ? 12
                          : currentLocale.languageCode == 'hi'
                          ? 14.0
                          : 14.0,
                      color: Theme.of(context).indicatorColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (showBottomWidget) buildBottomWidget(saveVehDetailsBloc),
      ],
    );
  }

  Widget buildBottomWidget(RemoteSaveVehicleDetailsBloc saveVehDetailsBloc) {
    final screenWidth = MediaQuery.of(context).size.width;

    var vehicleType = [AppLocalizations.of(context)!.vehSelType, 'Car'];
    var vehicleSegment = [
      AppLocalizations.of(context)!.vehSeg,
      'Hatchback',
      'SUV',
      'Sedan',
    ];

    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                child: RoundedDropdownField(
                  items: vehicleType,
                  defaultValue: resetValue,
                  value: saveVehDetailsBloc.vehtype ?? vehicleType[0],
                  labelText: AppLocalizations.of(context)!.vehSelType,
                  hintText: AppLocalizations.of(context)!.select,
                  onChanged: (newValue) {
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehType(newValue));
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty || value == AppLocalizations.of(context)!.vehSelType) {
                      return AppLocalizations.of(context)!.vehSelType;
                    }
                    return null;
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.fromLTRB(15, 10, 15, 5),
                child: RoundedDropdownField(
                  items: vehicleSegment,
                  defaultValue: resetValue,
                  value: saveVehDetailsBloc.segment ?? vehicleSegment[0],
                  labelText: AppLocalizations.of(context)!.seg,
                  hintText: AppLocalizations.of(context)!.select,
                  validator: (value) {
                    if (value == null || value.isEmpty || value == AppLocalizations.of(context)!.vehSeg) {
                      return AppLocalizations.of(context)!.plVehSeg;
                    }
                    return null;
                  },
                  onChanged: (newValue) {
                    context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSegment(newValue));
                  },
                ),
              ),
              const SizedBox(height: 20),
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.fromLTRB(15, 0, screenWidth * 0.1, 0),
                    child: VehicleNumberTextField(
                      controller1: controller1,
                      controller2: controller2,
                      controller3: controller3,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Text(
                  AppLocalizations.of(context)!.setDef,
                  style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500),
                ),
              ),
              const Spacer(),
              SwitchExample(
                defaultValue: (selectedVehicleIndex != -1 &&
                    widget.vehicleDetailsApiResponse?.vehicles[selectedVehicleIndex].isPrimary == 1)
                    ? true
                    : false,
                onChanged: (value) {
                  context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeIsPrimary(value ? 1 : 0));
                },
              ),
              Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: SizedBox(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Column(
            children: [
              const SizedBox(height: 10),
              Text(
                AppLocalizations.of(context)!.own,
                style: TextStyle(fontFamily: 'Montserrat'),
              ),
              const SizedBox(height: 10),
              ToggleSwitch(
                customTextStyles: [TextStyle(fontFamily: 'Montserrat'), TextStyle(fontFamily: 'Montserrat')],
                initialLabelIndex: saveVehDetailsBloc.isowner,
                minWidth: 90.0,
                cornerRadius: 20.0,
                activeBgColors: [
                  [Theme.of(context).buttonTheme.colorScheme!.primary],
                  [Theme.of(context).buttonTheme.colorScheme!.primary],
                ],
                activeFgColor: booking_white,
                inactiveBgColor: booking_grey,
                inactiveFgColor: booking_white,
                totalSwitches: 2,
                labels: [
                  AppLocalizations.of(context)!.smallNo,
                  AppLocalizations.of(context)!.smallYes,
                ],
                radiusStyle: true,
                onToggle: (index) {
                  context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisOwner(index == 0 ? 1 : 0));
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }
}
