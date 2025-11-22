import '../database.dart';

class ViewListaAlturaManometricaTable
    extends SupabaseTable<ViewListaAlturaManometricaRow> {
  @override
  String get tableName => 'view_lista_altura_manometrica';

  @override
  ViewListaAlturaManometricaRow createRow(Map<String, dynamic> data) =>
      ViewListaAlturaManometricaRow(data);
}

class ViewListaAlturaManometricaRow extends SupabaseDataRow {
  ViewListaAlturaManometricaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewListaAlturaManometricaTable();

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

  double? get perdaFiltro => getField<double>('perda_filtro');
  set perdaFiltro(double? value) => setField<double>('perda_filtro', value);

  String? get marca => getField<String>('marca');
  set marca(String? value) => setField<String>('marca', value);

  String? get modelo => getField<String>('modelo');
  set modelo(String? value) => setField<String>('modelo', value);

  int? get numeroEstagio => getField<int>('numero_estagio');
  set numeroEstagio(int? value) => setField<int>('numero_estagio', value);

  double? get rotor => getField<double>('rotor');
  set rotor(double? value) => setField<double>('rotor', value);

  double? get rotacao => getField<double>('rotacao');
  set rotacao(double? value) => setField<double>('rotacao', value);

  double? get rendimento => getField<double>('rendimento');
  set rendimento(double? value) => setField<double>('rendimento', value);

  double? get pressaoPrevista => getField<double>('pressao_prevista');
  set pressaoPrevista(double? value) =>
      setField<double>('pressao_prevista', value);

  double? get calcPerdaSucao => getField<double>('calc_perda_sucao');
  set calcPerdaSucao(double? value) =>
      setField<double>('calc_perda_sucao', value);

  double? get calcPerdaRecalque => getField<double>('calc_perda_recalque');
  set calcPerdaRecalque(double? value) =>
      setField<double>('calc_perda_recalque', value);

  double? get calcPerdaPrincipal => getField<double>('calc_perda_principal');
  set calcPerdaPrincipal(double? value) =>
      setField<double>('calc_perda_principal', value);

  double? get calcPressaoEntradaLat =>
      getField<double>('calc_pressao_entrada_lat');
  set calcPressaoEntradaLat(double? value) =>
      setField<double>('calc_pressao_entrada_lat', value);

  double? get calcPerdasDiversas => getField<double>('calc_perdas_diversas');
  set calcPerdasDiversas(double? value) =>
      setField<double>('calc_perdas_diversas', value);

  double? get calcAlturaManometrica =>
      getField<double>('calc_altura_manometrica');
  set calcAlturaManometrica(double? value) =>
      setField<double>('calc_altura_manometrica', value);

  double? get calcVazaoManometrica =>
      getField<double>('calc_vazao_manometrica');
  set calcVazaoManometrica(double? value) =>
      setField<double>('calc_vazao_manometrica', value);

  double? get calcPotenciaBomba => getField<double>('calc_potencia_bomba');
  set calcPotenciaBomba(double? value) =>
      setField<double>('calc_potencia_bomba', value);

  double? get calcPotenciaMotor => getField<double>('calc_potencia_motor');
  set calcPotenciaMotor(double? value) =>
      setField<double>('calc_potencia_motor', value);

  double? get calcPotenciaComercial =>
      getField<double>('calc_potencia_comercial');
  set calcPotenciaComercial(double? value) =>
      setField<double>('calc_potencia_comercial', value);

  double? get calcFolgaBomba => getField<double>('calc_folga_bomba');
  set calcFolgaBomba(double? value) =>
      setField<double>('calc_folga_bomba', value);

  int? get idLinhaPrincipal => getField<int>('id_linha_principal');
  set idLinhaPrincipal(int? value) =>
      setField<int>('id_linha_principal', value);

  int? get tipoBombeamento => getField<int>('tipo_bombeamento');
  set tipoBombeamento(int? value) => setField<int>('tipo_bombeamento', value);

  double? get vazaoPrevista => getField<double>('vazao_prevista');
  set vazaoPrevista(double? value) => setField<double>('vazao_prevista', value);

  String? get bomba => getField<String>('bomba');
  set bomba(String? value) => setField<String>('bomba', value);

  double? get npshDisponivel => getField<double>('npsh_disponivel');
  set npshDisponivel(double? value) =>
      setField<double>('npsh_disponivel', value);

  double? get npshRequerido => getField<double>('npsh_requerido');
  set npshRequerido(double? value) => setField<double>('npsh_requerido', value);

  String? get condicaoNpsh => getField<String>('condicao_npsh');
  set condicaoNpsh(String? value) => setField<String>('condicao_npsh', value);

  int? get countSerie => getField<int>('count_serie');
  set countSerie(int? value) => setField<int>('count_serie', value);

  int? get countParalelo => getField<int>('count_paralelo');
  set countParalelo(int? value) => setField<int>('count_paralelo', value);

  double? get altitudaSucao => getField<double>('altituda_sucao');
  set altitudaSucao(double? value) => setField<double>('altituda_sucao', value);

  double? get pressaoAtmosferica => getField<double>('pressao_atmosferica');
  set pressaoAtmosferica(double? value) =>
      setField<double>('pressao_atmosferica', value);

  double? get temperaturaAgua => getField<double>('temperatura_agua');
  set temperaturaAgua(double? value) =>
      setField<double>('temperatura_agua', value);

  double? get tensaoVapor => getField<double>('tensao_vapor');
  set tensaoVapor(double? value) => setField<double>('tensao_vapor', value);
}
