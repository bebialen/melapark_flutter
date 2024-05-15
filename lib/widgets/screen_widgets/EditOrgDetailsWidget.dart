import 'package:flutter/material.dart';
import 'package:winpark/models/getorgdetailsmodel.dart';
import '../../core/constants/Ui_Colors.dart';
import '../../models/getenterprisedetailsmodel.dart';
import 'package:getwidget/getwidget.dart';
import '../../core/constants/text_constants.dart';
import 'ClickTextFieldOrg.dart';

final GlobalKey<_AdditionalWidgetState> _additionalWidgetKey = GlobalKey<_AdditionalWidgetState>();

class EditOrgDetailsWidget extends StatefulWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;
  final GetEnterpriseDetailsResponse? getEnterpriseDetailsResponse;


  EditOrgDetailsWidget({Key? key, this.getOrgDetailsApiResponse, this.getEnterpriseDetailsResponse})
      : super(key: key);

  @override
  _EditOrgDetailsWidgetState createState() => _EditOrgDetailsWidgetState();
}

class _EditOrgDetailsWidgetState extends State<EditOrgDetailsWidget>   {
  int selectedOrgIndex = 0;
  bool showAdditionalWidget = false;
  bool enableFields = false; // Initially, fields are disabled
  bool isEditing = false; // Flag to determine if we're editing or adding
  //  String ?enterpriseNameController;
  // String ? organizationNameController;
  // String ? organizationEmailController;
  // String ?  employeeIdController;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        Text(
          selectOrg, // Add your text here
          style: TextStyle(
            fontSize: 12,
          ),
        ),
        SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(
              (widget.getOrgDetailsApiResponse?.orgDetails ?? []).length,
                  (index) => GFButton(
                onPressed: () {
                  setState(() {
                    selectedOrgIndex = index;
                    showAdditionalWidget = true;
                    enableFields = false; // Disable fields when GFButton is pressed
                  });
                },
                text: widget.getOrgDetailsApiResponse?.orgDetails[index].orgname.split(' ')[0] ?? '',
                shape: GFButtonShape.pills,
                type: GFButtonType.outline,
                color:  booking_green,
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
                   // enterpriseNameController='';
                   //  organizationNameController='';
                   //  organizationEmailController='';
                   //  employeeIdController='';
                    // showAdditionalWidget = true;
                    // enableFields = true; // Enable fields when + icon is pressed
                    // isEditing = false; // When + icon is pressed, set to add mode
                    //  dispose();
                    // Reset fields in AdditionalWidget
                    // _additionalWidgetKey.currentState!.resetFields();
                  });
                },
                icon: Icon(Icons.add),
              ),
              Text((clickAddOrg),style:TextStyle(color: green,))
            ],
          ),
        ),
        if (showAdditionalWidget)
          AdditionalWidget(
            //   key: _additionalWidgetKey,
            getOrgDetailsApiResponse: widget.getOrgDetailsApiResponse,
            selectedOrgIndex: selectedOrgIndex,
            enableFields: enableFields, // Pass enableFields to AdditionalWidget
          )
        else
          ClickTextFieldOrg(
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

  const AdditionalWidget({Key? key, this.getOrgDetailsApiResponse, this.selectedOrgIndex, required this.enableFields,})
      : super(key: key);

  @override
  _AdditionalWidgetState createState() => _AdditionalWidgetState();
}

class _AdditionalWidgetState extends State<AdditionalWidget> {
  late TextEditingController enterpriseNameController;
  late TextEditingController organizationNameController;
  late TextEditingController organizationEmailController;
  late TextEditingController employeeIdController;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with default values
    enterpriseNameController = TextEditingController(text: widget.getOrgDetailsApiResponse?.orgDetails[widget.selectedOrgIndex ?? 0].entpname ?? '');
    organizationNameController = TextEditingController(text: widget.getOrgDetailsApiResponse?.orgDetails[widget.selectedOrgIndex ?? 0].orgname ?? '');
    organizationEmailController = TextEditingController(text: widget.getOrgDetailsApiResponse?.orgDetails[widget.selectedOrgIndex ?? 0].email ?? '');
    employeeIdController = TextEditingController(text: widget.getOrgDetailsApiResponse?.orgDetails[widget.selectedOrgIndex ?? 0].empid ?? '');
  }


  @override
  void disposeController() {
    // Dispose controllers when the widget is removed from the tree
    enterpriseNameController.dispose();
    organizationNameController.dispose();
    organizationEmailController.dispose();
    employeeIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.getOrgDetailsApiResponse == null || widget.selectedOrgIndex == null) {
      return Container(); // Return an empty container if API response or selected index is null
    }
    final orgDetails = widget.getOrgDetailsApiResponse?.orgDetails[widget.selectedOrgIndex ?? 0];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: SizedBox(
            height: 400,
            child: ListView(
              children: [
                ClickTextFieldOrg(
                  EnterpriseName: orgDetails?.entpname ?? '',
                  OrganizationName: orgDetails?.orgname ?? '',
                  OrganizationEmail: orgDetails?.email ?? '',
                  EmployeeId: orgDetails?.empid ?? '',
                  isEditable: widget.enableFields, // Pass isEditable to ClickTextFieldOrg

                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
