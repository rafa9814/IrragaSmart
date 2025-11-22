import '../database.dart';

class TblProfissionalTable extends SupabaseTable<TblProfissionalRow> {
  @override
  String get tableName => 'tbl_profissional';

  @override
  TblProfissionalRow createRow(Map<String, dynamic> data) =>
      TblProfissionalRow(data);
}

class TblProfissionalRow extends SupabaseDataRow {
  TblProfissionalRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblProfissionalTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  String? get telefone => getField<String>('telefone');
  set telefone(String? value) => setField<String>('telefone', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  bool get situacao => getField<bool>('situacao')!;
  set situacao(bool value) => setField<bool>('situacao', value);

  String? get assinaturaId => getField<String>('assinatura_id');
  set assinaturaId(String? value) => setField<String>('assinatura_id', value);

  String? get assinaturaStatus => getField<String>('assinatura_status');
  set assinaturaStatus(String? value) =>
      setField<String>('assinatura_status', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);
}
