import '../database.dart';

class ViewListaLinhasPrincTable extends SupabaseTable<ViewListaLinhasPrincRow> {
  @override
  String get tableName => 'view_lista_linhas_princ';

  @override
  ViewListaLinhasPrincRow createRow(Map<String, dynamic> data) =>
      ViewListaLinhasPrincRow(data);
}

class ViewListaLinhasPrincRow extends SupabaseDataRow {
  ViewListaLinhasPrincRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewListaLinhasPrincTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get quantTrechos => getField<int>('quant_trechos');
  set quantTrechos(int? value) => setField<int>('quant_trechos', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);

  double? get totalComprimento => getField<double>('total_comprimento');
  set totalComprimento(double? value) =>
      setField<double>('total_comprimento', value);

  double? get totalDesnivel => getField<double>('total_desnivel');
  set totalDesnivel(double? value) => setField<double>('total_desnivel', value);

  double? get maiorVazao => getField<double>('maior_vazao');
  set maiorVazao(double? value) => setField<double>('maior_vazao', value);

  String? get nomeDrop => getField<String>('nome_drop');
  set nomeDrop(String? value) => setField<String>('nome_drop', value);
}
