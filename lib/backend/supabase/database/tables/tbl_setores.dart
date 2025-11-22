import '../database.dart';

class TblSetoresTable extends SupabaseTable<TblSetoresRow> {
  @override
  String get tableName => 'tbl_setores';

  @override
  TblSetoresRow createRow(Map<String, dynamic> data) => TblSetoresRow(data);
}

class TblSetoresRow extends SupabaseDataRow {
  TblSetoresRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblSetoresTable();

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

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  double? get maiorPerdaCarga => getField<double>('maior_perda_carga');
  set maiorPerdaCarga(double? value) =>
      setField<double>('maior_perda_carga', value);

  int? get quantidadeBlocos => getField<int>('quantidade_blocos');
  set quantidadeBlocos(int? value) => setField<int>('quantidade_blocos', value);
}
