import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'pg0101_dados_widget.dart' show Pg0101DadosWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class Pg0101DadosModel extends FlutterFlowModel<Pg0101DadosWidget> {
  ///  Local state fields for this page.

  int? varIDProjeto;

  bool varVerificarAlteracaoDados = false;

  bool varCadastroSalvo = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for proprietario widget.
  FocusNode? proprietarioFocusNode;
  TextEditingController? proprietarioTextController;
  String? Function(BuildContext, String?)? proprietarioTextControllerValidator;
  String? _proprietarioTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hcli8ww5' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for fazenda widget.
  FocusNode? fazendaFocusNode;
  TextEditingController? fazendaTextController;
  String? Function(BuildContext, String?)? fazendaTextControllerValidator;
  String? _fazendaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'njp9pkp8' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for municipio widget.
  FocusNode? municipioFocusNode;
  TextEditingController? municipioTextController;
  String? Function(BuildContext, String?)? municipioTextControllerValidator;
  String? _municipioTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'b99fqa0b' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for telefone widget.
  FocusNode? telefoneFocusNode;
  TextEditingController? telefoneTextController;
  late MaskTextInputFormatter telefoneMask;
  String? Function(BuildContext, String?)? telefoneTextControllerValidator;
  // State field(s) for dropTipoIrrigacao widget.
  int? dropTipoIrrigacaoValue;
  FormFieldController<int>? dropTipoIrrigacaoValueController;
  // State field(s) for txteficienciaIrrigacao widget.
  FocusNode? txteficienciaIrrigacaoFocusNode;
  TextEditingController? txteficienciaIrrigacaoTextController;
  String? Function(BuildContext, String?)?
      txteficienciaIrrigacaoTextControllerValidator;
  String? _txteficienciaIrrigacaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ndalq87q' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'pdvqiioq' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for areairrigada widget.
  FocusNode? areairrigadaFocusNode;
  TextEditingController? areairrigadaTextController;
  String? Function(BuildContext, String?)? areairrigadaTextControllerValidator;
  String? _areairrigadaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ux47awal' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '5gdgaskl' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for cultura widget.
  FocusNode? culturaFocusNode;
  TextEditingController? culturaTextController;
  String? Function(BuildContext, String?)? culturaTextControllerValidator;
  String? _culturaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'omtsu4ps' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for txtespacoentrePlan widget.
  FocusNode? txtespacoentrePlanFocusNode;
  TextEditingController? txtespacoentrePlanTextController;
  String? Function(BuildContext, String?)?
      txtespacoentrePlanTextControllerValidator;
  String? _txtespacoentrePlanTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ktzas9lh' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'q0q3fxfo' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtespacoLinhasPlan widget.
  FocusNode? txtespacoLinhasPlanFocusNode;
  TextEditingController? txtespacoLinhasPlanTextController;
  String? Function(BuildContext, String?)?
      txtespacoLinhasPlanTextControllerValidator;
  String? _txtespacoLinhasPlanTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'awmgksk5' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'b0z0lynp' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtAreaSobreada widget.
  FocusNode? txtAreaSobreadaFocusNode;
  TextEditingController? txtAreaSobreadaTextController;
  String? Function(BuildContext, String?)?
      txtAreaSobreadaTextControllerValidator;
  String? _txtAreaSobreadaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'i1kb3oty' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'fvrhg8r6' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtFatorCobertura widget.
  FocusNode? txtFatorCoberturaFocusNode;
  TextEditingController? txtFatorCoberturaTextController;
  String? Function(BuildContext, String?)?
      txtFatorCoberturaTextControllerValidator;
  String? _txtFatorCoberturaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '0bm0uq6q' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'o634w1ne' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // Stores action output result for [Bottom Sheet - cp_calcular_lamina_liquida] action in ButtonCalcularLaminaLiquida widget.
  List<double>? varRetornoLaminaLiquida;
  // State field(s) for laminaliquida widget.
  FocusNode? laminaliquidaFocusNode;
  TextEditingController? laminaliquidaTextController;
  String? Function(BuildContext, String?)? laminaliquidaTextControllerValidator;
  String? _laminaliquidaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'k3xqttqo' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'zp81hkjt' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for turnorega widget.
  FocusNode? turnoregaFocusNode;
  TextEditingController? turnoregaTextController;
  String? Function(BuildContext, String?)? turnoregaTextControllerValidator;
  // State field(s) for modeloemissor widget.
  FocusNode? modeloemissorFocusNode;
  TextEditingController? modeloemissorTextController;
  String? Function(BuildContext, String?)? modeloemissorTextControllerValidator;
  String? _modeloemissorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'oc4004em' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for vazaoemissor widget.
  FocusNode? vazaoemissorFocusNode;
  TextEditingController? vazaoemissorTextController;
  String? Function(BuildContext, String?)? vazaoemissorTextControllerValidator;
  String? _vazaoemissorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'znqwpoo0' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'uqebkl29' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for pressaoservico widget.
  FocusNode? pressaoservicoFocusNode;
  TextEditingController? pressaoservicoTextController;
  String? Function(BuildContext, String?)?
      pressaoservicoTextControllerValidator;
  String? _pressaoservicoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kvb1ftzk' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '7ludocq1' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for numerosetores widget.
  FocusNode? numerosetoresFocusNode;
  TextEditingController? numerosetoresTextController;
  String? Function(BuildContext, String?)? numerosetoresTextControllerValidator;
  String? _numerosetoresTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'u5ay5ozd' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '51pxqlz5' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for espacamentoemissores widget.
  FocusNode? espacamentoemissoresFocusNode;
  TextEditingController? espacamentoemissoresTextController;
  String? Function(BuildContext, String?)?
      espacamentoemissoresTextControllerValidator;
  String? _espacamentoemissoresTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'uxfccrak' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        's2v0se74' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for espacamentolaterais widget.
  FocusNode? espacamentolateraisFocusNode;
  TextEditingController? espacamentolateraisTextController;
  String? Function(BuildContext, String?)?
      espacamentolateraisTextControllerValidator;
  String? _espacamentolateraisTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'gq33o4ne' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'y4hblk64' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for alturaEmissor widget.
  FocusNode? alturaEmissorFocusNode;
  TextEditingController? alturaEmissorTextController;
  String? Function(BuildContext, String?)? alturaEmissorTextControllerValidator;
  String? _alturaEmissorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'fx4kiqhg' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'kvb4m6r0' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for perdadecargavalvula widget.
  FocusNode? perdadecargavalvulaFocusNode;
  TextEditingController? perdadecargavalvulaTextController;
  String? Function(BuildContext, String?)?
      perdadecargavalvulaTextControllerValidator;
  String? _perdadecargavalvulaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'pakqelvi' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'qs502j24' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtNomeValvula widget.
  FocusNode? txtNomeValvulaFocusNode;
  TextEditingController? txtNomeValvulaTextController;
  String? Function(BuildContext, String?)?
      txtNomeValvulaTextControllerValidator;
  String? _txtNomeValvulaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kws7a50t' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for txtvazaomaxValvula widget.
  FocusNode? txtvazaomaxValvulaFocusNode;
  TextEditingController? txtvazaomaxValvulaTextController;
  String? Function(BuildContext, String?)?
      txtvazaomaxValvulaTextControllerValidator;
  String? _txtvazaomaxValvulaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'p1et23py' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'e4h1ugka' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtLaminaBruta widget.
  FocusNode? txtLaminaBrutaFocusNode;
  TextEditingController? txtLaminaBrutaTextController;
  String? Function(BuildContext, String?)?
      txtLaminaBrutaTextControllerValidator;
  // State field(s) for txtVolumePlanta widget.
  FocusNode? txtVolumePlantaFocusNode;
  TextEditingController? txtVolumePlantaTextController;
  String? Function(BuildContext, String?)?
      txtVolumePlantaTextControllerValidator;
  // State field(s) for txtFuncSetor widget.
  FocusNode? txtFuncSetorFocusNode;
  TextEditingController? txtFuncSetorTextController;
  String? Function(BuildContext, String?)? txtFuncSetorTextControllerValidator;
  // State field(s) for txtIrrigacaoDia widget.
  FocusNode? txtIrrigacaoDiaFocusNode;
  TextEditingController? txtIrrigacaoDiaTextController;
  String? Function(BuildContext, String?)?
      txtIrrigacaoDiaTextControllerValidator;
  // State field(s) for txtNumBlocos widget.
  FocusNode? txtNumBlocosFocusNode;
  TextEditingController? txtNumBlocosTextController;
  String? Function(BuildContext, String?)? txtNumBlocosTextControllerValidator;
  // State field(s) for txtEmissoresBloco widget.
  FocusNode? txtEmissoresBlocoFocusNode;
  TextEditingController? txtEmissoresBlocoTextController;
  String? Function(BuildContext, String?)?
      txtEmissoresBlocoTextControllerValidator;
  // State field(s) for txtemissorSetor widget.
  FocusNode? txtemissorSetorFocusNode;
  TextEditingController? txtemissorSetorTextController;
  String? Function(BuildContext, String?)?
      txtemissorSetorTextControllerValidator;
  // State field(s) for txtEmissorArea widget.
  FocusNode? txtEmissorAreaFocusNode;
  TextEditingController? txtEmissorAreaTextController;
  String? Function(BuildContext, String?)?
      txtEmissorAreaTextControllerValidator;
  // State field(s) for txtAreaSetor widget.
  FocusNode? txtAreaSetorFocusNode;
  TextEditingController? txtAreaSetorTextController;
  String? Function(BuildContext, String?)? txtAreaSetorTextControllerValidator;
  // State field(s) for txtVazaoSetor widget.
  FocusNode? txtVazaoSetorFocusNode;
  TextEditingController? txtVazaoSetorTextController;
  String? Function(BuildContext, String?)? txtVazaoSetorTextControllerValidator;
  // State field(s) for CheckboxSuccao widget.
  bool? checkboxSuccaoValue;
  // State field(s) for CheckboxLataeral widget.
  bool? checkboxLataeralValue;
  // Stores action output result for [Backend Call - Insert Row] action in proximo widget.
  TblProjetosRow? resultInsertProjetos;

  @override
  void initState(BuildContext context) {
    proprietarioTextControllerValidator = _proprietarioTextControllerValidator;
    fazendaTextControllerValidator = _fazendaTextControllerValidator;
    municipioTextControllerValidator = _municipioTextControllerValidator;
    txteficienciaIrrigacaoTextControllerValidator =
        _txteficienciaIrrigacaoTextControllerValidator;
    areairrigadaTextControllerValidator = _areairrigadaTextControllerValidator;
    culturaTextControllerValidator = _culturaTextControllerValidator;
    txtespacoentrePlanTextControllerValidator =
        _txtespacoentrePlanTextControllerValidator;
    txtespacoLinhasPlanTextControllerValidator =
        _txtespacoLinhasPlanTextControllerValidator;
    txtAreaSobreadaTextControllerValidator =
        _txtAreaSobreadaTextControllerValidator;
    txtFatorCoberturaTextControllerValidator =
        _txtFatorCoberturaTextControllerValidator;
    laminaliquidaTextControllerValidator =
        _laminaliquidaTextControllerValidator;
    modeloemissorTextControllerValidator =
        _modeloemissorTextControllerValidator;
    vazaoemissorTextControllerValidator = _vazaoemissorTextControllerValidator;
    pressaoservicoTextControllerValidator =
        _pressaoservicoTextControllerValidator;
    numerosetoresTextControllerValidator =
        _numerosetoresTextControllerValidator;
    espacamentoemissoresTextControllerValidator =
        _espacamentoemissoresTextControllerValidator;
    espacamentolateraisTextControllerValidator =
        _espacamentolateraisTextControllerValidator;
    alturaEmissorTextControllerValidator =
        _alturaEmissorTextControllerValidator;
    perdadecargavalvulaTextControllerValidator =
        _perdadecargavalvulaTextControllerValidator;
    txtNomeValvulaTextControllerValidator =
        _txtNomeValvulaTextControllerValidator;
    txtvazaomaxValvulaTextControllerValidator =
        _txtvazaomaxValvulaTextControllerValidator;
  }

  @override
  void dispose() {
    proprietarioFocusNode?.dispose();
    proprietarioTextController?.dispose();

    fazendaFocusNode?.dispose();
    fazendaTextController?.dispose();

    municipioFocusNode?.dispose();
    municipioTextController?.dispose();

    telefoneFocusNode?.dispose();
    telefoneTextController?.dispose();

    txteficienciaIrrigacaoFocusNode?.dispose();
    txteficienciaIrrigacaoTextController?.dispose();

    areairrigadaFocusNode?.dispose();
    areairrigadaTextController?.dispose();

    culturaFocusNode?.dispose();
    culturaTextController?.dispose();

    txtespacoentrePlanFocusNode?.dispose();
    txtespacoentrePlanTextController?.dispose();

    txtespacoLinhasPlanFocusNode?.dispose();
    txtespacoLinhasPlanTextController?.dispose();

    txtAreaSobreadaFocusNode?.dispose();
    txtAreaSobreadaTextController?.dispose();

    txtFatorCoberturaFocusNode?.dispose();
    txtFatorCoberturaTextController?.dispose();

    laminaliquidaFocusNode?.dispose();
    laminaliquidaTextController?.dispose();

    turnoregaFocusNode?.dispose();
    turnoregaTextController?.dispose();

    modeloemissorFocusNode?.dispose();
    modeloemissorTextController?.dispose();

    vazaoemissorFocusNode?.dispose();
    vazaoemissorTextController?.dispose();

    pressaoservicoFocusNode?.dispose();
    pressaoservicoTextController?.dispose();

    numerosetoresFocusNode?.dispose();
    numerosetoresTextController?.dispose();

    espacamentoemissoresFocusNode?.dispose();
    espacamentoemissoresTextController?.dispose();

    espacamentolateraisFocusNode?.dispose();
    espacamentolateraisTextController?.dispose();

    alturaEmissorFocusNode?.dispose();
    alturaEmissorTextController?.dispose();

    perdadecargavalvulaFocusNode?.dispose();
    perdadecargavalvulaTextController?.dispose();

    txtNomeValvulaFocusNode?.dispose();
    txtNomeValvulaTextController?.dispose();

    txtvazaomaxValvulaFocusNode?.dispose();
    txtvazaomaxValvulaTextController?.dispose();

    txtLaminaBrutaFocusNode?.dispose();
    txtLaminaBrutaTextController?.dispose();

    txtVolumePlantaFocusNode?.dispose();
    txtVolumePlantaTextController?.dispose();

    txtFuncSetorFocusNode?.dispose();
    txtFuncSetorTextController?.dispose();

    txtIrrigacaoDiaFocusNode?.dispose();
    txtIrrigacaoDiaTextController?.dispose();

    txtNumBlocosFocusNode?.dispose();
    txtNumBlocosTextController?.dispose();

    txtEmissoresBlocoFocusNode?.dispose();
    txtEmissoresBlocoTextController?.dispose();

    txtemissorSetorFocusNode?.dispose();
    txtemissorSetorTextController?.dispose();

    txtEmissorAreaFocusNode?.dispose();
    txtEmissorAreaTextController?.dispose();

    txtAreaSetorFocusNode?.dispose();
    txtAreaSetorTextController?.dispose();

    txtVazaoSetorFocusNode?.dispose();
    txtVazaoSetorTextController?.dispose();
  }

  /// Action blocks.
  Future acSalvar(BuildContext context) async {
    await TblProjetosTable().update(
      data: {
        'nome_proprietario': proprietarioTextController.text,
        'nome_fazenda': fazendaTextController.text,
        'municipio': municipioTextController.text,
        'cultura': culturaTextController.text,
        'telefone': telefoneTextController.text,
        'id_profissional': FFAppState().varIDProfissionalLogado,
        'user_id': currentUserUid,
        'situacao': true,
        'lamina_liquida': double.tryParse(laminaliquidaTextController.text),
        'turno_rega': int.tryParse(turnoregaTextController.text),
        'eficiencia_irrigacao':
            double.tryParse(txteficienciaIrrigacaoTextController.text),
        'numero_setores': int.tryParse(numerosetoresTextController.text),
        'modelo_emissor': modeloemissorTextController.text,
        'pressao_servico': double.tryParse(pressaoservicoTextController.text),
        'vazao_emissor': double.tryParse(vazaoemissorTextController.text),
        'area_irrigada': double.tryParse(areairrigadaTextController.text),
        'espacamento_emissores':
            double.tryParse(espacamentoemissoresTextController.text),
        'espacamento_laterais':
            double.tryParse(espacamentolateraisTextController.text),
        'altura_emissor': double.tryParse(alturaEmissorTextController.text),
        'perda_carga_valvula':
            double.tryParse(perdadecargavalvulaTextController.text),
        'calc_lamina_bruta': functions.caConverterStringPDouble((functions
            .calculardados(
                double.tryParse(laminaliquidaTextController.text),
                double.tryParse(txteficienciaIrrigacaoTextController.text),
                double.tryParse(vazaoemissorTextController.text),
                double.tryParse(espacamentoemissoresTextController.text),
                double.tryParse(espacamentolateraisTextController.text),
                double.tryParse(areairrigadaTextController.text),
                double.tryParse(numerosetoresTextController.text),
                false,
                double.parse(txtFatorCoberturaTextController.text),
                double.parse(txtespacoLinhasPlanTextController.text),
                double.parse(txtespacoentrePlanTextController.text),
                double.parse(txtvazaomaxValvulaTextController.text))!
            .elementAtOrNull(0))!),
        'calc_funcionamento_setor': functions.caConverterStringPDouble(
            (functions
                .calculardados(
                    double.tryParse(laminaliquidaTextController.text),
                    double.tryParse(txteficienciaIrrigacaoTextController.text),
                    double.tryParse(vazaoemissorTextController.text),
                    double.tryParse(espacamentoemissoresTextController.text),
                    double.tryParse(espacamentolateraisTextController.text),
                    double.tryParse(areairrigadaTextController.text),
                    double.tryParse(numerosetoresTextController.text),
                    false,
                    double.parse(txtFatorCoberturaTextController.text),
                    double.parse(txtespacoLinhasPlanTextController.text),
                    double.parse(txtespacoentrePlanTextController.text),
                    double.parse(txtvazaomaxValvulaTextController.text))!
                .elementAtOrNull(1))!),
        'calc_irrigacao_dia': functions.caConverterStringPDouble((functions
            .calculardados(
                double.tryParse(laminaliquidaTextController.text),
                double.tryParse(txteficienciaIrrigacaoTextController.text),
                double.tryParse(vazaoemissorTextController.text),
                double.tryParse(espacamentoemissoresTextController.text),
                double.tryParse(espacamentolateraisTextController.text),
                double.tryParse(areairrigadaTextController.text),
                double.tryParse(numerosetoresTextController.text),
                false,
                double.parse(txtFatorCoberturaTextController.text),
                double.parse(txtespacoLinhasPlanTextController.text),
                double.parse(txtespacoentrePlanTextController.text),
                double.parse(txtvazaomaxValvulaTextController.text))!
            .elementAtOrNull(2))!),
        'calc_aspersores_area': functions.caConverterStringPDouble((functions
            .calculardados(
                double.tryParse(laminaliquidaTextController.text),
                double.tryParse(txteficienciaIrrigacaoTextController.text),
                double.tryParse(vazaoemissorTextController.text),
                double.tryParse(espacamentoemissoresTextController.text),
                double.tryParse(espacamentolateraisTextController.text),
                double.tryParse(areairrigadaTextController.text),
                double.tryParse(numerosetoresTextController.text),
                false,
                double.parse(txtFatorCoberturaTextController.text),
                double.parse(txtespacoLinhasPlanTextController.text),
                double.parse(txtespacoentrePlanTextController.text),
                double.parse(txtvazaomaxValvulaTextController.text))!
            .elementAtOrNull(3))!),
        'calc_aspersores_setor': functions.caConverterStringPDouble((functions
            .calculardados(
                double.tryParse(laminaliquidaTextController.text),
                double.tryParse(txteficienciaIrrigacaoTextController.text),
                double.tryParse(vazaoemissorTextController.text),
                double.tryParse(espacamentoemissoresTextController.text),
                double.tryParse(espacamentolateraisTextController.text),
                double.tryParse(areairrigadaTextController.text),
                double.tryParse(numerosetoresTextController.text),
                false,
                double.parse(txtFatorCoberturaTextController.text),
                double.parse(txtespacoLinhasPlanTextController.text),
                double.parse(txtespacoentrePlanTextController.text),
                double.parse(txtvazaomaxValvulaTextController.text))!
            .elementAtOrNull(4))!),
        'sistema_irrigacao': () {
          if ((dropTipoIrrigacaoValue == 1) || (dropTipoIrrigacaoValue == 2)) {
            return 'Aspersão Convencional';
          } else if (dropTipoIrrigacaoValue == 3) {
            return 'Localizada';
          } else {
            return '';
          }
        }(),
        'id_tipo_irrigacao': dropTipoIrrigacaoValue,
        'area_sobreada': double.tryParse(txtAreaSobreadaTextController.text),
        'fator_cobertura':
            double.tryParse(txtFatorCoberturaTextController.text),
        'volume_p_planta': functions.caConverterStringPDouble((functions
            .calculardados(
                double.tryParse(laminaliquidaTextController.text),
                double.tryParse(txteficienciaIrrigacaoTextController.text),
                double.tryParse(vazaoemissorTextController.text),
                double.tryParse(espacamentoemissoresTextController.text),
                double.tryParse(espacamentolateraisTextController.text),
                double.tryParse(areairrigadaTextController.text),
                double.tryParse(numerosetoresTextController.text),
                false,
                double.parse(txtFatorCoberturaTextController.text),
                double.parse(txtespacoLinhasPlanTextController.text),
                double.parse(txtespacoentrePlanTextController.text),
                double.parse(txtvazaomaxValvulaTextController.text))!
            .elementAtOrNull(6))!),
        'espaco_linhas_plan':
            double.tryParse(txtespacoLinhasPlanTextController.text),
        'espaco_entre_plan':
            double.tryParse(txtespacoentrePlanTextController.text),
        'vazao_setor': functions.vazaoSetor(
            double.tryParse(laminaliquidaTextController.text),
            double.tryParse(txteficienciaIrrigacaoTextController.text),
            double.tryParse(espacamentoemissoresTextController.text),
            double.tryParse(espacamentolateraisTextController.text),
            double.tryParse(areairrigadaTextController.text),
            double.tryParse(numerosetoresTextController.text),
            double.tryParse(vazaoemissorTextController.text)),
        'area_setor': double.tryParse(txtAreaSetorTextController.text),
        'escolher_inicio': () {
          if (checkboxSuccaoValue == true) {
            return 1;
          } else if (checkboxLataeralValue == true) {
            return 2;
          } else {
            return 0;
          }
        }(),
        'numBloco': int.tryParse(txtNumBlocosTextController.text),
        'numEmissorBloco': int.tryParse(txtEmissoresBlocoTextController.text),
        'nomeValvula': txtNomeValvulaTextController.text,
        'vazaoValvula': double.tryParse(txtvazaomaxValvulaTextController.text),
      },
      matchingRows: (rows) => rows.eqOrNull(
        'id',
        widget!.paramCadastro! ? varIDProjeto : widget!.paramIDProjeto,
      ),
    );
    varVerificarAlteracaoDados = false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          FFLocalizations.of(context).getVariableText(
            ptText: 'Dados salvos...',
            enText: 'Data saved...',
            esText: 'Datos guardados...',
          ),
          style: TextStyle(
            color: FlutterFlowTheme.of(context).primaryText,
          ),
        ),
        duration: Duration(milliseconds: 1000),
        backgroundColor: FlutterFlowTheme.of(context).secondary,
      ),
    );
  }
}
