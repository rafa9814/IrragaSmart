import '../database.dart';

class ViewListaSetoresTable extends SupabaseTable<ViewListaSetoresRow> {
  @override
  String get tableName => 'view_lista_setores';

  @override
  ViewListaSetoresRow createRow(Map<String, dynamic> data) =>
      ViewListaSetoresRow(data);
}

class ViewListaSetoresRow extends SupabaseDataRow {
  ViewListaSetoresRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewListaSetoresTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get quantBlocos => getField<int>('quant_blocos');
  set quantBlocos(int? value) => setField<int>('quant_blocos', value);

  double? get maiorPerdaCargaBlocos =>
      getField<double>('maior_perda_carga_blocos');
  set maiorPerdaCargaBlocos(double? value) =>
      setField<double>('maior_perda_carga_blocos', value);

  double? get maiorVariacaoBloco => getField<double>('maior_variacao_bloco');
  set maiorVariacaoBloco(double? value) =>
      setField<double>('maior_variacao_bloco', value);
}
