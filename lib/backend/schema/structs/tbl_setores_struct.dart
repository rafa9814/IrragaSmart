// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TblSetoresStruct extends BaseStruct {
  TblSetoresStruct({
    int? idIndex,
    int? codigo,
    String? nome,
    double? totalPerdaCarga,
    bool? situacao,
    int? quantBlocos,
  })  : _idIndex = idIndex,
        _codigo = codigo,
        _nome = nome,
        _totalPerdaCarga = totalPerdaCarga,
        _situacao = situacao,
        _quantBlocos = quantBlocos;

  // "id_index" field.
  int? _idIndex;
  int get idIndex => _idIndex ?? 0;
  set idIndex(int? val) => _idIndex = val;

  void incrementIdIndex(int amount) => idIndex = idIndex + amount;

  bool hasIdIndex() => _idIndex != null;

  // "codigo" field.
  int? _codigo;
  int get codigo => _codigo ?? 0;
  set codigo(int? val) => _codigo = val;

  void incrementCodigo(int amount) => codigo = codigo + amount;

  bool hasCodigo() => _codigo != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "total_perda_carga" field.
  double? _totalPerdaCarga;
  double get totalPerdaCarga => _totalPerdaCarga ?? 0.0;
  set totalPerdaCarga(double? val) => _totalPerdaCarga = val;

  void incrementTotalPerdaCarga(double amount) =>
      totalPerdaCarga = totalPerdaCarga + amount;

  bool hasTotalPerdaCarga() => _totalPerdaCarga != null;

  // "situacao" field.
  bool? _situacao;
  bool get situacao => _situacao ?? true;
  set situacao(bool? val) => _situacao = val;

  bool hasSituacao() => _situacao != null;

  // "quant_blocos" field.
  int? _quantBlocos;
  int get quantBlocos => _quantBlocos ?? 0;
  set quantBlocos(int? val) => _quantBlocos = val;

  void incrementQuantBlocos(int amount) => quantBlocos = quantBlocos + amount;

  bool hasQuantBlocos() => _quantBlocos != null;

  static TblSetoresStruct fromMap(Map<String, dynamic> data) =>
      TblSetoresStruct(
        idIndex: castToType<int>(data['id_index']),
        codigo: castToType<int>(data['codigo']),
        nome: data['nome'] as String?,
        totalPerdaCarga: castToType<double>(data['total_perda_carga']),
        situacao: data['situacao'] as bool?,
        quantBlocos: castToType<int>(data['quant_blocos']),
      );

  static TblSetoresStruct? maybeFromMap(dynamic data) => data is Map
      ? TblSetoresStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_index': _idIndex,
        'codigo': _codigo,
        'nome': _nome,
        'total_perda_carga': _totalPerdaCarga,
        'situacao': _situacao,
        'quant_blocos': _quantBlocos,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id_index': serializeParam(
          _idIndex,
          ParamType.int,
        ),
        'codigo': serializeParam(
          _codigo,
          ParamType.int,
        ),
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'total_perda_carga': serializeParam(
          _totalPerdaCarga,
          ParamType.double,
        ),
        'situacao': serializeParam(
          _situacao,
          ParamType.bool,
        ),
        'quant_blocos': serializeParam(
          _quantBlocos,
          ParamType.int,
        ),
      }.withoutNulls;

  static TblSetoresStruct fromSerializableMap(Map<String, dynamic> data) =>
      TblSetoresStruct(
        idIndex: deserializeParam(
          data['id_index'],
          ParamType.int,
          false,
        ),
        codigo: deserializeParam(
          data['codigo'],
          ParamType.int,
          false,
        ),
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        totalPerdaCarga: deserializeParam(
          data['total_perda_carga'],
          ParamType.double,
          false,
        ),
        situacao: deserializeParam(
          data['situacao'],
          ParamType.bool,
          false,
        ),
        quantBlocos: deserializeParam(
          data['quant_blocos'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'TblSetoresStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TblSetoresStruct &&
        idIndex == other.idIndex &&
        codigo == other.codigo &&
        nome == other.nome &&
        totalPerdaCarga == other.totalPerdaCarga &&
        situacao == other.situacao &&
        quantBlocos == other.quantBlocos;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([idIndex, codigo, nome, totalPerdaCarga, situacao, quantBlocos]);
}

TblSetoresStruct createTblSetoresStruct({
  int? idIndex,
  int? codigo,
  String? nome,
  double? totalPerdaCarga,
  bool? situacao,
  int? quantBlocos,
}) =>
    TblSetoresStruct(
      idIndex: idIndex,
      codigo: codigo,
      nome: nome,
      totalPerdaCarga: totalPerdaCarga,
      situacao: situacao,
      quantBlocos: quantBlocos,
    );
