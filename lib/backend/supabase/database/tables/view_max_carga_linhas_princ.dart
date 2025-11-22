import '../database.dart';

class ViewMaxCargaLinhasPrincTable
    extends SupabaseTable<ViewMaxCargaLinhasPrincRow> {
  @override
  String get tableName => 'view_max_carga_linhas_princ';

  @override
  ViewMaxCargaLinhasPrincRow createRow(Map<String, dynamic> data) =>
      ViewMaxCargaLinhasPrincRow(data);
}

class ViewMaxCargaLinhasPrincRow extends SupabaseDataRow {
  ViewMaxCargaLinhasPrincRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewMaxCargaLinhasPrincTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get idProjeto => getField<int>('id_projeto');
  set idProjeto(int? value) => setField<int>('id_projeto', value);

  int? get quantTrechos => getField<int>('quant_trechos');
  set quantTrechos(int? value) => setField<int>('quant_trechos', value);

  double? get totalPerdaCarga => getField<double>('total_perda_carga');
  set totalPerdaCarga(double? value) =>
      setField<double>('total_perda_carga', value);

  double? get totalComprimento => getField<double>('total_comprimento');
  set totalComprimento(double? value) =>
      setField<double>('total_comprimento', value);

  double? get totalVazao => getField<double>('total_vazao');
  set totalVazao(double? value) => setField<double>('total_vazao', value);
}
