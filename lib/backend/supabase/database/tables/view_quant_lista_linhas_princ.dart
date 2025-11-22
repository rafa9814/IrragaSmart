import '../database.dart';

class ViewQuantListaLinhasPrincTable
    extends SupabaseTable<ViewQuantListaLinhasPrincRow> {
  @override
  String get tableName => 'view_quant_lista_linhas_princ';

  @override
  ViewQuantListaLinhasPrincRow createRow(Map<String, dynamic> data) =>
      ViewQuantListaLinhasPrincRow(data);
}

class ViewQuantListaLinhasPrincRow extends SupabaseDataRow {
  ViewQuantListaLinhasPrincRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantListaLinhasPrincTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  String? get idUserSupabase => getField<String>('id_user_supabase');
  set idUserSupabase(String? value) =>
      setField<String>('id_user_supabase', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get quantTrechos => getField<int>('quant_trechos');
  set quantTrechos(int? value) => setField<int>('quant_trechos', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);

  double? get maiorSomaPerdaCarga => getField<double>('maior_soma_perda_carga');
  set maiorSomaPerdaCarga(double? value) =>
      setField<double>('maior_soma_perda_carga', value);
}
