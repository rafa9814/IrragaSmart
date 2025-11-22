import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/pages04_setores/cp_add_linha_distribuicao/cp_add_linha_distribuicao_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:async';
import 'package:aligned_tooltip/aligned_tooltip.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cp_linha_lateral_localizada_model.dart';
export 'cp_linha_lateral_localizada_model.dart';

class CpLinhaLateralLocalizadaWidget extends StatefulWidget {
  const CpLinhaLateralLocalizadaWidget({
    super.key,
    required this.paramIDSetor,
    required this.paramCadastrando,
    required this.paramIDBloco,
    required this.paramIDProjeto,
    required this.paramNomeSetor,
    required this.paramNomeBloco,
  });

  final int? paramIDSetor;
  final bool? paramCadastrando;
  final int? paramIDBloco;
  final int? paramIDProjeto;
  final String? paramNomeSetor;
  final String? paramNomeBloco;

  @override
  State<CpLinhaLateralLocalizadaWidget> createState() =>
      _CpLinhaLateralLocalizadaWidgetState();
}

class _CpLinhaLateralLocalizadaWidgetState
    extends State<CpLinhaLateralLocalizadaWidget> {
  late CpLinhaLateralLocalizadaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CpLinhaLateralLocalizadaModel());

    _model.txtPressaoEntradaFocusNode ??= FocusNode();
    _model.txtPressaoEntradaFocusNode!.addListener(
      () async {
        safeSetState(() {
          _model.txtPressaoEntradaTextController?.text = valueOrDefault<String>(
            (String vartexto) {
              return (vartexto.replaceAll(',', '.'));
            }(_model.txtPressaoEntradaTextController.text),
            '0',
          );
        });
        await _model.acAtualizarTotais(context);
        safeSetState(() => _model.requestCompleter4 = null);
        await _model.waitForRequestCompleted4();
        _model.varVerificarAlteracaoDados = true;
        safeSetState(() {});
      },
    );
    _model.txtPressaoMinimaTextController ??= TextEditingController(
        text: formatNumber(
      (FFAppState().pressaoEmissor * 1.1) - (FFAppState().pressaoEmissor * 0.2),
      formatType: FormatType.custom,
      format: '######0.0#',
      locale: '',
    ));
    _model.txtPressaoMinimaFocusNode ??= FocusNode();

    _model.txtPressaoMaximaTextController ??= TextEditingController(
        text: formatNumber(
      (FFAppState().pressaoEmissor ?? 0) * 1.1,
      formatType: FormatType.custom,
      format: '######0.0#',
      locale: '',
    ));
    _model.txtPressaoMaximaFocusNode ??= FocusNode();

    _model.txtVariacaoMaxTextController ??= TextEditingController(
        text: formatNumber(
      FFAppState().pressaoEmissor * 0.2,
      formatType: FormatType.custom,
      format: '######0.0#',
      locale: '',
    ));
    _model.txtVariacaoMaxFocusNode ??= FocusNode();

    _model.txtpressaoEmissorTextController ??= TextEditingController(
        text: formatNumber(
      FFAppState().pressaoEmissor,
      formatType: FormatType.custom,
      format: '######0.0#',
      locale: '',
    ));
    _model.txtpressaoEmissorFocusNode ??= FocusNode();

    _model.txtVazaoEmissorTextController ??= TextEditingController(
        text: formatNumber(
      FFAppState().vazaoEmissor,
      formatType: FormatType.custom,
      format: '######0.0#',
      locale: '',
    ));
    _model.txtVazaoEmissorFocusNode ??= FocusNode();

    _model.txtEspEmissoresTextController ??=
        TextEditingController(text: FFAppState().espacoEmissor.toString());
    _model.txtEspEmissoresFocusNode ??= FocusNode();

    _model.txtEspLateraisTextController ??=
        TextEditingController(text: FFAppState().espacoLaterais.toString());
    _model.txtEspLateraisFocusNode ??= FocusNode();

    _model.txtNumeroEmissorBlocoFocusNode ??= FocusNode();

    _model.diametrolateralInicioDirFocusNode ??= FocusNode();

    _model.comprimentolatIniDirFocusNode ??= FocusNode();

    _model.desnivellateralIniDirFocusNode ??= FocusNode();

    _model.diametrolateralInicioEsqFocusNode ??= FocusNode();

    _model.comprimentolatIniEsqFocusNode ??= FocusNode();

    _model.desnivellateralInicioEsqFocusNode ??= FocusNode();

    _model.diametrolateralFinalDFocusNode ??= FocusNode();

    _model.comprimentolatFinDirFocusNode ??= FocusNode();

    _model.desnivelLatFinalDirFocusNode ??= FocusNode();

    _model.diametrolateralFinalEsqFocusNode ??= FocusNode();

    _model.comprimentolatFinEsqFocusNode ??= FocusNode();

    _model.desnivelLatFinalEsqFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: 1000.0,
        height: 1000.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primary,
                ),
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                        child: Text(
                          '${FFLocalizations.of(context).getVariableText(
                            ptText: 'Bloco Localizada  | ',
                            enText: 'Localized Block | ',
                            esText: 'Bloque localizado | ',
                          )}${widget.paramNomeSetor} | ${widget.paramNomeBloco}',
                          textAlign: TextAlign.center,
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).info,
                                    fontSize:
                                        MediaQuery.sizeOf(context).width < 480.0
                                            ? 18.0
                                            : 24.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      if (kDebugMode)
                        FFButtonWidget(
                          onPressed: () async {
                            safeSetState(() {
                              _model.txtNumeroEmissorBlocoTextController?.text =
                                  '120';
                            });
                            safeSetState(() {
                              _model.countControllerNumLadosValue = 1;
                            });
                            safeSetState(() {
                              _model.diametrolateralInicioDirTextController
                                  ?.text = '16';
                            });
                            safeSetState(() {
                              _model.comprimentolatIniDirTextController?.text =
                                  '45';
                            });
                            safeSetState(() {
                              _model.desnivellateralIniDirTextController?.text =
                                  '1';
                            });
                            safeSetState(() {
                              _model.diametrolateralFinalDTextController?.text =
                                  '16';
                            });
                            safeSetState(() {
                              _model.comprimentolatFinDirTextController?.text =
                                  '45';
                            });
                            safeSetState(() {
                              _model.desnivelLatFinalDirTextController?.text =
                                  '1';
                            });
                          },
                          text: FFLocalizations.of(context).getText(
                            '6qi24iwg' /* Teste */,
                          ),
                          options: FFButtonOptions(
                            height: 40.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          if (_model.varVerificarAlteracaoDados == true) {
                            var confirmDialogResponse = await showDialog<bool>(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return WebViewAware(
                                      child: AlertDialog(
                                        title: Text(FFLocalizations.of(context)
                                            .getVariableText(
                                          ptText: 'Dados alterados!',
                                          enText: 'Data altered!',
                                          esText: '¡Datos alterados!',
                                        )),
                                        content: Text(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                          ptText: 'Deseja salvar alterações?',
                                          enText:
                                              'Do you want to save changes?',
                                          esText: '¿Desea guardar los cambios?',
                                        )),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(
                                                alertDialogContext, false),
                                            child: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                              ptText: 'Não',
                                              enText: 'No',
                                              esText: 'No',
                                            )),
                                          ),
                                          TextButton(
                                            onPressed: () => Navigator.pop(
                                                alertDialogContext, true),
                                            child: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                              ptText: 'Sim',
                                              enText: 'Yes',
                                              esText: 'Sí',
                                            )),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ) ??
                                false;
                            if (confirmDialogResponse) {
                              if (widget.paramCadastrando!) {
                                await TblLinhaLateralTable().insert({
                                  'user_id': currentUserUid,
                                  'id_profissional':
                                      FFAppState().varIDProfissionalLogado,
                                  'id_projeto': widget.paramIDProjeto,
                                  'situacao': true,
                                  'id_setor': widget.paramIDSetor,
                                  'id_bloco': widget.paramIDBloco,
                                  'comprimento_total': double.tryParse(_model
                                      .comprimentolatFinDirTextController.text),
                                  'desnivel': double.tryParse(_model
                                      .desnivellateralIniDirTextController
                                      .text),
                                  'comprimento1': double.tryParse(_model
                                      .comprimentolatIniDirTextController.text),
                                  'comprimento2': double.tryParse(_model
                                      .comprimentolatFinDirTextController.text),
                                  'tubo1': _model
                                      .diametrolateralInicioDirTextController
                                      .text,
                                  'tubo2': _model
                                      .diametrolateralFinalDTextController.text,
                                  'numero_emissor_bloco': int.tryParse(_model
                                      .txtNumeroEmissorBlocoTextController
                                      .text),
                                  'numero_lados':
                                      _model.countControllerNumLadosValue,
                                  'desnivel_final': double.tryParse(_model
                                      .desnivelLatFinalDirTextController.text),
                                  'desn_ini_esq': double.tryParse(_model
                                      .desnivellateralInicioEsqTextController
                                      .text),
                                  'desn_fin_esq': double.tryParse(_model
                                      .desnivelLatFinalEsqTextController.text),
                                  'tubo_ini_esq': _model
                                      .diametrolateralInicioEsqTextController
                                      .text,
                                  'tubo_fin_esq': _model
                                      .diametrolateralFinalEsqTextController
                                      .text,
                                  'comp_ini_esq': double.tryParse(_model
                                      .comprimentolatIniEsqTextController.text),
                                  'comp_fin_esq': double.tryParse(_model
                                      .comprimentolatFinEsqTextController.text),
                                  'tipo_area': () {
                                    if (_model.checkboxSimetricaValue!) {
                                      return 1;
                                    } else if (_model
                                        .checkboxAssimetricaValue!) {
                                      return 2;
                                    } else {
                                      return 3;
                                    }
                                  }(),
                                  'deslocamento_lateral': (_model
                                                  .checkboxDeslocamentoValue !=
                                              null) &&
                                          (_model.checkboxDeslocamentoValue ==
                                              true)
                                      ? 1
                                      : 2,
                                });
                              } else {
                                await TblLinhaLateralTable().update(
                                  data: {
                                    'situacao': true,
                                    'comprimento_total': double.tryParse(_model
                                        .comprimentolatFinDirTextController
                                        .text),
                                    'desnivel': double.tryParse(_model
                                        .desnivellateralIniDirTextController
                                        .text),
                                    'comprimento1': double.tryParse(_model
                                        .comprimentolatIniDirTextController
                                        .text),
                                    'comprimento2': double.tryParse(_model
                                        .comprimentolatFinDirTextController
                                        .text),
                                    'tubo1': _model
                                        .diametrolateralInicioDirTextController
                                        .text,
                                    'tubo2': _model
                                        .diametrolateralFinalDTextController
                                        .text,
                                    'desnivel_final': double.tryParse(_model
                                        .desnivelLatFinalDirTextController
                                        .text),
                                    'numero_emissor_bloco': int.tryParse(_model
                                        .txtNumeroEmissorBlocoTextController
                                        .text),
                                    'numero_lados':
                                        _model.countControllerNumLadosValue,
                                    'tubo_ini_esq': _model
                                        .diametrolateralInicioEsqTextController
                                        .text,
                                    'tubo_fin_esq': _model
                                        .diametrolateralFinalEsqTextController
                                        .text,
                                    'comp_ini_esq': double.tryParse(_model
                                        .comprimentolatIniEsqTextController
                                        .text),
                                    'comp_fin_esq': double.tryParse(_model
                                        .comprimentolatFinEsqTextController
                                        .text),
                                    'desn_ini_esq': double.tryParse(_model
                                        .desnivellateralInicioEsqTextController
                                        .text),
                                    'desn_fin_esq': double.tryParse(_model
                                        .desnivelLatFinalEsqTextController
                                        .text),
                                    'tipo_area': () {
                                      if (_model.checkboxSimetricaValue!) {
                                        return 1;
                                      } else if (_model
                                          .checkboxAssimetricaValue!) {
                                        return 2;
                                      } else {
                                        return 3;
                                      }
                                    }(),
                                    'deslocamento_lateral': (_model
                                                    .checkboxDeslocamentoValue !=
                                                null) &&
                                            (_model.checkboxDeslocamentoValue ==
                                                true)
                                        ? 1
                                        : 2,
                                  },
                                  matchingRows: (rows) => rows
                                      .eqOrNull(
                                        'id_projeto',
                                        widget.paramIDProjeto,
                                      )
                                      .eqOrNull(
                                        'id_setor',
                                        widget.paramIDSetor,
                                      )
                                      .eqOrNull(
                                        'id_bloco',
                                        widget.paramIDBloco,
                                      ),
                                );
                              }

                              await _model.acAtualizarTotais(context);
                              Navigator.pop(context);
                            } else {
                              Navigator.pop(context);
                            }
                          } else {
                            Navigator.pop(context);
                          }
                        },
                        child: Icon(
                          Icons.close,
                          color: FlutterFlowTheme.of(context).info,
                          size: 28.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              FutureBuilder<List<TblLinhaLateralRow>>(
                future: (_model.requestCompleter1 ??=
                        Completer<List<TblLinhaLateralRow>>()
                          ..complete(TblLinhaLateralTable().querySingleRow(
                            queryFn: (q) => q
                                .eqOrNull(
                                  'id_projeto',
                                  widget.paramIDProjeto,
                                )
                                .eqOrNull(
                                  'id_setor',
                                  widget.paramIDSetor,
                                )
                                .eqOrNull(
                                  'id_bloco',
                                  widget.paramIDBloco,
                                ),
                          )))
                    .future,
                builder: (context, snapshot) {
                  // Customize what your widget looks like when it's loading.
                  if (!snapshot.hasData) {
                    return Center(
                      child: SizedBox(
                        width: 50.0,
                        height: 50.0,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    );
                  }
                  List<TblLinhaLateralRow>
                      columnCalcularSetorTblLinhaLateralRowList =
                      snapshot.data!;

                  final columnCalcularSetorTblLinhaLateralRow =
                      columnCalcularSetorTblLinhaLateralRowList.isNotEmpty
                          ? columnCalcularSetorTblLinhaLateralRowList.first
                          : null;

                  return SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FutureBuilder<List<ViewQuantLinhasDistrRow>>(
                          future: (_model.requestCompleter2 ??=
                                  Completer<List<ViewQuantLinhasDistrRow>>()
                                    ..complete(ViewQuantLinhasDistrTable()
                                        .querySingleRow(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'id_projeto',
                                            widget.paramIDProjeto,
                                          )
                                          .eqOrNull(
                                            'id_setor',
                                            widget.paramIDSetor,
                                          )
                                          .eqOrNull(
                                            'id_bloco',
                                            widget.paramIDBloco,
                                          ),
                                    )))
                              .future,
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 50.0,
                                  height: 50.0,
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                ),
                              );
                            }
                            List<ViewQuantLinhasDistrRow>
                                containerCalcularSetorViewQuantLinhasDistrRowList =
                                snapshot.data!;

                            final containerCalcularSetorViewQuantLinhasDistrRow =
                                containerCalcularSetorViewQuantLinhasDistrRowList
                                        .isNotEmpty
                                    ? containerCalcularSetorViewQuantLinhasDistrRowList
                                        .first
                                    : null;

                            return Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    15.0, 10.0, 15.0, 10.0),
                                child:
                                    FutureBuilder<List<ViewVariacaoBlocoRow>>(
                                  future:
                                      ViewVariacaoBlocoTable().querySingleRow(
                                    queryFn: (q) => q
                                        .eqOrNull(
                                          'id_projeto',
                                          widget.paramIDProjeto,
                                        )
                                        .eqOrNull(
                                          'id_setor',
                                          widget.paramIDSetor,
                                        )
                                        .eqOrNull(
                                          'id_bloco',
                                          widget.paramIDBloco,
                                        ),
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<ViewVariacaoBlocoRow>
                                        columnGeralLinhaDistribuicaoViewVariacaoBlocoRowList =
                                        snapshot.data!;

                                    final columnGeralLinhaDistribuicaoViewVariacaoBlocoRow =
                                        columnGeralLinhaDistribuicaoViewVariacaoBlocoRowList
                                                .isNotEmpty
                                            ? columnGeralLinhaDistribuicaoViewVariacaoBlocoRowList
                                                .first
                                            : null;

                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                            ),
                                            child: Form(
                                              key: _model.formKey1,
                                              autovalidateMode:
                                                  AutovalidateMode.disabled,
                                              child: Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getText(
                                                          'bfe9ba68' /* Perda de Carga no Bloco */,
                                                        ),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLarge
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      MediaQuery.sizeOf(context).width <
                                                                              480.0
                                                                          ? 15.0
                                                                          : 20.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    Flex(
                                                      direction:
                                                          (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >=
                                                                  480.0)
                                                              ? Axis.horizontal
                                                              : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                        .txtPressaoEntradaTextController ??=
                                                                    TextEditingController(
                                                                  text: (widget.paramCadastrando ==
                                                                              false) &&
                                                                          ((double?
                                                                              pressaoEntrada) {
                                                                            return (pressaoEntrada ?? 0) !=
                                                                                0;
                                                                          }(valueOrDefault<
                                                                              double>(
                                                                            containerCalcularSetorViewQuantLinhasDistrRow?.pressaoEntrada,
                                                                            0.0,
                                                                          )))
                                                                      ? formatNumber(
                                                                          containerCalcularSetorViewQuantLinhasDistrRow
                                                                              ?.pressaoEntrada,
                                                                          formatType:
                                                                              FormatType.custom,
                                                                          format:
                                                                              '######0.0#',
                                                                          locale:
                                                                              '',
                                                                        )
                                                                      : formatNumber(
                                                                          ((FFAppState().pressaoEmissor ?? 0) *
                                                                              1.1),
                                                                          formatType:
                                                                              FormatType.custom,
                                                                          format:
                                                                              '######0.0#',
                                                                          locale:
                                                                              '',
                                                                        ),
                                                                ),
                                                                focusNode: _model
                                                                    .txtPressaoEntradaFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtPressaoEntradaTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          1),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '3el1gvu3' /* Pressão de Entrada (mca) */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtPressaoEntradaTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtPressaoMinimaTextController,
                                                                focusNode: _model
                                                                    .txtPressaoMinimaFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtPressaoMinimaTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '7t8syy7p' /* Pressão Mínima (mca) */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtPressaoMinimaTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtPressaoMaximaTextController,
                                                                focusNode: _model
                                                                    .txtPressaoMaximaFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtPressaoMaximaTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'uov7mte4' /* Pressão Máxima (mca) */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtPressaoMaximaTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtVariacaoMaxTextController,
                                                                focusNode: _model
                                                                    .txtVariacaoMaxFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtVariacaoMaxTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'ab31xroo' /* Variação Máxima Permitida (mca... */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtVariacaoMaxTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                      context)
                                                                  .width >=
                                                              480.0)
                                                          ? SizedBox(width: 8.0)
                                                          : SizedBox(
                                                              height: 8.0)),
                                                    ),
                                                    Flex(
                                                      direction:
                                                          (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >=
                                                                  480.0)
                                                              ? Axis.horizontal
                                                              : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtpressaoEmissorTextController,
                                                                focusNode: _model
                                                                    .txtpressaoEmissorFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtpressaoEmissorTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'neo3om3u' /* Pressão Média do Emissor (mca) */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtpressaoEmissorTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtVazaoEmissorTextController,
                                                                focusNode: _model
                                                                    .txtVazaoEmissorFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtVazaoEmissorTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'ef797vub' /* Vazão do Emissor (L/h) */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtVazaoEmissorTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtEspEmissoresTextController,
                                                                focusNode: _model
                                                                    .txtEspEmissoresFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtEspEmissoresTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '0eymt2b9' /* Espaçamento entre Emissores (m... */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtEspEmissoresTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                    .txtEspLateraisTextController,
                                                                focusNode: _model
                                                                    .txtEspLateraisFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.txtEspLateraisTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () =>
                                                                      safeSetState(
                                                                          () {}),
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                readOnly: true,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'vbshsi05' /* Espaçamento entre Laterais (m) */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .txtEspLateraisTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.,]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                      context)
                                                                  .width >=
                                                              480.0)
                                                          ? SizedBox(width: 8.0)
                                                          : SizedBox(
                                                              height: 8.0)),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .width *
                                                                1.0,
                                                        child: TextFormField(
                                                          controller: _model
                                                                  .txtNumeroEmissorBlocoTextController ??=
                                                              TextEditingController(
                                                            text: columnCalcularSetorTblLinhaLateralRow
                                                                ?.numeroEmissorBloco
                                                                ?.toString(),
                                                          ),
                                                          focusNode: _model
                                                              .txtNumeroEmissorBlocoFocusNode,
                                                          onChanged: (_) =>
                                                              EasyDebounce
                                                                  .debounce(
                                                            '_model.txtNumeroEmissorBlocoTextController',
                                                            Duration(
                                                                milliseconds:
                                                                    50),
                                                            () async {
                                                              _model.varVerificarAlteracaoDados =
                                                                  true;
                                                              safeSetState(
                                                                  () {});
                                                            },
                                                          ),
                                                          autofocus: false,
                                                          obscureText: false,
                                                          decoration:
                                                              InputDecoration(
                                                            isDense: true,
                                                            labelText:
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                              'm7cdvpsl' /* Digite o Número de Emissores n... */,
                                                            ),
                                                            labelStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize:
                                                                          14.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            hintStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .fontStyle,
                                                                    ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            errorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            focusedErrorBorder:
                                                                OutlineInputBorder(
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .error,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            filled: true,
                                                            fillColor: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          cursorColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primaryText,
                                                          validator: _model
                                                              .txtNumeroEmissorBlocoTextControllerValidator
                                                              .asValidator(
                                                                  context),
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .allow(RegExp(
                                                                    '[0-9]'))
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: double.infinity,
                                                        height: () {
                                                          if (MediaQuery.sizeOf(
                                                                      context)
                                                                  .width <
                                                              kBreakpointSmall) {
                                                            return 90.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <
                                                              kBreakpointMedium) {
                                                            return 45.0;
                                                          } else if (MediaQuery
                                                                      .sizeOf(
                                                                          context)
                                                                  .width <
                                                              kBreakpointLarge) {
                                                            return 45.0;
                                                          } else {
                                                            return 45.0;
                                                          }
                                                        }(),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryText,
                                                          ),
                                                        ),
                                                        child: Flex(
                                                          direction: (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width >=
                                                                  480.0)
                                                              ? Axis.horizontal
                                                              : Axis.vertical,
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Stack(
                                                              children: [
                                                                AlignedTooltip(
                                                                  content:
                                                                      Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            4.0),
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '19jmkol1' /* Áreas quadradas e retangulares */,
                                                                      ),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  offset: 4.0,
                                                                  preferredDirection:
                                                                      AxisDirection
                                                                          .up,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  backgroundColor:
                                                                      FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  elevation:
                                                                      4.0,
                                                                  tailBaseWidth:
                                                                      24.0,
                                                                  tailLength:
                                                                      12.0,
                                                                  waitDuration:
                                                                      Duration(
                                                                          milliseconds:
                                                                              100),
                                                                  showDuration:
                                                                      Duration(
                                                                          milliseconds:
                                                                              1500),
                                                                  triggerMode:
                                                                      TooltipTriggerMode
                                                                          .longPress,
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            4.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        FaIcon(
                                                                      FontAwesomeIcons
                                                                          .asterisk,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          8.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Theme(
                                                                        data:
                                                                            ThemeData(
                                                                          checkboxTheme:
                                                                              CheckboxThemeData(
                                                                            visualDensity:
                                                                                VisualDensity.compact,
                                                                            materialTapTargetSize:
                                                                                MaterialTapTargetSize.shrinkWrap,
                                                                            shape:
                                                                                RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(4.0),
                                                                            ),
                                                                          ),
                                                                          unselectedWidgetColor:
                                                                              FlutterFlowTheme.of(context).alternate,
                                                                        ),
                                                                        child:
                                                                            Checkbox(
                                                                          value: _model
                                                                              .checkboxSimetricaValue ??= (columnCalcularSetorTblLinhaLateralRow?.tipoArea ==
                                                                                  1) ||
                                                                              widget.paramCadastrando!,
                                                                          onChanged:
                                                                              (newValue) async {
                                                                            safeSetState(() =>
                                                                                _model.checkboxSimetricaValue = newValue!);
                                                                            if (newValue!) {
                                                                              safeSetState(() {
                                                                                _model.checkboxAssimetricaValue = false;
                                                                              });
                                                                              _model.varVerificarAlteracaoDados = true;
                                                                              safeSetState(() {});
                                                                            }
                                                                          },
                                                                          side: (FlutterFlowTheme.of(context).alternate != null)
                                                                              ? BorderSide(
                                                                                  width: 2,
                                                                                  color: FlutterFlowTheme.of(context).alternate,
                                                                                )
                                                                              : null,
                                                                          activeColor:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          checkColor:
                                                                              FlutterFlowTheme.of(context).info,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '6nfzex1z' /* Bloco Simétrico */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Stack(
                                                              children: [
                                                                AlignedTooltip(
                                                                  content:
                                                                      Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            4.0),
                                                                    child: Text(
                                                                      FFLocalizations.of(
                                                                              context)
                                                                          .getText(
                                                                        '793ca6lv' /* Áreas triangulares e Trapezoid... */,
                                                                      ),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                12.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  offset: 4.0,
                                                                  preferredDirection:
                                                                      AxisDirection
                                                                          .up,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  backgroundColor:
                                                                      FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                  elevation:
                                                                      4.0,
                                                                  tailBaseWidth:
                                                                      24.0,
                                                                  tailLength:
                                                                      12.0,
                                                                  waitDuration:
                                                                      Duration(
                                                                          milliseconds:
                                                                              100),
                                                                  showDuration:
                                                                      Duration(
                                                                          milliseconds:
                                                                              1500),
                                                                  triggerMode:
                                                                      TooltipTriggerMode
                                                                          .longPress,
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            4.0,
                                                                            2.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        FaIcon(
                                                                      FontAwesomeIcons
                                                                          .asterisk,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          8.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Theme(
                                                                        data:
                                                                            ThemeData(
                                                                          checkboxTheme:
                                                                              CheckboxThemeData(
                                                                            visualDensity:
                                                                                VisualDensity.compact,
                                                                            materialTapTargetSize:
                                                                                MaterialTapTargetSize.shrinkWrap,
                                                                            shape:
                                                                                RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(4.0),
                                                                            ),
                                                                          ),
                                                                          unselectedWidgetColor:
                                                                              FlutterFlowTheme.of(context).alternate,
                                                                        ),
                                                                        child:
                                                                            Checkbox(
                                                                          value: _model.checkboxAssimetricaValue ??=
                                                                              columnCalcularSetorTblLinhaLateralRow?.tipoArea == 2,
                                                                          onChanged:
                                                                              (newValue) async {
                                                                            safeSetState(() =>
                                                                                _model.checkboxAssimetricaValue = newValue!);
                                                                            if (newValue!) {
                                                                              safeSetState(() {
                                                                                _model.checkboxSimetricaValue = false;
                                                                              });
                                                                              _model.varVerificarAlteracaoDados = true;
                                                                              safeSetState(() {});
                                                                            }
                                                                          },
                                                                          side: (FlutterFlowTheme.of(context).alternate != null)
                                                                              ? BorderSide(
                                                                                  width: 2,
                                                                                  color: FlutterFlowTheme.of(context).alternate,
                                                                                )
                                                                              : null,
                                                                          activeColor:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          checkColor:
                                                                              FlutterFlowTheme.of(context).info,
                                                                        ),
                                                                      ),
                                                                      Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'kyto3jcr' /* Bloco Assimétrico */,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ].divide((MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >=
                                                                  480.0)
                                                              ? SizedBox(
                                                                  width: 8.0)
                                                              : SizedBox(
                                                                  height: 8.0)),
                                                        ),
                                                      ),
                                                    ),
                                                    if (_model
                                                            .checkboxSimetricaValue ??
                                                        true)
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    10.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'e8yq7i2d' /* Selecione o Número de Lados */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                                Container(
                                                                  width: 120.0,
                                                                  height: 40.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryBackground,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                    shape: BoxShape
                                                                        .rectangle,
                                                                  ),
                                                                  child:
                                                                      FlutterFlowCountController(
                                                                    decrementIconBuilder:
                                                                        (enabled) =>
                                                                            Icon(
                                                                      Icons
                                                                          .remove_rounded,
                                                                      color: enabled
                                                                          ? FlutterFlowTheme.of(context)
                                                                              .secondaryText
                                                                          : FlutterFlowTheme.of(context)
                                                                              .alternate,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    incrementIconBuilder:
                                                                        (enabled) =>
                                                                            Icon(
                                                                      Icons
                                                                          .add_rounded,
                                                                      color: enabled
                                                                          ? FlutterFlowTheme.of(context)
                                                                              .secondaryText
                                                                          : FlutterFlowTheme.of(context)
                                                                              .alternate,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                    countBuilder:
                                                                        (count) =>
                                                                            Text(
                                                                      count
                                                                          .toString(),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.interTight(
                                                                              fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                16.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleLarge.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                          ),
                                                                    ),
                                                                    count: _model
                                                                        .countControllerNumLadosValue ??= (columnCalcularSetorTblLinhaLateralRow?.numeroLados !=
                                                                                null) &&
                                                                            (columnCalcularSetorTblLinhaLateralRow!.numeroLados! >
                                                                                0)
                                                                        ? columnCalcularSetorTblLinhaLateralRow
                                                                            .numeroLados!
                                                                        : 1,
                                                                    updateCount:
                                                                        (count) async {
                                                                      safeSetState(() =>
                                                                          _model.countControllerNumLadosValue =
                                                                              count);
                                                                      _model.varVerificarAlteracaoDados =
                                                                          true;
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    stepSize: 1,
                                                                    minimum: 1,
                                                                    maximum: 2,
                                                                    contentPadding:
                                                                        EdgeInsetsDirectional.fromSTEB(
                                                                            12.0,
                                                                            0.0,
                                                                            12.0,
                                                                            0.0),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    if (_model
                                                            .checkboxAssimetricaValue ??
                                                        true)
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    10.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.0),
                                                            border: Border.all(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryText,
                                                            ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        8.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                Theme(
                                                                  data:
                                                                      ThemeData(
                                                                    checkboxTheme:
                                                                        CheckboxThemeData(
                                                                      visualDensity:
                                                                          VisualDensity
                                                                              .compact,
                                                                      materialTapTargetSize:
                                                                          MaterialTapTargetSize
                                                                              .shrinkWrap,
                                                                      shape:
                                                                          RoundedRectangleBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(4.0),
                                                                      ),
                                                                    ),
                                                                    unselectedWidgetColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                  ),
                                                                  child:
                                                                      Checkbox(
                                                                    value: _model
                                                                            .checkboxDeslocamentoValue ??=
                                                                        columnCalcularSetorTblLinhaLateralRow?.deslocamentoLateral ==
                                                                            1,
                                                                    onChanged:
                                                                        (newValue) async {
                                                                      safeSetState(() =>
                                                                          _model.checkboxDeslocamentoValue =
                                                                              newValue!);
                                                                      if (newValue!) {
                                                                        _model.varVerificarAlteracaoDados =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                    },
                                                                    side: (FlutterFlowTheme.of(context).alternate !=
                                                                            null)
                                                                        ? BorderSide(
                                                                            width:
                                                                                2,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).alternate,
                                                                          )
                                                                        : null,
                                                                    activeColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primary,
                                                                    checkColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .info,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '7yg7xiwo' /* Lateral Inicia na Metade do Es... */,
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                  ].divide(
                                                      SizedBox(height: 0.0)),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                            ),
                                            child: Form(
                                              key: _model.formKey4,
                                              autovalidateMode:
                                                  AutovalidateMode.disabled,
                                              child: Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Text(
                                                                _model.checkboxAssimetricaValue!
                                                                    ? 'Lateral Início Direita'
                                                                    : 'Linha Lateral Início',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .interTight(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize: MediaQuery.sizeOf(context).width <
                                                                              480.0
                                                                          ? 15.0
                                                                          : 20.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Flex(
                                                          direction: (MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width >=
                                                                  480.0)
                                                              ? Axis.horizontal
                                                              : Axis.vertical,
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Flexible(
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                child:
                                                                    Container(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      1.0,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        _model.diametrolateralInicioDirTextController ??=
                                                                            TextEditingController(
                                                                      text: columnCalcularSetorTblLinhaLateralRow
                                                                          ?.tubo1,
                                                                    ),
                                                                    focusNode:
                                                                        _model
                                                                            .diametrolateralInicioDirFocusNode,
                                                                    onChanged: (_) =>
                                                                        EasyDebounce
                                                                            .debounce(
                                                                      '_model.diametrolateralInicioDirTextController',
                                                                      Duration(
                                                                          milliseconds:
                                                                              50),
                                                                      () async {
                                                                        _model.varVerificarAlteracaoDados =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                    ),
                                                                    autofocus:
                                                                        false,
                                                                    obscureText:
                                                                        false,
                                                                    decoration:
                                                                        InputDecoration(
                                                                      isDense:
                                                                          true,
                                                                      labelText:
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                        '4u50x88t' /* Digite o Diâmetro da Linha Lat... */,
                                                                      ),
                                                                      labelStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                      hintStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                      enabledBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      focusedBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      errorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      focusedErrorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      filled:
                                                                          true,
                                                                      fillColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                    keyboardType: const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                    cursorColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    validator: _model
                                                                        .diametrolateralInicioDirTextControllerValidator
                                                                        .asValidator(
                                                                            context),
                                                                    inputFormatters: [
                                                                      FilteringTextInputFormatter
                                                                          .allow(
                                                                              RegExp('[0-9.]'))
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Flexible(
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                child:
                                                                    Container(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      1.0,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        _model.comprimentolatIniDirTextController ??=
                                                                            TextEditingController(
                                                                      text: columnCalcularSetorTblLinhaLateralRow
                                                                          ?.comprimento1
                                                                          ?.toString(),
                                                                    ),
                                                                    focusNode:
                                                                        _model
                                                                            .comprimentolatIniDirFocusNode,
                                                                    onChanged: (_) =>
                                                                        EasyDebounce
                                                                            .debounce(
                                                                      '_model.comprimentolatIniDirTextController',
                                                                      Duration(
                                                                          milliseconds:
                                                                              50),
                                                                      () async {
                                                                        _model.varVerificarAlteracaoDados =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                    ),
                                                                    autofocus:
                                                                        false,
                                                                    obscureText:
                                                                        false,
                                                                    decoration:
                                                                        InputDecoration(
                                                                      isDense:
                                                                          true,
                                                                      labelText:
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                        'kzm7x5gg' /* Digite o Comprimento da Linha ... */,
                                                                      ),
                                                                      labelStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                      hintStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                      enabledBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      focusedBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      errorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      focusedErrorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      filled:
                                                                          true,
                                                                      fillColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                    keyboardType: const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                    cursorColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    validator: _model
                                                                        .comprimentolatIniDirTextControllerValidator
                                                                        .asValidator(
                                                                            context),
                                                                    inputFormatters: [
                                                                      FilteringTextInputFormatter
                                                                          .allow(
                                                                              RegExp('[0-9.]'))
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Flexible(
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                child:
                                                                    Container(
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      1.0,
                                                                  child:
                                                                      TextFormField(
                                                                    controller:
                                                                        _model.desnivellateralIniDirTextController ??=
                                                                            TextEditingController(
                                                                      text: columnCalcularSetorTblLinhaLateralRow
                                                                          ?.desnivel
                                                                          ?.toString(),
                                                                    ),
                                                                    focusNode:
                                                                        _model
                                                                            .desnivellateralIniDirFocusNode,
                                                                    onChanged: (_) =>
                                                                        EasyDebounce
                                                                            .debounce(
                                                                      '_model.desnivellateralIniDirTextController',
                                                                      Duration(
                                                                          milliseconds:
                                                                              50),
                                                                      () async {
                                                                        _model.varVerificarAlteracaoDados =
                                                                            true;
                                                                        safeSetState(
                                                                            () {});
                                                                      },
                                                                    ),
                                                                    autofocus:
                                                                        false,
                                                                    obscureText:
                                                                        false,
                                                                    decoration:
                                                                        InputDecoration(
                                                                      isDense:
                                                                          true,
                                                                      labelText:
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                        'mbj3dupw' /* Digite o Desnível da Linha Lat... */,
                                                                      ),
                                                                      labelStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                      hintStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                          ),
                                                                      enabledBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      focusedBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      errorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      focusedErrorBorder:
                                                                          OutlineInputBorder(
                                                                        borderSide:
                                                                            BorderSide(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          width:
                                                                              1.0,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                      filled:
                                                                          true,
                                                                      fillColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .secondaryBackground,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                    keyboardType: const TextInputType
                                                                        .numberWithOptions(
                                                                        signed:
                                                                            true,
                                                                        decimal:
                                                                            true),
                                                                    cursorColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                    validator: _model
                                                                        .desnivellateralIniDirTextControllerValidator
                                                                        .asValidator(
                                                                            context),
                                                                    inputFormatters: [
                                                                      FilteringTextInputFormatter
                                                                          .allow(
                                                                              RegExp('[0-9.-]'))
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ].divide((MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >=
                                                                  480.0)
                                                              ? SizedBox(
                                                                  width: 8.0)
                                                              : SizedBox(
                                                                  height: 8.0)),
                                                        ),
                                                        if ((_model.comprimentolatIniDirTextController.text != '') &&
                                                            (_model.desnivellateralIniDirTextController
                                                                        .text !=
                                                                    '') &&
                                                            (_model.diametrolateralInicioDirTextController
                                                                        .text !=
                                                                    ''))
                                                          Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              if (responsiveVisibility(
                                                                context:
                                                                    context,
                                                                phone: false,
                                                              ))
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .alternate,
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .alternate,
                                                                    ),
                                                                  ),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            '50f8wu8z' /* Nº Emissores */,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'q9v34evd' /* Perda Carga (mca) */,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'gi1grcz8' /* Vazão (m³/h) */,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            'tk4ir4ye' /* Pressão Fim (mca) */,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          FFLocalizations.of(context)
                                                                              .getText(
                                                                            's8u6u5dq' /* F */,
                                                                          ),
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        width:
                                                                            8.0)),
                                                                  ),
                                                                ),
                                                              ListView(
                                                                padding:
                                                                    EdgeInsets
                                                                        .zero,
                                                                primary: false,
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.vertical,
                                                                children: [
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                      ),
                                                                    ),
                                                                    child: Flex(
                                                                      direction: (MediaQuery.sizeOf(context).width >=
                                                                              480.0)
                                                                          ? Axis
                                                                              .horizontal
                                                                          : Axis
                                                                              .vertical,
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .min,
                                                                      children:
                                                                          [
                                                                        Flexible(
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            alignment: AlignmentDirectional(
                                                                                valueOrDefault<double>(
                                                                                  () {
                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                      return -1.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                      return 0.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                      return 0.0;
                                                                                    } else {
                                                                                      return 0.0;
                                                                                    }
                                                                                  }(),
                                                                                  0.0,
                                                                                ),
                                                                                0.0),
                                                                            child:
                                                                                Text(
                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                      ptText: 'Número de Emissores: ',
                                                                                      enText: 'Number of broadcasters: ',
                                                                                      esText: 'Número de emisores: ',
                                                                                    )}${valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.lastOrNull,
                                                                                      '...',
                                                                                    )}'
                                                                                  : valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.lastOrNull,
                                                                                      '...',
                                                                                    ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Flexible(
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            alignment: AlignmentDirectional(
                                                                                valueOrDefault<double>(
                                                                                  () {
                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                      return -1.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                      return 0.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                      return 0.0;
                                                                                    } else {
                                                                                      return 0.0;
                                                                                    }
                                                                                  }(),
                                                                                  0.0,
                                                                                ),
                                                                                0.0),
                                                                            child:
                                                                                Text(
                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                      ptText: 'Perda de Carga (mca): ',
                                                                                      enText: 'Loss of load (mca): ',
                                                                                      esText: 'Pérdida de carga (mca): ',
                                                                                    )}${valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.firstOrNull,
                                                                                      '...',
                                                                                    )}'
                                                                                  : valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.firstOrNull,
                                                                                      '...',
                                                                                    ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Flexible(
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            alignment: AlignmentDirectional(
                                                                                valueOrDefault<double>(
                                                                                  () {
                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                      return -1.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                      return 0.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                      return 0.0;
                                                                                    } else {
                                                                                      return 0.0;
                                                                                    }
                                                                                  }(),
                                                                                  0.0,
                                                                                ),
                                                                                0.0),
                                                                            child:
                                                                                Text(
                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                      ptText: 'Pressão no Fim (mca): ',
                                                                                      enText: 'Pressure at the End (mca): ',
                                                                                      esText: 'Presión al final (mca): ',
                                                                                    )}${valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(5),
                                                                                      '...',
                                                                                    )}'
                                                                                  : valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(5),
                                                                                      '...',
                                                                                    ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Flexible(
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            alignment: AlignmentDirectional(
                                                                                valueOrDefault<double>(
                                                                                  () {
                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                      return -1.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                      return 0.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                      return 0.0;
                                                                                    } else {
                                                                                      return 0.0;
                                                                                    }
                                                                                  }(),
                                                                                  0.0,
                                                                                ),
                                                                                0.0),
                                                                            child:
                                                                                Text(
                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                      ptText: 'Vazão (m³/h): ',
                                                                                      enText: 'Flow (m³/h): ',
                                                                                      esText: 'Fluir (m³/h): ',
                                                                                    )}${valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(4),
                                                                                      '...',
                                                                                    )}'
                                                                                  : valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(4),
                                                                                      '...',
                                                                                    ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Flexible(
                                                                          child:
                                                                              Container(
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            alignment: AlignmentDirectional(
                                                                                valueOrDefault<double>(
                                                                                  () {
                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                      return -1.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                      return 0.0;
                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                      return 0.0;
                                                                                    } else {
                                                                                      return 0.0;
                                                                                    }
                                                                                  }(),
                                                                                  0.0,
                                                                                ),
                                                                                0.0),
                                                                            child:
                                                                                Text(
                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                      ptText: 'Fator de Christiansen: ',
                                                                                      enText: 'Christiansen Factor: ',
                                                                                      esText: 'Christiansen Factor: ',
                                                                                    )}${valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(6),
                                                                                      '...',
                                                                                    )}'
                                                                                  : valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              double.parse(_model.diametrolateralInicioDirTextController.text),
                                                                                              double.parse(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (double.parse(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(6),
                                                                                      '...',
                                                                                    ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ].divide((MediaQuery.sizeOf(context).width >= 480.0)
                                                                              ? SizedBox(width: 8.0)
                                                                              : SizedBox(height: 8.0)),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        4.0)),
                                                              ),
                                                            ],
                                                          ),
                                                      ],
                                                    ),
                                                    if (_model
                                                            .checkboxAssimetricaValue ??
                                                        true)
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        5.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'op9wg6wo' /* Lateral Início Esqueda */,
                                                                    ),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.interTight(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleLarge.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                          ),
                                                                          fontSize: MediaQuery.sizeOf(context).width < 480.0
                                                                              ? 15.0
                                                                              : 20.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Flex(
                                                              direction: (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >=
                                                                      480.0)
                                                                  ? Axis
                                                                      .horizontal
                                                                  : Axis
                                                                      .vertical,
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Flexible(
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          1.0,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.diametrolateralInicioEsqTextController ??=
                                                                                TextEditingController(
                                                                          text:
                                                                              columnCalcularSetorTblLinhaLateralRow?.tuboIniEsq,
                                                                        ),
                                                                        focusNode:
                                                                            _model.diametrolateralInicioEsqFocusNode,
                                                                        onChanged:
                                                                            (_) =>
                                                                                EasyDebounce.debounce(
                                                                          '_model.diametrolateralInicioEsqTextController',
                                                                          Duration(
                                                                              milliseconds: 50),
                                                                          () async {
                                                                            _model.varVerificarAlteracaoDados =
                                                                                true;
                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelText:
                                                                              FFLocalizations.of(context).getText(
                                                                            '2olcdhee' /* Digite o Diâmetro da Linha Lat... */,
                                                                          ),
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                fontSize: 14.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .diametrolateralInicioEsqTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('[0-9.]'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Flexible(
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          1.0,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.comprimentolatIniEsqTextController ??=
                                                                                TextEditingController(
                                                                          text: columnCalcularSetorTblLinhaLateralRow
                                                                              ?.compIniEsq
                                                                              ?.toString(),
                                                                        ),
                                                                        focusNode:
                                                                            _model.comprimentolatIniEsqFocusNode,
                                                                        onChanged:
                                                                            (_) =>
                                                                                EasyDebounce.debounce(
                                                                          '_model.comprimentolatIniEsqTextController',
                                                                          Duration(
                                                                              milliseconds: 50),
                                                                          () async {
                                                                            _model.varVerificarAlteracaoDados =
                                                                                true;
                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelText:
                                                                              FFLocalizations.of(context).getText(
                                                                            'cv1is81x' /* Digite o Comprimento da Linha ... */,
                                                                          ),
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                fontSize: 14.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .comprimentolatIniEsqTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('[0-9.]'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Flexible(
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child:
                                                                        Container(
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          1.0,
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            _model.desnivellateralInicioEsqTextController ??=
                                                                                TextEditingController(
                                                                          text: columnCalcularSetorTblLinhaLateralRow
                                                                              ?.desnIniEsq
                                                                              ?.toString(),
                                                                        ),
                                                                        focusNode:
                                                                            _model.desnivellateralInicioEsqFocusNode,
                                                                        onChanged:
                                                                            (_) =>
                                                                                EasyDebounce.debounce(
                                                                          '_model.desnivellateralInicioEsqTextController',
                                                                          Duration(
                                                                              milliseconds: 50),
                                                                          () async {
                                                                            _model.varVerificarAlteracaoDados =
                                                                                true;
                                                                            safeSetState(() {});
                                                                          },
                                                                        ),
                                                                        autofocus:
                                                                            false,
                                                                        obscureText:
                                                                            false,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          isDense:
                                                                              true,
                                                                          labelText:
                                                                              FFLocalizations.of(context).getText(
                                                                            '95s7fzch' /* Digite o Desnível da Linha Lat... */,
                                                                          ),
                                                                          labelStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                fontSize: 14.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          hintStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                                ),
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                          enabledBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).primary,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          errorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          focusedErrorBorder:
                                                                              OutlineInputBorder(
                                                                            borderSide:
                                                                                BorderSide(
                                                                              color: FlutterFlowTheme.of(context).error,
                                                                              width: 1.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(8.0),
                                                                          ),
                                                                          filled:
                                                                              true,
                                                                          fillColor:
                                                                              FlutterFlowTheme.of(context).secondaryBackground,
                                                                        ),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                        keyboardType: const TextInputType
                                                                            .numberWithOptions(
                                                                            signed:
                                                                                true,
                                                                            decimal:
                                                                                true),
                                                                        cursorColor:
                                                                            FlutterFlowTheme.of(context).primaryText,
                                                                        validator: _model
                                                                            .desnivellateralInicioEsqTextControllerValidator
                                                                            .asValidator(context),
                                                                        inputFormatters: [
                                                                          FilteringTextInputFormatter.allow(
                                                                              RegExp('[0-9.-]'))
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ].divide((MediaQuery.sizeOf(
                                                                              context)
                                                                          .width >=
                                                                      480.0)
                                                                  ? SizedBox(
                                                                      width:
                                                                          8.0)
                                                                  : SizedBox(
                                                                      height:
                                                                          8.0)),
                                                            ),
                                                          ),
                                                          if ((_model.comprimentolatIniEsqTextController.text != '') &&
                                                              (_model.desnivellateralInicioEsqTextController
                                                                          .text !=
                                                                      '') &&
                                                              (_model.diametrolateralInicioEsqTextController
                                                                          .text !=
                                                                      ''))
                                                            Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                if (responsiveVisibility(
                                                                  context:
                                                                      context,
                                                                  phone: false,
                                                                ))
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .alternate,
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                      ),
                                                                    ),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'zyx87lr1' /* Nº Emissores */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'igjtu4m1' /* Perda Carga (mca) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '4hajiu4g' /* Vazão (m³/h) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '23d87mat' /* Pressão Fim (mca) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '8esqz39k' /* F */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 8.0)),
                                                                    ),
                                                                  ),
                                                                ListView(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  primary:
                                                                      false,
                                                                  shrinkWrap:
                                                                      true,
                                                                  scrollDirection:
                                                                      Axis.vertical,
                                                                  children: [
                                                                    Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).alternate,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Flex(
                                                                        direction: (MediaQuery.sizeOf(context).width >=
                                                                                480.0)
                                                                            ? Axis.horizontal
                                                                            : Axis.vertical,
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children:
                                                                            [
                                                                          Flexible(
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(),
                                                                              alignment: AlignmentDirectional(
                                                                                  valueOrDefault<double>(
                                                                                    () {
                                                                                      if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                        return -1.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                        return 0.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                        return 0.0;
                                                                                      } else {
                                                                                        return 0.0;
                                                                                      }
                                                                                    }(),
                                                                                    0.0,
                                                                                  ),
                                                                                  0.0),
                                                                              child: Text(
                                                                                MediaQuery.sizeOf(context).width < 480.0
                                                                                    ? '${FFLocalizations.of(context).getVariableText(
                                                                                        ptText: 'Número de Emissores: ',
                                                                                        enText: 'Number of broadcasters: ',
                                                                                        esText: 'Número de emisores: ',
                                                                                      )}${valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.lastOrNull,
                                                                                        '...',
                                                                                      )}'
                                                                                    : valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.lastOrNull,
                                                                                        '...',
                                                                                      ),
                                                                                textAlign: TextAlign.center,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Flexible(
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(),
                                                                              alignment: AlignmentDirectional(
                                                                                  valueOrDefault<double>(
                                                                                    () {
                                                                                      if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                        return -1.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                        return 0.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                        return 0.0;
                                                                                      } else {
                                                                                        return 0.0;
                                                                                      }
                                                                                    }(),
                                                                                    0.0,
                                                                                  ),
                                                                                  0.0),
                                                                              child: Text(
                                                                                MediaQuery.sizeOf(context).width < 480.0
                                                                                    ? '${FFLocalizations.of(context).getVariableText(
                                                                                        ptText: 'Perda de Carga (mca): ',
                                                                                        enText: 'Loss of load (mca): ',
                                                                                        esText: 'Pérdida de carga (mca): ',
                                                                                      )}${valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.firstOrNull,
                                                                                        '...',
                                                                                      )}'
                                                                                    : valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.firstOrNull,
                                                                                        '...',
                                                                                      ),
                                                                                textAlign: TextAlign.center,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Flexible(
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(),
                                                                              alignment: AlignmentDirectional(
                                                                                  valueOrDefault<double>(
                                                                                    () {
                                                                                      if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                        return -1.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                        return 0.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                        return 0.0;
                                                                                      } else {
                                                                                        return 0.0;
                                                                                      }
                                                                                    }(),
                                                                                    0.0,
                                                                                  ),
                                                                                  0.0),
                                                                              child: Text(
                                                                                MediaQuery.sizeOf(context).width < 480.0
                                                                                    ? '${FFLocalizations.of(context).getVariableText(
                                                                                        ptText: 'Pressão no Fim (mca): ',
                                                                                        enText: 'Pressure at the End (mca): ',
                                                                                        esText: 'Presión al final (mca): ',
                                                                                      )}${valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.elementAtOrNull(5),
                                                                                        '...',
                                                                                      )}'
                                                                                    : valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.elementAtOrNull(5),
                                                                                        '...',
                                                                                      ),
                                                                                textAlign: TextAlign.center,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Flexible(
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(),
                                                                              alignment: AlignmentDirectional(
                                                                                  valueOrDefault<double>(
                                                                                    () {
                                                                                      if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                        return -1.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                        return 0.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                        return 0.0;
                                                                                      } else {
                                                                                        return 0.0;
                                                                                      }
                                                                                    }(),
                                                                                    0.0,
                                                                                  ),
                                                                                  0.0),
                                                                              child: Text(
                                                                                MediaQuery.sizeOf(context).width < 480.0
                                                                                    ? '${FFLocalizations.of(context).getVariableText(
                                                                                        ptText: 'Vazão (m³/h): ',
                                                                                        enText: 'Flow (m³/h): ',
                                                                                        esText: 'Fluir (m³/h): ',
                                                                                      )}${valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.elementAtOrNull(4),
                                                                                        '...',
                                                                                      )}'
                                                                                    : valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.elementAtOrNull(4),
                                                                                        '...',
                                                                                      ),
                                                                                textAlign: TextAlign.center,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Flexible(
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(),
                                                                              alignment: AlignmentDirectional(
                                                                                  valueOrDefault<double>(
                                                                                    () {
                                                                                      if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                        return -1.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                        return 0.0;
                                                                                      } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                        return 0.0;
                                                                                      } else {
                                                                                        return 0.0;
                                                                                      }
                                                                                    }(),
                                                                                    0.0,
                                                                                  ),
                                                                                  0.0),
                                                                              child: Text(
                                                                                MediaQuery.sizeOf(context).width < 480.0
                                                                                    ? '${FFLocalizations.of(context).getVariableText(
                                                                                        ptText: 'Fator de Christiansen: ',
                                                                                        enText: 'Christiansen Factor: ',
                                                                                        esText: 'Christiansen Factor: ',
                                                                                      )}${valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.elementAtOrNull(6),
                                                                                        '...',
                                                                                      )}'
                                                                                    : valueOrDefault<String>(
                                                                                        functions
                                                                                            .perdaCargaDistrLocalizada(
                                                                                                double.parse(_model.diametrolateralInicioEsqTextController.text),
                                                                                                double.parse(_model.comprimentolatIniEsqTextController.text),
                                                                                                functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                0.0,
                                                                                                FFAppState().vazaoEmissor,
                                                                                                0.0,
                                                                                                valueOrDefault<double>(
                                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                  0.0,
                                                                                                ),
                                                                                                false,
                                                                                                FFAppState().espacoEmissor,
                                                                                                (double.parse(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                FFLocalizations.of(context).languageCode)
                                                                                            ?.elementAtOrNull(6),
                                                                                        '...',
                                                                                      ),
                                                                                textAlign: TextAlign.center,
                                                                                style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                      font: GoogleFonts.inter(
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ].divide((MediaQuery.sizeOf(context).width >= 480.0)
                                                                                ? SizedBox(width: 8.0)
                                                                                : SizedBox(height: 8.0)),
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          4.0)),
                                                                ),
                                                              ],
                                                            ),
                                                        ],
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                            ),
                                            child: Form(
                                              key: _model.formKey3,
                                              autovalidateMode:
                                                  AutovalidateMode.disabled,
                                              child: Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            _model.checkboxAssimetricaValue!
                                                                ? 'Lateral Final Direita'
                                                                : 'Linha Lateral Final',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .titleLarge
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  fontSize:
                                                                      MediaQuery.sizeOf(context).width <
                                                                              480.0
                                                                          ? 15.0
                                                                          : 20.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleLarge
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                    Flex(
                                                      direction:
                                                          (MediaQuery.sizeOf(
                                                                          context)
                                                                      .width >=
                                                                  480.0)
                                                              ? Axis.horizontal
                                                              : Axis.vertical,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                        .diametrolateralFinalDTextController ??=
                                                                    TextEditingController(
                                                                  text: columnCalcularSetorTblLinhaLateralRow
                                                                      ?.tubo2,
                                                                ),
                                                                focusNode: _model
                                                                    .diametrolateralFinalDFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.diametrolateralFinalDTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () async {
                                                                    _model.varVerificarAlteracaoDados =
                                                                        true;
                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    'nedqx5iz' /* Digite o Diâmetro da Linha Lat... */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .diametrolateralFinalDTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                        .comprimentolatFinDirTextController ??=
                                                                    TextEditingController(
                                                                  text: columnCalcularSetorTblLinhaLateralRow
                                                                      ?.comprimento2
                                                                      ?.toString(),
                                                                ),
                                                                focusNode: _model
                                                                    .comprimentolatFinDirFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.comprimentolatFinDirTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () async {
                                                                    _model.varVerificarAlteracaoDados =
                                                                        true;
                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '573fmujs' /* Digite o Comprimento da Linha ... */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .comprimentolatFinDirTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        10.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Container(
                                                              width: MediaQuery
                                                                          .sizeOf(
                                                                              context)
                                                                      .width *
                                                                  1.0,
                                                              child:
                                                                  TextFormField(
                                                                controller: _model
                                                                        .desnivelLatFinalDirTextController ??=
                                                                    TextEditingController(
                                                                  text: columnCalcularSetorTblLinhaLateralRow
                                                                      ?.desnivelFinal
                                                                      ?.toString(),
                                                                ),
                                                                focusNode: _model
                                                                    .desnivelLatFinalDirFocusNode,
                                                                onChanged: (_) =>
                                                                    EasyDebounce
                                                                        .debounce(
                                                                  '_model.desnivelLatFinalDirTextController',
                                                                  Duration(
                                                                      milliseconds:
                                                                          50),
                                                                  () async {
                                                                    _model.varVerificarAlteracaoDados =
                                                                        true;
                                                                    safeSetState(
                                                                        () {});
                                                                  },
                                                                ),
                                                                autofocus:
                                                                    false,
                                                                obscureText:
                                                                    false,
                                                                decoration:
                                                                    InputDecoration(
                                                                  isDense: true,
                                                                  labelText: FFLocalizations.of(
                                                                          context)
                                                                      .getText(
                                                                    '8otdkjp9' /* Digite o Desnível da Linha Lat... */,
                                                                  ),
                                                                  labelStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        fontSize:
                                                                            14.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  hintStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .fontStyle,
                                                                      ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primary,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  errorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  focusedErrorBorder:
                                                                      OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .error,
                                                                      width:
                                                                          1.0,
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            8.0),
                                                                  ),
                                                                  filled: true,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                keyboardType:
                                                                    const TextInputType
                                                                        .numberWithOptions(
                                                                        signed:
                                                                            true,
                                                                        decimal:
                                                                            true),
                                                                cursorColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                validator: _model
                                                                    .desnivelLatFinalDirTextControllerValidator
                                                                    .asValidator(
                                                                        context),
                                                                inputFormatters: [
                                                                  FilteringTextInputFormatter
                                                                      .allow(RegExp(
                                                                          '[0-9.-]'))
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide((MediaQuery.sizeOf(
                                                                      context)
                                                                  .width >=
                                                              480.0)
                                                          ? SizedBox(width: 8.0)
                                                          : SizedBox(
                                                              height: 8.0)),
                                                    ),
                                                    if ((_model.comprimentolatFinDirTextController.text != '') &&
                                                        (_model.desnivelLatFinalDirTextController
                                                                    .text !=
                                                                '') &&
                                                        (_model.diametrolateralFinalDTextController
                                                                    .text !=
                                                                ''))
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    10.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            if (responsiveVisibility(
                                                              context: context,
                                                              phone: false,
                                                            ))
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .alternate,
                                                                  border: Border
                                                                      .all(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .alternate,
                                                                  ),
                                                                ),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          '4jryhp68' /* Nº Emissores */,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'pd02wf3p' /* Perda Carga (mca) */,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'c5hxa9pi' /* Vazão (m³/h) */,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'v7n2ikxl' /* Pressão Fim (mca) */,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        FFLocalizations.of(context)
                                                                            .getText(
                                                                          'rso6ts4s' /* F */,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.w600,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          8.0)),
                                                                ),
                                                              ),
                                                            ListView(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              primary: false,
                                                              shrinkWrap: true,
                                                              scrollDirection:
                                                                  Axis.vertical,
                                                              children: [
                                                                Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .alternate,
                                                                    ),
                                                                  ),
                                                                  child: Flex(
                                                                    direction: (MediaQuery.sizeOf(context).width >=
                                                                            480.0)
                                                                        ? Axis
                                                                            .horizontal
                                                                        : Axis
                                                                            .vertical,
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Flexible(
                                                                        child:
                                                                            Container(
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                          alignment: AlignmentDirectional(
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return -1.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 0.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 0.0;
                                                                                  } else {
                                                                                    return 0.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            MediaQuery.sizeOf(context).width < 480.0
                                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                                    ptText: 'Número de Emissores: ',
                                                                                    enText: 'Number of broadcasters: ',
                                                                                    esText: 'Número de emisores: ',
                                                                                  )}${valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.lastOrNull,
                                                                                    '...',
                                                                                  )}'
                                                                                : valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.lastOrNull,
                                                                                    '...',
                                                                                  ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Flexible(
                                                                        child:
                                                                            Container(
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                          alignment: AlignmentDirectional(
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return -1.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 0.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 0.0;
                                                                                  } else {
                                                                                    return 0.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            MediaQuery.sizeOf(context).width < 480.0
                                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                                    ptText: 'Perda de Carga (mca): ',
                                                                                    enText: 'Loss of load (mca): ',
                                                                                    esText: 'Pérdida de carga (mca): ',
                                                                                  )}${valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.firstOrNull,
                                                                                    '...',
                                                                                  )}'
                                                                                : valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.firstOrNull,
                                                                                    '...',
                                                                                  ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Flexible(
                                                                        child:
                                                                            Container(
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                          alignment: AlignmentDirectional(
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return -1.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 0.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 0.0;
                                                                                  } else {
                                                                                    return 0.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            MediaQuery.sizeOf(context).width < 480.0
                                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                                    ptText: 'Vazão (m³/h): ',
                                                                                    enText: 'Flow (m³/h): ',
                                                                                    esText: 'Fluir (m³/h): ',
                                                                                  )}${valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.elementAtOrNull(5),
                                                                                    '...',
                                                                                  )}'
                                                                                : valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.elementAtOrNull(5),
                                                                                    '...',
                                                                                  ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Flexible(
                                                                        child:
                                                                            Container(
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                          alignment: AlignmentDirectional(
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return -1.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 0.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 0.0;
                                                                                  } else {
                                                                                    return 0.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            MediaQuery.sizeOf(context).width < 480.0
                                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                                    ptText: 'Pressão no Fim (mca): ',
                                                                                    enText: 'Pressure at the End (mca): ',
                                                                                    esText: 'Presión al final (mca): ',
                                                                                  )}${valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.elementAtOrNull(4),
                                                                                    '...',
                                                                                  )}'
                                                                                : valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.elementAtOrNull(4),
                                                                                    '...',
                                                                                  ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Flexible(
                                                                        child:
                                                                            Container(
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                          alignment: AlignmentDirectional(
                                                                              valueOrDefault<double>(
                                                                                () {
                                                                                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                    return -1.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                    return 0.0;
                                                                                  } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                    return 0.0;
                                                                                  } else {
                                                                                    return 0.0;
                                                                                  }
                                                                                }(),
                                                                                0.0,
                                                                              ),
                                                                              0.0),
                                                                          child:
                                                                              Text(
                                                                            MediaQuery.sizeOf(context).width < 480.0
                                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                                    ptText: 'Fator de Christiansen: ',
                                                                                    enText: 'Christiansen Factor: ',
                                                                                    esText: 'Christiansen Factor: ',
                                                                                  )}${valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.elementAtOrNull(6),
                                                                                    '...',
                                                                                  )}'
                                                                                : valueOrDefault<String>(
                                                                                    functions
                                                                                        .perdaCargaDistrLocalizada(
                                                                                            double.parse(_model.diametrolateralFinalDTextController.text),
                                                                                            double.parse(_model.comprimentolatFinDirTextController.text),
                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                            0.0,
                                                                                            FFAppState().vazaoEmissor,
                                                                                            valueOrDefault<double>(
                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                              0.0,
                                                                                            ),
                                                                                            valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                              0.0,
                                                                                            ),
                                                                                            false,
                                                                                            FFAppState().espacoEmissor,
                                                                                            (double.parse(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                            FFLocalizations.of(context).languageCode)
                                                                                        ?.elementAtOrNull(6),
                                                                                    '...',
                                                                                  ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ].divide((MediaQuery.sizeOf(context).width >=
                                                                            480.0)
                                                                        ? SizedBox(
                                                                            width:
                                                                                8.0)
                                                                        : SizedBox(
                                                                            height:
                                                                                8.0)),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  height: 4.0)),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    if (_model
                                                            .checkboxAssimetricaValue ??
                                                        true)
                                                      Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        5.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    FFLocalizations.of(
                                                                            context)
                                                                        .getText(
                                                                      'lizy5tu3' /* Lateral Final Esquerda */,
                                                                    ),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleLarge
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.interTight(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleLarge.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleLarge.fontStyle,
                                                                          ),
                                                                          fontSize: MediaQuery.sizeOf(context).width < 480.0
                                                                              ? 15.0
                                                                              : 20.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .titleLarge
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 10.0)),
                                                            ),
                                                          ),
                                                          Flex(
                                                            direction: (MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >=
                                                                    480.0)
                                                                ? Axis
                                                                    .horizontal
                                                                : Axis.vertical,
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Flexible(
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    child:
                                                                        TextFormField(
                                                                      controller:
                                                                          _model.diametrolateralFinalEsqTextController ??=
                                                                              TextEditingController(
                                                                        text: columnCalcularSetorTblLinhaLateralRow
                                                                            ?.tuboFinEsq,
                                                                      ),
                                                                      focusNode:
                                                                          _model
                                                                              .diametrolateralFinalEsqFocusNode,
                                                                      onChanged:
                                                                          (_) =>
                                                                              EasyDebounce.debounce(
                                                                        '_model.diametrolateralFinalEsqTextController',
                                                                        Duration(
                                                                            milliseconds:
                                                                                50),
                                                                        () async {
                                                                          _model.varVerificarAlteracaoDados =
                                                                              true;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                      ),
                                                                      autofocus:
                                                                          false,
                                                                      obscureText:
                                                                          false,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        isDense:
                                                                            true,
                                                                        labelText:
                                                                            FFLocalizations.of(context).getText(
                                                                          'uhguhb09' /* Digite o Diâmetro da Linha Lat... */,
                                                                        ),
                                                                        labelStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        hintStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        enabledBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        errorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedErrorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        filled:
                                                                            true,
                                                                        fillColor:
                                                                            FlutterFlowTheme.of(context).secondaryBackground,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                      keyboardType: const TextInputType
                                                                          .numberWithOptions(
                                                                          decimal:
                                                                              true),
                                                                      cursorColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .primaryText,
                                                                      validator: _model
                                                                          .diametrolateralFinalEsqTextControllerValidator
                                                                          .asValidator(
                                                                              context),
                                                                      inputFormatters: [
                                                                        FilteringTextInputFormatter.allow(
                                                                            RegExp('[0-9.]'))
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Flexible(
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    child:
                                                                        TextFormField(
                                                                      controller:
                                                                          _model.comprimentolatFinEsqTextController ??=
                                                                              TextEditingController(
                                                                        text: columnCalcularSetorTblLinhaLateralRow
                                                                            ?.compFinEsq
                                                                            ?.toString(),
                                                                      ),
                                                                      focusNode:
                                                                          _model
                                                                              .comprimentolatFinEsqFocusNode,
                                                                      onChanged:
                                                                          (_) =>
                                                                              EasyDebounce.debounce(
                                                                        '_model.comprimentolatFinEsqTextController',
                                                                        Duration(
                                                                            milliseconds:
                                                                                50),
                                                                        () async {
                                                                          _model.varVerificarAlteracaoDados =
                                                                              true;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                      ),
                                                                      autofocus:
                                                                          false,
                                                                      obscureText:
                                                                          false,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        isDense:
                                                                            true,
                                                                        labelText:
                                                                            FFLocalizations.of(context).getText(
                                                                          'cd92y908' /* Digite o Comprimento da Linha ... */,
                                                                        ),
                                                                        labelStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        hintStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        enabledBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        errorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedErrorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        filled:
                                                                            true,
                                                                        fillColor:
                                                                            FlutterFlowTheme.of(context).secondaryBackground,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                      keyboardType: const TextInputType
                                                                          .numberWithOptions(
                                                                          decimal:
                                                                              true),
                                                                      cursorColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .primaryText,
                                                                      validator: _model
                                                                          .comprimentolatFinEsqTextControllerValidator
                                                                          .asValidator(
                                                                              context),
                                                                      inputFormatters: [
                                                                        FilteringTextInputFormatter.allow(
                                                                            RegExp('[0-9.]'))
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Flexible(
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    child:
                                                                        TextFormField(
                                                                      controller:
                                                                          _model.desnivelLatFinalEsqTextController ??=
                                                                              TextEditingController(
                                                                        text: columnCalcularSetorTblLinhaLateralRow
                                                                            ?.desnFinEsq
                                                                            ?.toString(),
                                                                      ),
                                                                      focusNode:
                                                                          _model
                                                                              .desnivelLatFinalEsqFocusNode,
                                                                      onChanged:
                                                                          (_) =>
                                                                              EasyDebounce.debounce(
                                                                        '_model.desnivelLatFinalEsqTextController',
                                                                        Duration(
                                                                            milliseconds:
                                                                                50),
                                                                        () async {
                                                                          _model.varVerificarAlteracaoDados =
                                                                              true;
                                                                          safeSetState(
                                                                              () {});
                                                                        },
                                                                      ),
                                                                      autofocus:
                                                                          false,
                                                                      obscureText:
                                                                          false,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        isDense:
                                                                            true,
                                                                        labelText:
                                                                            FFLocalizations.of(context).getText(
                                                                          'yfvicmvx' /* Digite o Desnível da Linha Lat... */,
                                                                        ),
                                                                        labelStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              fontSize: 14.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        hintStyle: FlutterFlowTheme.of(context)
                                                                            .labelMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                              ),
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                                                                            ),
                                                                        enabledBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryText,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primary,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        errorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        focusedErrorBorder:
                                                                            OutlineInputBorder(
                                                                          borderSide:
                                                                              BorderSide(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            width:
                                                                                1.0,
                                                                          ),
                                                                          borderRadius:
                                                                              BorderRadius.circular(8.0),
                                                                        ),
                                                                        filled:
                                                                            true,
                                                                        fillColor:
                                                                            FlutterFlowTheme.of(context).secondaryBackground,
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                      keyboardType: const TextInputType
                                                                          .numberWithOptions(
                                                                          signed:
                                                                              true,
                                                                          decimal:
                                                                              true),
                                                                      cursorColor:
                                                                          FlutterFlowTheme.of(context)
                                                                              .primaryText,
                                                                      validator: _model
                                                                          .desnivelLatFinalEsqTextControllerValidator
                                                                          .asValidator(
                                                                              context),
                                                                      inputFormatters: [
                                                                        FilteringTextInputFormatter.allow(
                                                                            RegExp('[0-9.-]'))
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ].divide((MediaQuery.sizeOf(
                                                                            context)
                                                                        .width >=
                                                                    480.0)
                                                                ? SizedBox(
                                                                    width: 8.0)
                                                                : SizedBox(
                                                                    height:
                                                                        8.0)),
                                                          ),
                                                          if ((_model.comprimentolatFinEsqTextController.text != '') &&
                                                              (_model.desnivelLatFinalEsqTextController
                                                                          .text !=
                                                                      '') &&
                                                              (_model.diametrolateralFinalEsqTextController
                                                                          .text !=
                                                                      ''))
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  if (responsiveVisibility(
                                                                    context:
                                                                        context,
                                                                    phone:
                                                                        false,
                                                                  ))
                                                                    Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              FlutterFlowTheme.of(context).alternate,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Row(
                                                                        mainAxisSize:
                                                                            MainAxisSize.max,
                                                                        children:
                                                                            [
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                '56pngsov' /* Nº Emissores */,
                                                                              ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'pcuwzgo1' /* Perda Carga (mca) */,
                                                                              ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                '2inxrpdr' /* Vazão (m³/h) */,
                                                                              ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                'q0ua4rnv' /* Pressão Fim (mca) */,
                                                                              ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              FFLocalizations.of(context).getText(
                                                                                '74y2rkoc' /* F */,
                                                                              ),
                                                                              textAlign: TextAlign.center,
                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                    font: GoogleFonts.inter(
                                                                                      fontWeight: FontWeight.w600,
                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                    ),
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ].divide(SizedBox(width: 8.0)),
                                                                      ),
                                                                    ),
                                                                  ListView(
                                                                    padding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                    primary:
                                                                        false,
                                                                    shrinkWrap:
                                                                        true,
                                                                    scrollDirection:
                                                                        Axis.vertical,
                                                                    children: [
                                                                      Container(
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          border:
                                                                              Border.all(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).alternate,
                                                                          ),
                                                                        ),
                                                                        child:
                                                                            Flex(
                                                                          direction: (MediaQuery.sizeOf(context).width >= 480.0)
                                                                              ? Axis.horizontal
                                                                              : Axis.vertical,
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          children:
                                                                              [
                                                                            Flexible(
                                                                              child: Container(
                                                                                decoration: BoxDecoration(),
                                                                                alignment: AlignmentDirectional(
                                                                                    valueOrDefault<double>(
                                                                                      () {
                                                                                        if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                          return -1.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                          return 0.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                          return 0.0;
                                                                                        } else {
                                                                                          return 0.0;
                                                                                        }
                                                                                      }(),
                                                                                      0.0,
                                                                                    ),
                                                                                    0.0),
                                                                                child: Text(
                                                                                  MediaQuery.sizeOf(context).width < 480.0
                                                                                      ? '${FFLocalizations.of(context).getVariableText(
                                                                                          ptText: 'Número de Emissores: ',
                                                                                          enText: 'Number of broadcasters: ',
                                                                                          esText: 'Número de emisores: ',
                                                                                        )}${valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.lastOrNull,
                                                                                          '...',
                                                                                        )}'
                                                                                      : valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.lastOrNull,
                                                                                          '...',
                                                                                        ),
                                                                                  textAlign: TextAlign.center,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              child: Container(
                                                                                decoration: BoxDecoration(),
                                                                                alignment: AlignmentDirectional(
                                                                                    valueOrDefault<double>(
                                                                                      () {
                                                                                        if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                          return -1.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                          return 0.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                          return 0.0;
                                                                                        } else {
                                                                                          return 0.0;
                                                                                        }
                                                                                      }(),
                                                                                      0.0,
                                                                                    ),
                                                                                    0.0),
                                                                                child: Text(
                                                                                  MediaQuery.sizeOf(context).width < 480.0
                                                                                      ? '${FFLocalizations.of(context).getVariableText(
                                                                                          ptText: 'Perda de Carga (mca): ',
                                                                                          enText: 'Loss of load (mca): ',
                                                                                          esText: 'Pérdida de carga (mca): ',
                                                                                        )}${valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.firstOrNull,
                                                                                          '...',
                                                                                        )}'
                                                                                      : valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.firstOrNull,
                                                                                          '...',
                                                                                        ),
                                                                                  textAlign: TextAlign.center,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              child: Container(
                                                                                decoration: BoxDecoration(),
                                                                                alignment: AlignmentDirectional(
                                                                                    valueOrDefault<double>(
                                                                                      () {
                                                                                        if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                          return -1.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                          return 0.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                          return 0.0;
                                                                                        } else {
                                                                                          return 0.0;
                                                                                        }
                                                                                      }(),
                                                                                      0.0,
                                                                                    ),
                                                                                    0.0),
                                                                                child: Text(
                                                                                  MediaQuery.sizeOf(context).width < 480.0
                                                                                      ? '${FFLocalizations.of(context).getVariableText(
                                                                                          ptText: 'Vazão (m³/h): ',
                                                                                          enText: 'Flow (m³/h): ',
                                                                                          esText: 'Fluir (m³/h): ',
                                                                                        )}${valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.elementAtOrNull(5),
                                                                                          '...',
                                                                                        )}'
                                                                                      : valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.elementAtOrNull(5),
                                                                                          '...',
                                                                                        ),
                                                                                  textAlign: TextAlign.center,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              child: Container(
                                                                                decoration: BoxDecoration(),
                                                                                alignment: AlignmentDirectional(
                                                                                    valueOrDefault<double>(
                                                                                      () {
                                                                                        if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                          return -1.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                          return 0.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                          return 0.0;
                                                                                        } else {
                                                                                          return 0.0;
                                                                                        }
                                                                                      }(),
                                                                                      0.0,
                                                                                    ),
                                                                                    0.0),
                                                                                child: Text(
                                                                                  MediaQuery.sizeOf(context).width < 480.0
                                                                                      ? '${FFLocalizations.of(context).getVariableText(
                                                                                          ptText: 'Pressão no Fim (mca): ',
                                                                                          enText: 'Pressure at the End (mca): ',
                                                                                          esText: 'Presión al final (mca): ',
                                                                                        )}${valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.elementAtOrNull(4),
                                                                                          '...',
                                                                                        )}'
                                                                                      : valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.elementAtOrNull(4),
                                                                                          '...',
                                                                                        ),
                                                                                  textAlign: TextAlign.center,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Flexible(
                                                                              child: Container(
                                                                                decoration: BoxDecoration(),
                                                                                alignment: AlignmentDirectional(
                                                                                    valueOrDefault<double>(
                                                                                      () {
                                                                                        if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                          return -1.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                          return 0.0;
                                                                                        } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                          return 0.0;
                                                                                        } else {
                                                                                          return 0.0;
                                                                                        }
                                                                                      }(),
                                                                                      0.0,
                                                                                    ),
                                                                                    0.0),
                                                                                child: Text(
                                                                                  MediaQuery.sizeOf(context).width < 480.0
                                                                                      ? '${FFLocalizations.of(context).getVariableText(
                                                                                          ptText: 'Fator de Christiansen: ',
                                                                                          enText: 'Christiansen Factor: ',
                                                                                          esText: 'Christiansen Factor: ',
                                                                                        )}${valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.elementAtOrNull(6),
                                                                                          '...',
                                                                                        )}'
                                                                                      : valueOrDefault<String>(
                                                                                          functions
                                                                                              .perdaCargaDistrLocalizada(
                                                                                                  double.parse(_model.diametrolateralFinalEsqTextController.text),
                                                                                                  double.parse(_model.comprimentolatFinEsqTextController.text),
                                                                                                  functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                  0.0,
                                                                                                  FFAppState().vazaoEmissor,
                                                                                                  valueOrDefault<double>(
                                                                                                    containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  false,
                                                                                                  FFAppState().espacoEmissor,
                                                                                                  (double.parse(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                  FFLocalizations.of(context).languageCode)
                                                                                              ?.elementAtOrNull(6),
                                                                                          '...',
                                                                                        ),
                                                                                  textAlign: TextAlign.center,
                                                                                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                        font: GoogleFonts.inter(
                                                                                          fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                          fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                        fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                      ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ].divide((MediaQuery.sizeOf(context).width >= 480.0) ? SizedBox(width: 8.0) : SizedBox(height: 8.0)),
                                                                        ),
                                                                      ),
                                                                    ].divide(SizedBox(
                                                                        height:
                                                                            4.0)),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                FutureBuilder<
                                                    List<
                                                        ViewLinhaDistribuicaoRow>>(
                                                  future: (_model
                                                              .requestCompleter3 ??=
                                                          Completer<
                                                              List<
                                                                  ViewLinhaDistribuicaoRow>>()
                                                            ..complete(
                                                                ViewLinhaDistribuicaoTable()
                                                                    .queryRows(
                                                              queryFn: (q) => q
                                                                  .eqOrNull(
                                                                    'id_projeto',
                                                                    widget
                                                                        .paramIDProjeto,
                                                                  )
                                                                  .eqOrNull(
                                                                    'id_setor',
                                                                    widget
                                                                        .paramIDSetor,
                                                                  )
                                                                  .eqOrNull(
                                                                    'id_bloco',
                                                                    widget
                                                                        .paramIDBloco,
                                                                  )
                                                                  .order('id',
                                                                      ascending:
                                                                          true),
                                                              limit: 25,
                                                            )))
                                                      .future,
                                                  builder: (context, snapshot) {
                                                    // Customize what your widget looks like when it's loading.
                                                    if (!snapshot.hasData) {
                                                      return Center(
                                                        child: SizedBox(
                                                          width: 50.0,
                                                          height: 50.0,
                                                          child:
                                                              CircularProgressIndicator(
                                                            valueColor:
                                                                AlwaysStoppedAnimation<
                                                                    Color>(
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primary,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    List<ViewLinhaDistribuicaoRow>
                                                        formnadaViewLinhaDistribuicaoRowList =
                                                        snapshot.data!;

                                                    return Form(
                                                      key: _model.formKey2,
                                                      autovalidateMode:
                                                          AutovalidateMode
                                                              .disabled,
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.all(8.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getText(
                                                                  'dujotoze' /* Linha Distribuição */,
                                                                ),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .interTight(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .titleLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      fontSize: MediaQuery.sizeOf(context).width <
                                                                              480.0
                                                                          ? 15.0
                                                                          : 20.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                            Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                if (responsiveVisibility(
                                                                  context:
                                                                      context,
                                                                  phone: false,
                                                                ))
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .alternate,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8.0),
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                      ),
                                                                    ),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'vjazy6oe' /* Linha */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'wciywgit' /* Nº Emissores */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '7gje9mfx' /* Diâmetro (mm) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'tsabj9yi' /* Comprimento (m) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              '3wnijz1t' /* Perda Carga (mca) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'v81fph9m' /* Vazão (m³/h) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child:
                                                                              Text(
                                                                            FFLocalizations.of(context).getText(
                                                                              'sb6xk64n' /* Pressão Fim (mca) */,
                                                                            ),
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.w600,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 14.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.w600,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          width:
                                                                              55.0,
                                                                          height:
                                                                              10.0,
                                                                          decoration:
                                                                              BoxDecoration(),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 8.0)),
                                                                    ),
                                                                  ),
                                                                FutureBuilder<
                                                                    List<
                                                                        ViewLinhaDistribuicaoRow>>(
                                                                  future: (_model.requestCompleter4 ??= Completer<
                                                                          List<
                                                                              ViewLinhaDistribuicaoRow>>()
                                                                        ..complete(
                                                                            ViewLinhaDistribuicaoTable().queryRows(
                                                                          queryFn: (q) => q
                                                                              .eqOrNull(
                                                                                'id_bloco',
                                                                                widget.paramIDBloco,
                                                                              )
                                                                              .eqOrNull(
                                                                                'id_projeto',
                                                                                widget.paramIDProjeto,
                                                                              )
                                                                              .eqOrNull(
                                                                                'id_setor',
                                                                                widget.paramIDSetor,
                                                                              )
                                                                              .order('id', ascending: true),
                                                                        )))
                                                                      .future,
                                                                  builder: (context,
                                                                      snapshot) {
                                                                    // Customize what your widget looks like when it's loading.
                                                                    if (!snapshot
                                                                        .hasData) {
                                                                      return Center(
                                                                        child:
                                                                            SizedBox(
                                                                          width:
                                                                              50.0,
                                                                          height:
                                                                              50.0,
                                                                          child:
                                                                              CircularProgressIndicator(
                                                                            valueColor:
                                                                                AlwaysStoppedAnimation<Color>(
                                                                              FlutterFlowTheme.of(context).primary,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                    List<ViewLinhaDistribuicaoRow>
                                                                        listViewLinhaDistribuicaoViewLinhaDistribuicaoRowList =
                                                                        snapshot
                                                                            .data!;

                                                                    return ListView
                                                                        .separated(
                                                                      padding:
                                                                          EdgeInsets
                                                                              .zero,
                                                                      primary:
                                                                          false,
                                                                      shrinkWrap:
                                                                          true,
                                                                      scrollDirection:
                                                                          Axis.vertical,
                                                                      itemCount:
                                                                          listViewLinhaDistribuicaoViewLinhaDistribuicaoRowList
                                                                              .length,
                                                                      separatorBuilder: (_,
                                                                              __) =>
                                                                          SizedBox(
                                                                              height: 4.0),
                                                                      itemBuilder:
                                                                          (context,
                                                                              listViewLinhaDistribuicaoIndex) {
                                                                        final listViewLinhaDistribuicaoViewLinhaDistribuicaoRow =
                                                                            listViewLinhaDistribuicaoViewLinhaDistribuicaoRowList[listViewLinhaDistribuicaoIndex];
                                                                        return Builder(
                                                                          builder: (context) =>
                                                                              InkWell(
                                                                            splashColor:
                                                                                Colors.transparent,
                                                                            focusColor:
                                                                                Colors.transparent,
                                                                            hoverColor:
                                                                                Colors.transparent,
                                                                            highlightColor:
                                                                                Colors.transparent,
                                                                            onTap:
                                                                                () async {
                                                                              await showDialog(
                                                                                context: context,
                                                                                builder: (dialogContext) {
                                                                                  return Dialog(
                                                                                    elevation: 0,
                                                                                    insetPadding: EdgeInsets.zero,
                                                                                    backgroundColor: Colors.transparent,
                                                                                    alignment: AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                                    child: WebViewAware(
                                                                                      child: CpAddLinhaDistribuicaoWidget(
                                                                                        paramCadastro: false,
                                                                                        paramIDProjeto: widget.paramIDProjeto!,
                                                                                        paramIDSetor: widget.paramIDSetor!,
                                                                                        paramIDBloco: widget.paramIDBloco!,
                                                                                        paramIDLinhaDistribuicao: listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.id!,
                                                                                        paramTipoLinha: 'D',
                                                                                        paramLateralLocalizada: true,
                                                                                        paramNumEmissorBlocoLocalizada: int.tryParse(_model.txtNumeroEmissorBlocoTextController.text),
                                                                                        paramNumEmissorLaterais: 0.0,
                                                                                        paramTrechoTrecho: false,
                                                                                        paramPressaoInicio: double.parse(_model.txtPressaoEntradaTextController.text),
                                                                                      ),
                                                                                    ),
                                                                                  );
                                                                                },
                                                                              );

                                                                              safeSetState(() => _model.requestCompleter4 = null);
                                                                              await _model.waitForRequestCompleted4();
                                                                              safeSetState(() => _model.requestCompleter1 = null);
                                                                              await _model.waitForRequestCompleted1();
                                                                              safeSetState(() => _model.requestCompleter2 = null);
                                                                              await _model.waitForRequestCompleted2();
                                                                              safeSetState(() => _model.requestCompleter3 = null);
                                                                              await _model.waitForRequestCompleted3();
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              decoration: BoxDecoration(
                                                                                borderRadius: BorderRadius.circular(8.0),
                                                                                border: Border.all(
                                                                                  color: FlutterFlowTheme.of(context).alternate,
                                                                                ),
                                                                              ),
                                                                              child: Row(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                children: [
                                                                                  Flexible(
                                                                                    child: Flex(
                                                                                      direction: (MediaQuery.sizeOf(context).width >= 480.0) ? Axis.horizontal : Axis.vertical,
                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                      children: [
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? valueOrDefault<String>(
                                                                                                      '${FFLocalizations.of(context).getVariableText(
                                                                                                        ptText: 'Nome: ',
                                                                                                        enText: 'Name: ',
                                                                                                        esText: 'Nombre: ',
                                                                                                      )}${valueOrDefault<String>(
                                                                                                        listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.nome,
                                                                                                        '...',
                                                                                                      )}',
                                                                                                      '...',
                                                                                                    )
                                                                                                  : valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.nome,
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    fontSize: 14.0,
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FontWeight.w600,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Número de Emissores: ',
                                                                                                      enText: 'Number of broadcasters: ',
                                                                                                      esText: 'Número de emisores: ',
                                                                                                    )}${valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.numeroAspersores?.toString(),
                                                                                                      '...',
                                                                                                    )}'
                                                                                                  : valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.numeroAspersores?.toString(),
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Diâmetro (mm): ',
                                                                                                      enText: 'Diameter (mm): ',
                                                                                                      esText: 'Diámetro (mm): ',
                                                                                                    )}${valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.diametroTubo?.toString(),
                                                                                                      '...',
                                                                                                    )}'
                                                                                                  : valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.diametroTubo?.toString(),
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Comprimento (m): ',
                                                                                                      enText: 'Length (m): ',
                                                                                                      esText: 'Longitud (m): ',
                                                                                                    )}${valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.comprimento?.toString(),
                                                                                                      '...',
                                                                                                    )}'
                                                                                                  : valueOrDefault<String>(
                                                                                                      listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.comprimento?.toString(),
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Perda de Carga (mca): ',
                                                                                                      enText: 'Loss of load (mca): ',
                                                                                                      esText: 'Pérdida de carga (mca): ',
                                                                                                    )}${valueOrDefault<String>(
                                                                                                      formatNumber(
                                                                                                        listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.perdaCarga,
                                                                                                        formatType: FormatType.decimal,
                                                                                                        decimalType: DecimalType.periodDecimal,
                                                                                                      ),
                                                                                                      '...',
                                                                                                    )}'
                                                                                                  : valueOrDefault<String>(
                                                                                                      formatNumber(
                                                                                                        listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.perdaCarga,
                                                                                                        formatType: FormatType.decimal,
                                                                                                        decimalType: DecimalType.periodDecimal,
                                                                                                      ),
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Vazão (m³/h): ',
                                                                                                      enText: 'Flow (m³/h): ',
                                                                                                      esText: 'Fluir (m³/h): ',
                                                                                                    )}${valueOrDefault<String>(
                                                                                                      formatNumber(
                                                                                                        listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.vazao,
                                                                                                        formatType: FormatType.decimal,
                                                                                                        decimalType: DecimalType.periodDecimal,
                                                                                                      ),
                                                                                                      '...',
                                                                                                    )}'
                                                                                                  : valueOrDefault<String>(
                                                                                                      formatNumber(
                                                                                                        listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.vazao,
                                                                                                        formatType: FormatType.decimal,
                                                                                                        decimalType: DecimalType.periodDecimal,
                                                                                                      ),
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                        Flexible(
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            alignment: AlignmentDirectional(
                                                                                                valueOrDefault<double>(
                                                                                                  () {
                                                                                                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                                                                                                      return -1.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                                                                                                      return 0.0;
                                                                                                    } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                                                                                                      return 0.0;
                                                                                                    } else {
                                                                                                      return 0.0;
                                                                                                    }
                                                                                                  }(),
                                                                                                  0.0,
                                                                                                ),
                                                                                                0.0),
                                                                                            child: Text(
                                                                                              MediaQuery.sizeOf(context).width < 480.0
                                                                                                  ? '${FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Pressão no Fim (mca): ',
                                                                                                      enText: 'Pressure at the End (mca): ',
                                                                                                      esText: 'Presión al final (mca): ',
                                                                                                    )}${valueOrDefault<String>(
                                                                                                      valueOrDefault<String>(
                                                                                                                formatNumber(
                                                                                                                  listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.pressaoFimVariavel,
                                                                                                                  formatType: FormatType.decimal,
                                                                                                                  decimalType: DecimalType.commaDecimal,
                                                                                                                ),
                                                                                                                '...',
                                                                                                              ) ==
                                                                                                              '...'
                                                                                                          ? formatNumber(
                                                                                                              listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.pressaoFim,
                                                                                                              formatType: FormatType.decimal,
                                                                                                              decimalType: DecimalType.periodDecimal,
                                                                                                            )
                                                                                                          : valueOrDefault<String>(
                                                                                                              formatNumber(
                                                                                                                listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.pressaoFimVariavel,
                                                                                                                formatType: FormatType.decimal,
                                                                                                                decimalType: DecimalType.periodDecimal,
                                                                                                              ),
                                                                                                              '...',
                                                                                                            ),
                                                                                                      '...',
                                                                                                    )}'
                                                                                                  : valueOrDefault<String>(
                                                                                                      valueOrDefault<String>(
                                                                                                                formatNumber(
                                                                                                                  listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.pressaoFimVariavel,
                                                                                                                  formatType: FormatType.decimal,
                                                                                                                  decimalType: DecimalType.commaDecimal,
                                                                                                                ),
                                                                                                                '...',
                                                                                                              ) ==
                                                                                                              '...'
                                                                                                          ? formatNumber(
                                                                                                              listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.pressaoFim,
                                                                                                              formatType: FormatType.decimal,
                                                                                                              decimalType: DecimalType.periodDecimal,
                                                                                                            )
                                                                                                          : valueOrDefault<String>(
                                                                                                              formatNumber(
                                                                                                                listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.pressaoFimVariavel,
                                                                                                                formatType: FormatType.decimal,
                                                                                                                decimalType: DecimalType.periodDecimal,
                                                                                                              ),
                                                                                                              '...',
                                                                                                            ),
                                                                                                      '...',
                                                                                                    ),
                                                                                              textAlign: TextAlign.center,
                                                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                                    font: GoogleFonts.inter(
                                                                                                      fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                      fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                    ),
                                                                                                    letterSpacing: 0.0,
                                                                                                    fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                                  ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ].divide((MediaQuery.sizeOf(context).width >= 480.0) ? SizedBox(width: 8.0) : SizedBox(height: 8.0)),
                                                                                    ),
                                                                                  ),
                                                                                  Container(
                                                                                    width: 61.0,
                                                                                    decoration: BoxDecoration(
                                                                                      color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                    ),
                                                                                    child: Flex(
                                                                                      direction: (MediaQuery.sizeOf(context).width >= 480.0) ? Axis.horizontal : Axis.vertical,
                                                                                      mainAxisSize: MainAxisSize.max,
                                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                                      children: [
                                                                                        Icon(
                                                                                          Icons.edit,
                                                                                          color: FlutterFlowTheme.of(context).secondaryText,
                                                                                          size: MediaQuery.sizeOf(context).width < 480.0 ? 30.0 : 24.0,
                                                                                        ),
                                                                                        InkWell(
                                                                                          splashColor: Colors.transparent,
                                                                                          focusColor: Colors.transparent,
                                                                                          hoverColor: Colors.transparent,
                                                                                          highlightColor: Colors.transparent,
                                                                                          onTap: () async {
                                                                                            if (listViewLinhaDistribuicaoIndex < ((containerCalcularSetorViewQuantLinhasDistrRow!.quantLinhas!) - 1)) {
                                                                                              await showDialog(
                                                                                                context: context,
                                                                                                builder: (alertDialogContext) {
                                                                                                  return WebViewAware(
                                                                                                    child: AlertDialog(
                                                                                                      title: Text(FFLocalizations.of(context).getVariableText(
                                                                                                        ptText: 'Atenção!',
                                                                                                        enText: 'Attention!',
                                                                                                        esText: '¡Atención!',
                                                                                                      )),
                                                                                                      content: Text(FFLocalizations.of(context).getVariableText(
                                                                                                        ptText: 'Só pode excluir o último trecho.',
                                                                                                        enText: 'You can only delete the last segment.',
                                                                                                        esText: 'Solo se puede eliminar el último segmento.',
                                                                                                      )),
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
                                                                                              return;
                                                                                            }
                                                                                            var confirmDialogResponse = await showDialog<bool>(
                                                                                                  context: context,
                                                                                                  builder: (alertDialogContext) {
                                                                                                    return WebViewAware(
                                                                                                      child: AlertDialog(
                                                                                                        title: Text(FFLocalizations.of(context).getVariableText(
                                                                                                          ptText: 'Atenção!',
                                                                                                          enText: 'Attention!',
                                                                                                          esText: '¡Atención!',
                                                                                                        )),
                                                                                                        content: Text('${FFLocalizations.of(context).getVariableText(
                                                                                                          ptText: 'Deseja excluir o trecho ',
                                                                                                          enText: 'Do you want to delete the segment ',
                                                                                                          esText: '¿Desea eliminar el segmento ',
                                                                                                        )}?'),
                                                                                                        actions: [
                                                                                                          TextButton(
                                                                                                            onPressed: () => Navigator.pop(alertDialogContext, false),
                                                                                                            child: Text(FFLocalizations.of(context).getVariableText(
                                                                                                              ptText: 'Não',
                                                                                                              enText: 'No',
                                                                                                              esText: 'No',
                                                                                                            )),
                                                                                                          ),
                                                                                                          TextButton(
                                                                                                            onPressed: () => Navigator.pop(alertDialogContext, true),
                                                                                                            child: Text(FFLocalizations.of(context).getVariableText(
                                                                                                              ptText: 'Sim',
                                                                                                              enText: 'Yes',
                                                                                                              esText: 'Sí',
                                                                                                            )),
                                                                                                          ),
                                                                                                        ],
                                                                                                      ),
                                                                                                    );
                                                                                                  },
                                                                                                ) ??
                                                                                                false;
                                                                                            if (confirmDialogResponse) {
                                                                                              await TblLinhaDistribuicaoTable().delete(
                                                                                                matchingRows: (rows) => rows.eqOrNull(
                                                                                                  'id',
                                                                                                  listViewLinhaDistribuicaoViewLinhaDistribuicaoRow.id,
                                                                                                ),
                                                                                              );
                                                                                              await _model.acAtualizarTotais(context);
                                                                                              safeSetState(() => _model.requestCompleter4 = null);
                                                                                              await _model.waitForRequestCompleted4();
                                                                                              safeSetState(() => _model.requestCompleter1 = null);
                                                                                              await _model.waitForRequestCompleted1();
                                                                                              safeSetState(() => _model.requestCompleter2 = null);
                                                                                              await _model.waitForRequestCompleted2();
                                                                                              safeSetState(() => _model.requestCompleter3 = null);
                                                                                              await _model.waitForRequestCompleted3();
                                                                                              ScaffoldMessenger.of(context).clearSnackBars();
                                                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                                                SnackBar(
                                                                                                  content: Text(
                                                                                                    FFLocalizations.of(context).getVariableText(
                                                                                                      ptText: 'Trecho excluído com sucesso...',
                                                                                                      enText: 'Segment deleted successfully...',
                                                                                                      esText: 'Segmento eliminado con éxito...',
                                                                                                    ),
                                                                                                    style: TextStyle(
                                                                                                      color: FlutterFlowTheme.of(context).primaryText,
                                                                                                    ),
                                                                                                  ),
                                                                                                  duration: Duration(milliseconds: 2000),
                                                                                                  backgroundColor: FlutterFlowTheme.of(context).secondary,
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          },
                                                                                          child: Icon(
                                                                                            Icons.delete_forever_outlined,
                                                                                            color: FlutterFlowTheme.of(context).error,
                                                                                            size: MediaQuery.sizeOf(context).width < 480.0 ? 30.0 : 24.0,
                                                                                          ),
                                                                                        ),
                                                                                      ].divide((MediaQuery.sizeOf(context).width >= 480.0) ? SizedBox(width: 8.0) : SizedBox(height: 8.0)),
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    );
                                                                  },
                                                                ),
                                                                if (((_model.comprimentolatFinDirTextController.text != '') && (_model.desnivelLatFinalDirTextController.text != '') && (_model.diametrolateralFinalDTextController.text != '')) ||
                                                                    ((_model.comprimentolatFinEsqTextController.text != '') &&
                                                                        (_model.desnivelLatFinalEsqTextController.text !=
                                                                                '') &&
                                                                        (_model.diametrolateralFinalEsqTextController.text !=
                                                                                '')) ||
                                                                    ((_model.comprimentolatIniDirTextController.text != '') &&
                                                                        (_model.desnivellateralIniDirTextController.text !=
                                                                                '') &&
                                                                        (_model.diametrolateralInicioDirTextController.text !=
                                                                                '')) ||
                                                                    ((_model.comprimentolatIniEsqTextController.text != '') &&
                                                                        (_model.desnivellateralInicioEsqTextController.text !=
                                                                                '') &&
                                                                        (_model.diametrolateralInicioEsqTextController.text !=
                                                                                '')))
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            10.0,
                                                                            0.0,
                                                                            0.0),
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        if ((functions.caConverterStringPDouble(formatNumber(
                                                                                      functions.variacaoCalculada(
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralInicioDirTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    0.0,
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralInicioEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    0.0,
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralFinalDTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    valueOrDefault<double>(
                                                                                                      containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralFinalEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    valueOrDefault<double>(
                                                                                                      containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          valueOrDefault<double>(
                                                                                            double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                            0.0,
                                                                                          ),
                                                                                          formnadaViewLinhaDistribuicaoRowList.toList()),
                                                                                      formatType: FormatType.decimal,
                                                                                      decimalType: DecimalType.periodDecimal,
                                                                                    )) ??
                                                                                    0) >
                                                                                (double.tryParse(_model.txtVariacaoMaxTextController.text) ?? 0)
                                                                            ? false
                                                                            : true)
                                                                          Icon(
                                                                            Icons.check_rounded,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).success,
                                                                            size:
                                                                                24.0,
                                                                          ),
                                                                        if ((functions.caConverterStringPDouble(formatNumber(
                                                                                      functions.variacaoCalculada(
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralInicioDirTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    0.0,
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralInicioEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    0.0,
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralFinalDTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    valueOrDefault<double>(
                                                                                                      containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                            functions
                                                                                                .perdaCargaDistrLocalizada(
                                                                                                    functions.caConverterStringPDouble(_model.diametrolateralFinalEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text),
                                                                                                    functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                    0.0,
                                                                                                    FFAppState().vazaoEmissor,
                                                                                                    valueOrDefault<double>(
                                                                                                      containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    valueOrDefault<double>(
                                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                      0.0,
                                                                                                    ),
                                                                                                    false,
                                                                                                    FFAppState().espacoEmissor,
                                                                                                    (functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                    FFLocalizations.of(context).languageCode)
                                                                                                ?.elementAtOrNull(4),
                                                                                            '...',
                                                                                          )),
                                                                                          valueOrDefault<double>(
                                                                                            double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                            0.0,
                                                                                          ),
                                                                                          formnadaViewLinhaDistribuicaoRowList.toList()),
                                                                                      formatType: FormatType.decimal,
                                                                                      decimalType: DecimalType.periodDecimal,
                                                                                    )) ??
                                                                                    0) >
                                                                                (double.tryParse(_model.txtVariacaoMaxTextController.text) ?? 0)
                                                                            ? true
                                                                            : false)
                                                                          Icon(
                                                                            Icons.clear,
                                                                            color:
                                                                                FlutterFlowTheme.of(context).error,
                                                                            size:
                                                                                24.0,
                                                                          ),
                                                                        if (responsiveVisibility(
                                                                          context:
                                                                              context,
                                                                          phone:
                                                                              false,
                                                                          tablet:
                                                                              false,
                                                                          tabletLandscape:
                                                                              false,
                                                                          desktop:
                                                                              false,
                                                                        ))
                                                                          Text(
                                                                            'Total Linhas Distribuição: ${valueOrDefault<String>(
                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.quantLinhas?.toString(),
                                                                              '0',
                                                                            )}',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 18.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        if (responsiveVisibility(
                                                                          context:
                                                                              context,
                                                                          phone:
                                                                              false,
                                                                          tablet:
                                                                              false,
                                                                          tabletLandscape:
                                                                              false,
                                                                          desktop:
                                                                              false,
                                                                        ))
                                                                          Text(
                                                                            'Total da perda de carga: ${valueOrDefault<String>(
                                                                              formatNumber(
                                                                                containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                formatType: FormatType.decimal,
                                                                                decimalType: DecimalType.commaDecimal,
                                                                              ),
                                                                              '0',
                                                                            )}',
                                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                  font: GoogleFonts.inter(
                                                                                    fontWeight: FontWeight.bold,
                                                                                    fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                  ),
                                                                                  fontSize: 18.0,
                                                                                  letterSpacing: 0.0,
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                          ),
                                                                        Text(
                                                                          '${(functions.caConverterStringPDouble(formatNumber(
                                                                                functions.variacaoCalculada(
                                                                                    functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              functions.caConverterStringPDouble(_model.diametrolateralInicioDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(4),
                                                                                      '...',
                                                                                    )),
                                                                                    functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              functions.caConverterStringPDouble(_model.diametrolateralInicioEsqTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              0.0,
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(4),
                                                                                      '...',
                                                                                    )),
                                                                                    functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              functions.caConverterStringPDouble(_model.diametrolateralFinalDTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              valueOrDefault<double>(
                                                                                                containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                0.0,
                                                                                              ),
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(4),
                                                                                      '...',
                                                                                    )),
                                                                                    functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                      functions
                                                                                          .perdaCargaDistrLocalizada(
                                                                                              functions.caConverterStringPDouble(_model.diametrolateralFinalEsqTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text),
                                                                                              functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                              0.0,
                                                                                              FFAppState().vazaoEmissor,
                                                                                              valueOrDefault<double>(
                                                                                                containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                0.0,
                                                                                              ),
                                                                                              valueOrDefault<double>(
                                                                                                double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                0.0,
                                                                                              ),
                                                                                              false,
                                                                                              FFAppState().espacoEmissor,
                                                                                              (functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                              FFLocalizations.of(context).languageCode)
                                                                                          ?.elementAtOrNull(4),
                                                                                      '...',
                                                                                    )),
                                                                                    valueOrDefault<double>(
                                                                                      double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                      0.0,
                                                                                    ),
                                                                                    formnadaViewLinhaDistribuicaoRowList.toList()),
                                                                                formatType: FormatType.decimal,
                                                                                decimalType: DecimalType.periodDecimal,
                                                                              )) ?? 0) > (valueOrDefault<double>(
                                                                                double.tryParse(_model.txtVariacaoMaxTextController.text),
                                                                                0.0,
                                                                              ) ?? 0) ? FFLocalizations.of(context).getVariableText(
                                                                              ptText: 'Variação  Acima do Permitido (mca): ',
                                                                              enText: 'Variation Above Allowed (mca): ',
                                                                              esText: 'Variación por encima permitida (mca): ',
                                                                            ) : FFLocalizations.of(context).getVariableText(
                                                                              ptText: 'Variação de Pressão no Bloco (mca): ',
                                                                              enText: 'Block Pressure Variation (mca): ',
                                                                              esText: 'Variación de presión del bloque (mca): ',
                                                                            )}${formatNumber(
                                                                            functions.variacaoCalculada(
                                                                                functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                  functions
                                                                                      .perdaCargaDistrLocalizada(
                                                                                          functions.caConverterStringPDouble(_model.diametrolateralInicioDirTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                          0.0,
                                                                                          FFAppState().vazaoEmissor,
                                                                                          0.0,
                                                                                          valueOrDefault<double>(
                                                                                            double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                            0.0,
                                                                                          ),
                                                                                          false,
                                                                                          FFAppState().espacoEmissor,
                                                                                          (functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                          FFLocalizations.of(context).languageCode)
                                                                                      ?.elementAtOrNull(4),
                                                                                  '...',
                                                                                )),
                                                                                functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                  functions
                                                                                      .perdaCargaDistrLocalizada(
                                                                                          functions.caConverterStringPDouble(_model.diametrolateralInicioEsqTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                          0.0,
                                                                                          FFAppState().vazaoEmissor,
                                                                                          0.0,
                                                                                          valueOrDefault<double>(
                                                                                            double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                            0.0,
                                                                                          ),
                                                                                          false,
                                                                                          FFAppState().espacoEmissor,
                                                                                          (functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                          FFLocalizations.of(context).languageCode)
                                                                                      ?.elementAtOrNull(4),
                                                                                  '...',
                                                                                )),
                                                                                functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                  functions
                                                                                      .perdaCargaDistrLocalizada(
                                                                                          functions.caConverterStringPDouble(_model.diametrolateralFinalDTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                          0.0,
                                                                                          FFAppState().vazaoEmissor,
                                                                                          valueOrDefault<double>(
                                                                                            containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                            0.0,
                                                                                          ),
                                                                                          valueOrDefault<double>(
                                                                                            double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                            0.0,
                                                                                          ),
                                                                                          false,
                                                                                          FFAppState().espacoEmissor,
                                                                                          (functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                          FFLocalizations.of(context).languageCode)
                                                                                      ?.elementAtOrNull(4),
                                                                                  '...',
                                                                                )),
                                                                                functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                  functions
                                                                                      .perdaCargaDistrLocalizada(
                                                                                          functions.caConverterStringPDouble(_model.diametrolateralFinalEsqTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text),
                                                                                          functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                          0.0,
                                                                                          FFAppState().vazaoEmissor,
                                                                                          valueOrDefault<double>(
                                                                                            containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                            0.0,
                                                                                          ),
                                                                                          valueOrDefault<double>(
                                                                                            double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                            0.0,
                                                                                          ),
                                                                                          false,
                                                                                          FFAppState().espacoEmissor,
                                                                                          (functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                          FFLocalizations.of(context).languageCode)
                                                                                      ?.elementAtOrNull(4),
                                                                                  '...',
                                                                                )),
                                                                                valueOrDefault<double>(
                                                                                  double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                  0.0,
                                                                                ),
                                                                                formnadaViewLinhaDistribuicaoRowList.toList()),
                                                                            formatType:
                                                                                FormatType.decimal,
                                                                            decimalType:
                                                                                DecimalType.periodDecimal,
                                                                          )}',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FontWeight.bold,
                                                                                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                                ),
                                                                                color: (functions.caConverterStringPDouble(formatNumber(
                                                                                              functions.variacaoCalculada(
                                                                                                  functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                                    functions
                                                                                                        .perdaCargaDistrLocalizada(
                                                                                                            functions.caConverterStringPDouble(_model.diametrolateralInicioDirTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.desnivellateralIniDirTextController.text),
                                                                                                            0.0,
                                                                                                            FFAppState().vazaoEmissor,
                                                                                                            0.0,
                                                                                                            valueOrDefault<double>(
                                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                              0.0,
                                                                                                            ),
                                                                                                            false,
                                                                                                            FFAppState().espacoEmissor,
                                                                                                            (functions.caConverterStringPDouble(_model.comprimentolatIniDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                            FFLocalizations.of(context).languageCode)
                                                                                                        ?.elementAtOrNull(4),
                                                                                                    '...',
                                                                                                  )),
                                                                                                  functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                                    functions
                                                                                                        .perdaCargaDistrLocalizada(
                                                                                                            functions.caConverterStringPDouble(_model.diametrolateralInicioEsqTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.desnivellateralInicioEsqTextController.text),
                                                                                                            0.0,
                                                                                                            FFAppState().vazaoEmissor,
                                                                                                            0.0,
                                                                                                            valueOrDefault<double>(
                                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                              0.0,
                                                                                                            ),
                                                                                                            false,
                                                                                                            FFAppState().espacoEmissor,
                                                                                                            (functions.caConverterStringPDouble(_model.comprimentolatIniEsqTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)),
                                                                                                            FFLocalizations.of(context).languageCode)
                                                                                                        ?.elementAtOrNull(4),
                                                                                                    '...',
                                                                                                  )),
                                                                                                  functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                                    functions
                                                                                                        .perdaCargaDistrLocalizada(
                                                                                                            functions.caConverterStringPDouble(_model.diametrolateralFinalDTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalDirTextController.text),
                                                                                                            0.0,
                                                                                                            FFAppState().vazaoEmissor,
                                                                                                            valueOrDefault<double>(
                                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                              0.0,
                                                                                                            ),
                                                                                                            valueOrDefault<double>(
                                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                              0.0,
                                                                                                            ),
                                                                                                            false,
                                                                                                            FFAppState().espacoEmissor,
                                                                                                            (functions.caConverterStringPDouble(_model.comprimentolatFinDirTextController.text) / FFAppState().espacoEmissor),
                                                                                                            FFLocalizations.of(context).languageCode)
                                                                                                        ?.elementAtOrNull(4),
                                                                                                    '...',
                                                                                                  )),
                                                                                                  functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                                    functions
                                                                                                        .perdaCargaDistrLocalizada(
                                                                                                            functions.caConverterStringPDouble(_model.diametrolateralFinalEsqTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text),
                                                                                                            functions.caConverterStringPDouble(_model.desnivelLatFinalEsqTextController.text),
                                                                                                            0.0,
                                                                                                            FFAppState().vazaoEmissor,
                                                                                                            valueOrDefault<double>(
                                                                                                              containerCalcularSetorViewQuantLinhasDistrRow?.totalPerdaCarga,
                                                                                                              0.0,
                                                                                                            ),
                                                                                                            valueOrDefault<double>(
                                                                                                              double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                              0.0,
                                                                                                            ),
                                                                                                            false,
                                                                                                            FFAppState().espacoEmissor,
                                                                                                            (functions.caConverterStringPDouble(_model.comprimentolatFinEsqTextController.text) / FFAppState().espacoEmissor),
                                                                                                            FFLocalizations.of(context).languageCode)
                                                                                                        ?.elementAtOrNull(4),
                                                                                                    '...',
                                                                                                  )),
                                                                                                  valueOrDefault<double>(
                                                                                                    double.tryParse(_model.txtPressaoEntradaTextController.text),
                                                                                                    0.0,
                                                                                                  ),
                                                                                                  formnadaViewLinhaDistribuicaoRowList.toList()),
                                                                                              formatType: FormatType.decimal,
                                                                                              decimalType: DecimalType.periodDecimal,
                                                                                            )) ??
                                                                                            0) >
                                                                                        (valueOrDefault<double>(
                                                                                              double.tryParse(_model.txtVariacaoMaxTextController.text),
                                                                                              0.0,
                                                                                            ) ??
                                                                                            0)
                                                                                    ? FlutterFlowTheme.of(context).error
                                                                                    : FlutterFlowTheme.of(context).primaryText,
                                                                                fontSize: MediaQuery.sizeOf(context).width < 480.0 ? 14.0 : 16.0,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 5.0)),
                                                                    ),
                                                                  ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 8.0, 0.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () async {
                                                      if (_model.formKey1
                                                                  .currentState ==
                                                              null ||
                                                          !_model.formKey1
                                                              .currentState!
                                                              .validate()) {
                                                        return;
                                                      }
                                                      if (_model
                                                          .checkboxAssimetricaValue!) {
                                                        if (_model.formKey4
                                                                    .currentState ==
                                                                null ||
                                                            !_model.formKey4
                                                                .currentState!
                                                                .validate()) {
                                                          return;
                                                        }
                                                      }
                                                      if (_model.formKey3
                                                                  .currentState ==
                                                              null ||
                                                          !_model.formKey3
                                                              .currentState!
                                                              .validate()) {
                                                        return;
                                                      }
                                                      _model.queryPerdaAcumDist =
                                                          await ViewPerdaAcumLinhasDistrTable()
                                                              .queryRows(
                                                        queryFn: (q) => q
                                                            .eqOrNull(
                                                              'id_projeto',
                                                              widget
                                                                  .paramIDProjeto,
                                                            )
                                                            .eqOrNull(
                                                              'id_setor',
                                                              widget
                                                                  .paramIDSetor,
                                                            )
                                                            .eqOrNull(
                                                              'id_bloco',
                                                              widget
                                                                  .paramIDBloco,
                                                            ),
                                                      );
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        enableDrag: false,
                                                        context: context,
                                                        builder: (context) {
                                                          return WebViewAware(
                                                            child: Padding(
                                                              padding: MediaQuery
                                                                  .viewInsetsOf(
                                                                      context),
                                                              child:
                                                                  CpAddLinhaDistribuicaoWidget(
                                                                paramCadastro:
                                                                    true,
                                                                paramIDProjeto:
                                                                    widget
                                                                        .paramIDProjeto!,
                                                                paramIDSetor:
                                                                    widget
                                                                        .paramIDSetor!,
                                                                paramIDBloco:
                                                                    widget
                                                                        .paramIDBloco!,
                                                                paramIDLinhaDistribuicao:
                                                                    0,
                                                                paramTipoLinha:
                                                                    'D',
                                                                paramLateralLocalizada:
                                                                    true,
                                                                paramTrechoTrecho:
                                                                    false,
                                                                paramPressaoInicio:
                                                                    valueOrDefault<
                                                                        double>(
                                                                  double.tryParse(
                                                                      _model
                                                                          .txtPressaoEntradaTextController
                                                                          .text),
                                                                  0.0,
                                                                ),
                                                                paramNumEmissorBlocoLocalizada:
                                                                    int.tryParse(_model
                                                                        .txtNumeroEmissorBlocoTextController
                                                                        .text),
                                                                paramNumEmissorLaterais:
                                                                    (() {
                                                                              if (_model.checkboxSimetricaValue!) {
                                                                                return functions.caConverterStringPDouble(valueOrDefault<String>(
                                                                                  functions.perdaCargaDistrLocalizada(double.parse(_model.diametrolateralFinalDTextController.text), double.parse(_model.comprimentolatFinDirTextController.text), double.parse(_model.desnivelLatFinalDirTextController.text), 0.0, FFAppState().vazaoEmissor, 0.0, double.parse(_model.txtPressaoEntradaTextController.text), false, FFAppState().espacoEmissor, (double.parse(_model.comprimentolatFinDirTextController.text) / double.parse(_model.txtEspEmissoresTextController.text)), FFLocalizations.of(context).languageCode)?.lastOrNull,
                                                                                  '...',
                                                                                ));
                                                                              } else if (_model.checkboxAssimetricaValue!) {
                                                                                return functions.caConverterStringPDouble(functions.calcularEmissorLoca(int.parse(_model.txtNumeroEmissorBlocoTextController.text), FFAppState().espacoEmissor, FFAppState().espacoLaterais, _model.queryPerdaAcumDist?.lastOrNull?.comprimentoAcumulado == null ? 0.0 : _model.queryPerdaAcumDist!.lastOrNull!.comprimentoAcumulado!, double.tryParse(_model.comprimentolatIniDirTextController.text), double.tryParse(_model.comprimentolatIniEsqTextController.text), double.tryParse(_model.comprimentolatFinDirTextController.text), double.tryParse(_model.comprimentolatFinEsqTextController.text), _model.checkboxDeslocamentoValue == true ? true : false)!.toString());
                                                                              } else {
                                                                                return 0.0;
                                                                              }
                                                                            }() ??
                                                                            0) *
                                                                        valueOrDefault<
                                                                            double>(
                                                                          () {
                                                                            if (_model.checkboxSimetricaValue!) {
                                                                              return _model.countControllerNumLadosValue?.toDouble();
                                                                            } else if (_model.checkboxAssimetricaValue!) {
                                                                              return 1.0;
                                                                            } else {
                                                                              return 0.0;
                                                                            }
                                                                          }(),
                                                                          0.0,
                                                                        ),
                                                                tipoBlocoLoc:
                                                                    _model.checkboxSimetricaValue ==
                                                                        true,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(() {}));

                                                      await _model
                                                          .acAtualizarTotais(
                                                              context);
                                                      safeSetState(() => _model
                                                              .requestCompleter4 =
                                                          null);
                                                      await _model
                                                          .waitForRequestCompleted4();
                                                      safeSetState(() => _model
                                                              .requestCompleter1 =
                                                          null);
                                                      await _model
                                                          .waitForRequestCompleted1();
                                                      safeSetState(() => _model
                                                              .requestCompleter2 =
                                                          null);
                                                      await _model
                                                          .waitForRequestCompleted2();
                                                      safeSetState(() => _model
                                                              .requestCompleter3 =
                                                          null);
                                                      await _model
                                                          .waitForRequestCompleted3();

                                                      safeSetState(() {});
                                                    },
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      'ompaaz6v' /* Novo Trecho Distribuição */,
                                                    ),
                                                    icon: Icon(
                                                      Icons.add,
                                                      size: 15.0,
                                                    ),
                                                    options: FFButtonOptions(
                                                      width: 250.0,
                                                      height: 40.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .interTight(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .white,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                              ),
                                                      elevation: 0.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 10.0,
                                                                0.0, 10.0),
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        if ((containerCalcularSetorViewQuantLinhasDistrRow
                                                                    ?.quantLinhas ==
                                                                null) ||
                                                            (containerCalcularSetorViewQuantLinhasDistrRow
                                                                    ?.quantLinhas ==
                                                                0)) {
                                                          await showDialog(
                                                            context: context,
                                                            builder:
                                                                (alertDialogContext) {
                                                              return WebViewAware(
                                                                child:
                                                                    AlertDialog(
                                                                  title: Text(
                                                                      'Atenção!'),
                                                                  content: Text(
                                                                      'Insira pelo menos uma linha de distribuição.'),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed:
                                                                          () =>
                                                                              Navigator.pop(alertDialogContext),
                                                                      child: Text(
                                                                          'Ok'),
                                                                    ),
                                                                  ],
                                                                ),
                                                              );
                                                            },
                                                          );
                                                          return;
                                                        }
                                                        if (widget
                                                            .paramCadastrando!) {
                                                          await TblLinhaLateralTable()
                                                              .insert({
                                                            'user_id':
                                                                currentUserUid,
                                                            'id_profissional':
                                                                FFAppState()
                                                                    .varIDProfissionalLogado,
                                                            'id_projeto': widget
                                                                .paramIDProjeto,
                                                            'situacao': true,
                                                            'id_setor': widget
                                                                .paramIDSetor,
                                                            'id_bloco': widget
                                                                .paramIDBloco,
                                                            'comprimento_total':
                                                                double.tryParse(
                                                                    _model
                                                                        .comprimentolatFinDirTextController
                                                                        .text),
                                                            'desnivel': double
                                                                .tryParse(_model
                                                                    .desnivellateralIniDirTextController
                                                                    .text),
                                                            'comprimento1': double
                                                                .tryParse(_model
                                                                    .comprimentolatIniDirTextController
                                                                    .text),
                                                            'comprimento2': double
                                                                .tryParse(_model
                                                                    .comprimentolatFinDirTextController
                                                                    .text),
                                                            'tubo1': _model
                                                                .diametrolateralInicioDirTextController
                                                                .text,
                                                            'tubo2': _model
                                                                .diametrolateralFinalDTextController
                                                                .text,
                                                            'numero_emissor_bloco':
                                                                int.tryParse(_model
                                                                    .txtNumeroEmissorBlocoTextController
                                                                    .text),
                                                            'numero_lados': _model
                                                                .countControllerNumLadosValue,
                                                            'desnivel_final':
                                                                double.tryParse(
                                                                    _model
                                                                        .desnivelLatFinalDirTextController
                                                                        .text),
                                                            'desn_ini_esq': double
                                                                .tryParse(_model
                                                                    .desnivellateralInicioEsqTextController
                                                                    .text),
                                                            'desn_fin_esq': double
                                                                .tryParse(_model
                                                                    .desnivelLatFinalEsqTextController
                                                                    .text),
                                                            'tubo_ini_esq': _model
                                                                .diametrolateralInicioEsqTextController
                                                                .text,
                                                            'tubo_fin_esq': _model
                                                                .diametrolateralFinalEsqTextController
                                                                .text,
                                                            'comp_ini_esq': double
                                                                .tryParse(_model
                                                                    .comprimentolatIniEsqTextController
                                                                    .text),
                                                            'comp_fin_esq': double
                                                                .tryParse(_model
                                                                    .comprimentolatFinEsqTextController
                                                                    .text),
                                                            'tipo_area': () {
                                                              if (_model
                                                                  .checkboxSimetricaValue!) {
                                                                return 1;
                                                              } else if (_model
                                                                  .checkboxAssimetricaValue!) {
                                                                return 2;
                                                              } else {
                                                                return 3;
                                                              }
                                                            }(),
                                                            'deslocamento_lateral':
                                                                (_model.checkboxDeslocamentoValue !=
                                                                            null) &&
                                                                        (_model.checkboxDeslocamentoValue ==
                                                                            true)
                                                                    ? 1
                                                                    : 2,
                                                          });
                                                        } else {
                                                          await TblLinhaLateralTable()
                                                              .update(
                                                            data: {
                                                              'situacao': true,
                                                              'comprimento_total':
                                                                  double.tryParse(
                                                                      _model
                                                                          .comprimentolatFinDirTextController
                                                                          .text),
                                                              'desnivel': double
                                                                  .tryParse(_model
                                                                      .desnivellateralIniDirTextController
                                                                      .text),
                                                              'comprimento1': double
                                                                  .tryParse(_model
                                                                      .comprimentolatIniDirTextController
                                                                      .text),
                                                              'comprimento2': double
                                                                  .tryParse(_model
                                                                      .comprimentolatFinDirTextController
                                                                      .text),
                                                              'tubo1': _model
                                                                  .diametrolateralInicioDirTextController
                                                                  .text,
                                                              'tubo2': _model
                                                                  .diametrolateralFinalDTextController
                                                                  .text,
                                                              'desnivel_final':
                                                                  double.tryParse(
                                                                      _model
                                                                          .desnivelLatFinalDirTextController
                                                                          .text),
                                                              'numero_emissor_bloco':
                                                                  int.tryParse(_model
                                                                      .txtNumeroEmissorBlocoTextController
                                                                      .text),
                                                              'numero_lados': _model
                                                                  .countControllerNumLadosValue,
                                                              'tubo_ini_esq': _model
                                                                  .diametrolateralInicioEsqTextController
                                                                  .text,
                                                              'tubo_fin_esq': _model
                                                                  .diametrolateralFinalEsqTextController
                                                                  .text,
                                                              'comp_ini_esq': double
                                                                  .tryParse(_model
                                                                      .comprimentolatIniEsqTextController
                                                                      .text),
                                                              'comp_fin_esq': double
                                                                  .tryParse(_model
                                                                      .comprimentolatFinEsqTextController
                                                                      .text),
                                                              'desn_ini_esq': double
                                                                  .tryParse(_model
                                                                      .desnivellateralInicioEsqTextController
                                                                      .text),
                                                              'desn_fin_esq': double
                                                                  .tryParse(_model
                                                                      .desnivelLatFinalEsqTextController
                                                                      .text),
                                                              'tipo_area': () {
                                                                if (_model
                                                                    .checkboxSimetricaValue!) {
                                                                  return 1;
                                                                } else if (_model
                                                                    .checkboxAssimetricaValue!) {
                                                                  return 2;
                                                                } else {
                                                                  return 3;
                                                                }
                                                              }(),
                                                              'deslocamento_lateral':
                                                                  (_model.checkboxDeslocamentoValue !=
                                                                              null) &&
                                                                          (_model.checkboxDeslocamentoValue ==
                                                                              true)
                                                                      ? 1
                                                                      : 2,
                                                            },
                                                            matchingRows:
                                                                (rows) => rows
                                                                    .eqOrNull(
                                                                      'id_projeto',
                                                                      widget
                                                                          .paramIDProjeto,
                                                                    )
                                                                    .eqOrNull(
                                                                      'id_setor',
                                                                      widget
                                                                          .paramIDSetor,
                                                                    )
                                                                    .eqOrNull(
                                                                      'id_bloco',
                                                                      widget
                                                                          .paramIDBloco,
                                                                    ),
                                                          );
                                                        }

                                                        await _model
                                                            .acAtualizarTotais(
                                                                context);
                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .getVariableText(
                                                                ptText:
                                                                    'Salvo com sucesso...',
                                                                enText:
                                                                    'Saved successfully...',
                                                                esText:
                                                                    'Guardado con éxito...',
                                                              ),
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    4000),
                                                            backgroundColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondary,
                                                          ),
                                                        );
                                                        context.safePop();
                                                      },
                                                      text: FFLocalizations.of(
                                                              context)
                                                          .getText(
                                                        'iit28auu' /* Salvar  Bloco */,
                                                      ),
                                                      icon: Icon(
                                                        Icons.check_sharp,
                                                        size: 15.0,
                                                      ),
                                                      options: FFButtonOptions(
                                                        width: 250.0,
                                                        height: 40.0,
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                        elevation: 0.0,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.0),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
