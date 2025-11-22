import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'pg0205_sucao_recalque_widget.dart' show Pg0205SucaoRecalqueWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class Pg0205SucaoRecalqueModel
    extends FlutterFlowModel<Pg0205SucaoRecalqueWidget> {
  ///  Local state fields for this page.

  bool varVerificarAlteracao = false;

  List<Desfazer> desfazer = [];
  void addToDesfazer(Desfazer item) => desfazer.add(item);
  void removeFromDesfazer(Desfazer item) => desfazer.remove(item);
  void removeAtIndexFromDesfazer(int index) => desfazer.removeAt(index);
  void insertAtIndexInDesfazer(int index, Desfazer item) =>
      desfazer.insert(index, item);
  void updateDesfazerAtIndex(int index, Function(Desfazer) updateFn) =>
      desfazer[index] = updateFn(desfazer[index]);

  List<Refazer> resfazer = [];
  void addToResfazer(Refazer item) => resfazer.add(item);
  void removeFromResfazer(Refazer item) => resfazer.remove(item);
  void removeAtIndexFromResfazer(int index) => resfazer.removeAt(index);
  void insertAtIndexInResfazer(int index, Refazer item) =>
      resfazer.insert(index, item);
  void updateResfazerAtIndex(int index, Function(Refazer) updateFn) =>
      resfazer[index] = updateFn(resfazer[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for vazaoSetorSistema widget.
  FocusNode? vazaoSetorSistemaFocusNode;
  TextEditingController? vazaoSetorSistemaTextController;
  String? Function(BuildContext, String?)?
      vazaoSetorSistemaTextControllerValidator;
  // State field(s) for txtnumeroEmissor widget.
  FocusNode? txtnumeroEmissorFocusNode;
  TextEditingController? txtnumeroEmissorTextController;
  String? Function(BuildContext, String?)?
      txtnumeroEmissorTextControllerValidator;
  // State field(s) for vazaoSetorEditavel widget.
  FocusNode? vazaoSetorEditavelFocusNode;
  TextEditingController? vazaoSetorEditavelTextController;
  String? Function(BuildContext, String?)?
      vazaoSetorEditavelTextControllerValidator;
  String? _vazaoSetorEditavelTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'pnsjufdc' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '37rwucps' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for comprimentosucao widget.
  FocusNode? comprimentosucaoFocusNode;
  TextEditingController? comprimentosucaoTextController;
  String? Function(BuildContext, String?)?
      comprimentosucaoTextControllerValidator;
  String? _comprimentosucaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'uq21fa8o' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'cob080mt' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for comprimentorecalque widget.
  FocusNode? comprimentorecalqueFocusNode;
  TextEditingController? comprimentorecalqueTextController;
  String? Function(BuildContext, String?)?
      comprimentorecalqueTextControllerValidator;
  String? _comprimentorecalqueTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'zpry7csd' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        't8629tak' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivelsucao widget.
  FocusNode? desnivelsucaoFocusNode;
  TextEditingController? desnivelsucaoTextController;
  String? Function(BuildContext, String?)? desnivelsucaoTextControllerValidator;
  String? _desnivelsucaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'l955w26f' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'sshmmzvt' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivelrecalque widget.
  FocusNode? desnivelrecalqueFocusNode;
  TextEditingController? desnivelrecalqueTextController;
  String? Function(BuildContext, String?)?
      desnivelrecalqueTextControllerValidator;
  String? _desnivelrecalqueTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '2na07frh' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*[.,]{2})(-?\\d+([.,]\\d+)?)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'jbdyx9ld' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for coeficientesucao widget.
  double? coeficientesucaoValue;
  FormFieldController<double>? coeficientesucaoValueController;
  // State field(s) for coeficienterecalque widget.
  double? coeficienterecalqueValue;
  FormFieldController<double>? coeficienterecalqueValueController;
  // State field(s) for diametrosucao widget.
  double? diametrosucaoValue;
  FormFieldController<double>? diametrosucaoValueController;
  // State field(s) for diametrorecalque widget.
  double? diametrorecalqueValue;
  FormFieldController<double>? diametrorecalqueValueController;
  // Stores action output result for [Action Block - AcVerificarCampos] action in Button widget.
  bool? resultVerificarCampos;
  // State field(s) for txtPerdaCargaSuc widget.
  FocusNode? txtPerdaCargaSucFocusNode;
  TextEditingController? txtPerdaCargaSucTextController;
  String? Function(BuildContext, String?)?
      txtPerdaCargaSucTextControllerValidator;
  // State field(s) for txtPerdaCargaRec widget.
  FocusNode? txtPerdaCargaRecFocusNode;
  TextEditingController? txtPerdaCargaRecTextController;
  String? Function(BuildContext, String?)?
      txtPerdaCargaRecTextControllerValidator;
  // State field(s) for txtVelocidadeSuc widget.
  FocusNode? txtVelocidadeSucFocusNode;
  TextEditingController? txtVelocidadeSucTextController;
  String? Function(BuildContext, String?)?
      txtVelocidadeSucTextControllerValidator;
  // State field(s) for txtVelocidadeRec widget.
  FocusNode? txtVelocidadeRecFocusNode;
  TextEditingController? txtVelocidadeRecTextController;
  String? Function(BuildContext, String?)?
      txtVelocidadeRecTextControllerValidator;
  // Stores action output result for [Action Block - AcVerificarCampos] action in proximo widget.
  bool? resultVerificarCampos3;
  // Stores action output result for [Action Block - AcVerificarCampos] action in proximo widget.
  bool? resultVerificarCampos2;

  @override
  void initState(BuildContext context) {
    vazaoSetorEditavelTextControllerValidator =
        _vazaoSetorEditavelTextControllerValidator;
    comprimentosucaoTextControllerValidator =
        _comprimentosucaoTextControllerValidator;
    comprimentorecalqueTextControllerValidator =
        _comprimentorecalqueTextControllerValidator;
    desnivelsucaoTextControllerValidator =
        _desnivelsucaoTextControllerValidator;
    desnivelrecalqueTextControllerValidator =
        _desnivelrecalqueTextControllerValidator;
  }

  @override
  void dispose() {
    vazaoSetorSistemaFocusNode?.dispose();
    vazaoSetorSistemaTextController?.dispose();

    txtnumeroEmissorFocusNode?.dispose();
    txtnumeroEmissorTextController?.dispose();

    vazaoSetorEditavelFocusNode?.dispose();
    vazaoSetorEditavelTextController?.dispose();

    comprimentosucaoFocusNode?.dispose();
    comprimentosucaoTextController?.dispose();

    comprimentorecalqueFocusNode?.dispose();
    comprimentorecalqueTextController?.dispose();

    desnivelsucaoFocusNode?.dispose();
    desnivelsucaoTextController?.dispose();

    desnivelrecalqueFocusNode?.dispose();
    desnivelrecalqueTextController?.dispose();

    txtPerdaCargaSucFocusNode?.dispose();
    txtPerdaCargaSucTextController?.dispose();

    txtPerdaCargaRecFocusNode?.dispose();
    txtPerdaCargaRecTextController?.dispose();

    txtVelocidadeSucFocusNode?.dispose();
    txtVelocidadeSucTextController?.dispose();

    txtVelocidadeRecFocusNode?.dispose();
    txtVelocidadeRecTextController?.dispose();
  }

  /// Action blocks.
  Future<bool> acVerificarCampos(BuildContext context) async {
    if (coeficientesucaoValue == null) {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Selecione o coeficiente do tubo!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (diametrosucaoValue == null) {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Selecione o diâmetro de sucção!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (comprimentosucaoTextController.text == '') {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Digite o comprimento da Sucção!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (desnivelsucaoTextController.text == '') {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Digite o desnível da sucção!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (coeficienterecalqueValue == null) {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Selecione o coeficiente de recalque!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (diametrorecalqueValue == null) {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Selecione o diâmetro de recalque!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (comprimentorecalqueTextController.text == '') {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Digite o comprimento do recalque!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    if (desnivelrecalqueTextController.text == '') {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return WebViewAware(
            child: AlertDialog(
              title: Text('Atenção!'),
              content: Text('Digite o desnível do recalque!'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            ),
          );
        },
      );
      return false;
    }
    return true;
  }

  Future acSalvar(BuildContext context) async {
    await TblProjetosTable().update(
      data: {
        'coeficiente_sucao': coeficientesucaoValue,
        'diametro_sucao': diametrosucaoValue,
        'desnivel_sucao': double.tryParse(desnivelsucaoTextController.text),
        'diametro_recalque': diametrorecalqueValue,
        'desnivel_recalque':
            double.tryParse(desnivelrecalqueTextController.text),
        'calc_vazao_setor':
            double.tryParse(vazaoSetorEditavelTextController.text),
        'comprimento_sucao':
            double.tryParse(comprimentosucaoTextController.text),
        'comprimento_recalque':
            double.tryParse(comprimentorecalqueTextController.text),
        'coeficiente_recalque': coeficienterecalqueValue,
        'perda_sucao': functions.caConverterStringPDouble(functions
            .perdaCargaSuc(
                coeficientesucaoValue!,
                diametrosucaoValue!,
                double.parse(comprimentosucaoTextController.text),
                double.parse(desnivelsucaoTextController.text),
                coeficienterecalqueValue!,
                diametrorecalqueValue!,
                double.parse(comprimentorecalqueTextController.text),
                double.parse(desnivelrecalqueTextController.text),
                double.parse(vazaoSetorEditavelTextController.text))
            .elementAtOrNull(0)!),
        'velocidade_suc': functions.caConverterStringPDouble(functions
            .perdaCargaSuc(
                coeficientesucaoValue!,
                diametrosucaoValue!,
                double.parse(comprimentosucaoTextController.text),
                double.parse(desnivelsucaoTextController.text),
                coeficienterecalqueValue!,
                diametrorecalqueValue!,
                double.parse(comprimentorecalqueTextController.text),
                double.parse(desnivelrecalqueTextController.text),
                double.parse(vazaoSetorEditavelTextController.text))
            .elementAtOrNull(1)!),
        'perda_recalque': functions.caConverterStringPDouble(functions
            .perdaCargaSuc(
                coeficientesucaoValue!,
                diametrosucaoValue!,
                double.parse(comprimentosucaoTextController.text),
                double.parse(desnivelsucaoTextController.text),
                coeficienterecalqueValue!,
                diametrorecalqueValue!,
                double.parse(comprimentorecalqueTextController.text),
                double.parse(desnivelrecalqueTextController.text),
                double.parse(vazaoSetorEditavelTextController.text))
            .elementAtOrNull(2)!),
        'velocidade_rec': functions.caConverterStringPDouble(functions
            .perdaCargaSuc(
                coeficientesucaoValue!,
                diametrosucaoValue!,
                double.parse(comprimentosucaoTextController.text),
                double.parse(desnivelsucaoTextController.text),
                coeficienterecalqueValue!,
                diametrorecalqueValue!,
                double.parse(comprimentorecalqueTextController.text),
                double.parse(desnivelrecalqueTextController.text),
                double.parse(vazaoSetorEditavelTextController.text))
            .elementAtOrNull(3)!),
        'numero_Emissor': int.tryParse(txtnumeroEmissorTextController.text),
      },
      matchingRows: (rows) => rows.eqOrNull(
        'id',
        widget!.paramIDProjeto,
      ),
    );
    varVerificarAlteracao = false;
    if (kDebugMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Salvo com sucesso...',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).secondary,
        ),
      );
    }
  }
}
