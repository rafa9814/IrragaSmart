import '/flutter_flow/flutter_flow_util.dart';
import '/pages/pages00_home/cp_pagamentos/cp_pagamentos_widget.dart';
import 'pg_pagamentos_widget.dart' show PgPagamentosWidget;
import 'package:flutter/material.dart';

class PgPagamentosModel extends FlutterFlowModel<PgPagamentosWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for cpPagamentos component.
  late CpPagamentosModel cpPagamentosModel;

  @override
  void initState(BuildContext context) {
    cpPagamentosModel = createModel(context, () => CpPagamentosModel());
  }

  @override
  void dispose() {
    cpPagamentosModel.dispose();
  }
}
