import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'cp_pagamentos_widget.dart' show CpPagamentosWidget;
import 'package:flutter/material.dart';

class CpPagamentosModel extends FlutterFlowModel<CpPagamentosWidget> {
  ///  Local state fields for this component.

  int? progressoInscricao = 1;

  String? varNomeTeste;

  int varContador = 0;

  bool varUrlStripeEncontrada = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for DropDownFormaPag widget.
  int? dropDownFormaPagValue;
  FormFieldController<int>? dropDownFormaPagValueController;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  TblPagamentosRow? insertPagamento2;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<TblPagamentosRow>? queryTblPag3;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
