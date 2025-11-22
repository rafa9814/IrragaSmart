// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TblCalcPerdaCargaStruct extends BaseStruct {
  TblCalcPerdaCargaStruct({
    int? idIndex,
    int? codigoSetor,
    int? codigoBloco,
    String? tipo,
    String? linha,
    double? perdaCarga,
    double? comprimento,
    double? disnivel,
    int? numeroAspessores,
    double? vazao,
    double? diametroTubo,
    bool? situacao,
  })  : _idIndex = idIndex,
        _codigoSetor = codigoSetor,
        _codigoBloco = codigoBloco,
        _tipo = tipo,
        _linha = linha,
        _perdaCarga = perdaCarga,
        _comprimento = comprimento,
        _disnivel = disnivel,
        _numeroAspessores = numeroAspessores,
        _vazao = vazao,
        _diametroTubo = diametroTubo,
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

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

  // "linha" field.
  String? _linha;
  String get linha => _linha ?? '';
  set linha(String? val) => _linha = val;

  bool hasLinha() => _linha != null;

  // "perda_carga" field.
  double? _perdaCarga;
  double get perdaCarga => _perdaCarga ?? 0.0;
  set perdaCarga(double? val) => _perdaCarga = val;

  void incrementPerdaCarga(double amount) => perdaCarga = perdaCarga + amount;

  bool hasPerdaCarga() => _perdaCarga != null;

  // "comprimento" field.
  double? _comprimento;
  double get comprimento => _comprimento ?? 0.0;
  set comprimento(double? val) => _comprimento = val;

  void incrementComprimento(double amount) =>
      comprimento = comprimento + amount;

  bool hasComprimento() => _comprimento != null;

  // "disnivel" field.
  double? _disnivel;
  double get disnivel => _disnivel ?? 0.0;
  set disnivel(double? val) => _disnivel = val;

  void incrementDisnivel(double amount) => disnivel = disnivel + amount;

  bool hasDisnivel() => _disnivel != null;

  // "numero_aspessores" field.
  int? _numeroAspessores;
  int get numeroAspessores => _numeroAspessores ?? 0;
  set numeroAspessores(int? val) => _numeroAspessores = val;

  void incrementNumeroAspessores(int amount) =>
      numeroAspessores = numeroAspessores + amount;

  bool hasNumeroAspessores() => _numeroAspessores != null;

  // "vazao" field.
  double? _vazao;
  double get vazao => _vazao ?? 0.0;
  set vazao(double? val) => _vazao = val;

  void incrementVazao(double amount) => vazao = vazao + amount;

  bool hasVazao() => _vazao != null;

  // "diametro_tubo" field.
  double? _diametroTubo;
  double get diametroTubo => _diametroTubo ?? 0.0;
  set diametroTubo(double? val) => _diametroTubo = val;

  void incrementDiametroTubo(double amount) =>
      diametroTubo = diametroTubo + amount;

  bool hasDiametroTubo() => _diametroTubo != null;

  // "situacao" field.
  bool? _situacao;
  bool get situacao => _situacao ?? true;
  set situacao(bool? val) => _situacao = val;

  bool hasSituacao() => _situacao != null;

  static TblCalcPerdaCargaStruct fromMap(Map<String, dynamic> data) =>
      TblCalcPerdaCargaStruct(
        idIndex: castToType<int>(data['id_index']),
        codigoSetor: castToType<int>(data['codigo_setor']),
        codigoBloco: castToType<int>(data['codigo_bloco']),
        tipo: data['tipo'] as String?,
        linha: data['linha'] as String?,
        perdaCarga: castToType<double>(data['perda_carga']),
        comprimento: castToType<double>(data['comprimento']),
        disnivel: castToType<double>(data['disnivel']),
        numeroAspessores: castToType<int>(data['numero_aspessores']),
        vazao: castToType<double>(data['vazao']),
        diametroTubo: castToType<double>(data['diametro_tubo']),
        situacao: data['situacao'] as bool?,
      );

  static TblCalcPerdaCargaStruct? maybeFromMap(dynamic data) => data is Map
      ? TblCalcPerdaCargaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_index': _idIndex,
        'codigo_setor': _codigoSetor,
        'codigo_bloco': _codigoBloco,
        'tipo': _tipo,
        'linha': _linha,
        'perda_carga': _perdaCarga,
        'comprimento': _comprimento,
        'disnivel': _disnivel,
        'numero_aspessores': _numeroAspessores,
        'vazao': _vazao,
        'diametro_tubo': _diametroTubo,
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
        'tipo': serializeParam(
          _tipo,
          ParamType.String,
        ),
        'linha': serializeParam(
          _linha,
          ParamType.String,
        ),
        'perda_carga': serializeParam(
          _perdaCarga,
          ParamType.double,
        ),
        'comprimento': serializeParam(
          _comprimento,
          ParamType.double,
        ),
        'disnivel': serializeParam(
          _disnivel,
          ParamType.double,
        ),
        'numero_aspessores': serializeParam(
          _numeroAspessores,
          ParamType.int,
        ),
        'vazao': serializeParam(
          _vazao,
          ParamType.double,
        ),
        'diametro_tubo': serializeParam(
          _diametroTubo,
          ParamType.double,
        ),
        'situacao': serializeParam(
          _situacao,
          ParamType.bool,
        ),
      }.withoutNulls;

  static TblCalcPerdaCargaStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TblCalcPerdaCargaStruct(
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
        tipo: deserializeParam(
          data['tipo'],
          ParamType.String,
          false,
        ),
        linha: deserializeParam(
          data['linha'],
          ParamType.String,
          false,
        ),
        perdaCarga: deserializeParam(
          data['perda_carga'],
          ParamType.double,
          false,
        ),
        comprimento: deserializeParam(
          data['comprimento'],
          ParamType.double,
          false,
        ),
        disnivel: deserializeParam(
          data['disnivel'],
          ParamType.double,
          false,
        ),
        numeroAspessores: deserializeParam(
          data['numero_aspessores'],
          ParamType.int,
          false,
        ),
        vazao: deserializeParam(
          data['vazao'],
          ParamType.double,
          false,
        ),
        diametroTubo: deserializeParam(
          data['diametro_tubo'],
          ParamType.double,
          false,
        ),
        situacao: deserializeParam(
          data['situacao'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'TblCalcPerdaCargaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TblCalcPerdaCargaStruct &&
        idIndex == other.idIndex &&
        codigoSetor == other.codigoSetor &&
        codigoBloco == other.codigoBloco &&
        tipo == other.tipo &&
        linha == other.linha &&
        perdaCarga == other.perdaCarga &&
        comprimento == other.comprimento &&
        disnivel == other.disnivel &&
        numeroAspessores == other.numeroAspessores &&
        vazao == other.vazao &&
        diametroTubo == other.diametroTubo &&
        situacao == other.situacao;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idIndex,
        codigoSetor,
        codigoBloco,
        tipo,
        linha,
        perdaCarga,
        comprimento,
        disnivel,
        numeroAspessores,
        vazao,
        diametroTubo,
        situacao
      ]);
}

TblCalcPerdaCargaStruct createTblCalcPerdaCargaStruct({
  int? idIndex,
  int? codigoSetor,
  int? codigoBloco,
  String? tipo,
  String? linha,
  double? perdaCarga,
  double? comprimento,
  double? disnivel,
  int? numeroAspessores,
  double? vazao,
  double? diametroTubo,
  bool? situacao,
}) =>
    TblCalcPerdaCargaStruct(
      idIndex: idIndex,
      codigoSetor: codigoSetor,
      codigoBloco: codigoBloco,
      tipo: tipo,
      linha: linha,
      perdaCarga: perdaCarga,
      comprimento: comprimento,
      disnivel: disnivel,
      numeroAspessores: numeroAspessores,
      vazao: vazao,
      diametroTubo: diametroTubo,
      situacao: situacao,
    );
