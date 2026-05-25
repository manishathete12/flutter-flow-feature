import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/backend/sqlite/sqlite_manager.dart';
import '/auth/supabase_auth/auth_util.dart';

String? bookEvent(bool isBooked) {
  return isBooked ? 'Booked' : 'Book Event';
}

List<String>? dropdownValues() {
  return [
    "Mumbai",
    "Pune",
    "Bengaluru",
    "Hyderabad",
    "Rishikesh",
    "Delhi",
    "Chennai",
    "Goa",
    "Ahmedabad",
    "Kolkata"
  ];
}
