import '../database.dart';

class TblPlanosTable extends SupabaseTable<TblPlanosRow> {
  @override
  String get tableName => 'tbl_planos';

  @override
  TblPlanosRow createRow(Map<String, dynamic> data) => TblPlanosRow(data);
}

class TblPlanosRow extends SupabaseDataRow {
  TblPlanosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblPlanosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  int? get meses => getField<int>('meses');
  set meses(int? value) => setField<int>('meses', value);

  double? get valor => getField<double>('valor');
  set valor(double? value) => setField<double>('valor', value);

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get priceIdTeste => getField<String>('price_id_teste');
  set priceIdTeste(String? value) => setField<String>('price_id_teste', value);

  String? get priceIdProducao => getField<String>('price_id_producao');
  set priceIdProducao(String? value) =>
      setField<String>('price_id_producao', value);

  String? get prodIdTeste => getField<String>('prod_id_teste');
  set prodIdTeste(String? value) => setField<String>('prod_id_teste', value);

  String? get prodIdProducao => getField<String>('prod_id_producao');
  set prodIdProducao(String? value) =>
      setField<String>('prod_id_producao', value);
}
