import '../database.dart';

class TblLinhaPrincipalTable extends SupabaseTable<TblLinhaPrincipalRow> {
  @override
  String get tableName => 'tbl_linha_principal';

  @override
  TblLinhaPrincipalRow createRow(Map<String, dynamic> data) =>
      TblLinhaPrincipalRow(data);
}

class TblLinhaPrincipalRow extends SupabaseDataRow {
  TblLinhaPrincipalRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblLinhaPrincipalTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  int get idProfissional => getField<int>('id_profissional')!;
  set idProfissional(int value) => setField<int>('id_profissional', value);

  int get idProjeto => getField<int>('id_projeto')!;
  set idProjeto(int value) => setField<int>('id_projeto', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  int? get quantTrechos => getField<int>('quant_trechos');
  set quantTrechos(int? value) => setField<int>('quant_trechos', value);

  double? get perda => getField<double>('perda');
  set perda(double? value) => setField<double>('perda', value);

  double? get comprimento => getField<double>('comprimento');
  set comprimento(double? value) => setField<double>('comprimento', value);

  double? get vazao => getField<double>('vazao');
  set vazao(double? value) => setField<double>('vazao', value);

  int? get aspessores => getField<int>('aspessores');
  set aspessores(int? value) => setField<int>('aspessores', value);

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  double? get desnivel => getField<double>('desnivel');
  set desnivel(double? value) => setField<double>('desnivel', value);
}
