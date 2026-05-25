import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/custom_components/custom_button/custom_button_widget.dart';
import '/custom_components/event_card_component/event_card_component_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dashboard_page_widget.dart' show DashboardPageWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:task_manager_sq7fpo/index.dart' as $task_manager_sq7fpo;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class DashboardPageModel extends FlutterFlowModel<DashboardPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for Column widget.
  ScrollController? columnController1;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  // Models for eventCardComponent dynamic component.
  late FlutterFlowDynamicModels<EventCardComponentModel>
      eventCardComponentModels;
  // State field(s) for Column widget.
  ScrollController? columnController2;
  bool isDataUploading_uploadDataMkn = false;
  FFUploadedFile uploadedLocalFile_uploadDataMkn =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataMkn = '';

  // State field(s) for eventTitle widget.
  FocusNode? eventTitleFocusNode;
  TextEditingController? eventTitleTextController;
  String? Function(BuildContext, String?)? eventTitleTextControllerValidator;
  // State field(s) for eventDescription widget.
  FocusNode? eventDescriptionFocusNode;
  TextEditingController? eventDescriptionTextController;
  String? Function(BuildContext, String?)?
      eventDescriptionTextControllerValidator;
  // State field(s) for txtDate widget.
  FocusNode? txtDateFocusNode;
  TextEditingController? txtDateTextController;
  String? Function(BuildContext, String?)? txtDateTextControllerValidator;
  DateTime? datePicked1;
  // State field(s) for txtTime widget.
  FocusNode? txtTimeFocusNode;
  TextEditingController? txtTimeTextController;
  String? Function(BuildContext, String?)? txtTimeTextControllerValidator;
  DateTime? datePicked2;
  // State field(s) for eventCategory widget.
  String? eventCategoryValue;
  FormFieldController<String>? eventCategoryValueController;
  // State field(s) for price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for location widget.
  FocusNode? locationFocusNode;
  TextEditingController? locationTextController;
  String? Function(BuildContext, String?)? locationTextControllerValidator;
  // State field(s) for Column widget.
  ScrollController? columnController3;
  // State field(s) for Column widget.
  ScrollController? columnController4;
  // Model for CustomButton component.
  late CustomButtonModel customButtonModel;

  @override
  void initState(BuildContext context) {
    columnController1 = ScrollController();
    eventCardComponentModels =
        FlutterFlowDynamicModels(() => EventCardComponentModel());
    columnController2 = ScrollController();
    columnController3 = ScrollController();
    columnController4 = ScrollController();
    customButtonModel = createModel(context, () => CustomButtonModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    columnController1?.dispose();
    eventCardComponentModels.dispose();
    columnController2?.dispose();
    eventTitleFocusNode?.dispose();
    eventTitleTextController?.dispose();

    eventDescriptionFocusNode?.dispose();
    eventDescriptionTextController?.dispose();

    txtDateFocusNode?.dispose();
    txtDateTextController?.dispose();

    txtTimeFocusNode?.dispose();
    txtTimeTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    locationFocusNode?.dispose();
    locationTextController?.dispose();

    columnController3?.dispose();
    columnController4?.dispose();
    customButtonModel.dispose();
  }
}
