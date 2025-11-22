import '/flutter_flow/flutter_flow_util.dart';
import 'cp_calcular_lamina_liquida_widget.dart'
    show CpCalcularLaminaLiquidaWidget;
import 'package:flutter/material.dart';

class CpCalcularLaminaLiquidaModel
    extends FlutterFlowModel<CpCalcularLaminaLiquidaWidget> {
  ///  Local state fields for this component.

  bool varVerificarAlteracao = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtSuite widget.
  FocusNode? txtSuiteFocusNode;
  TextEditingController? txtSuiteTextController;
  String? Function(BuildContext, String?)? txtSuiteTextControllerValidator;
  // State field(s) for txtArgila widget.
  FocusNode? txtArgilaFocusNode;
  TextEditingController? txtArgilaTextController;
  String? Function(BuildContext, String?)? txtArgilaTextControllerValidator;
  // State field(s) for txtCapacidadeCampo widget.
  FocusNode? txtCapacidadeCampoFocusNode;
  TextEditingController? txtCapacidadeCampoTextController;
  String? Function(BuildContext, String?)?
      txtCapacidadeCampoTextControllerValidator;
  String? _txtCapacidadeCampoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ne3b30s1' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'fgfk4lpl' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtPontoMurcha widget.
  FocusNode? txtPontoMurchaFocusNode;
  TextEditingController? txtPontoMurchaTextController;
  String? Function(BuildContext, String?)?
      txtPontoMurchaTextControllerValidator;
  String? _txtPontoMurchaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'afyoh2yk' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'otj2bybt' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtProfundidade widget.
  FocusNode? txtProfundidadeFocusNode;
  TextEditingController? txtProfundidadeTextController;
  String? Function(BuildContext, String?)?
      txtProfundidadeTextControllerValidator;
  String? _txtProfundidadeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'syus111x' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '32b3k67b' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtfatorDispAgua widget.
  FocusNode? txtfatorDispAguaFocusNode;
  TextEditingController? txtfatorDispAguaTextController;
  String? Function(BuildContext, String?)?
      txtfatorDispAguaTextControllerValidator;
  String? _txtfatorDispAguaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'enixgrpp' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '4lrleex5' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtDensidade widget.
  FocusNode? txtDensidadeFocusNode;
  TextEditingController? txtDensidadeTextController;
  String? Function(BuildContext, String?)? txtDensidadeTextControllerValidator;
  String? _txtDensidadeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'b0di7ot4' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '0u2zqolg' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtEt0 widget.
  FocusNode? txtEt0FocusNode;
  TextEditingController? txtEt0TextController;
  String? Function(BuildContext, String?)? txtEt0TextControllerValidator;
  // State field(s) for txtKc widget.
  FocusNode? txtKcFocusNode;
  TextEditingController? txtKcTextController;
  String? Function(BuildContext, String?)? txtKcTextControllerValidator;
  // State field(s) for txtCRA widget.
  FocusNode? txtCRAFocusNode;
  TextEditingController? txtCRATextController;
  String? Function(BuildContext, String?)? txtCRATextControllerValidator;
  // State field(s) for txtETC widget.
  FocusNode? txtETCFocusNode;
  TextEditingController? txtETCTextController;
  String? Function(BuildContext, String?)? txtETCTextControllerValidator;
  // State field(s) for txtTurnoRegaCalc widget.
  FocusNode? txtTurnoRegaCalcFocusNode;
  TextEditingController? txtTurnoRegaCalcTextController;
  String? Function(BuildContext, String?)?
      txtTurnoRegaCalcTextControllerValidator;
  // State field(s) for txtTurnoRega widget.
  FocusNode? txtTurnoRegaFocusNode;
  TextEditingController? txtTurnoRegaTextController;
  String? Function(BuildContext, String?)? txtTurnoRegaTextControllerValidator;
  // State field(s) for txtLaminaLiquidaCal widget.
  FocusNode? txtLaminaLiquidaCalFocusNode;
  TextEditingController? txtLaminaLiquidaCalTextController;
  String? Function(BuildContext, String?)?
      txtLaminaLiquidaCalTextControllerValidator;

  @override
  void initState(BuildContext context) {
    txtCapacidadeCampoTextControllerValidator =
        _txtCapacidadeCampoTextControllerValidator;
    txtPontoMurchaTextControllerValidator =
        _txtPontoMurchaTextControllerValidator;
    txtProfundidadeTextControllerValidator =
        _txtProfundidadeTextControllerValidator;
    txtfatorDispAguaTextControllerValidator =
        _txtfatorDispAguaTextControllerValidator;
    txtDensidadeTextControllerValidator = _txtDensidadeTextControllerValidator;
  }

  @override
  void dispose() {
    txtSuiteFocusNode?.dispose();
    txtSuiteTextController?.dispose();

    txtArgilaFocusNode?.dispose();
    txtArgilaTextController?.dispose();

    txtCapacidadeCampoFocusNode?.dispose();
    txtCapacidadeCampoTextController?.dispose();

    txtPontoMurchaFocusNode?.dispose();
    txtPontoMurchaTextController?.dispose();

    txtProfundidadeFocusNode?.dispose();
    txtProfundidadeTextController?.dispose();

    txtfatorDispAguaFocusNode?.dispose();
    txtfatorDispAguaTextController?.dispose();

    txtDensidadeFocusNode?.dispose();
    txtDensidadeTextController?.dispose();

    txtEt0FocusNode?.dispose();
    txtEt0TextController?.dispose();

    txtKcFocusNode?.dispose();
    txtKcTextController?.dispose();

    txtCRAFocusNode?.dispose();
    txtCRATextController?.dispose();

    txtETCFocusNode?.dispose();
    txtETCTextController?.dispose();

    txtTurnoRegaCalcFocusNode?.dispose();
    txtTurnoRegaCalcTextController?.dispose();

    txtTurnoRegaFocusNode?.dispose();
    txtTurnoRegaTextController?.dispose();

    txtLaminaLiquidaCalFocusNode?.dispose();
    txtLaminaLiquidaCalTextController?.dispose();
  }
}
