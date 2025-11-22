import '../database.dart';

class ViewPerdaAcumLinhasDistrTable
    extends SupabaseTable<ViewPerdaAcumLinhasDistrRow> {
  @override
  String get tableName => 'view_perda_acum_linhas_distr';

  @override
  ViewPerdaAcumLinhasDistrRow createRow(Map<String, dynamic> data) =>
      ViewPerdaAcumLinhasDistrRow(data);
}

class ViewPerdaAcumLinhasDistrRow extends SupabaseDataRow {
  ViewPerdaAcumLinhasDistrRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewPerdaAcumLinhasDistrTable();

  String? get nomeSetor => getField<String>('nome_setor');
  set nomeSetor(String? value) => setField<String>('nome_setor', value);

  String? get nomeBloco => getField<String>('nome_bloco');
  set nomeBloco(String? value) => setField<String>('nome_bloco', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idSetor => getField<int>('id_setor');
  set idSetor(int? value) => setField<int>('id_setor', value);

  int? get idBloco => getField<int>('id_bloco');
  set idBloco(int? value) => setField<int>('id_bloco', value);

  int? get idLinhaDistribuicao => getField<int>('id_linha_distribuicao');
  set idLinhaDistribuicao(int? value) =>
      setField<int>('id_linha_distribuicao', value);

  double? get perdaAcumulada => getField<double>('perda_acumulada');
  set perdaAcumulada(double? value) =>
      setField<double>('perda_acumulada', value);

  double? get pressaoFimVariavel => getField<double>('pressao_fim_variavel');
  set pressaoFimVariavel(double? value) =>
      setField<double>('pressao_fim_variavel', value);

  double? get comprimentoAcumulado => getField<double>('comprimento_acumulado');
  set comprimentoAcumulado(double? value) =>
      setField<double>('comprimento_acumulado', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);

  double? get pressaolinhaprincipal =>
      getField<double>('pressaolinhaprincipal');
  set pressaolinhaprincipal(double? value) =>
      setField<double>('pressaolinhaprincipal', value);
}
