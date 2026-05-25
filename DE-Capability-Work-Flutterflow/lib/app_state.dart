import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_commons/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import '/backend/sqlite/sqlite_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  bool _activeSearch = false;
  bool get activeSearch => _activeSearch;
  set activeSearch(bool value) {
    _activeSearch = value;
  }

  String _searchText = '';
  String get searchText => _searchText;
  set searchText(String value) {
    _searchText = value;
  }

  bool _isBooked = false;
  bool get isBooked => _isBooked;
  set isBooked(bool value) {
    _isBooked = value;
  }

  bool _imagePathState = false;
  bool get imagePathState => _imagePathState;
  set imagePathState(bool value) {
    _imagePathState = value;
  }

  bool _eventTileState = false;
  bool get eventTileState => _eventTileState;
  set eventTileState(bool value) {
    _eventTileState = value;
  }

  bool _eventCategoryState = false;
  bool get eventCategoryState => _eventCategoryState;
  set eventCategoryState(bool value) {
    _eventCategoryState = value;
  }

  bool _eventDateState = false;
  bool get eventDateState => _eventDateState;
  set eventDateState(bool value) {
    _eventDateState = value;
  }

  bool _eventTimeState = false;
  bool get eventTimeState => _eventTimeState;
  set eventTimeState(bool value) {
    _eventTimeState = value;
  }

  bool _eventLocationState = false;
  bool get eventLocationState => _eventLocationState;
  set eventLocationState(bool value) {
    _eventLocationState = value;
  }

  bool _priceState = false;
  bool get priceState => _priceState;
  set priceState(bool value) {
    _priceState = value;
  }

  String _formattedDate = 'Date';
  String get formattedDate => _formattedDate;
  set formattedDate(String value) {
    _formattedDate = value;
  }

  String _inputDate = '';
  String get inputDate => _inputDate;
  set inputDate(String value) {
    _inputDate = value;
  }

  bool _Internet = false;
  bool get Internet => _Internet;
  set Internet(bool value) {
    _Internet = value;
  }

  int _listItems = 5;
  int get listItems => _listItems;
  set listItems(int value) {
    _listItems = value;
  }

  int _statusId = 0;
  int get statusId => _statusId;
  set statusId(int value) {
    _statusId = value;
  }

  String _statusName = '';
  String get statusName => _statusName;
  set statusName(String value) {
    _statusName = value;
  }

  List<String> _drawerItems = [
    'SQLite Implementation',
    'Custom Code Implementation'
  ];
  List<String> get drawerItems => _drawerItems;
  set drawerItems(List<String> value) {
    _drawerItems = value;
  }

  void addToDrawerItems(String value) {
    drawerItems.add(value);
  }

  void removeFromDrawerItems(String value) {
    drawerItems.remove(value);
  }

  void removeAtIndexFromDrawerItems(int index) {
    drawerItems.removeAt(index);
  }

  void updateDrawerItemsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    drawerItems[index] = updateFn(_drawerItems[index]);
  }

  void insertAtIndexInDrawerItems(int index, String value) {
    drawerItems.insert(index, value);
  }
}
