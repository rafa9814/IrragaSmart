import '../database.dart';

class ViewMaiorPerdaPrincTable extends SupabaseTable<ViewMaiorPerdaPrincRow> {
  @override
  String get tableName => 'view_maior_perda_princ';

  @override
  ViewMaiorPerdaPrincRow createRow(Map<String, dynamic> data) =>
      ViewMaiorPerdaPrincRow(data);
}

class ViewMaiorPerdaPrincRow extends SupabaseDataRow {
  ViewMaiorPerdaPrincRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewMaiorPerdaPrincTable();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  double? get maiorPerda => getField<double>('maior_perda');
  set maiorPerda(double? value) => setField<double>('maior_perda', value);
}
