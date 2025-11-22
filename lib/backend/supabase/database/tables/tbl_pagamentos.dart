import '../database.dart';

class TblPagamentosTable extends SupabaseTable<TblPagamentosRow> {
  @override
  String get tableName => 'tbl_pagamentos';

  @override
  TblPagamentosRow createRow(Map<String, dynamic> data) =>
      TblPagamentosRow(data);
}

class TblPagamentosRow extends SupabaseDataRow {
  TblPagamentosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TblPagamentosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get dataCadastro => getField<DateTime>('data_cadastro')!;
  set dataCadastro(DateTime value) =>
      setField<DateTime>('data_cadastro', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  int get idProfissional => getField<int>('id_profissional')!;
  set idProfissional(int value) => setField<int>('id_profissional', value);

  int? get idFormaPagamento => getField<int>('id_forma_pagamento');
  set idFormaPagamento(int? value) =>
      setField<int>('id_forma_pagamento', value);

  int? get idPlano => getField<int>('id_plano');
  set idPlano(int? value) => setField<int>('id_plano', value);

  double? get valor => getField<double>('valor');
  set valor(double? value) => setField<double>('valor', value);

  String? get statusPagamento => getField<String>('status_pagamento');
  set statusPagamento(String? value) =>
      setField<String>('status_pagamento', value);

  DateTime? get validadeAnterior => getField<DateTime>('validade_anterior');
  set validadeAnterior(DateTime? value) =>
      setField<DateTime>('validade_anterior', value);

  DateTime? get validadeAtual => getField<DateTime>('validade_atual');
  set validadeAtual(DateTime? value) =>
      setField<DateTime>('validade_atual', value);

  bool get planoAtivo => getField<bool>('plano_ativo')!;
  set planoAtivo(bool value) => setField<bool>('plano_ativo', value);

  bool get renovacao => getField<bool>('renovacao')!;
  set renovacao(bool value) => setField<bool>('renovacao', value);

  bool get planoTeste => getField<bool>('plano_teste')!;
  set planoTeste(bool value) => setField<bool>('plano_teste', value);

  String? get stripeId => getField<String>('stripe_id');
  set stripeId(String? value) => setField<String>('stripe_id', value);

  String? get stripeUrl => getField<String>('stripe_url');
  set stripeUrl(String? value) => setField<String>('stripe_url', value);

  String? get stripeStatusPg => getField<String>('stripe_status_pg');
  set stripeStatusPg(String? value) =>
      setField<String>('stripe_status_pg', value);

  String? get stripeSubscriptionId =>
      getField<String>('stripe_subscription_id');
  set stripeSubscriptionId(String? value) =>
      setField<String>('stripe_subscription_id', value);

  String? get stripeCustomerId => getField<String>('stripe_customer_id');
  set stripeCustomerId(String? value) =>
      setField<String>('stripe_customer_id', value);

  String? get statusAssinatura => getField<String>('status_assinatura');
  set statusAssinatura(String? value) =>
      setField<String>('status_assinatura', value);

  DateTime? get assinaturaInicio => getField<DateTime>('assinatura_inicio');
  set assinaturaInicio(DateTime? value) =>
      setField<DateTime>('assinatura_inicio', value);

  DateTime? get assinaturaFinal => getField<DateTime>('assinatura_final');
  set assinaturaFinal(DateTime? value) =>
      setField<DateTime>('assinatura_final', value);

  bool? get assinatura => getField<bool>('assinatura');
  set assinatura(bool? value) => setField<bool>('assinatura', value);

  bool? get gerarCheckout => getField<bool>('gerar_checkout');
  set gerarCheckout(bool? value) => setField<bool>('gerar_checkout', value);

  DateTime? get dataPagamento => getField<DateTime>('data_pagamento');
  set dataPagamento(DateTime? value) =>
      setField<DateTime>('data_pagamento', value);

  bool? get cancelAtPeriodEnd => getField<bool>('cancel_at_period_end');
  set cancelAtPeriodEnd(bool? value) =>
      setField<bool>('cancel_at_period_end', value);

  DateTime? get trialStart => getField<DateTime>('trial_start');
  set trialStart(DateTime? value) => setField<DateTime>('trial_start', value);

  DateTime? get trialEnd => getField<DateTime>('trial_end');
  set trialEnd(DateTime? value) => setField<DateTime>('trial_end', value);

  bool get trialPeriod => getField<bool>('trial_period')!;
  set trialPeriod(bool value) => setField<bool>('trial_period', value);

  int? get trialPeriodDays => getField<int>('trial_period_days');
  set trialPeriodDays(int? value) => setField<int>('trial_period_days', value);
}
