import '../database.dart';

class ViewLinhaDistribuicaoTable
    extends SupabaseTable<ViewLinhaDistribuicaoRow> {
  @override
  String get tableName => 'view_linha_distribuicao';

  @override
  ViewLinhaDistribuicaoRow createRow(Map<String, dynamic> data) =>
      ViewLinhaDistribuicaoRow(data);
}

class ViewLinhaDistribuicaoRow extends SupabaseDataRow {
  ViewLinhaDistribuicaoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewLinhaDistribuicaoTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get dataCadastro => getField<DateTime>('data_cadastro');
  set dataCadastro(DateTime? value) =>
      setField<DateTime>('data_cadastro', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  bool? get situacao => getField<bool>('situacao');
  set situacao(bool? value) => setField<bool>('situacao', value);

  int? get idSetor => getField<int>('id_setor');
  set idSetor(int? value) => setField<int>('id_setor', value);

  int? get idBloco => getField<int>('id_bloco');
  set idBloco(int? value) => setField<int>('id_bloco', value);

  int? get linha => getField<int>('linha');
  set linha(int? value) => setField<int>('linha', value);

  int? get numeroAspersores => getField<int>('numero_aspersores');
  set numeroAspersores(int? value) => setField<int>('numero_aspersores', value);

  double? get diametroTubo => getField<double>('diametro_tubo');
  set diametroTubo(double? value) => setField<double>('diametro_tubo', value);

  double? get comprimento => getField<double>('comprimento');
  set comprimento(double? value) => setField<double>('comprimento', value);

  double? get desnivel => getField<double>('desnivel');
  set desnivel(double? value) => setField<double>('desnivel', value);

  double? get perdaCarga => getField<double>('perda_carga');
  set perdaCarga(double? value) => setField<double>('perda_carga', value);

  double? get vazao => getField<double>('vazao');
  set vazao(double? value) => setField<double>('vazao', value);

  double? get denivel => getField<double>('denivel');
  set denivel(double? value) => setField<double>('denivel', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  double? get diametroInterno => getField<double>('diametro_interno');
  set diametroInterno(double? value) =>
      setField<double>('diametro_interno', value);

  double? get pn => getField<double>('pn');
  set pn(double? value) => setField<double>('pn', value);

  double? get pressaoFim => getField<double>('pressao_fim');
  set pressaoFim(double? value) => setField<double>('pressao_fim', value);

  String? get tipoLinha => getField<String>('tipo_linha');
  set tipoLinha(String? value) => setField<String>('tipo_linha', value);

  int? get idDistribuicao => getField<int>('id_distribuicao');
  set idDistribuicao(int? value) => setField<int>('id_distribuicao', value);

  int? get idLinhaDistribuicao => getField<int>('id_linha_distribuicao');
  set idLinhaDistribuicao(int? value) =>
      setField<int>('id_linha_distribuicao', value);

  String? get nomeSetor => getField<String>('nome_setor');
  set nomeSetor(String? value) => setField<String>('nome_setor', value);

  String? get nomeBloco => getField<String>('nome_bloco');
  set nomeBloco(String? value) => setField<String>('nome_bloco', value);

  double? get pressaoFimVariavel => getField<double>('pressao_fim_variavel');
  set pressaoFimVariavel(double? value) =>
      setField<double>('pressao_fim_variavel', value);
}
