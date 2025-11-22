import '../database.dart';

class ViewQuantAspersorLocalizadaTable
    extends SupabaseTable<ViewQuantAspersorLocalizadaRow> {
  @override
  String get tableName => 'view_quant_aspersor_localizada';

  @override
  ViewQuantAspersorLocalizadaRow createRow(Map<String, dynamic> data) =>
      ViewQuantAspersorLocalizadaRow(data);
}

class ViewQuantAspersorLocalizadaRow extends SupabaseDataRow {
  ViewQuantAspersorLocalizadaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantAspersorLocalizadaTable();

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

  double? get totalAspersores => getField<double>('total_aspersores');
  set totalAspersores(double? value) =>
      setField<double>('total_aspersores', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);
}
