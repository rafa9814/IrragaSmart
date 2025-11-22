import '../database.dart';

class ViewQuantLinhasDistrTable extends SupabaseTable<ViewQuantLinhasDistrRow> {
  @override
  String get tableName => 'view_quant_linhas_distr';

  @override
  ViewQuantLinhasDistrRow createRow(Map<String, dynamic> data) =>
      ViewQuantLinhasDistrRow(data);
}

class ViewQuantLinhasDistrRow extends SupabaseDataRow {
  ViewQuantLinhasDistrRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantLinhasDistrTable();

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

  int? get quantLinhas => getField<int>('quant_linhas');
  set quantLinhas(int? value) => setField<int>('quant_linhas', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);

  double? get pressaoEntrada => getField<double>('pressao_entrada');
  set pressaoEntrada(double? value) =>
      setField<double>('pressao_entrada', value);
}
