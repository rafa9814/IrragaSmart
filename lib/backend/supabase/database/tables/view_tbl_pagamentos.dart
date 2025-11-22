import '../database.dart';

class ViewTblPagamentosTable extends SupabaseTable<ViewTblPagamentosRow> {
  @override
  String get tableName => 'view_tbl_pagamentos';

  @override
  ViewTblPagamentosRow createRow(Map<String, dynamic> data) =>
      ViewTblPagamentosRow(data);
}

class ViewTblPagamentosRow extends SupabaseDataRow {
  ViewTblPagamentosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewTblPagamentosTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get dataCadastro => getField<DateTime>('data_cadastro');
  set dataCadastro(DateTime? value) =>
      setField<DateTime>('data_cadastro', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get nomeCompleto => getField<String>('nome_completo');
  set nomeCompleto(String? value) => setField<String>('nome_completo', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  int? get valorStripe => getField<int>('valor_stripe');
  set valorStripe(int? value) => setField<int>('valor_stripe', value);

  String? get idPrecoAssinatura => getField<String>('id_preco_assinatura');
  set idPrecoAssinatura(String? value) =>
      setField<String>('id_preco_assinatura', value);

  bool? get assinatura => getField<bool>('assinatura');
  set assinatura(bool? value) => setField<bool>('assinatura', value);

  String? get keyAuthorization => getField<String>('key_authorization');
  set keyAuthorization(String? value) =>
      setField<String>('key_authorization', value);

  String? get stripeSubscriptionId =>
      getField<String>('stripe_subscription_id');
  set stripeSubscriptionId(String? value) =>
      setField<String>('stripe_subscription_id', value);

  String? get stripeCustomerId => getField<String>('stripe_customer_id');
  set stripeCustomerId(String? value) =>
      setField<String>('stripe_customer_id', value);

  bool? get trialPeriod => getField<bool>('trial_period');
  set trialPeriod(bool? value) => setField<bool>('trial_period', value);

  int? get trialPeriodDays => getField<int>('trial_period_days');
  set trialPeriodDays(int? value) => setField<int>('trial_period_days', value);
}
