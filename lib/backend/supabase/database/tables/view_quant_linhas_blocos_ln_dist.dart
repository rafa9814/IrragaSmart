import '../database.dart';

class ViewQuantLinhasBlocosLnDistTable
    extends SupabaseTable<ViewQuantLinhasBlocosLnDistRow> {
  @override
  String get tableName => 'view_quant_linhas_blocos_ln_dist';

  @override
  ViewQuantLinhasBlocosLnDistRow createRow(Map<String, dynamic> data) =>
      ViewQuantLinhasBlocosLnDistRow(data);
}

class ViewQuantLinhasBlocosLnDistRow extends SupabaseDataRow {
  ViewQuantLinhasBlocosLnDistRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantLinhasBlocosLnDistTable();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idSetor => getField<int>('id_setor');
  set idSetor(int? value) => setField<int>('id_setor', value);

  int? get idBloco => getField<int>('id_bloco');
  set idBloco(int? value) => setField<int>('id_bloco', value);

  int? get quantLinhas => getField<int>('quant_linhas');
  set quantLinhas(int? value) => setField<int>('quant_linhas', value);
}
