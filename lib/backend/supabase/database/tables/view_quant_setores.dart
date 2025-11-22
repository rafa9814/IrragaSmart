import '../database.dart';

class ViewQuantSetoresTable extends SupabaseTable<ViewQuantSetoresRow> {
  @override
  String get tableName => 'view_quant_setores';

  @override
  ViewQuantSetoresRow createRow(Map<String, dynamic> data) =>
      ViewQuantSetoresRow(data);
}

class ViewQuantSetoresRow extends SupabaseDataRow {
  ViewQuantSetoresRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantSetoresTable();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get quantSetores => getField<int>('quant_setores');
  set quantSetores(int? value) => setField<int>('quant_setores', value);

  double? get maiorPerdaCarga => getField<double>('maior_perda_carga');
  set maiorPerdaCarga(double? value) =>
      setField<double>('maior_perda_carga', value);
}
