import 'package:collection/collection.dart';

enum Desfazer {
  textfield1,
  textfield2,
}

enum Refazer {
  textfield1,
  textfield2,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Desfazer):
      return Desfazer.values.deserialize(value) as T?;
    case (Refazer):
      return Refazer.values.deserialize(value) as T?;
    default:
      return null;
  }
}
