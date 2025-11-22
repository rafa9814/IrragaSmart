import '../database.dart';

class ViewListaBlocosTable extends SupabaseTable<ViewListaBlocosRow> {
  @override
  String get tableName => 'view_lista_blocos';

  @override
  ViewListaBlocosRow createRow(Map<String, dynamic> data) =>
      ViewListaBlocosRow(data);
}

class ViewListaBlocosRow extends SupabaseDataRow {
  ViewListaBlocosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewListaBlocosTable();

  int? get quantLinhaDistr => getField<int>('quant_linha_distr');
  set quantLinhaDistr(int? value) => setField<int>('quant_linha_distr', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);

  double? get comprimentoTotalDistr =>
      getField<double>('comprimento_total_distr');
  set comprimentoTotalDistr(double? value) =>
      setField<double>('comprimento_total_distr', value);

  double? get totalDesnivel => getField<double>('total_desnivel');
  set totalDesnivel(double? value) => setField<double>('total_desnivel', value);

  double? get comprimentoTotalLateral =>
      getField<double>('comprimento_total_lateral');
  set comprimentoTotalLateral(double? value) =>
      setField<double>('comprimento_total_lateral', value);

  double? get desnivel => getField<double>('desnivel');
  set desnivel(double? value) => setField<double>('desnivel', value);

  double? get comprimento1 => getField<double>('comprimento1');
  set comprimento1(double? value) => setField<double>('comprimento1', value);

  double? get comprimento2 => getField<double>('comprimento2');
  set comprimento2(double? value) => setField<double>('comprimento2', value);

  String? get tubo1 => getField<String>('tubo1');
  set tubo1(String? value) => setField<String>('tubo1', value);

  String? get tubo2 => getField<String>('tubo2');
  set tubo2(String? value) => setField<String>('tubo2', value);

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

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  double? get pressaoEntrada => getField<double>('pressao_entrada');
  set pressaoEntrada(double? value) =>
      setField<double>('pressao_entrada', value);

  double? get variacaoBloco => getField<double>('variacao_bloco');
  set variacaoBloco(double? value) => setField<double>('variacao_bloco', value);

  double? get pressaoFim => getField<double>('pressao_fim');
  set pressaoFim(double? value) => setField<double>('pressao_fim', value);
}
