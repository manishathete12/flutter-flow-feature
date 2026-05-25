import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'video_player_page_widget.dart' show VideoPlayerPageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class VideoPlayerPageModel extends FlutterFlowModel<VideoPlayerPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for scrollingContainer widget.
  ScrollController? scrollingContainerScrollController;

  @override
  void initState(BuildContext context) {
    scrollingContainerScrollController = ScrollController();
  }

  @override
  void dispose() {
    scrollingContainerScrollController?.dispose();
  }
}
