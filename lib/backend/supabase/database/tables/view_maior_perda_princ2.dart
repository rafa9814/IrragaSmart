import '../database.dart';

class ViewMaiorPerdaPrinc2Table extends SupabaseTable<ViewMaiorPerdaPrinc2Row> {
  @override
  String get tableName => 'view_maior_perda_princ2';

  @override
  ViewMaiorPerdaPrinc2Row createRow(Map<String, dynamic> data) =>
      ViewMaiorPerdaPrinc2Row(data);
}

class ViewMaiorPerdaPrinc2Row extends SupabaseDataRow {
  ViewMaiorPerdaPrinc2Row(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewMaiorPerdaPrinc2Table();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  double? get maiorPerda => getField<double>('maior_perda');
  set maiorPerda(double? value) => setField<double>('maior_perda', value);
}
