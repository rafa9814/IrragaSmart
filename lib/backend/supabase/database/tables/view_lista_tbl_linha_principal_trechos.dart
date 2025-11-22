import '../database.dart';

class ViewListaTblLinhaPrincipalTrechosTable
    extends SupabaseTable<ViewListaTblLinhaPrincipalTrechosRow> {
  @override
  String get tableName => 'view_lista_tbl_linha_principal_trechos';

  @override
  ViewListaTblLinhaPrincipalTrechosRow createRow(Map<String, dynamic> data) =>
      ViewListaTblLinhaPrincipalTrechosRow(data);
}

class ViewListaTblLinhaPrincipalTrechosRow extends SupabaseDataRow {
  ViewListaTblLinhaPrincipalTrechosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewListaTblLinhaPrincipalTrechosTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  int? get idLinhaPrincipal => getField<int>('id_linha_principal');
  set idLinhaPrincipal(int? value) =>
      setField<int>('id_linha_principal', value);

  bool? get situacao => getField<bool>('situacao');
  set situacao(bool? value) => setField<bool>('situacao', value);

  int? get numAspessores => getField<int>('num_aspessores');
  set numAspessores(int? value) => setField<int>('num_aspessores', value);

  double? get diametro => getField<double>('diametro');
  set diametro(double? value) => setField<double>('diametro', value);

  double? get comprimento => getField<double>('comprimento');
  set comprimento(double? value) => setField<double>('comprimento', value);

  double? get desnivel => getField<double>('desnivel');
  set desnivel(double? value) => setField<double>('desnivel', value);

  double? get perdaCarga => getField<double>('perda_carga');
  set perdaCarga(double? value) => setField<double>('perda_carga', value);

  double? get vazao => getField<double>('vazao');
  set vazao(double? value) => setField<double>('vazao', value);

  String? get nomeTubo => getField<String>('nome_tubo');
  set nomeTubo(String? value) => setField<String>('nome_tubo', value);

  double? get pressaoInicio => getField<double>('pressao_inicio');
  set pressaoInicio(double? value) => setField<double>('pressao_inicio', value);
}
