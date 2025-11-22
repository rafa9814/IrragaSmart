import '../database.dart';

class TblConfiguracoesSistemaTable
    extends SupabaseTable<TblConfiguracoesSistemaRow> {
  @override
  String get tableName => 'tbl_configuracoes_sistema';

  @override
  TblConfiguracoesSistemaRow createRow(Map<String, dynamic> data) =>
      TblConfiguracoesSistemaRow(data);
}

class TblConfiguracoesSistemaRow extends SupabaseDataRow {
  TblConfiguracoesSistemaRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblConfiguracoesSistemaTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get contaAtiva => getField<String>('conta_ativa');
  set contaAtiva(String? value) => setField<String>('conta_ativa', value);

  String? get keyAuthorizationTeste =>
      getField<String>('key_authorization_teste');
  set keyAuthorizationTeste(String? value) =>
      setField<String>('key_authorization_teste', value);

  String? get keyAuthorizationProducao =>
      getField<String>('key_authorization_producao');
  set keyAuthorizationProducao(String? value) =>
      setField<String>('key_authorization_producao', value);
}
