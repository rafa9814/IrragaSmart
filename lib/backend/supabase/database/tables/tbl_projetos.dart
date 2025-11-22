import '../database.dart';

class TblProjetosTable extends SupabaseTable<TblProjetosRow> {
  @override
  String get tableName => 'tbl_projetos';

  @override
  TblProjetosRow createRow(Map<String, dynamic> data) => TblProjetosRow(data);
}

class TblProjetosRow extends SupabaseDataRow {
  TblProjetosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblProjetosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get nomeProprietario => getField<String>('nome_proprietario');
  set nomeProprietario(String? value) =>
      setField<String>('nome_proprietario', value);

  String? get nomeFazenda => getField<String>('nome_fazenda');
  set nomeFazenda(String? value) => setField<String>('nome_fazenda', value);

  String? get municipio => getField<String>('municipio');
  set municipio(String? value) => setField<String>('municipio', value);

  String? get cultura => getField<String>('cultura');
  set cultura(String? value) => setField<String>('cultura', value);

  String? get telefone => getField<String>('telefone');
  set telefone(String? value) => setField<String>('telefone', value);

  int get idProfissional => getField<int>('id_profissional')!;
  set idProfissional(int value) => setField<int>('id_profissional', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  double? get laminaLiquida => getField<double>('lamina_liquida');
  set laminaLiquida(double? value) => setField<double>('lamina_liquida', value);

  int? get turnoRega => getField<int>('turno_rega');
  set turnoRega(int? value) => setField<int>('turno_rega', value);

  double? get eficienciaIrrigacao => getField<double>('eficiencia_irrigacao');
  set eficienciaIrrigacao(double? value) =>
      setField<double>('eficiencia_irrigacao', value);

  int? get numeroSetores => getField<int>('numero_setores');
  set numeroSetores(int? value) => setField<int>('numero_setores', value);

  String? get modeloEmissor => getField<String>('modelo_emissor');
  set modeloEmissor(String? value) => setField<String>('modelo_emissor', value);

  double? get pressaoServico => getField<double>('pressao_servico');
  set pressaoServico(double? value) =>
      setField<double>('pressao_servico', value);

  double? get vazaoEmissor => getField<double>('vazao_emissor');
  set vazaoEmissor(double? value) => setField<double>('vazao_emissor', value);

  double? get areaIrrigada => getField<double>('area_irrigada');
  set areaIrrigada(double? value) => setField<double>('area_irrigada', value);

  double? get espacamentoEmissores => getField<double>('espacamento_emissores');
  set espacamentoEmissores(double? value) =>
      setField<double>('espacamento_emissores', value);

  double? get espacamentoLaterais => getField<double>('espacamento_laterais');
  set espacamentoLaterais(double? value) =>
      setField<double>('espacamento_laterais', value);

  double? get alturaEmissor => getField<double>('altura_emissor');
  set alturaEmissor(double? value) => setField<double>('altura_emissor', value);

  double? get perdaCargaValvula => getField<double>('perda_carga_valvula');
  set perdaCargaValvula(double? value) =>
      setField<double>('perda_carga_valvula', value);

  double? get coeficienteSucao => getField<double>('coeficiente_sucao');
  set coeficienteSucao(double? value) =>
      setField<double>('coeficiente_sucao', value);

  double? get diametroSucao => getField<double>('diametro_sucao');
  set diametroSucao(double? value) => setField<double>('diametro_sucao', value);

  double? get desnivelSucao => getField<double>('desnivel_sucao');
  set desnivelSucao(double? value) => setField<double>('desnivel_sucao', value);

  double? get diametroRecalque => getField<double>('diametro_recalque');
  set diametroRecalque(double? value) =>
      setField<double>('diametro_recalque', value);

  double? get desnivelRecalque => getField<double>('desnivel_recalque');
  set desnivelRecalque(double? value) =>
      setField<double>('desnivel_recalque', value);

  double? get calcVazaoSetor => getField<double>('calc_vazao_setor');
  set calcVazaoSetor(double? value) =>
      setField<double>('calc_vazao_setor', value);

  double? get comprimentoSucao => getField<double>('comprimento_sucao');
  set comprimentoSucao(double? value) =>
      setField<double>('comprimento_sucao', value);

  double? get comprimentoRecalque => getField<double>('comprimento_recalque');
  set comprimentoRecalque(double? value) =>
      setField<double>('comprimento_recalque', value);

  double? get coeficienteRecalque => getField<double>('coeficiente_recalque');
  set coeficienteRecalque(double? value) =>
      setField<double>('coeficiente_recalque', value);

  double? get calcLaminaBruta => getField<double>('calc_lamina_bruta');
  set calcLaminaBruta(double? value) =>
      setField<double>('calc_lamina_bruta', value);

  double? get calcFuncionamentoSetor =>
      getField<double>('calc_funcionamento_setor');
  set calcFuncionamentoSetor(double? value) =>
      setField<double>('calc_funcionamento_setor', value);

  double? get calcIrrigacaoDia => getField<double>('calc_irrigacao_dia');
  set calcIrrigacaoDia(double? value) =>
      setField<double>('calc_irrigacao_dia', value);

  double? get calcAspersoresArea => getField<double>('calc_aspersores_area');
  set calcAspersoresArea(double? value) =>
      setField<double>('calc_aspersores_area', value);

  double? get calcAspersoresSetor => getField<double>('calc_aspersores_setor');
  set calcAspersoresSetor(double? value) =>
      setField<double>('calc_aspersores_setor', value);

  bool get projetoConcluido => getField<bool>('projeto_concluido')!;
  set projetoConcluido(bool value) =>
      setField<bool>('projeto_concluido', value);

  String? get sistemaIrrigacao => getField<String>('sistema_irrigacao');
  set sistemaIrrigacao(String? value) =>
      setField<String>('sistema_irrigacao', value);

  int get idTipoIrrigacao => getField<int>('id_tipo_irrigacao')!;
  set idTipoIrrigacao(int value) => setField<int>('id_tipo_irrigacao', value);

  bool get projetoFinalizado => getField<bool>('projeto_finalizado')!;
  set projetoFinalizado(bool value) =>
      setField<bool>('projeto_finalizado', value);

  double? get areaSobreada => getField<double>('area_sobreada');
  set areaSobreada(double? value) => setField<double>('area_sobreada', value);

  double? get fatorCobertura => getField<double>('fator_cobertura');
  set fatorCobertura(double? value) =>
      setField<double>('fator_cobertura', value);

  double? get volumePPlanta => getField<double>('volume_p_planta');
  set volumePPlanta(double? value) =>
      setField<double>('volume_p_planta', value);

  double? get espacoLinhasPlan => getField<double>('espaco_linhas_plan');
  set espacoLinhasPlan(double? value) =>
      setField<double>('espaco_linhas_plan', value);

  double? get espacoEntrePlan => getField<double>('espaco_entre_plan');
  set espacoEntrePlan(double? value) =>
      setField<double>('espaco_entre_plan', value);

  double? get silte => getField<double>('silte');
  set silte(double? value) => setField<double>('silte', value);

  double? get argila => getField<double>('argila');
  set argila(double? value) => setField<double>('argila', value);

  double? get capacidadeCampo => getField<double>('capacidade_campo');
  set capacidadeCampo(double? value) =>
      setField<double>('capacidade_campo', value);

  double? get pontoMurcha => getField<double>('ponto_murcha');
  set pontoMurcha(double? value) => setField<double>('ponto_murcha', value);

  double? get profundidade => getField<double>('profundidade');
  set profundidade(double? value) => setField<double>('profundidade', value);

  double? get fator => getField<double>('fator');
  set fator(double? value) => setField<double>('fator', value);

  double? get densidade => getField<double>('densidade');
  set densidade(double? value) => setField<double>('densidade', value);

  double? get et0 => getField<double>('et0');
  set et0(double? value) => setField<double>('et0', value);

  double? get kc => getField<double>('kc');
  set kc(double? value) => setField<double>('kc', value);

  double? get cra => getField<double>('cra');
  set cra(double? value) => setField<double>('cra', value);

  double? get turnoRegaCalc => getField<double>('turno_rega_calc');
  set turnoRegaCalc(double? value) =>
      setField<double>('turno_rega_calc', value);

  double? get etc => getField<double>('etc');
  set etc(double? value) => setField<double>('etc', value);

  double? get calcLaminaLiquida => getField<double>('calc_lamina_liquida');
  set calcLaminaLiquida(double? value) =>
      setField<double>('calc_lamina_liquida', value);

  double? get velocidadeSuc => getField<double>('velocidade_suc');
  set velocidadeSuc(double? value) => setField<double>('velocidade_suc', value);

  double? get velocidadeRec => getField<double>('velocidade_rec');
  set velocidadeRec(double? value) => setField<double>('velocidade_rec', value);

  double? get perdaSucao => getField<double>('perda_sucao');
  set perdaSucao(double? value) => setField<double>('perda_sucao', value);

  double? get perdaRecalque => getField<double>('perda_recalque');
  set perdaRecalque(double? value) => setField<double>('perda_recalque', value);

  double? get vazaoSetor => getField<double>('vazao_setor');
  set vazaoSetor(double? value) => setField<double>('vazao_setor', value);

  double? get areaSetor => getField<double>('area_setor');
  set areaSetor(double? value) => setField<double>('area_setor', value);

  int? get numeroEmissor => getField<int>('numero_Emissor');
  set numeroEmissor(int? value) => setField<int>('numero_Emissor', value);

  int? get escolherInicio => getField<int>('escolher_inicio');
  set escolherInicio(int? value) => setField<int>('escolher_inicio', value);

  String? get coordenadaDXF => getField<String>('coordenadaDXF');
  set coordenadaDXF(String? value) => setField<String>('coordenadaDXF', value);

  String? get bombaDXF => getField<String>('bombaDXF');
  set bombaDXF(String? value) => setField<String>('bombaDXF', value);

  String? get nomeDXF => getField<String>('nomeDXF');
  set nomeDXF(String? value) => setField<String>('nomeDXF', value);

  String? get curvanivelDXF => getField<String>('curvanivelDXF');
  set curvanivelDXF(String? value) => setField<String>('curvanivelDXF', value);

  int? get numFaixasDXF => getField<int>('numFaixasDXF');
  set numFaixasDXF(int? value) => setField<int>('numFaixasDXF', value);

  String? get nomeValvula => getField<String>('nomeValvula');
  set nomeValvula(String? value) => setField<String>('nomeValvula', value);

  double? get vazaoValvula => getField<double>('vazaoValvula');
  set vazaoValvula(double? value) => setField<double>('vazaoValvula', value);

  int? get numBloco => getField<int>('numBloco');
  set numBloco(int? value) => setField<int>('numBloco', value);

  int? get numEmissorBloco => getField<int>('numEmissorBloco');
  set numEmissorBloco(int? value) => setField<int>('numEmissorBloco', value);

  int? get numFaixasSetorDXF => getField<int>('numFaixasSetorDXF');
  set numFaixasSetorDXF(int? value) =>
      setField<int>('numFaixasSetorDXF', value);

  int? get setorExigenteDXF => getField<int>('setorExigenteDXF');
  set setorExigenteDXF(int? value) => setField<int>('setorExigenteDXF', value);
}
