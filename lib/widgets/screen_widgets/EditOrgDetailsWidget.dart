import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_event.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_state.dart';

import 'package:winpark/models/getorgdetailsmodel.dart';
import 'package:winpark/widgets/ribbonbuttonorg.dart';
import '../../blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import '../../blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';

import '../../core/constants/Ui_Colors.dart';
import '../../models/booking_detail_model.dart';
import '../../models/getenterprisedetailsmodel.dart';
import 'package:getwidget/getwidget.dart';
import 'ClickTextFieldOrg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EditOrgDetailsWidget extends StatefulWidget {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;
  final GetEnterpriseDetailsResponse? getEnterpriseDetailsResponse;
  final BookingDetailsApiResponse? bookingDetailsApiResponse;
  final GlobalKey<FormState> formKey;
  final Function() onSelectOrg;
  final Function() onSelectSave;
  final Function() onDeSelectOrg;

  const EditOrgDetailsWidget(
      {Key? key,
      this.bookingDetailsApiResponse,
      this.getOrgDetailsApiResponse,
      this.getEnterpriseDetailsResponse,
      required this.formKey,
      required this.onSelectOrg,
      required this.onSelectSave,
      required this.onDeSelectOrg})
      : super(key: key);

  @override
  _EditOrgDetailsWidgetState createState() => _EditOrgDetailsWidgetState();
}

class _EditOrgDetailsWidgetState extends State<EditOrgDetailsWidget> {
  int selectedOrgIndex = 0;
  bool showAdditionalWidget = false;
  bool enableFields = false; // Initially, fields are disabled
  bool isEditing = false; // Flag to determine if we're editing or adding
  bool showVerifiedPillButton = false;

