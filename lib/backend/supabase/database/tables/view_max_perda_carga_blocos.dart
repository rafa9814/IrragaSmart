import '../database.dart';

class ViewMaxPerdaCargaBlocosTable
    extends SupabaseTable<ViewMaxPerdaCargaBlocosRow> {
  @override
  String get tableName => 'view_max_perda_carga_blocos';

  @override
  ViewMaxPerdaCargaBlocosRow createRow(Map<String, dynamic> data) =>
      ViewMaxPerdaCargaBlocosRow(data);
}

class ViewMaxPerdaCargaBlocosRow extends SupabaseDataRow {
  ViewMaxPerdaCargaBlocosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewMaxPerdaCargaBlocosTable();

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idSetor => getField<int>('id_setor');
  set idSetor(int? value) => setField<int>('id_setor', value);

  double? get maiorPerdaCarga => getField<double>('maior_perda_carga');
  set maiorPerdaCarga(double? value) =>
      setField<double>('maior_perda_carga', value);
}
