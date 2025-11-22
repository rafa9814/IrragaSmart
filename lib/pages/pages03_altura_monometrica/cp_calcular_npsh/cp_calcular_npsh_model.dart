import '/flutter_flow/flutter_flow_util.dart';
import 'cp_calcular_npsh_widget.dart' show CpCalcularNpshWidget;
import 'package:flutter/material.dart';

class CpCalcularNpshModel extends FlutterFlowModel<CpCalcularNpshWidget> {
  ///  Local state fields for this component.

  bool varVerificarAlteracao = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtaltitude widget.
  FocusNode? txtaltitudeFocusNode;
  TextEditingController? txtaltitudeTextController;
  String? Function(BuildContext, String?)? txtaltitudeTextControllerValidator;
  // State field(s) for txtPressaoAtm widget.
  FocusNode? txtPressaoAtmFocusNode;
  TextEditingController? txtPressaoAtmTextController;
  String? Function(BuildContext, String?)? txtPressaoAtmTextControllerValidator;
  String? _txtPressaoAtmTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'f9v544wp' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '6ptbl77r' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtTemperatura widget.
  FocusNode? txtTemperaturaFocusNode;
  TextEditingController? txtTemperaturaTextController;
  String? Function(BuildContext, String?)?
      txtTemperaturaTextControllerValidator;
  // State field(s) for txtTensaoVapor widget.
  FocusNode? txtTensaoVaporFocusNode;
  TextEditingController? txtTensaoVaporTextController;
  String? Function(BuildContext, String?)?
      txtTensaoVaporTextControllerValidator;
  String? _txtTensaoVaporTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9vzdv0za' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'du7wntt3' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtPerdaSucao widget.
  FocusNode? txtPerdaSucaoFocusNode;
  TextEditingController? txtPerdaSucaoTextController;
  String? Function(BuildContext, String?)? txtPerdaSucaoTextControllerValidator;
  String? _txtPerdaSucaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'j3h682gy' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'wsftlm25' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtNpshDisp widget.
  FocusNode? txtNpshDispFocusNode;
  TextEditingController? txtNpshDispTextController;
  String? Function(BuildContext, String?)? txtNpshDispTextControllerValidator;

  @override
  void initState(BuildContext context) {
    txtPressaoAtmTextControllerValidator =
        _txtPressaoAtmTextControllerValidator;
    txtTensaoVaporTextControllerValidator =
        _txtTensaoVaporTextControllerValidator;
    txtPerdaSucaoTextControllerValidator =
        _txtPerdaSucaoTextControllerValidator;
  }

  @override
  void dispose() {
    txtaltitudeFocusNode?.dispose();
    txtaltitudeTextController?.dispose();

    txtPressaoAtmFocusNode?.dispose();
    txtPressaoAtmTextController?.dispose();

    txtTemperaturaFocusNode?.dispose();
    txtTemperaturaTextController?.dispose();

    txtTensaoVaporFocusNode?.dispose();
    txtTensaoVaporTextController?.dispose();

    txtPerdaSucaoFocusNode?.dispose();
    txtPerdaSucaoTextController?.dispose();

    txtNpshDispFocusNode?.dispose();
    txtNpshDispTextController?.dispose();
  }
}
