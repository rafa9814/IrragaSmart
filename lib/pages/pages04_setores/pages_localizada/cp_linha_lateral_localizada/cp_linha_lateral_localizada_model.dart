import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'cp_linha_lateral_localizada_widget.dart'
    show CpLinhaLateralLocalizadaWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CpLinhaLateralLocalizadaModel
    extends FlutterFlowModel<CpLinhaLateralLocalizadaWidget> {
  ///  Local state fields for this component.

  bool varVerificarAlteracaoDados = false;

  ///  State fields for stateful widgets in this component.

  final formKey1 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for txtPressaoEntrada widget.
  FocusNode? txtPressaoEntradaFocusNode;
  TextEditingController? txtPressaoEntradaTextController;
  String? Function(BuildContext, String?)?
      txtPressaoEntradaTextControllerValidator;
  String? _txtPressaoEntradaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '5l903dc9' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        't5or6ehe' /* Digite um número válido! */,
      );
    }
    return null;
  }

  Completer<List<ViewLinhaDistribuicaoRow>>? requestCompleter4;
  // State field(s) for txtPressaoMinima widget.
  FocusNode? txtPressaoMinimaFocusNode;
  TextEditingController? txtPressaoMinimaTextController;
  String? Function(BuildContext, String?)?
      txtPressaoMinimaTextControllerValidator;
  // State field(s) for txtPressaoMaxima widget.
  FocusNode? txtPressaoMaximaFocusNode;
  TextEditingController? txtPressaoMaximaTextController;
  String? Function(BuildContext, String?)?
      txtPressaoMaximaTextControllerValidator;
  // State field(s) for txtVariacaoMax widget.
  FocusNode? txtVariacaoMaxFocusNode;
  TextEditingController? txtVariacaoMaxTextController;
  String? Function(BuildContext, String?)?
      txtVariacaoMaxTextControllerValidator;
  // State field(s) for txtpressaoEmissor widget.
  FocusNode? txtpressaoEmissorFocusNode;
  TextEditingController? txtpressaoEmissorTextController;
  String? Function(BuildContext, String?)?
      txtpressaoEmissorTextControllerValidator;
  // State field(s) for txtVazaoEmissor widget.
  FocusNode? txtVazaoEmissorFocusNode;
  TextEditingController? txtVazaoEmissorTextController;
  String? Function(BuildContext, String?)?
      txtVazaoEmissorTextControllerValidator;
  // State field(s) for txtEspEmissores widget.
  FocusNode? txtEspEmissoresFocusNode;
  TextEditingController? txtEspEmissoresTextController;
  String? Function(BuildContext, String?)?
      txtEspEmissoresTextControllerValidator;
  // State field(s) for txtEspLaterais widget.
  FocusNode? txtEspLateraisFocusNode;
  TextEditingController? txtEspLateraisTextController;
  String? Function(BuildContext, String?)?
      txtEspLateraisTextControllerValidator;
  // State field(s) for txtNumeroEmissorBloco widget.
  FocusNode? txtNumeroEmissorBlocoFocusNode;
  TextEditingController? txtNumeroEmissorBlocoTextController;
  String? Function(BuildContext, String?)?
      txtNumeroEmissorBlocoTextControllerValidator;
  String? _txtNumeroEmissorBlocoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'tjio56ik' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'jxsmd8sd' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for CheckboxSimetrica widget.
  bool? checkboxSimetricaValue;
  // State field(s) for CheckboxAssimetrica widget.
  bool? checkboxAssimetricaValue;
  // State field(s) for CountControllerNumLados widget.
  int? countControllerNumLadosValue;
  // State field(s) for CheckboxDeslocamento widget.
  bool? checkboxDeslocamentoValue;
  // State field(s) for diametrolateralInicioDir widget.
  FocusNode? diametrolateralInicioDirFocusNode;
  TextEditingController? diametrolateralInicioDirTextController;
  String? Function(BuildContext, String?)?
      diametrolateralInicioDirTextControllerValidator;
  String? _diametrolateralInicioDirTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'i7cl2qt8' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '2vonw4t9' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for comprimentolatIniDir widget.
  FocusNode? comprimentolatIniDirFocusNode;
  TextEditingController? comprimentolatIniDirTextController;
  String? Function(BuildContext, String?)?
      comprimentolatIniDirTextControllerValidator;
  String? _comprimentolatIniDirTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '45kunc5y' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '2pvcoduq' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivellateralIniDir widget.
  FocusNode? desnivellateralIniDirFocusNode;
  TextEditingController? desnivellateralIniDirTextController;
  String? Function(BuildContext, String?)?
      desnivellateralIniDirTextControllerValidator;
  String? _desnivellateralIniDirTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'bnum2p8z' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)(-?\\d+(\\.\\d+)?)\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '70thm4jw' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for diametrolateralInicioEsq widget.
  FocusNode? diametrolateralInicioEsqFocusNode;
  TextEditingController? diametrolateralInicioEsqTextController;
  String? Function(BuildContext, String?)?
      diametrolateralInicioEsqTextControllerValidator;
  String? _diametrolateralInicioEsqTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'v09o3r6q' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'o44h3yzb' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for comprimentolatIniEsq widget.
  FocusNode? comprimentolatIniEsqFocusNode;
  TextEditingController? comprimentolatIniEsqTextController;
  String? Function(BuildContext, String?)?
      comprimentolatIniEsqTextControllerValidator;
  String? _comprimentolatIniEsqTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'chdpbeug' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'zx2ix291' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivellateralInicioEsq widget.
  FocusNode? desnivellateralInicioEsqFocusNode;
  TextEditingController? desnivellateralInicioEsqTextController;
  String? Function(BuildContext, String?)?
      desnivellateralInicioEsqTextControllerValidator;
  String? _desnivellateralInicioEsqTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'fpny6obg' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)(-?\\d+(\\.\\d+)?)\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'zr7u4tc5' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for diametrolateralFinalD widget.
  FocusNode? diametrolateralFinalDFocusNode;
  TextEditingController? diametrolateralFinalDTextController;
  String? Function(BuildContext, String?)?
      diametrolateralFinalDTextControllerValidator;
  String? _diametrolateralFinalDTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'fvv3h6j4' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'wboxxgp8' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for comprimentolatFinDir widget.
  FocusNode? comprimentolatFinDirFocusNode;
  TextEditingController? comprimentolatFinDirTextController;
  String? Function(BuildContext, String?)?
      comprimentolatFinDirTextControllerValidator;
  String? _comprimentolatFinDirTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'qhfevgag' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '7wvp1tja' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivelLatFinalDir widget.
  FocusNode? desnivelLatFinalDirFocusNode;
  TextEditingController? desnivelLatFinalDirTextController;
  String? Function(BuildContext, String?)?
      desnivelLatFinalDirTextControllerValidator;
  String? _desnivelLatFinalDirTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'e54xgoyn' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)(-?\\d+(\\.\\d+)?)\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'r9yl7t30' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for diametrolateralFinalEsq widget.
  FocusNode? diametrolateralFinalEsqFocusNode;
  TextEditingController? diametrolateralFinalEsqTextController;
  String? Function(BuildContext, String?)?
      diametrolateralFinalEsqTextControllerValidator;
  String? _diametrolateralFinalEsqTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'l28d8lhd' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'bh8l1k72' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for comprimentolatFinEsq widget.
  FocusNode? comprimentolatFinEsqFocusNode;
  TextEditingController? comprimentolatFinEsqTextController;
  String? Function(BuildContext, String?)?
      comprimentolatFinEsqTextControllerValidator;
  String? _comprimentolatFinEsqTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'dxttcs8q' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'l7eauibj' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivelLatFinalEsq widget.
  FocusNode? desnivelLatFinalEsqFocusNode;
  TextEditingController? desnivelLatFinalEsqTextController;
  String? Function(BuildContext, String?)?
      desnivelLatFinalEsqTextControllerValidator;
  String? _desnivelLatFinalEsqTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kfepbrll' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)(-?\\d+(\\.\\d+)?)\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'bvo36ryy' /* Digite um número válido! */,
      );
    }
    return null;
  }

  Completer<List<TblLinhaLateralRow>>? requestCompleter1;
  Completer<List<ViewQuantLinhasDistrRow>>? requestCompleter2;
  Completer<List<ViewLinhaDistribuicaoRow>>? requestCompleter3;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ViewPerdaAcumLinhasDistrRow>? queryPerdaAcumDist;

  @override
  void initState(BuildContext context) {
    txtPressaoEntradaTextControllerValidator =
        _txtPressaoEntradaTextControllerValidator;
    txtNumeroEmissorBlocoTextControllerValidator =
        _txtNumeroEmissorBlocoTextControllerValidator;
    diametrolateralInicioDirTextControllerValidator =
        _diametrolateralInicioDirTextControllerValidator;
    comprimentolatIniDirTextControllerValidator =
        _comprimentolatIniDirTextControllerValidator;
    desnivellateralIniDirTextControllerValidator =
        _desnivellateralIniDirTextControllerValidator;
    diametrolateralInicioEsqTextControllerValidator =
        _diametrolateralInicioEsqTextControllerValidator;
    comprimentolatIniEsqTextControllerValidator =
        _comprimentolatIniEsqTextControllerValidator;
    desnivellateralInicioEsqTextControllerValidator =
        _desnivellateralInicioEsqTextControllerValidator;
    diametrolateralFinalDTextControllerValidator =
        _diametrolateralFinalDTextControllerValidator;
    comprimentolatFinDirTextControllerValidator =
        _comprimentolatFinDirTextControllerValidator;
    desnivelLatFinalDirTextControllerValidator =
        _desnivelLatFinalDirTextControllerValidator;
    diametrolateralFinalEsqTextControllerValidator =
        _diametrolateralFinalEsqTextControllerValidator;
    comprimentolatFinEsqTextControllerValidator =
        _comprimentolatFinEsqTextControllerValidator;
    desnivelLatFinalEsqTextControllerValidator =
        _desnivelLatFinalEsqTextControllerValidator;
  }

  @override
  void dispose() {
    txtPressaoEntradaFocusNode?.dispose();
    txtPressaoEntradaTextController?.dispose();

    txtPressaoMinimaFocusNode?.dispose();
    txtPressaoMinimaTextController?.dispose();

    txtPressaoMaximaFocusNode?.dispose();
    txtPressaoMaximaTextController?.dispose();

    txtVariacaoMaxFocusNode?.dispose();
    txtVariacaoMaxTextController?.dispose();

    txtpressaoEmissorFocusNode?.dispose();
    txtpressaoEmissorTextController?.dispose();

    txtVazaoEmissorFocusNode?.dispose();
    txtVazaoEmissorTextController?.dispose();

    txtEspEmissoresFocusNode?.dispose();
    txtEspEmissoresTextController?.dispose();

    txtEspLateraisFocusNode?.dispose();
    txtEspLateraisTextController?.dispose();

    txtNumeroEmissorBlocoFocusNode?.dispose();
    txtNumeroEmissorBlocoTextController?.dispose();

    diametrolateralInicioDirFocusNode?.dispose();
    diametrolateralInicioDirTextController?.dispose();

    comprimentolatIniDirFocusNode?.dispose();
    comprimentolatIniDirTextController?.dispose();

    desnivellateralIniDirFocusNode?.dispose();
    desnivellateralIniDirTextController?.dispose();

    diametrolateralInicioEsqFocusNode?.dispose();
    diametrolateralInicioEsqTextController?.dispose();

    comprimentolatIniEsqFocusNode?.dispose();
    comprimentolatIniEsqTextController?.dispose();

    desnivellateralInicioEsqFocusNode?.dispose();
    desnivellateralInicioEsqTextController?.dispose();

    diametrolateralFinalDFocusNode?.dispose();
    diametrolateralFinalDTextController?.dispose();

    comprimentolatFinDirFocusNode?.dispose();
    comprimentolatFinDirTextController?.dispose();

    desnivelLatFinalDirFocusNode?.dispose();
    desnivelLatFinalDirTextController?.dispose();

    diametrolateralFinalEsqFocusNode?.dispose();
    diametrolateralFinalEsqTextController?.dispose();

    comprimentolatFinEsqFocusNode?.dispose();
    comprimentolatFinEsqTextController?.dispose();

    desnivelLatFinalEsqFocusNode?.dispose();
    desnivelLatFinalEsqTextController?.dispose();
  }

  /// Action blocks.
  Future acAtualizarTotais(BuildContext context) async {
    List<ViewQuantLinhasDistrRow>? queryConsTotalBloco;
    List<ViewLinhaDistribuicaoRow>? queryLinhaDistri;
    List<ViewMaxPerdaCargaBlocosRow>? queryMaxPerdaCargaBlocos;

    queryConsTotalBloco = await ViewQuantLinhasDistrTable().queryRows(
      queryFn: (q) => q
          .eqOrNull(
            'id_projeto',
            widget!.paramIDProjeto,
          )
          .eqOrNull(
            'id_setor',
            widget!.paramIDSetor,
          )
          .eqOrNull(
            'id_bloco',
            widget!.paramIDBloco,
          ),
    );
    queryLinhaDistri = await ViewLinhaDistribuicaoTable().queryRows(
      queryFn: (q) => q
          .eqOrNull(
            'id_projeto',
            widget!.paramIDProjeto,
          )
          .eqOrNull(
            'id_setor',
            widget!.paramIDSetor,
          )
          .eqOrNull(
            'id_bloco',
            widget!.paramIDBloco,
          )
          .order('id', ascending: true),
    );
    await TblBlocosTable().update(
      data: {
        'situacao': true,
        'perda_total': valueOrDefault<double>(
          queryConsTotalBloco.firstOrNull?.totalPerdaCarga,
          0.0,
        ),
        'pressao_entrada': valueOrDefault<double>(
          double.tryParse(txtPressaoEntradaTextController.text),
          0.0,
        ),
        'variacao_bloco': functions.caConverterStringPDouble(formatNumber(
          functions.variacaoCalculada(
              functions.caConverterStringPDouble(valueOrDefault<String>(
                functions
                    .perdaCargaDistrLocalizada(
                        functions.caConverterStringPDouble(
                            diametrolateralInicioDirTextController.text),
                        functions.caConverterStringPDouble(
                            comprimentolatIniDirTextController.text),
                        functions.caConverterStringPDouble(
                            desnivellateralIniDirTextController.text),
                        0.0,
                        FFAppState().vazaoEmissor,
                        0.0,
                        double.parse(txtPressaoEntradaTextController.text),
                        false,
                        FFAppState().espacoEmissor,
                        (functions.caConverterStringPDouble(
                                comprimentolatIniDirTextController.text) /
                            double.parse(txtEspEmissoresTextController.text)),
                        FFLocalizations.of(context).languageCode)
                    ?.elementAtOrNull(4),
                '...',
              )),
              functions.caConverterStringPDouble(valueOrDefault<String>(
                functions
                    .perdaCargaDistrLocalizada(
                        functions.caConverterStringPDouble(
                            diametrolateralInicioEsqTextController.text),
                        functions.caConverterStringPDouble(
                            comprimentolatIniEsqTextController.text),
                        functions.caConverterStringPDouble(
                            desnivellateralInicioEsqTextController.text),
                        0.0,
                        FFAppState().vazaoEmissor,
                        0.0,
                        double.parse(txtPressaoEntradaTextController.text),
                        false,
                        FFAppState().espacoEmissor,
                        (functions.caConverterStringPDouble(
                                comprimentolatIniEsqTextController.text) /
                            double.parse(txtEspEmissoresTextController.text)),
                        FFLocalizations.of(context).languageCode)
                    ?.elementAtOrNull(4),
                '...',
              )),
              functions.caConverterStringPDouble(valueOrDefault<String>(
                functions
                    .perdaCargaDistrLocalizada(
                        functions.caConverterStringPDouble(
                            diametrolateralFinalDTextController.text),
                        functions.caConverterStringPDouble(
                            comprimentolatFinDirTextController.text),
                        functions.caConverterStringPDouble(
                            desnivelLatFinalDirTextController.text),
                        0.0,
                        FFAppState().vazaoEmissor,
                        valueOrDefault<double>(
                          queryConsTotalBloco.firstOrNull?.totalPerdaCarga,
                          0.0,
                        ),
                        double.parse(txtPressaoEntradaTextController.text),
                        false,
                        FFAppState().espacoEmissor,
                        (functions.caConverterStringPDouble(
                                comprimentolatFinDirTextController.text) /
                            FFAppState().espacoEmissor),
                        FFLocalizations.of(context).languageCode)
                    ?.elementAtOrNull(4),
                '...',
              )),
              functions.caConverterStringPDouble(valueOrDefault<String>(
                functions
                    .perdaCargaDistrLocalizada(
                        functions.caConverterStringPDouble(
                            diametrolateralFinalEsqTextController.text),
                        functions.caConverterStringPDouble(
                            comprimentolatFinEsqTextController.text),
                        functions.caConverterStringPDouble(
                            desnivelLatFinalEsqTextController.text),
                        0.0,
                        FFAppState().vazaoEmissor,
                        valueOrDefault<double>(
                          queryConsTotalBloco.firstOrNull?.totalPerdaCarga,
                          0.0,
                        ),
                        double.parse(txtPressaoEntradaTextController.text),
                        false,
                        FFAppState().espacoEmissor,
                        (functions.caConverterStringPDouble(
                                comprimentolatFinEsqTextController.text) /
                            FFAppState().espacoEmissor),
                        FFLocalizations.of(context).languageCode)
                    ?.elementAtOrNull(4),
                '...',
              )),
              double.parse(txtPressaoEntradaTextController.text),
              queryLinhaDistri.toList()),
          formatType: FormatType.decimal,
          decimalType: DecimalType.periodDecimal,
        )),
        'pressao_fim': valueOrDefault<double>(
          ((functions.caConverterStringPDouble(valueOrDefault<String>(
                            functions
                                .perdaCargaDistrLocalizada(
                                    functions.caConverterStringPDouble(
                                        valueOrDefault<String>(
                                      diametrolateralFinalEsqTextController
                                          .text,
                                      '0',
                                    )),
                                    functions.caConverterStringPDouble(
                                        valueOrDefault<String>(
                                      comprimentolatFinEsqTextController.text,
                                      '0',
                                    )),
                                    functions.caConverterStringPDouble(
                                        desnivelLatFinalEsqTextController.text),
                                    0.0,
                                    FFAppState().vazaoEmissor,
                                    valueOrDefault<double>(
                                      queryConsTotalBloco
                                          .firstOrNull?.totalPerdaCarga,
                                      0.0,
                                    ),
                                    double.parse(
                                        txtPressaoEntradaTextController.text),
                                    false,
                                    FFAppState().espacoEmissor,
                                    (functions.caConverterStringPDouble(
                                            valueOrDefault<String>(
                                          comprimentolatFinEsqTextController
                                              .text,
                                          '0',
                                        )) /
                                        FFAppState().espacoEmissor),
                                    FFLocalizations.of(context).languageCode)
                                ?.firstOrNull,
                            '...',
                          )) ??
                          0) >
                      (functions
                              .caConverterStringPDouble(valueOrDefault<String>(
                            functions
                                .perdaCargaDistrLocalizada(
                                    functions.caConverterStringPDouble(
                                        valueOrDefault<String>(
                                      diametrolateralFinalDTextController.text,
                                      '0',
                                    )),
                                    functions.caConverterStringPDouble(
                                        valueOrDefault<String>(
                                      comprimentolatFinDirTextController.text,
                                      '0',
                                    )),
                                    functions.caConverterStringPDouble(
                                        desnivelLatFinalDirTextController.text),
                                    0.0,
                                    FFAppState().vazaoEmissor,
                                    valueOrDefault<double>(
                                      queryConsTotalBloco
                                          .firstOrNull?.totalPerdaCarga,
                                      0.0,
                                    ),
                                    double.parse(
                                        txtPressaoEntradaTextController.text),
                                    false,
                                    FFAppState().espacoEmissor,
                                    valueOrDefault<double>(
                                      (functions.caConverterStringPDouble(
                                                  valueOrDefault<String>(
                                                comprimentolatFinDirTextController
                                                    .text,
                                                '0',
                                              )) ??
                                              0) /
                                          FFAppState().espacoEmissor,
                                      0.0,
                                    ),
                                    FFLocalizations.of(context).languageCode)
                                ?.firstOrNull,
                            '0',
                          )) ??
                          0)) &&
                  (checkboxAssimetricaValue == true)
              ? functions.caConverterStringPDouble(valueOrDefault<String>(
                  functions
                      .perdaCargaDistrLocalizada(
                          functions.caConverterStringPDouble(
                              diametrolateralFinalEsqTextController.text),
                          functions.caConverterStringPDouble(
                              comprimentolatFinEsqTextController.text),
                          functions.caConverterStringPDouble(
                              desnivelLatFinalEsqTextController.text),
                          0.0,
                          FFAppState().vazaoEmissor,
                          valueOrDefault<double>(
                            queryConsTotalBloco.firstOrNull?.totalPerdaCarga,
                            0.0,
                          ),
                          double.parse(txtPressaoEntradaTextController.text),
                          false,
                          FFAppState().espacoEmissor,
                          (functions.caConverterStringPDouble(
                                  comprimentolatFinEsqTextController.text) /
                              FFAppState().espacoEmissor),
                          FFLocalizations.of(context).languageCode)
                      ?.elementAtOrNull(4),
                  '...',
                ))
              : valueOrDefault<double>(
                  functions.caConverterStringPDouble(valueOrDefault<String>(
                    functions
                        .perdaCargaDistrLocalizada(
                            functions.caConverterStringPDouble(
                                diametrolateralFinalDTextController.text),
                            functions.caConverterStringPDouble(
                                comprimentolatFinDirTextController.text),
                            functions.caConverterStringPDouble(
                                desnivelLatFinalDirTextController.text),
                            0.0,
                            FFAppState().vazaoEmissor,
                            valueOrDefault<double>(
                              queryConsTotalBloco.firstOrNull?.totalPerdaCarga,
                              0.0,
                            ),
                            double.parse(txtPressaoEntradaTextController.text),
                            false,
                            FFAppState().espacoEmissor,
                            (functions.caConverterStringPDouble(
                                    comprimentolatFinDirTextController.text) /
                                FFAppState().espacoEmissor),
                            FFLocalizations.of(context).languageCode)
                        ?.elementAtOrNull(4),
                    '...',
                  )),
                  0.0,
                ),
          0.0,
        ),
      },
      matchingRows: (rows) => rows.eqOrNull(
        'id',
        widget!.paramIDBloco,
      ),
    );
    queryMaxPerdaCargaBlocos = await ViewMaxPerdaCargaBlocosTable().queryRows(
      queryFn: (q) => q
          .eqOrNull(
            'user_id',
            currentUserUid,
          )
          .eqOrNull(
            'id_projeto',
            widget!.paramIDProjeto,
          )
          .eqOrNull(
            'id_setor',
            widget!.paramIDSetor,
          ),
    );
    await TblSetoresTable().update(
      data: {
        'situacao': true,
        'maior_perda_carga':
            queryMaxPerdaCargaBlocos.firstOrNull?.maiorPerdaCarga,
      },
      matchingRows: (rows) => rows.eqOrNull(
        'id',
        widget!.paramIDSetor,
      ),
    );
  }

  /// Additional helper methods.
  Future waitForRequestCompleted4({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter4?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted3({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter3?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
