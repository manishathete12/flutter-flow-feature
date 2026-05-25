import 'package:flutter/material.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

import '/custom_components/event_card_component/event_card_component_widget.dart';
import '/custom_components/newcomponent/newcomponent_widget.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

// Focus widget keys for this walkthrough
final textFieldO8y5rjt6 = GlobalKey();
final dropDownElk6nnpn = GlobalKey();

/// Dashboard
///
///
List<TargetFocus> createWalkthroughTargets(BuildContext context) => [
      /// SearchBar: This is searchbar. You can search events according to name and category
      TargetFocus(
        keyTarget: textFieldO8y5rjt6,
        enableOverlayTab: true,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.RRect,
        color: Colors.black,
        contents: [
          TargetContent(
            align: ContentAlign.top,
            builder: (context, __) => EventCardComponentWidget(
              bannerUrl: 'xyz',
              title: '',
              date: '',
              time: '',
              location: '',
              category: '',
              price: 0000.0,
              description: 'abc',
            ),
          ),
        ],
      ),

      /// Location Dropdown: Fron here you can seach the location and the respected results will displayed
      TargetFocus(
        keyTarget: dropDownElk6nnpn,
        enableOverlayTab: true,
        alignSkip: Alignment.bottomRight,
        shape: ShapeLightFocus.RRect,
        color: Colors.black,
        contents: [
          TargetContent(
            align: ContentAlign.left,
            builder: (context, __) => NewcomponentWidget(),
          ),
        ],
      ),
    ];
