import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'd_e_l_e_t_e_cp_pagamento_widget.dart' show DELETECpPagamentoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class DELETECpPagamentoModel extends FlutterFlowModel<DELETECpPagamentoWidget> {
  ///  Local state fields for this component.

  bool varQrCodeGerado = false;

  bool varPagamentoRealizado = false;

  TblPlanosRow? varTblPlanoSelecionado;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownPlano widget.
  int? dropDownPlanoValue;
  FormFieldController<int>? dropDownPlanoValueController;
  // State field(s) for DropDownFormaPag widget.
  int? dropDownFormaPagValue;
  FormFieldController<int>? dropDownFormaPagValueController;
  // State field(s) for TextFieldNumCard widget.
  FocusNode? textFieldNumCardFocusNode;
  TextEditingController? textFieldNumCardTextController;
  late MaskTextInputFormatter textFieldNumCardMask;
  String? Function(BuildContext, String?)?
      textFieldNumCardTextControllerValidator;
  String? _textFieldNumCardTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kc2c71ko' /* Campo Obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '62hsnmyg' /* Campo Obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  late MaskTextInputFormatter textFieldMask2;
  String? Function(BuildContext, String?)? textController3Validator;
  String? _textController3Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '15vq3mqt' /* Campo Obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController4;
  late MaskTextInputFormatter textFieldMask3;
  String? Function(BuildContext, String?)? textController4Validator;
  String? _textController4Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'bgu18ruk' /* Campo Obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController5;
  late MaskTextInputFormatter textFieldMask4;
  String? Function(BuildContext, String?)? textController5Validator;
  String? _textController5Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '37oljc35' /* Campo Obrigatório! */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    textFieldNumCardTextControllerValidator =
        _textFieldNumCardTextControllerValidator;
    textController2Validator = _textController2Validator;
    textController3Validator = _textController3Validator;
    textController4Validator = _textController4Validator;
    textController5Validator = _textController5Validator;
  }

  @override
  void dispose() {
    textFieldNumCardFocusNode?.dispose();
    textFieldNumCardTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController2?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    textFieldFocusNode3?.dispose();
    textController4?.dispose();

    textFieldFocusNode4?.dispose();
    textController5?.dispose();
  }

  /// Action blocks.
  Future acInserirPagamento(BuildContext context) async {
    TblPagamentosRow? insertPagamento;
    List<TblPagamentosRow>? queryPagamento;

    insertPagamento = await TblPagamentosTable().insert({
      'user_id': currentUserUid,
      'id_profissional': FFAppState().varIDProfissionalLogado,
      'id_forma_pagamento': dropDownFormaPagValue,
      'id_plano': dropDownPlanoValue,
      'valor': varTblPlanoSelecionado?.valor,
      'status_pagamento': 'PENDENTE',
      'validade_anterior':
          supaSerialize<DateTime>(widget!.varPlanoAtual?.validadeAtual),
      'validade_atual': supaSerialize<DateTime>(functions.fcAdicionarMesEmData(
          widget!.varPlanoAtual!.validadeAtual!,
          varTblPlanoSelecionado!.meses!)),
      'plano_ativo': false,
      'renovacao': true,
      'plano_teste': false,
      'gerar_checkout': true,
      'assinatura': true,
    });
    await Future.delayed(
      Duration(
        milliseconds: 1000,
      ),
    );
    queryPagamento = await TblPagamentosTable().queryRows(
      queryFn: (q) => q.eqOrNull(
        'id',
        insertPagamento?.id,
      ),
    );
    await launchURL(queryPagamento.firstOrNull!.stripeUrl!);
    varPagamentoRealizado = true;
  }
}