  final GlobalKey<ClickTextFieldOrgState> clickTextFieldOrgKey = GlobalKey<ClickTextFieldOrgState>();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.getOrgDetailsApiResponse?.orgDetails.isEmpty ?? true) {
        setState(() {
          widget.onDeSelectOrg();
          widget.onSelectSave();
          showAdditionalWidget = true;
        });
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    var currentLocale = Localizations.localeOf(context);  //Adjusted fontsize according to the language

    RemoteSaveOrgDetailsBloc saveOrgDetailsBloc =
        BlocProvider.of<RemoteSaveOrgDetailsBloc>(context);
    return BlocBuilder<RemoteSaveOrgDetailsBloc, RemoteSaveOrgDetailsState>(
      builder: (context, saveOrgDetailState) {
        print(saveOrgDetailsBloc.id);
        print("Bloc State: $saveOrgDetailState");
        print("Selected Org ID: ${saveOrgDetailsBloc.id}");
        print("Org Name: ${saveOrgDetailsBloc.orgName}");
        print("Comp Name: ${saveOrgDetailsBloc.compName}");
        print("Email: ${saveOrgDetailsBloc.email}");
        print("EmployeeId: ${saveOrgDetailsBloc.empid}");
        return Column(
          children: [
            const SizedBox(height: 10),
            if (widget.getOrgDetailsApiResponse?.orgDetails.isNotEmpty ?? false)
              Text(
                AppLocalizations.of(context)!.selectOrg, // Add your text here
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).secondaryHeaderColor,
                  fontFamily: 'Segoe UI',
                ),
              ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(
                  (widget.getOrgDetailsApiResponse?.orgDetails ?? []).length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 8.0, left: 2.0),
                    child: GFButton(
                      onPressed: () {
                        widget.onSelectOrg();
                        widget.onSelectSave();
                        //  showActions=true;
                        GetOrgDetailsModel org =
                            widget.getOrgDetailsApiResponse!.orgDetails[index];
                        // Set all save block data
                        print(
                            'org details---------entpname: ${org.entpname}-------orgname: ${org.orgname}');
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeOrgid(org.orgid));
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeOrgName(org.orgname ?? ""));
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeCompid(org.compid ?? 0));
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeCompName(org.entpname));
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeEmail(org.email));
                        context
                            .read<RemoteSaveOrgDetailsBloc>()
                            .add(OnChangeEmpid(org.empid));

                        context.read<RemoteDeleteOrgDetailsBloc>().add(
                            OnChangeIds(widget.getOrgDetailsApiResponse
                                ?.orgDetails[index].id));
                        context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeId(
                            widget.getOrgDetailsApiResponse?.orgDetails[index]
                                .id));

                        setState(() {
                          selectedOrgIndex = index;
                          showAdditionalWidget = true;
                          enableFields = false;
                          showVerifiedPillButton = (org.status == 1);
                        });
                      },
                      text: widget.getOrgDetailsApiResponse?.orgDetails[index]
                              .orgname
                              ?.split(' ')[0] ??
                          '',
                      textStyle: TextStyle(
                        color: saveOrgDetailsBloc.id ==
                                widget.getOrgDetailsApiResponse
                                    ?.orgDetails[index].id
                            ? booking_white
                            : booking_green,
                        fontFamily: 'Montserrat',
                      ),
                      shape: GFButtonShape.standard, // Change shape to standard
                      type: saveOrgDetailsBloc.id ==
                              widget.getOrgDetailsApiResponse?.orgDetails[index]
                                  .id
                          ? GFButtonType.solid
                          : GFButtonType.outline,
                      color: saveOrgDetailsBloc.id ==
                              widget.getOrgDetailsApiResponse?.orgDetails[index]
                                  .id
                          ? booking_green // Color for the solid button
                          : Colors.grey.shade300,
                    ),
                  ),
                ),
              ),
            ),
            if (widget.getOrgDetailsApiResponse?.orgDetails.isNotEmpty ?? false)
              InkWell(
                highlightColor: Colors.grey,
                splashColor: Colors.grey,
                onTap: () {
                  widget.onDeSelectOrg();
                  clearBlockData(context);
                  setState(() {
                   // context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeOrgName(null));
                    // context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeCompName(null));
                    showAdditionalWidget = true;
                    enableFields = true; // Enable fields when + icon is pressed
                    isEditing =
                        false; // When + icon is pressed, set to add mode
                    showVerifiedPillButton = false;
                    widget.onSelectSave();
                  });
                },
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.fromLTRB(0, 0, 0,
                      0), // Optional: Add some padding for better touch target
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          widget.onDeSelectOrg();
                          clearBlockData(context);
                          setState(() {
                            showAdditionalWidget = true;
                            enableFields =
                                true; // Enable fields when + icon is pressed
                            isEditing =
                                false; // When + icon is pressed, set to add mode
                            showVerifiedPillButton = false;
                            widget.onSelectSave();
                          });
                        },
                        icon: const Icon(Icons.add,color: booking_green,),
                      ),
                      Text(
                        AppLocalizations.of(context)!.clickAddOrg,
                        style: TextStyle(
                          color: booking_green,
                          fontFamily: 'Segoe UI',
                          fontSize: currentLocale.languageCode == 'ta'
                              ? 10.5
                              : currentLocale.languageCode == 'ml'
                              ? 11
                              : currentLocale.languageCode == 'hi'
                              ? 14.0
                              : 14.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (showAdditionalWidget)
                ClickTextFieldOrg(
                key: clickTextFieldOrgKey,//inorder to dispose the controller
                EnterpriseName: saveOrgDetailsBloc.compName ?? "",
                OrganizationName: saveOrgDetailsBloc.orgName ?? "",
                OrganizationEmail: saveOrgDetailsBloc.email ?? "",
                EmployeeId: saveOrgDetailsBloc.empid ?? "",
                formKey: widget.formKey,
                isEditable: saveOrgDetailsBloc.id == null,
              ),
            if (showVerifiedPillButton) RibbonButtonOrg(),
          ],
        );
      },
    );
  }

  void clearBlockData(BuildContext context) {
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeOrgid(null));
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeOrgName(null));
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeCompid(null));
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeCompName(null));
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeEmail(null));
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeEmpid(null));
    context.read<RemoteDeleteOrgDetailsBloc>().add(OnChangeIds(null));
    context.read<RemoteSaveOrgDetailsBloc>().add(OnChangeId(null));


    // Clear text fields in ClickTextFieldOrg widget
    clickTextFieldOrgKey.currentState?.clearTextFields();//inorder to dispose the controller
  }
}
