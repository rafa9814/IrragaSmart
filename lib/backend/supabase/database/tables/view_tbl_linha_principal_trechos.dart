import '../database.dart';

class ViewTblLinhaPrincipalTrechosTable
    extends SupabaseTable<ViewTblLinhaPrincipalTrechosRow> {
  @override
  String get tableName => 'view_tbl_linha_principal_trechos';

  @override
  ViewTblLinhaPrincipalTrechosRow createRow(Map<String, dynamic> data) =>
      ViewTblLinhaPrincipalTrechosRow(data);
}

class ViewTblLinhaPrincipalTrechosRow extends SupabaseDataRow {
  ViewTblLinhaPrincipalTrechosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewTblLinhaPrincipalTrechosTable();

  int? get quant => getField<int>('quant');
  set quant(int? value) => setField<int>('quant', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  int? get idLinhaPrincipal => getField<int>('id_linha_principal');
  set idLinhaPrincipal(int? value) =>
      setField<int>('id_linha_principal', value);
}
