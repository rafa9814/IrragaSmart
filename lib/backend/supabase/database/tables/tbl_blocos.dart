import '../database.dart';

class TblBlocosTable extends SupabaseTable<TblBlocosRow> {
  @override
  String get tableName => 'tbl_blocos';

  @override
  TblBlocosRow createRow(Map<String, dynamic> data) => TblBlocosRow(data);
}

class TblBlocosRow extends SupabaseDataRow {
  TblBlocosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblBlocosTable();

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

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  int get idSetor => getField<int>('id_setor')!;
  set idSetor(int value) => setField<int>('id_setor', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  double? get perdaTotal => getField<double>('perda_total');
  set perdaTotal(double? value) => setField<double>('perda_total', value);

  double? get comprimento1 => getField<double>('comprimento1');
  set comprimento1(double? value) => setField<double>('comprimento1', value);

  double? get comprimento2 => getField<double>('comprimento2');
  set comprimento2(double? value) => setField<double>('comprimento2', value);

  double? get diametro1 => getField<double>('diametro1');
  set diametro1(double? value) => setField<double>('diametro1', value);

  double? get diametro2 => getField<double>('diametro2');
  set diametro2(double? value) => setField<double>('diametro2', value);

  int? get qtLinhaDistribuicao => getField<int>('qt_linha_distribuicao');
  set qtLinhaDistribuicao(int? value) =>
      setField<int>('qt_linha_distribuicao', value);

  String? get diametro1nominal => getField<String>('diametro1nominal');
  set diametro1nominal(String? value) =>
      setField<String>('diametro1nominal', value);

  String? get diametro2nominal => getField<String>('diametro2nominal');
  set diametro2nominal(String? value) =>
      setField<String>('diametro2nominal', value);

  double? get pressaoEntrada => getField<double>('pressao_entrada');
  set pressaoEntrada(double? value) =>
      setField<double>('pressao_entrada', value);

  double? get variacaoBloco => getField<double>('variacao_bloco');
  set variacaoBloco(double? value) => setField<double>('variacao_bloco', value);

  double? get pressaoFim => getField<double>('pressao_fim');
  set pressaoFim(double? value) => setField<double>('pressao_fim', value);
}
