import '../database.dart';

class ViewQuantLinhasPrincTable extends SupabaseTable<ViewQuantLinhasPrincRow> {
  @override
  String get tableName => 'view_quant_linhas_princ';

  @override
  ViewQuantLinhasPrincRow createRow(Map<String, dynamic> data) =>
      ViewQuantLinhasPrincRow(data);
}

class ViewQuantLinhasPrincRow extends SupabaseDataRow {
  ViewQuantLinhasPrincRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantLinhasPrincTable();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get quantLinhas => getField<int>('quant_linhas');
  set quantLinhas(int? value) => setField<int>('quant_linhas', value);
}
