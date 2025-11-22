import '../database.dart';

class ViewQuantLinhasPrincTrechoTable
    extends SupabaseTable<ViewQuantLinhasPrincTrechoRow> {
  @override
  String get tableName => 'view_quant_linhas_princ_trecho';

  @override
  ViewQuantLinhasPrincTrechoRow createRow(Map<String, dynamic> data) =>
      ViewQuantLinhasPrincTrechoRow(data);
}

class ViewQuantLinhasPrincTrechoRow extends SupabaseDataRow {
  ViewQuantLinhasPrincTrechoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantLinhasPrincTrechoTable();

  String? get nomeLinhaPrincipal => getField<String>('nome_linha_principal');
  set nomeLinhaPrincipal(String? value) =>
      setField<String>('nome_linha_principal', value);

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idLinhaPrincipal => getField<int>('id_linha_principal');
  set idLinhaPrincipal(int? value) =>
      setField<int>('id_linha_principal', value);

  int? get quantLinhas => getField<int>('quant_linhas');
  set quantLinhas(int? value) => setField<int>('quant_linhas', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);
}
