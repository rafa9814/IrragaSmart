import '../database.dart';

class ViewQuantProfissionaisTable
    extends SupabaseTable<ViewQuantProfissionaisRow> {
  @override
  String get tableName => 'view_quant_profissionais';

  @override
  ViewQuantProfissionaisRow createRow(Map<String, dynamic> data) =>
      ViewQuantProfissionaisRow(data);
}

class ViewQuantProfissionaisRow extends SupabaseDataRow {
  ViewQuantProfissionaisRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewQuantProfissionaisTable();

  int? get count => getField<int>('count');
  set count(int? value) => setField<int>('count', value);

  bool? get situacao => getField<bool>('situacao');
  set situacao(bool? value) => setField<bool>('situacao', value);
}
