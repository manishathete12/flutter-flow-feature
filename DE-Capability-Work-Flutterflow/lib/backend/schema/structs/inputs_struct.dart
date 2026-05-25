// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InputsStruct extends BaseStruct {
  InputsStruct({
    String? name,
    String? type,
  })  : _name = name,
        _type = type;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  static InputsStruct fromMap(Map<String, dynamic> data) => InputsStruct(
        name: data['name'] as String?,
        type: data['type'] as String?,
      );

  static InputsStruct? maybeFromMap(dynamic data) =>
      data is Map ? InputsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'type': _type,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
      }.withoutNulls;

  static InputsStruct fromSerializableMap(Map<String, dynamic> data) =>
      InputsStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'InputsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is InputsStruct && name == other.name && type == other.type;
  }

  @override
  int get hashCode => const ListEquality().hash([name, type]);
}

InputsStruct createInputsStruct({
  String? name,
  String? type,
}) =>
    InputsStruct(
      name: name,
      type: type,
    );
