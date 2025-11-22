// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TblDadosPessoaisStruct extends BaseStruct {
  TblDadosPessoaisStruct({
    String? nome,
  }) : _nome = nome;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  static TblDadosPessoaisStruct fromMap(Map<String, dynamic> data) =>
      TblDadosPessoaisStruct(
        nome: data['nome'] as String?,
      );

  static TblDadosPessoaisStruct? maybeFromMap(dynamic data) => data is Map
      ? TblDadosPessoaisStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nome': _nome,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
      }.withoutNulls;

  static TblDadosPessoaisStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TblDadosPessoaisStruct(
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TblDadosPessoaisStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TblDadosPessoaisStruct && nome == other.nome;
  }

  @override
  int get hashCode => const ListEquality().hash([nome]);
}

TblDadosPessoaisStruct createTblDadosPessoaisStruct({
  String? nome,
}) =>
    TblDadosPessoaisStruct(
      nome: nome,
    );
