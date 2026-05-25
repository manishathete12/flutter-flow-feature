// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegexStruct extends BaseStruct {
  RegexStruct({
    List<CustomFunctionsStruct>? customFunctions,
  }) : _customFunctions = customFunctions;

  // "custom_functions" field.
  List<CustomFunctionsStruct>? _customFunctions;
  List<CustomFunctionsStruct> get customFunctions =>
      _customFunctions ?? const [];
  set customFunctions(List<CustomFunctionsStruct>? val) =>
      _customFunctions = val;

  void updateCustomFunctions(Function(List<CustomFunctionsStruct>) updateFn) {
    updateFn(_customFunctions ??= []);
  }

  bool hasCustomFunctions() => _customFunctions != null;

  static RegexStruct fromMap(Map<String, dynamic> data) => RegexStruct(
        customFunctions: getStructList(
          data['custom_functions'],
          CustomFunctionsStruct.fromMap,
        ),
      );

  static RegexStruct? maybeFromMap(dynamic data) =>
      data is Map ? RegexStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'custom_functions': _customFunctions?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'custom_functions': serializeParam(
          _customFunctions,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static RegexStruct fromSerializableMap(Map<String, dynamic> data) =>
      RegexStruct(
        customFunctions: deserializeStructParam<CustomFunctionsStruct>(
          data['custom_functions'],
          ParamType.DataStruct,
          true,
          structBuilder: CustomFunctionsStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'RegexStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is RegexStruct &&
        listEquality.equals(customFunctions, other.customFunctions);
  }

  @override
  int get hashCode => const ListEquality().hash([customFunctions]);
}

RegexStruct createRegexStruct() => RegexStruct();
