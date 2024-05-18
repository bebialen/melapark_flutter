import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:winpark/models/getorgdetailsmodel.dart';
import '../../blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import '../../blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';
import '../../blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import '../../blocks/getorgdetails/remote_getorgdetails_event.dart';

import '../../blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import '../../blocks/saveorgdetails/remote_saveorgdetails_event.dart';
import '../../core/constants/Ui_Colors.dart';
import '../../models/booking_detail_model.dart';
import '../../models/getenterprisedetailsmodel.dart';
import 'package:getwidget/getwidget.dart';
import '../../core/constants/text_constants.dart';
import 'ClickTextFieldOrg.dart';

class EditOrgDetailsWidget extends StatefulWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;
  final GetEnterpriseDetailsResponse? getEnterpriseDetailsResponse;
  final BookingDetailsApiResponse? bookingDetailsApiResponse;
  const EditOrgDetailsWidget(
      {Key? key,
      this.bookingDetailsApiResponse,
      this.getOrgDetailsApiResponse,
      this.getEnterpriseDetailsResponse})
      : super(key: key);

  @override
  _EditOrgDetailsWidgetState createState() => _EditOrgDetailsWidgetState();
}

class _EditOrgDetailsWidgetState extends State<EditOrgDetailsWidget> {
  int selectedOrgIndex = 0;
  bool showAdditionalWidget = false;
  bool enableFields = false; // Initially, fields are disabled
  bool isEditing = false; // Flag to determine if we're editing or adding

  @override
  void initState() {
    super.initState();
    // Fetch organization details when the widget is initialized
    context.read<RemoteGetOrgDetailsBloc>().add(getOrgDetails());
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeEdit(1));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        const Text(
          selectOrg, // Add your text here
          style: TextStyle(
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(
              (widget.getOrgDetailsApiResponse?.orgDetails ?? []).length,
              (index) => GFButton(
                onPressed: () {
                  context.read<RemoteDeleteOrgDetailsBloc>().add(OnChangeIds(
                      widget.getOrgDetailsApiResponse?.orgDetails[index].id)
                  );
                  context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeEdit(1));

                  setState(() {
                    selectedOrgIndex = index;

                    showAdditionalWidget = true;
                    enableFields = false;
                  });
                },
                text: widget.getOrgDetailsApiResponse?.orgDetails[index].orgname
                        ?.split(' ')[0] ??
                    '',
                shape: GFButtonShape.pills,
                type: GFButtonType.outline,
                color: booking_green,
              ),
            ),
          ),
        ),
        Container(
          // padding:  const EdgeInsets.fromLTRB(15, 50, 15, 40),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    showAdditionalWidget = true;
                    enableFields = true; // Enable fields when + icon is pressed
                    isEditing =
                        false; // When + icon is pressed, set to add mode
                  });
                },
                icon: const Icon(Icons.add),
              ),
              const Text((clickAddOrg),
                  style: TextStyle(
                    color: green,
                  ))
            ],
          ),
        ),
        if (showAdditionalWidget)
          AdditionalWidget(
            getOrgDetailsApiResponse: widget.getOrgDetailsApiResponse,
            selectedOrgIndex: selectedOrgIndex,
            enableFields: enableFields, // Pass enableFields to AdditionalWidget
          )
        else
          const ClickTextFieldOrg(
            EnterpriseName: '',
            OrganizationName: '',
            OrganizationEmail: '',
            EmployeeId: '',
          ),
      ],
    );
  }
}

class AdditionalWidget extends StatefulWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;
  final int? selectedOrgIndex;
  final bool enableFields;

  const AdditionalWidget({
    Key? key,
    this.getOrgDetailsApiResponse,
    this.selectedOrgIndex,
    required this.enableFields,
  }) : super(key: key);

  @override
  _AdditionalWidgetState createState() => _AdditionalWidgetState();
}

class _AdditionalWidgetState extends State<AdditionalWidget> {
  late TextEditingController _enterpriseNameController;
  late TextEditingController _organizationNameController;
  late TextEditingController _organizationEmailController;
  late TextEditingController _employeeIdController;

  @override
  void initState() {
    super.initState();
    _initializeControllers();

    // Add a listener to the RemoteGetOrgDetailsBloc
    context.read<RemoteGetOrgDetailsBloc>().stream.listen((state) {
      // Reset controllers when new data is fetched
      _resetControllers();
      //  _initializeControllers();
    });
  }

  void _initializeControllers() {
    _enterpriseNameController = TextEditingController(
        text: widget.getOrgDetailsApiResponse
                ?.orgDetails[widget.selectedOrgIndex ?? 0].entpname ??
            '');
    _organizationNameController = TextEditingController(
        text: widget.getOrgDetailsApiResponse
                ?.orgDetails[widget.selectedOrgIndex ?? 0].orgname ??
            '');
    _organizationEmailController = TextEditingController(
        text: widget.getOrgDetailsApiResponse
                ?.orgDetails[widget.selectedOrgIndex ?? 0].email ??
            '');
    _employeeIdController = TextEditingController(
        text: widget.getOrgDetailsApiResponse
                ?.orgDetails[widget.selectedOrgIndex ?? 0].empid ??
            '');
  }

  void _resetControllers() {
    _enterpriseNameController.clear();
    _organizationNameController.clear();
    _organizationEmailController.clear();
    _employeeIdController.clear();
  }

  @override
  void dispose() {
    _enterpriseNameController.dispose();
    _organizationNameController.dispose();
    _organizationEmailController.dispose();
    _employeeIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.getOrgDetailsApiResponse == null ||
        widget.selectedOrgIndex == null) {
      return Container(); // Return an empty container if API response or selected index is null
    }
    final orgDetails = widget
        .getOrgDetailsApiResponse?.orgDetails[widget.selectedOrgIndex ?? 0];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: SizedBox(
            height: 400,
            child: ListView(
              children: [
                ClickTextFieldOrg(
                  EnterpriseName: orgDetails?.entpname ?? '',
                  OrganizationName: orgDetails?.orgname ?? '',
                  OrganizationEmail: orgDetails?.email ?? '',
                  EmployeeId: orgDetails?.empid ?? '',
                  isEditable: widget
                      .enableFields, // Pass isEditable to ClickTextFieldOrg
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
