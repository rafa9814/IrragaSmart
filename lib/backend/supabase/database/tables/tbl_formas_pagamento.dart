import '../database.dart';

class TblFormasPagamentoTable extends SupabaseTable<TblFormasPagamentoRow> {
  @override
  String get tableName => 'tbl_formas_pagamento';

  @override
  TblFormasPagamentoRow createRow(Map<String, dynamic> data) =>
      TblFormasPagamentoRow(data);
}

class TblFormasPagamentoRow extends SupabaseDataRow {
  TblFormasPagamentoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblFormasPagamentoTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  bool? get situacao => getField<bool>('situacao');
  set situacao(bool? value) => setField<bool>('situacao', value);
}
