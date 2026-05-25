import '/backend/sqlite/sqlite_manager.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'create_project_widget.dart' show CreateProjectWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateProjectModel extends FlutterFlowModel<CreateProjectWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for ProjectName widget.
  FocusNode? projectNameFocusNode;
  TextEditingController? projectNameTextController;
  String? Function(BuildContext, String?)? projectNameTextControllerValidator;
  // State field(s) for Objectives widget.
  FocusNode? objectivesFocusNode;
  TextEditingController? objectivesTextController;
  String? Function(BuildContext, String?)? objectivesTextControllerValidator;
  // State field(s) for Summary widget.
  FocusNode? summaryFocusNode;
  TextEditingController? summaryTextController;
  String? Function(BuildContext, String?)? summaryTextControllerValidator;
  // State field(s) for StartDate widget.
  FocusNode? startDateFocusNode;
  TextEditingController? startDateTextController;
  String? Function(BuildContext, String?)? startDateTextControllerValidator;
  // State field(s) for Enddate widget.
  FocusNode? enddateFocusNode;
  TextEditingController? enddateTextController;
  String? Function(BuildContext, String?)? enddateTextControllerValidator;
  // State field(s) for StatusDropdown widget.
  String? statusDropdownValue;
  FormFieldController<String>? statusDropdownValueController;
  // State field(s) for ClientName widget.
  FocusNode? clientNameFocusNode;
  TextEditingController? clientNameTextController;
  String? Function(BuildContext, String?)? clientNameTextControllerValidator;
  // State field(s) for Budget widget.
  FocusNode? budgetFocusNode;
  TextEditingController? budgetTextController;
  String? Function(BuildContext, String?)? budgetTextControllerValidator;
  // State field(s) for KnownIssues widget.
  FocusNode? knownIssuesFocusNode;
  TextEditingController? knownIssuesTextController;
  String? Function(BuildContext, String?)? knownIssuesTextControllerValidator;
  // State field(s) for Dependencies widget.
  FocusNode? dependenciesFocusNode;
  TextEditingController? dependenciesTextController;
  String? Function(BuildContext, String?)? dependenciesTextControllerValidator;
  // State field(s) for Comments widget.
  FocusNode? commentsFocusNode;
  TextEditingController? commentsTextController;
  String? Function(BuildContext, String?)? commentsTextControllerValidator;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
  }

  @override
  void dispose() {
    columnController?.dispose();
    projectNameFocusNode?.dispose();
    projectNameTextController?.dispose();

    objectivesFocusNode?.dispose();
    objectivesTextController?.dispose();

    summaryFocusNode?.dispose();
    summaryTextController?.dispose();

    startDateFocusNode?.dispose();
    startDateTextController?.dispose();

    enddateFocusNode?.dispose();
    enddateTextController?.dispose();

    clientNameFocusNode?.dispose();
    clientNameTextController?.dispose();

    budgetFocusNode?.dispose();
    budgetTextController?.dispose();

    knownIssuesFocusNode?.dispose();
    knownIssuesTextController?.dispose();

    dependenciesFocusNode?.dispose();
    dependenciesTextController?.dispose();

    commentsFocusNode?.dispose();
    commentsTextController?.dispose();
  }
}
