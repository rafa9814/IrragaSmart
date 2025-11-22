import '../database.dart';

class ViewVariacaoBlocoTable extends SupabaseTable<ViewVariacaoBlocoRow> {
  @override
  String get tableName => 'view_variacao_bloco';

  @override
  ViewVariacaoBlocoRow createRow(Map<String, dynamic> data) =>
      ViewVariacaoBlocoRow(data);
}

class ViewVariacaoBlocoRow extends SupabaseDataRow {
  ViewVariacaoBlocoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewVariacaoBlocoTable();

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get idSetor => getField<int>('id_setor');
  set idSetor(int? value) => setField<int>('id_setor', value);

  int? get idBloco => getField<int>('id_bloco');
  set idBloco(int? value) => setField<int>('id_bloco', value);

  String? get nomeSetor => getField<String>('nome_setor');
  set nomeSetor(String? value) => setField<String>('nome_setor', value);

  String? get nomeBloco => getField<String>('nome_bloco');
  set nomeBloco(String? value) => setField<String>('nome_bloco', value);

  double? get pressaoEntrada => getField<double>('pressao_entrada');
  set pressaoEntrada(double? value) =>
      setField<double>('pressao_entrada', value);

  double? get maxPressaoFimVariavel =>
      getField<double>('max_pressao_fim_variavel');
  set maxPressaoFimVariavel(double? value) =>
      setField<double>('max_pressao_fim_variavel', value);

  double? get minPressaoFimVariavel =>
      getField<double>('min_pressao_fim_variavel');
  set minPressaoFimVariavel(double? value) =>
      setField<double>('min_pressao_fim_variavel', value);

  double? get variacaoBloco => getField<double>('variacao_bloco');
  set variacaoBloco(double? value) => setField<double>('variacao_bloco', value);
}
