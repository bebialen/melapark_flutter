import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FeedbackForm extends StatefulWidget {
  final String feedbackType;
  final ValueChanged<String> onFeedbackTypeChanged;

  const FeedbackForm({
    Key? key,
    required this.feedbackType,
    required this.onFeedbackTypeChanged,
  }) : super(key: key);

  @override
  _FeedbackFormState createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _subjectController = TextEditingController();
  final _commentController = TextEditingController();
  final _presetController = TextEditingController(text: subEmail);

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _subjectController.dispose();
    _commentController.dispose();
    _presetController.dispose();
    super.dispose();
  }

  Future<void> _sendEmail() async {
    final Email email = Email(
      body: _presetController.text +
          '\n\n' +
          _commentController.text +
          '\n\nType of Enquiry: ${widget.feedbackType}\n\n Best Regards,\n ${_nameController.text}\n',
      subject: _subjectController.text,
      recipients: [emailId],
      isHTML: false,
    );

    try {
      await FlutterEmailSender.send(email);
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Email sent successfully!')),
      // );
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                '${AppLocalizations.of(context)!.emailSendFailed} $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: Theme.of(context).scaffoldBackgroundColor,
        textSelectionTheme: TextSelectionThemeData(
            cursorColor: Theme.of(context).indicatorColor,
            selectionColor: Theme.of(context).indicatorColor.withOpacity(0.5), // Color of the selected text background
            selectionHandleColor: Theme.of(context).indicatorColor, // Color of the text selection handles
          ),
        ),
      child: Container(
        padding: const EdgeInsets.all(3.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    14, 0, 10, 0), // Adjust left and right padding as needed
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        AppLocalizations.of(context)!.cont,
                        style:
                            TextStyle(fontSize: 20, fontFamily: "Montserrat"),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      AppLocalizations.of(context)!.contactback,
                      style: TextStyle(fontSize: 16, fontFamily: "Montserrat"),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: Theme.of(context).primaryColor,
                        ),
                        SizedBox(width: 8), // Add space between icon and text
                        Text(
                          AppLocalizations.of(context)!.place,
                          style:
                              TextStyle(fontSize: 16, fontFamily: "Montserrat"),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.phone,
                          color: Theme.of(context).primaryColor,
                        ),
                        SizedBox(width: 8), // Add space between icon and text
                        Text(
                          '+91 9895333466',
                          style:
                              TextStyle(fontSize: 16, fontFamily: "Montserrat"),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.email,
                          color: Theme.of(context).primaryColor,
                        ),
                        SizedBox(width: 8), // Add space between icon and text
                        Text(
                          emailId,
                          style:
                              TextStyle(fontSize: 16, fontFamily: "Montserrat"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                // child: Theme(
                //   data: Theme.of(context).copyWith(
                //     canvasColor: Theme.of(context).scaffoldBackgroundColor,
                //   ),
                  // child: DropdownButtonFormField<String>(
                  //   value: widget.feedbackType,
                  //   decoration: InputDecoration(
                  //     labelText: AppLocalizations.of(context)!.selOpts,
                  //     enabledBorder: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //       borderSide: BorderSide(
                  //         color: booking_grey,
                  //       ),
                  //     ),
                  //     focusedBorder: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //       borderSide: BorderSide(color: Theme.of(context).indicatorColor),
                  //     ),
                  //     border: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(10),
                  //       borderSide: BorderSide(
                  //         color: booking_grey,
                  //       ),
                  //     ),
                  //   ),
                  //   items: [
                  //   selOpt,
                  //     'Feedback',
                  //     'Complaint',
                  //     'Others'
                  //   ]
                  //       .map((type) => DropdownMenuItem(
                  //             value: type,
                  //             child: Text(type),
                  //           ))
                  //       .toList(),
                  //   onChanged: (value) {
                  //     widget.onFeedbackTypeChanged(value!);
                  //   },
                  //   validator: (value) {
                  //     if (value == null ||
                  //         value.isEmpty ||
                  //         value == selOpt) {
                  //       return AppLocalizations.of(context)!.selVal;
                  //     }
                  //     return null;
                  //   },
                  // ),
                  child: Column(
                    children: [
                      DropdownButtonFormField<String>(
                           value: widget.feedbackType,
                          decoration: InputDecoration(
                            labelText: AppLocalizations.of(context)!.selOpts,
                            floatingLabelStyle: const TextStyle(color: booking_green),
                            labelStyle: const TextStyle(
                                color: Colors.grey,
                                fontFamily: 'Montserrat-Regular'),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color:booking_grey,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Theme.of(context).indicatorColor),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: booking_grey,
                              ),
                            ),
                          ),
                          items: [
                            DropdownMenuItem<String>(
                              value: 'Select an Option',
                              child:
                                  Text(AppLocalizations.of(context)!.selOpts),
                            ),
                            DropdownMenuItem<String>(
                              value: 'Feedback',
                              child: Text(AppLocalizations.of(context)!.feedback),
                            ),
                            DropdownMenuItem<String>(
                              value: 'Complaint',
                              child: Text(AppLocalizations.of(context)!.complaint),
                            ),
                            DropdownMenuItem<String>(
                              value: 'Others',
                              child: Text(AppLocalizations.of(context)!.others),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                                   widget.onFeedbackTypeChanged(value!);

                            });
                          }),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.name,
                          floatingLabelStyle: const TextStyle(color: booking_green),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color:booking_grey,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                color: Theme.of(context).indicatorColor),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: booking_grey,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.valName;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.email,
                          floatingLabelStyle: const TextStyle(color: booking_green),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color:booking_grey,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                color: Theme.of(context).indicatorColor),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: booking_grey,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.valEmail;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: _subjectController,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.subject,
                          floatingLabelStyle: const TextStyle(color: booking_green),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color:booking_grey,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                color: Theme.of(context).indicatorColor),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: booking_grey,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.valSub;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: _commentController,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.comment,
                          alignLabelWithHint: true,
                          floatingLabelStyle: const TextStyle(color: booking_green),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color:booking_grey,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                color: Theme.of(context).indicatorColor),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: booking_grey,
                            ),
                          ),
                        ),
                        maxLines: 5,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.valCom;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: 200, // Set the desired width here
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _sendEmail();
                              setState(() {
                                _emailController.clear();
                                _nameController.clear();
                                _subjectController.clear();
                                _commentController.clear();
                              });
                              context.pop();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: booking_green,
                          ),
                          child: Text(
                            AppLocalizations.of(context)!.send,
                            style: TextStyle(
                              color: booking_white,
                              fontFamily: "Segoe UI",
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
