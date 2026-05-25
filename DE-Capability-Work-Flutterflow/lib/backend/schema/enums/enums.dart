import 'package:collection/collection.dart';
import 'package:ff_commons/flutter_flow/enums.dart';
export 'package:ff_commons/flutter_flow/enums.dart';

enum FormFieldBorderType {
  outline,
  underline,
  boxfit,
}

enum TextFormInputStrength {
  weakPassword,
  mediumPassword,
  strongPassword,
}

enum Colorbackground {
  light,
  dark,
}

enum KeyboardType {
  text,
  email,
  number,
  Phone,
  password,
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (FormFieldBorderType):
      return FormFieldBorderType.values.deserialize(value) as T?;
    case (TextFormInputStrength):
      return TextFormInputStrength.values.deserialize(value) as T?;
    case (Colorbackground):
      return Colorbackground.values.deserialize(value) as T?;
    case (KeyboardType):
      return KeyboardType.values.deserialize(value) as T?;
    default:
      return null;
  }
}
