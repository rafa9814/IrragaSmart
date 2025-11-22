import '../database.dart';

class ViewToalPerdaCargaPrincTable
    extends SupabaseTable<ViewToalPerdaCargaPrincRow> {
  @override
  String get tableName => 'view_toal_perda_carga_princ';

  @override
  ViewToalPerdaCargaPrincRow createRow(Map<String, dynamic> data) =>
      ViewToalPerdaCargaPrincRow(data);
}

class ViewToalPerdaCargaPrincRow extends SupabaseDataRow {
  ViewToalPerdaCargaPrincRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewToalPerdaCargaPrincTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idLinhaPrincipal => getField<int>('id_linha_principal');
  set idLinhaPrincipal(int? value) =>
      setField<int>('id_linha_principal', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);
}
