// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CustomFunctionsStruct extends BaseStruct {
  CustomFunctionsStruct({
    String? name,
    String? description,
    List<InputsStruct>? inputs,
    String? outputType,
    String? code,
  })  : _name = name,
        _description = description,
        _inputs = inputs,
        _outputType = outputType,
        _code = code;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "inputs" field.
  List<InputsStruct>? _inputs;
  List<InputsStruct> get inputs => _inputs ?? const [];
  set inputs(List<InputsStruct>? val) => _inputs = val;

  void updateInputs(Function(List<InputsStruct>) updateFn) {
    updateFn(_inputs ??= []);
  }

  bool hasInputs() => _inputs != null;

  // "output_type" field.
  String? _outputType;
  String get outputType => _outputType ?? '';
  set outputType(String? val) => _outputType = val;

  bool hasOutputType() => _outputType != null;

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  static CustomFunctionsStruct fromMap(Map<String, dynamic> data) =>
      CustomFunctionsStruct(
        name: data['name'] as String?,
        description: data['description'] as String?,
        inputs: getStructList(
          data['inputs'],
          InputsStruct.fromMap,
        ),
        outputType: data['output_type'] as String?,
        code: data['code'] as String?,
      );

  static CustomFunctionsStruct? maybeFromMap(dynamic data) => data is Map
      ? CustomFunctionsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'description': _description,
        'inputs': _inputs?.map((e) => e.toMap()).toList(),
        'output_type': _outputType,
        'code': _code,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'inputs': serializeParam(
          _inputs,
          ParamType.DataStruct,
          isList: true,
        ),
        'output_type': serializeParam(
          _outputType,
          ParamType.String,
        ),
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
      }.withoutNulls;

  static CustomFunctionsStruct fromSerializableMap(Map<String, dynamic> data) =>
      CustomFunctionsStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        inputs: deserializeStructParam<InputsStruct>(
          data['inputs'],
          ParamType.DataStruct,
          true,
          structBuilder: InputsStruct.fromSerializableMap,
        ),
        outputType: deserializeParam(
          data['output_type'],
          ParamType.String,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CustomFunctionsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CustomFunctionsStruct &&
        name == other.name &&
        description == other.description &&
        listEquality.equals(inputs, other.inputs) &&
        outputType == other.outputType &&
        code == other.code;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([name, description, inputs, outputType, code]);
}

CustomFunctionsStruct createCustomFunctionsStruct({
  String? name,
  String? description,
  String? outputType,
  String? code,
}) =>
    CustomFunctionsStruct(
      name: name,
      description: description,
      outputType: outputType,
      code: code,
    );
