import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'cp_add_trecho_linha_princ_widget.dart' show CpAddTrechoLinhaPrincWidget;
import 'package:flutter/material.dart';

class CpAddTrechoLinhaPrincModel
    extends FlutterFlowModel<CpAddTrechoLinhaPrincWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for numeroaspersoresPrin widget.
  FocusNode? numeroaspersoresPrinFocusNode;
  TextEditingController? numeroaspersoresPrinTextController;
  String? Function(BuildContext, String?)?
      numeroaspersoresPrinTextControllerValidator;
  String? _numeroaspersoresPrinTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ovk3x9pn' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'ryd0ojwc' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for DropDownMaterial widget.
  double? dropDownMaterialValue;
  FormFieldController<double>? dropDownMaterialValueController;
  // State field(s) for DropDownDiametroprincipal widget.
  double? dropDownDiametroprincipalValue;
  FormFieldController<double>? dropDownDiametroprincipalValueController;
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
        'mpquvly7' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!0\$).+\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'poefbzvx' /* Selecione uma combinação válid... */,
      );
    }
    return null;
  }

  // State field(s) for txtcomprimentoPrin widget.
  FocusNode? txtcomprimentoPrinFocusNode;
  TextEditingController? txtcomprimentoPrinTextController;
  String? Function(BuildContext, String?)?
      txtcomprimentoPrinTextControllerValidator;
  String? _txtcomprimentoPrinTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        's5gwrdb8' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'mklchrmd' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivelPrin widget.
  FocusNode? desnivelPrinFocusNode;
  TextEditingController? desnivelPrinTextController;
  String? Function(BuildContext, String?)? desnivelPrinTextControllerValidator;
  String? _desnivelPrinTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '8891drdu' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'l9uq9as5' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // Stores action output result for [Backend Call - Query Rows] action in perdaCargaPrin widget.
  List<ViewQuantLinhasPrincTrechoRow>? queryQuantTrechosPrinc3;
  // Stores action output result for [Backend Call - Query Rows] action in adicionarTrecho widget.
  List<ViewQuantLinhasPrincTrechoRow>? queryQuantTrechosPrinc;

  @override
  void initState(BuildContext context) {
    numeroaspersoresPrinTextControllerValidator =
        _numeroaspersoresPrinTextControllerValidator;
    txtDiametroInternoTextControllerValidator =
        _txtDiametroInternoTextControllerValidator;
    txtcomprimentoPrinTextControllerValidator =
        _txtcomprimentoPrinTextControllerValidator;
    desnivelPrinTextControllerValidator = _desnivelPrinTextControllerValidator;
  }

  @override
  void dispose() {
    numeroaspersoresPrinFocusNode?.dispose();
    numeroaspersoresPrinTextController?.dispose();

    txtDiametroInternoFocusNode?.dispose();
    txtDiametroInternoTextController?.dispose();

    txtcomprimentoPrinFocusNode?.dispose();
    txtcomprimentoPrinTextController?.dispose();

    desnivelPrinFocusNode?.dispose();
    desnivelPrinTextController?.dispose();
  }
}
