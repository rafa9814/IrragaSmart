import '../database.dart';

class ViewQuantBlocosTable extends SupabaseTable<ViewQuantBlocosRow> {
  @override
  String get tableName => 'view_quant_blocos';

  @override
  ViewQuantBlocosRow createRow(Map<String, dynamic> data) =>
      ViewQuantBlocosRow(data);
}

class ViewQuantBlocosRow extends SupabaseDataRow {
  ViewQuantBlocosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantBlocosTable();

  String? get nomeSetor => getField<String>('nome_setor');
  set nomeSetor(String? value) => setField<String>('nome_setor', value);

  int? get idProfissional => getField<int>('id_profissional');
  set idProfissional(int? value) => setField<int>('id_profissional', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idSetor => getField<int>('id_setor');
  set idSetor(int? value) => setField<int>('id_setor', value);

  int? get quantBlocos => getField<int>('quant_blocos');
  set quantBlocos(int? value) => setField<int>('quant_blocos', value);

  double? get maiorPerda => getField<double>('maior_perda');
  set maiorPerda(double? value) => setField<double>('maior_perda', value);

  double? get pressaoEntrada => getField<double>('pressao_entrada');
  set pressaoEntrada(double? value) =>
      setField<double>('pressao_entrada', value);

  double? get variacaoBloco => getField<double>('variacao_bloco');
  set variacaoBloco(double? value) => setField<double>('variacao_bloco', value);

  double? get maiorVariacaoBloco => getField<double>('maior_variacao_bloco');
  set maiorVariacaoBloco(double? value) =>
      setField<double>('maior_variacao_bloco', value);
}
