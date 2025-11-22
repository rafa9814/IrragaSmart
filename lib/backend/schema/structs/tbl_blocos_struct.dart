// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TblBlocosStruct extends BaseStruct {
  TblBlocosStruct({
    int? idIndex,
    int? codigoSetor,
    int? codigo,
    String? nome,
    double? totalPerdaCarga,
    double? comprimento1,
    double? comprimento2,
    String? diametro1,
    String? diametro2,
    bool? situacao,
    int? quantLinhaDistribuicao,
    int? quantLinhaLateral,
  })  : _idIndex = idIndex,
        _codigoSetor = codigoSetor,
        _codigo = codigo,
        _nome = nome,
        _totalPerdaCarga = totalPerdaCarga,
        _comprimento1 = comprimento1,
        _comprimento2 = comprimento2,
        _diametro1 = diametro1,
        _diametro2 = diametro2,
        _situacao = situacao,
        _quantLinhaDistribuicao = quantLinhaDistribuicao,
        _quantLinhaLateral = quantLinhaLateral;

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

  // "comprimento1" field.
  double? _comprimento1;
  double get comprimento1 => _comprimento1 ?? 0.0;
  set comprimento1(double? val) => _comprimento1 = val;

  void incrementComprimento1(double amount) =>
      comprimento1 = comprimento1 + amount;

  bool hasComprimento1() => _comprimento1 != null;

  // "comprimento2" field.
  double? _comprimento2;
  double get comprimento2 => _comprimento2 ?? 0.0;
  set comprimento2(double? val) => _comprimento2 = val;

  void incrementComprimento2(double amount) =>
      comprimento2 = comprimento2 + amount;

  bool hasComprimento2() => _comprimento2 != null;

  // "diametro1" field.
  String? _diametro1;
  String get diametro1 => _diametro1 ?? '';
  set diametro1(String? val) => _diametro1 = val;

  bool hasDiametro1() => _diametro1 != null;

  // "diametro2" field.
  String? _diametro2;
  String get diametro2 => _diametro2 ?? '';
  set diametro2(String? val) => _diametro2 = val;

  bool hasDiametro2() => _diametro2 != null;

  // "situacao" field.
  bool? _situacao;
  bool get situacao => _situacao ?? true;
  set situacao(bool? val) => _situacao = val;

  bool hasSituacao() => _situacao != null;

  // "quant_linha_distribuicao" field.
  int? _quantLinhaDistribuicao;
  int get quantLinhaDistribuicao => _quantLinhaDistribuicao ?? 0;
  set quantLinhaDistribuicao(int? val) => _quantLinhaDistribuicao = val;

  void incrementQuantLinhaDistribuicao(int amount) =>
      quantLinhaDistribuicao = quantLinhaDistribuicao + amount;

  bool hasQuantLinhaDistribuicao() => _quantLinhaDistribuicao != null;

  // "quant_linha_lateral" field.
  int? _quantLinhaLateral;
  int get quantLinhaLateral => _quantLinhaLateral ?? 0;
  set quantLinhaLateral(int? val) => _quantLinhaLateral = val;

  void incrementQuantLinhaLateral(int amount) =>
      quantLinhaLateral = quantLinhaLateral + amount;

  bool hasQuantLinhaLateral() => _quantLinhaLateral != null;

  static TblBlocosStruct fromMap(Map<String, dynamic> data) => TblBlocosStruct(
        idIndex: castToType<int>(data['id_index']),
        codigoSetor: castToType<int>(data['codigo_setor']),
        codigo: castToType<int>(data['codigo']),
        nome: data['nome'] as String?,
        totalPerdaCarga: castToType<double>(data['total_perda_carga']),
        comprimento1: castToType<double>(data['comprimento1']),
        comprimento2: castToType<double>(data['comprimento2']),
        diametro1: data['diametro1'] as String?,
        diametro2: data['diametro2'] as String?,
        situacao: data['situacao'] as bool?,
        quantLinhaDistribuicao:
            castToType<int>(data['quant_linha_distribuicao']),
        quantLinhaLateral: castToType<int>(data['quant_linha_lateral']),
      );

  static TblBlocosStruct? maybeFromMap(dynamic data) => data is Map
      ? TblBlocosStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_index': _idIndex,
        'codigo_setor': _codigoSetor,
        'codigo': _codigo,
        'nome': _nome,
        'total_perda_carga': _totalPerdaCarga,
        'comprimento1': _comprimento1,
        'comprimento2': _comprimento2,
        'diametro1': _diametro1,
        'diametro2': _diametro2,
        'situacao': _situacao,
        'quant_linha_distribuicao': _quantLinhaDistribuicao,
        'quant_linha_lateral': _quantLinhaLateral,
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
        'comprimento1': serializeParam(
          _comprimento1,
          ParamType.double,
        ),
        'comprimento2': serializeParam(
          _comprimento2,
          ParamType.double,
        ),
        'diametro1': serializeParam(
          _diametro1,
          ParamType.String,
        ),
        'diametro2': serializeParam(
          _diametro2,
          ParamType.String,
        ),
        'situacao': serializeParam(
          _situacao,
          ParamType.bool,
        ),
        'quant_linha_distribuicao': serializeParam(
          _quantLinhaDistribuicao,
          ParamType.int,
        ),
        'quant_linha_lateral': serializeParam(
          _quantLinhaLateral,
          ParamType.int,
        ),
      }.withoutNulls;

  static TblBlocosStruct fromSerializableMap(Map<String, dynamic> data) =>
      TblBlocosStruct(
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
        comprimento1: deserializeParam(
          data['comprimento1'],
          ParamType.double,
          false,
        ),
        comprimento2: deserializeParam(
          data['comprimento2'],
          ParamType.double,
          false,
        ),
        diametro1: deserializeParam(
          data['diametro1'],
          ParamType.String,
          false,
        ),
        diametro2: deserializeParam(
          data['diametro2'],
          ParamType.String,
          false,
        ),
        situacao: deserializeParam(
          data['situacao'],
          ParamType.bool,
          false,
        ),
        quantLinhaDistribuicao: deserializeParam(
          data['quant_linha_distribuicao'],
          ParamType.int,
          false,
        ),
        quantLinhaLateral: deserializeParam(
          data['quant_linha_lateral'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'TblBlocosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TblBlocosStruct &&
        idIndex == other.idIndex &&
        codigoSetor == other.codigoSetor &&
        codigo == other.codigo &&
        nome == other.nome &&
        totalPerdaCarga == other.totalPerdaCarga &&
        comprimento1 == other.comprimento1 &&
        comprimento2 == other.comprimento2 &&
        diametro1 == other.diametro1 &&
        diametro2 == other.diametro2 &&
        situacao == other.situacao &&
        quantLinhaDistribuicao == other.quantLinhaDistribuicao &&
        quantLinhaLateral == other.quantLinhaLateral;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idIndex,
        codigoSetor,
        codigo,
        nome,
        totalPerdaCarga,
        comprimento1,
        comprimento2,
        diametro1,
        diametro2,
        situacao,
        quantLinhaDistribuicao,
        quantLinhaLateral
      ]);
}

TblBlocosStruct createTblBlocosStruct({
  int? idIndex,
  int? codigoSetor,
  int? codigo,
  String? nome,
  double? totalPerdaCarga,
  double? comprimento1,
  double? comprimento2,
  String? diametro1,
  String? diametro2,
  bool? situacao,
  int? quantLinhaDistribuicao,
  int? quantLinhaLateral,
}) =>
    TblBlocosStruct(
      idIndex: idIndex,
      codigoSetor: codigoSetor,
      codigo: codigo,
      nome: nome,
      totalPerdaCarga: totalPerdaCarga,
      comprimento1: comprimento1,
      comprimento2: comprimento2,
      diametro1: diametro1,
      diametro2: diametro2,
      situacao: situacao,
      quantLinhaDistribuicao: quantLinhaDistribuicao,
      quantLinhaLateral: quantLinhaLateral,
    );
