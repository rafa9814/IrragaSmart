import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'cp_add_linha_distribuicao_widget.dart'
    show CpAddLinhaDistribuicaoWidget;
import 'package:flutter/material.dart';

class CpAddLinhaDistribuicaoModel
    extends FlutterFlowModel<CpAddLinhaDistribuicaoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for numeroaspdistribuicao widget.
  FocusNode? numeroaspdistribuicaoFocusNode;
  TextEditingController? numeroaspdistribuicaoTextController;
  String? Function(BuildContext, String?)?
      numeroaspdistribuicaoTextControllerValidator;
  String? _numeroaspdistribuicaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ihqe5znc' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'zqkbzxzd' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for DropDownDiametrodistribuicao widget.
  double? dropDownDiametrodistribuicaoValue;
  FormFieldController<double>? dropDownDiametrodistribuicaoValueController;
  // State field(s) for DropDownPN widget.
  double? dropDownPNValue;
  FormFieldController<double>? dropDownPNValueController;
  // State field(s) for txtDiametroInterno widget.
  FocusNode? txtDiametroInternoFocusNode;
  TextEditingController? txtDiametroInternoTextController;
  String? Function(BuildContext, String?)?
      txtDiametroInternoTextControllerValidator;
  String? _txtDiametroInternoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'turc5s3g' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!0\$).+\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'nma2c2pr' /* Selecione uma combinação válid... */,
      );
    }
    return null;
  }

  // State field(s) for comprimentodistribuicao widget.
  FocusNode? comprimentodistribuicaoFocusNode;
  TextEditingController? comprimentodistribuicaoTextController;
  String? Function(BuildContext, String?)?
      comprimentodistribuicaoTextControllerValidator;
  String? _comprimentodistribuicaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '08c65l5c' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'mmxesn86' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desniveldistribuicao widget.
  FocusNode? desniveldistribuicaoFocusNode;
  TextEditingController? desniveldistribuicaoTextController;
  String? Function(BuildContext, String?)?
      desniveldistribuicaoTextControllerValidator;
  String? _desniveldistribuicaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '1sxrmv9f' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '22g5rhej' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // Stores action output result for [Backend Call - Query Rows] action in adicionarTrecho widget.
  List<ViewQuantLinhasBlocosLnDistRow>? queryQuantTrechosBloco;

  @override
  void initState(BuildContext context) {
    numeroaspdistribuicaoTextControllerValidator =
        _numeroaspdistribuicaoTextControllerValidator;
    txtDiametroInternoTextControllerValidator =
        _txtDiametroInternoTextControllerValidator;
    comprimentodistribuicaoTextControllerValidator =
        _comprimentodistribuicaoTextControllerValidator;
    desniveldistribuicaoTextControllerValidator =
        _desniveldistribuicaoTextControllerValidator;
  }

  @override
  void dispose() {
    numeroaspdistribuicaoFocusNode?.dispose();
    numeroaspdistribuicaoTextController?.dispose();

    txtDiametroInternoFocusNode?.dispose();
    txtDiametroInternoTextController?.dispose();

    comprimentodistribuicaoFocusNode?.dispose();
    comprimentodistribuicaoTextController?.dispose();

    desniveldistribuicaoFocusNode?.dispose();
    desniveldistribuicaoTextController?.dispose();
  }
}
