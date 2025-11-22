import '../database.dart';

class TblLinhaLateralTable extends SupabaseTable<TblLinhaLateralRow> {
  @override
  String get tableName => 'tbl_linha_lateral';

  @override
  TblLinhaLateralRow createRow(Map<String, dynamic> data) =>
      TblLinhaLateralRow(data);
}

class TblLinhaLateralRow extends SupabaseDataRow {
  TblLinhaLateralRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblLinhaLateralTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  int get idProfissional => getField<int>('id_profissional')!;
  set idProfissional(int value) => setField<int>('id_profissional', value);

  int get idProjeto => getField<int>('id_projeto')!;
  set idProjeto(int value) => setField<int>('id_projeto', value);

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  int get idSetor => getField<int>('id_setor')!;
  set idSetor(int value) => setField<int>('id_setor', value);

  int get idBloco => getField<int>('id_bloco')!;
  set idBloco(int value) => setField<int>('id_bloco', value);

  double? get comprimentoTotal => getField<double>('comprimento_total');
  set comprimentoTotal(double? value) =>
      setField<double>('comprimento_total', value);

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

  double? get desnivelFinal => getField<double>('desnivel_final');
  set desnivelFinal(double? value) => setField<double>('desnivel_final', value);

  int? get numeroEmissorBloco => getField<int>('numero_emissor_bloco');
  set numeroEmissorBloco(int? value) =>
      setField<int>('numero_emissor_bloco', value);

  int? get numeroLados => getField<int>('numero_lados');
  set numeroLados(int? value) => setField<int>('numero_lados', value);

  String? get tuboIniEsq => getField<String>('tubo_ini_esq');
  set tuboIniEsq(String? value) => setField<String>('tubo_ini_esq', value);

  String? get tuboFinEsq => getField<String>('tubo_fin_esq');
  set tuboFinEsq(String? value) => setField<String>('tubo_fin_esq', value);

  double? get compIniEsq => getField<double>('comp_ini_esq');
  set compIniEsq(double? value) => setField<double>('comp_ini_esq', value);

  double? get compFinEsq => getField<double>('comp_fin_esq');
  set compFinEsq(double? value) => setField<double>('comp_fin_esq', value);

  double? get desnIniEsq => getField<double>('desn_ini_esq');
  set desnIniEsq(double? value) => setField<double>('desn_ini_esq', value);

  double? get desnFinEsq => getField<double>('desn_fin_esq');
  set desnFinEsq(double? value) => setField<double>('desn_fin_esq', value);

  int? get tipoArea => getField<int>('tipo_area');
  set tipoArea(int? value) => setField<int>('tipo_area', value);

  int? get deslocamentoLateral => getField<int>('deslocamento_lateral');
  set deslocamentoLateral(int? value) =>
      setField<int>('deslocamento_lateral', value);
}
