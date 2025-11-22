import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cp_land_inscricao_widget.dart' show CpLandInscricaoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CpLandInscricaoModel extends FlutterFlowModel<CpLandInscricaoWidget> {
  ///  Local state fields for this component.

  int? progressoInscricao = 1;

  String? varNomeTeste;

  int varContador = 0;

  bool varUrlStripeEncontrada = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for TextFieldNome widget.
  FocusNode? textFieldNomeFocusNode;
  TextEditingController? textFieldNomeTextController;
  String? Function(BuildContext, String?)? textFieldNomeTextControllerValidator;
  String? _textFieldNomeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'o4dq7s7f' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for TextFieldTelefone widget.
  FocusNode? textFieldTelefoneFocusNode;
  TextEditingController? textFieldTelefoneTextController;
  late MaskTextInputFormatter textFieldTelefoneMask;
  String? Function(BuildContext, String?)?
      textFieldTelefoneTextControllerValidator;
  String? _textFieldTelefoneTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hq3pbpap' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for TextFieldEmail widget.
  FocusNode? textFieldEmailFocusNode;
  TextEditingController? textFieldEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailTextControllerValidator;
  String? _textFieldEmailTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9cw46tdb' /* Campo obrigatório! */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'xj8z0899' /* Digite um email válido! */,
      );
    }
    return null;
  }

  // State field(s) for TextFieldConfirmeEmail widget.
  FocusNode? textFieldConfirmeEmailFocusNode;
  TextEditingController? textFieldConfirmeEmailTextController;
  String? Function(BuildContext, String?)?
      textFieldConfirmeEmailTextControllerValidator;
  String? _textFieldConfirmeEmailTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'cw3zi8o6' /* Campo obrigatório! */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'n4oo8kxj' /* Digite um email válido! */,
      );
    }
    return null;
  }

  // State field(s) for TextFieldSenha widget.
  FocusNode? textFieldSenhaFocusNode;
  TextEditingController? textFieldSenhaTextController;
  late bool textFieldSenhaVisibility;
  String? Function(BuildContext, String?)?
      textFieldSenhaTextControllerValidator;
  String? _textFieldSenhaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '75azeygm' /* Campo obrigatório! */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'fxmxxzi3' /* Número mínimo de caracteres é ... */,
      );
    }

    return null;
  }

  // State field(s) for TextFieldConfirmarSenha widget.
  FocusNode? textFieldConfirmarSenhaFocusNode;
  TextEditingController? textFieldConfirmarSenhaTextController;
  late bool textFieldConfirmarSenhaVisibility;
  String? Function(BuildContext, String?)?
      textFieldConfirmarSenhaTextControllerValidator;
  String? _textFieldConfirmarSenhaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'k51qk2ks' /* Campo obrigatório! */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'z38cyph8' /* Número mínimo de caracteres é ... */,
      );
    }

    return null;
  }

  // State field(s) for SwitchTermo widget.
  bool? switchTermoValue;
  // Stores action output result for [Backend Call - API (fcconsultaremail)] action in Button widget.
  ApiCallResponse? resultApiConsEmail;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  TblProfissionalRow? resultInsertProfissional2;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  TblPagamentosRow? insertPagamento2;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<TblPagamentosRow>? queryTblPag3;

  @override
  void initState(BuildContext context) {
    textFieldNomeTextControllerValidator =
        _textFieldNomeTextControllerValidator;
    textFieldTelefoneTextControllerValidator =
        _textFieldTelefoneTextControllerValidator;
    textFieldEmailTextControllerValidator =
        _textFieldEmailTextControllerValidator;
    textFieldConfirmeEmailTextControllerValidator =
        _textFieldConfirmeEmailTextControllerValidator;
    textFieldSenhaVisibility = false;
    textFieldSenhaTextControllerValidator =
        _textFieldSenhaTextControllerValidator;
    textFieldConfirmarSenhaVisibility = false;
    textFieldConfirmarSenhaTextControllerValidator =
        _textFieldConfirmarSenhaTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldNomeFocusNode?.dispose();
    textFieldNomeTextController?.dispose();

    textFieldTelefoneFocusNode?.dispose();
    textFieldTelefoneTextController?.dispose();

    textFieldEmailFocusNode?.dispose();
    textFieldEmailTextController?.dispose();

    textFieldConfirmeEmailFocusNode?.dispose();
    textFieldConfirmeEmailTextController?.dispose();

    textFieldSenhaFocusNode?.dispose();
    textFieldSenhaTextController?.dispose();

    textFieldConfirmarSenhaFocusNode?.dispose();
    textFieldConfirmarSenhaTextController?.dispose();
  }
}
