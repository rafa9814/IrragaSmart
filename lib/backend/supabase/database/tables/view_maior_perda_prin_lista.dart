import '../database.dart';

class ViewMaiorPerdaPrinListaTable
    extends SupabaseTable<ViewMaiorPerdaPrinListaRow> {
  @override
  String get tableName => 'view_maior_perda_prin_lista';

  @override
  ViewMaiorPerdaPrinListaRow createRow(Map<String, dynamic> data) =>
      ViewMaiorPerdaPrinListaRow(data);
}

class ViewMaiorPerdaPrinListaRow extends SupabaseDataRow {
  ViewMaiorPerdaPrinListaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewMaiorPerdaPrinListaTable();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get idUserSupabase => getField<String>('id_user_supabase');
  set idUserSupabase(String? value) =>
      setField<String>('id_user_supabase', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get quantLinhas => getField<int>('quant_linhas');
  set quantLinhas(int? value) => setField<int>('quant_linhas', value);

  double? get maiorPerda => getField<double>('maior_perda');
  set maiorPerda(double? value) => setField<double>('maior_perda', value);
}
