import '../database.dart';

class TblTiposIrrigacaoTable extends SupabaseTable<TblTiposIrrigacaoRow> {
  @override
  String get tableName => 'tbl_tipos_irrigacao';

  @override
  TblTiposIrrigacaoRow createRow(Map<String, dynamic> data) =>
      TblTiposIrrigacaoRow(data);
}

class TblTiposIrrigacaoRow extends SupabaseDataRow {
  TblTiposIrrigacaoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblTiposIrrigacaoTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);
}
