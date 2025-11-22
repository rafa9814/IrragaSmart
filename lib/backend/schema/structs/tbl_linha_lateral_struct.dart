// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TblLinhaLateralStruct extends BaseStruct {
  TblLinhaLateralStruct({
    int? idIndex,
    int? codigoSetor,
    int? codigoBloco,
    double? perdaDistribuicaoTotal,
    double? comprimentoReal1,
    double? comprimentoReal2,
    String? tuboComprimento1,
    String? tuboComprimento2,
    bool? situacao,
  })  : _idIndex = idIndex,
        _codigoSetor = codigoSetor,
        _codigoBloco = codigoBloco,
        _perdaDistribuicaoTotal = perdaDistribuicaoTotal,
        _comprimentoReal1 = comprimentoReal1,
        _comprimentoReal2 = comprimentoReal2,
        _tuboComprimento1 = tuboComprimento1,
        _tuboComprimento2 = tuboComprimento2,
        _situacao = situacao;

  // "id_index" field.
  int? _idIndex;
  int get idIndex => _idIndex ?? 0;
  set idIndex(int? val) => _idIndex = val;

  void incrementIdIndex(int amount) => idIndex = idIndex + amount;

  bool hasIdIndex() => _idIndex != null;

  // "codigo_setor" field.
  int? _codigoSetor;
  int get codigoSetor => _codigoSetor ?? 0;
  set codigoSetor(int? val) => _codigoSetor = val;

  void incrementCodigoSetor(int amount) => codigoSetor = codigoSetor + amount;

  bool hasCodigoSetor() => _codigoSetor != null;

  // "codigo_bloco" field.
  int? _codigoBloco;
  int get codigoBloco => _codigoBloco ?? 0;
  set codigoBloco(int? val) => _codigoBloco = val;

  void incrementCodigoBloco(int amount) => codigoBloco = codigoBloco + amount;

  bool hasCodigoBloco() => _codigoBloco != null;

  // "perda_distribuicao_total" field.
  double? _perdaDistribuicaoTotal;
  double get perdaDistribuicaoTotal => _perdaDistribuicaoTotal ?? 0.0;
  set perdaDistribuicaoTotal(double? val) => _perdaDistribuicaoTotal = val;

  void incrementPerdaDistribuicaoTotal(double amount) =>
      perdaDistribuicaoTotal = perdaDistribuicaoTotal + amount;

  bool hasPerdaDistribuicaoTotal() => _perdaDistribuicaoTotal != null;

  // "comprimento_real_1" field.
  double? _comprimentoReal1;
  double get comprimentoReal1 => _comprimentoReal1 ?? 0.0;
  set comprimentoReal1(double? val) => _comprimentoReal1 = val;

  void incrementComprimentoReal1(double amount) =>
      comprimentoReal1 = comprimentoReal1 + amount;

  bool hasComprimentoReal1() => _comprimentoReal1 != null;

  // "comprimento_real_2" field.
  double? _comprimentoReal2;
  double get comprimentoReal2 => _comprimentoReal2 ?? 0.0;
  set comprimentoReal2(double? val) => _comprimentoReal2 = val;

  void incrementComprimentoReal2(double amount) =>
      comprimentoReal2 = comprimentoReal2 + amount;

  bool hasComprimentoReal2() => _comprimentoReal2 != null;

  // "tubo_comprimento_1" field.
  String? _tuboComprimento1;
  String get tuboComprimento1 => _tuboComprimento1 ?? '';
  set tuboComprimento1(String? val) => _tuboComprimento1 = val;

  bool hasTuboComprimento1() => _tuboComprimento1 != null;

  // "tubo_comprimento_2" field.
  String? _tuboComprimento2;
  String get tuboComprimento2 => _tuboComprimento2 ?? '';
  set tuboComprimento2(String? val) => _tuboComprimento2 = val;

  bool hasTuboComprimento2() => _tuboComprimento2 != null;

  // "situacao" field.
  bool? _situacao;
  bool get situacao => _situacao ?? true;
  set situacao(bool? val) => _situacao = val;

  bool hasSituacao() => _situacao != null;

  static TblLinhaLateralStruct fromMap(Map<String, dynamic> data) =>
      TblLinhaLateralStruct(
        idIndex: castToType<int>(data['id_index']),
        codigoSetor: castToType<int>(data['codigo_setor']),
        codigoBloco: castToType<int>(data['codigo_bloco']),
        perdaDistribuicaoTotal:
            castToType<double>(data['perda_distribuicao_total']),
        comprimentoReal1: castToType<double>(data['comprimento_real_1']),
        comprimentoReal2: castToType<double>(data['comprimento_real_2']),
        tuboComprimento1: data['tubo_comprimento_1'] as String?,
        tuboComprimento2: data['tubo_comprimento_2'] as String?,
        situacao: data['situacao'] as bool?,
      );

  static TblLinhaLateralStruct? maybeFromMap(dynamic data) => data is Map
      ? TblLinhaLateralStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_index': _idIndex,
        'codigo_setor': _codigoSetor,
        'codigo_bloco': _codigoBloco,
        'perda_distribuicao_total': _perdaDistribuicaoTotal,
        'comprimento_real_1': _comprimentoReal1,
        'comprimento_real_2': _comprimentoReal2,
        'tubo_comprimento_1': _tuboComprimento1,
        'tubo_comprimento_2': _tuboComprimento2,
        'situacao': _situacao,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id_index': serializeParam(
          _idIndex,
          ParamType.int,
        ),
        'codigo_setor': serializeParam(
          _codigoSetor,
          ParamType.int,
        ),
        'codigo_bloco': serializeParam(
          _codigoBloco,
          ParamType.int,
        ),
        'perda_distribuicao_total': serializeParam(
          _perdaDistribuicaoTotal,
          ParamType.double,
        ),
        'comprimento_real_1': serializeParam(
          _comprimentoReal1,
          ParamType.double,
        ),
        'comprimento_real_2': serializeParam(
          _comprimentoReal2,
          ParamType.double,
        ),
        'tubo_comprimento_1': serializeParam(
          _tuboComprimento1,
          ParamType.String,
        ),
        'tubo_comprimento_2': serializeParam(
          _tuboComprimento2,
          ParamType.String,
        ),
        'situacao': serializeParam(
          _situacao,
          ParamType.bool,
        ),
      }.withoutNulls;

  static TblLinhaLateralStruct fromSerializableMap(Map<String, dynamic> data) =>
      TblLinhaLateralStruct(
        idIndex: deserializeParam(
          data['id_index'],
          ParamType.int,
          false,
        ),
        codigoSetor: deserializeParam(
          data['codigo_setor'],
          ParamType.int,
          false,
        ),
        codigoBloco: deserializeParam(
          data['codigo_bloco'],
          ParamType.int,
          false,
        ),
        perdaDistribuicaoTotal: deserializeParam(
          data['perda_distribuicao_total'],
          ParamType.double,
          false,
        ),
        comprimentoReal1: deserializeParam(
          data['comprimento_real_1'],
          ParamType.double,
          false,
        ),
        comprimentoReal2: deserializeParam(
          data['comprimento_real_2'],
          ParamType.double,
          false,
        ),
        tuboComprimento1: deserializeParam(
          data['tubo_comprimento_1'],
          ParamType.String,
          false,
        ),
        tuboComprimento2: deserializeParam(
          data['tubo_comprimento_2'],
          ParamType.String,
          false,
        ),
        situacao: deserializeParam(
          data['situacao'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'TblLinhaLateralStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TblLinhaLateralStruct &&
        idIndex == other.idIndex &&
        codigoSetor == other.codigoSetor &&
        codigoBloco == other.codigoBloco &&
        perdaDistribuicaoTotal == other.perdaDistribuicaoTotal &&
        comprimentoReal1 == other.comprimentoReal1 &&
        comprimentoReal2 == other.comprimentoReal2 &&
        tuboComprimento1 == other.tuboComprimento1 &&
        tuboComprimento2 == other.tuboComprimento2 &&
        situacao == other.situacao;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idIndex,
        codigoSetor,
        codigoBloco,
        perdaDistribuicaoTotal,
        comprimentoReal1,
        comprimentoReal2,
        tuboComprimento1,
        tuboComprimento2,
        situacao
      ]);
}

TblLinhaLateralStruct createTblLinhaLateralStruct({
  int? idIndex,
  int? codigoSetor,
  int? codigoBloco,
  double? perdaDistribuicaoTotal,
  double? comprimentoReal1,
  double? comprimentoReal2,
  String? tuboComprimento1,
  String? tuboComprimento2,
  bool? situacao,
}) =>
    TblLinhaLateralStruct(
      idIndex: idIndex,
      codigoSetor: codigoSetor,
      codigoBloco: codigoBloco,
      perdaDistribuicaoTotal: perdaDistribuicaoTotal,
      comprimentoReal1: comprimentoReal1,
      comprimentoReal2: comprimentoReal2,
      tuboComprimento1: tuboComprimento1,
      tuboComprimento2: tuboComprimento2,
      situacao: situacao,
    );
