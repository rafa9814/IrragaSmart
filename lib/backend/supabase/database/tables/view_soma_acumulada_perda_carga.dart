import '../database.dart';

class ViewSomaAcumuladaPerdaCargaTable
    extends SupabaseTable<ViewSomaAcumuladaPerdaCargaRow> {
  @override
  String get tableName => 'view_soma_acumulada_perda_carga';

  @override
  ViewSomaAcumuladaPerdaCargaRow createRow(Map<String, dynamic> data) =>
      ViewSomaAcumuladaPerdaCargaRow(data);
}

class ViewSomaAcumuladaPerdaCargaRow extends SupabaseDataRow {
  ViewSomaAcumuladaPerdaCargaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewSomaAcumuladaPerdaCargaTable();

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idLinhaPrincipal => getField<int>('id_linha_principal');
  set idLinhaPrincipal(int? value) =>
      setField<int>('id_linha_principal', value);

  int? get idTrecho => getField<int>('id_trecho');
  set idTrecho(int? value) => setField<int>('id_trecho', value);

  String? get nomeLinhaPrincipal => getField<String>('nome_linha_principal');
  set nomeLinhaPrincipal(String? value) =>
      setField<String>('nome_linha_principal', value);

  double? get perdaCarga => getField<double>('perda_carga');
  set perdaCarga(double? value) => setField<double>('perda_carga', value);

  double? get somaAcumulada => getField<double>('soma_acumulada');
  set somaAcumulada(double? value) => setField<double>('soma_acumulada', value);

  double? get pressaolinhaprincipal =>
      getField<double>('pressaolinhaprincipal');
  set pressaolinhaprincipal(double? value) =>
      setField<double>('pressaolinhaprincipal', value);
}
