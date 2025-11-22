import '../database.dart';

class TblUsuariosTable extends SupabaseTable<TblUsuariosRow> {
  @override
  String get tableName => 'tbl_usuarios';

  @override
  TblUsuariosRow createRow(Map<String, dynamic> data) => TblUsuariosRow(data);
}

class TblUsuariosRow extends SupabaseDataRow {
  TblUsuariosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblUsuariosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  bool get adminSistema => getField<bool>('admin_sistema')!;
  set adminSistema(bool value) => setField<bool>('admin_sistema', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);
}
