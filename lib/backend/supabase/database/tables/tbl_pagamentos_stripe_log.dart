import '../database.dart';

class TblPagamentosStripeLogTable
    extends SupabaseTable<TblPagamentosStripeLogRow> {
  @override
  String get tableName => 'tbl_pagamentos_stripe_log';

  @override
  TblPagamentosStripeLogRow createRow(Map<String, dynamic> data) =>
      TblPagamentosStripeLogRow(data);
}

class TblPagamentosStripeLogRow extends SupabaseDataRow {
  TblPagamentosStripeLogRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblPagamentosStripeLogTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String? get nomeEvento => getField<String>('nome_evento');
  set nomeEvento(String? value) => setField<String>('nome_evento', value);

  String? get eventoId => getField<String>('evento_id');
  set eventoId(String? value) => setField<String>('evento_id', value);

  bool? get signingSecretValido => getField<bool>('signing_secret_valido');
  set signingSecretValido(bool? value) =>
      setField<bool>('signing_secret_valido', value);

  String? get subscriptionId => getField<String>('subscription_id');
  set subscriptionId(String? value) =>
      setField<String>('subscription_id', value);

  String? get priceId => getField<String>('price_id');
  set priceId(String? value) => setField<String>('price_id', value);

  String? get prodId => getField<String>('prod_id');
  set prodId(String? value) => setField<String>('prod_id', value);

  DateTime? get assinaturaInicio => getField<DateTime>('assinatura_inicio');
  set assinaturaInicio(DateTime? value) =>
      setField<DateTime>('assinatura_inicio', value);

  DateTime? get assinaturaFinal => getField<DateTime>('assinatura_final');
  set assinaturaFinal(DateTime? value) =>
      setField<DateTime>('assinatura_final', value);

  String? get statusAssinatura => getField<String>('status_assinatura');
  set statusAssinatura(String? value) =>
      setField<String>('status_assinatura', value);

  String? get idStripe => getField<String>('id_stripe');
  set idStripe(String? value) => setField<String>('id_stripe', value);

  double? get amountSubtotal => getField<double>('amount_subtotal');
  set amountSubtotal(double? value) =>
      setField<double>('amount_subtotal', value);

  String? get paymentMethodTypes => getField<String>('payment_method_types');
  set paymentMethodTypes(String? value) =>
      setField<String>('payment_method_types', value);

  String? get paymentStatus => getField<String>('payment_status');
  set paymentStatus(String? value) => setField<String>('payment_status', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  double? get amountTotal => getField<double>('amount_total');
  set amountTotal(double? value) => setField<double>('amount_total', value);

  String? get customerEmail => getField<String>('customer_email');
  set customerEmail(String? value) => setField<String>('customer_email', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get expiresAt => getField<DateTime>('expires_at');
  set expiresAt(DateTime? value) => setField<DateTime>('expires_at', value);

  String? get mode => getField<String>('mode');
  set mode(String? value) => setField<String>('mode', value);

  String? get number => getField<String>('number');
  set number(String? value) => setField<String>('number', value);

  String? get customerId => getField<String>('customer_id');
  set customerId(String? value) => setField<String>('customer_id', value);

  bool? get cancelAtPeriodEnd => getField<bool>('cancel_at_period_end');
  set cancelAtPeriodEnd(bool? value) =>
      setField<bool>('cancel_at_period_end', value);

  DateTime? get trialStart => getField<DateTime>('trial_start');
  set trialStart(DateTime? value) => setField<DateTime>('trial_start', value);

  DateTime? get trialEnd => getField<DateTime>('trial_end');
  set trialEnd(DateTime? value) => setField<DateTime>('trial_end', value);
}
