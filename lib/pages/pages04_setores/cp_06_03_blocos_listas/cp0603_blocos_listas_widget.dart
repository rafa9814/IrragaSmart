import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/pages04_setores/cp_linha_distribuicao_asperssao/cp_linha_distribuicao_asperssao_widget.dart';
import '/pages/pages04_setores/cp_linha_lateral_trecho_trecho/cp_linha_lateral_trecho_trecho_widget.dart';
import '/pages/pages04_setores/pages_localizada/cp_linha_lateral_localizada/cp_linha_lateral_localizada_widget.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cp0603_blocos_listas_model.dart';
export 'cp0603_blocos_listas_model.dart';

class Cp0603BlocosListasWidget extends StatefulWidget {
  const Cp0603BlocosListasWidget({
    super.key,
    required this.paramIDProjeto,
    required this.paramIDSetor,
    required this.paramNomeSetor,
  });

  final int? paramIDProjeto;
  final int? paramIDSetor;
  final String? paramNomeSetor;

  @override
  State<Cp0603BlocosListasWidget> createState() =>
      _Cp0603BlocosListasWidgetState();
}

class _Cp0603BlocosListasWidgetState extends State<Cp0603BlocosListasWidget> {
  late Cp0603BlocosListasModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Cp0603BlocosListasModel());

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
        height: 800.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: FutureBuilder<List<ViewQuantBlocosRow>>(
          future: (_model.requestCompleter2 ??=
                  Completer<List<ViewQuantBlocosRow>>()
                    ..complete(ViewQuantBlocosTable().querySingleRow(
                      queryFn: (q) => q
                          .eqOrNull(
                            'id_projeto',
                            widget.paramIDProjeto,
                          )
                          .eqOrNull(
                            'id_setor',
                            widget.paramIDSetor,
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
            List<ViewQuantBlocosRow> stackViewQuantBlocosRowList =
                snapshot.data!;

            final stackViewQuantBlocosRow =
                stackViewQuantBlocosRowList.isNotEmpty
                    ? stackViewQuantBlocosRowList.first
                    : null;

            return Stack(
              alignment: AlignmentDirectional(0.0, 1.0),
              children: [
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(12.0, 55.0, 12.0, 0.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if (responsiveVisibility(
                            context: context,
                            phone: false,
                          ))
                            Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  borderRadius: BorderRadius.circular(8.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        FFLocalizations.of(context).getText(
                                          'v4zxgb39' /* Nome */,
                                        ),
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                    if ((FFAppState().varTipoIrrigacao == 2) ||
                                        (FFAppState().varTipoIrrigacao == 3))
                                      Expanded(
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            'nb7frfvx' /* Pressão Entrada (mca) */,
                                          ),
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    if ((FFAppState().varTipoIrrigacao == 2) ||
                                        (FFAppState().varTipoIrrigacao == 3))
                                      Expanded(
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            'o413atcm' /* Pressão Fim (mca) */,
                                          ),
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    if ((FFAppState().varTipoIrrigacao == 2) ||
                                        (FFAppState().varTipoIrrigacao == 3))
                                      Expanded(
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            'cdge9ylv' /* Variação Bloco (mca) */,
                                          ),
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    Expanded(
                                      child: Text(
                                        FFLocalizations.of(context).getText(
                                          '8qp60vxf' /* Quantidade Trechos */,
                                        ),
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      width: 70.0,
                                      height: 10.0,
                                      decoration: BoxDecoration(),
                                    ),
                                  ].divide(SizedBox(width: 8.0)),
                                ),
                              ),
                            ),
                          Align(
                            alignment: AlignmentDirectional(0.0, -1.0),
                            child: FutureBuilder<List<ViewListaBlocosRow>>(
                              future: (_model.requestCompleter1 ??= Completer<
                                      List<ViewListaBlocosRow>>()
                                    ..complete(ViewListaBlocosTable().queryRows(
                                      queryFn: (q) => q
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
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<ViewListaBlocosRow>
                                    listViewViewListaBlocosRowList =
                                    snapshot.data!;

                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount:
                                      listViewViewListaBlocosRowList.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 8.0),
                                  itemBuilder: (context, listViewIndex) {
                                    final listViewViewListaBlocosRow =
                                        listViewViewListaBlocosRowList[
                                            listViewIndex];
                                    return Builder(
                                      builder: (context) => InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          if (FFAppState().varTipoIrrigacao ==
                                              1) {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child: WebViewAware(
                                                    child:
                                                        CpLinhaDistribuicaoAsperssaoWidget(
                                                      paramIDSetor:
                                                          widget.paramIDSetor!,
                                                      paramCadastrando: false,
                                                      paramIDBloco:
                                                          listViewViewListaBlocosRow
                                                              .id!,
                                                      paramIDProjeto: widget
                                                          .paramIDProjeto!,
                                                      paramNomeSetor: widget
                                                          .paramNomeSetor!,
                                                      paramNomeBloco:
                                                          listViewViewListaBlocosRow
                                                              .nome!,
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          } else if (FFAppState()
                                                  .varTipoIrrigacao ==
                                              2) {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child: WebViewAware(
                                                    child:
                                                        CpLinhaLateralTrechoTrechoWidget(
                                                      paramIDSetor:
                                                          widget.paramIDSetor!,
                                                      paramCadastrando: false,
                                                      paramIDBloco:
                                                          listViewViewListaBlocosRow
                                                              .id!,
                                                      paramIDProjeto: widget
                                                          .paramIDProjeto!,
                                                      paramNomeSetor: widget
                                                          .paramNomeSetor!,
                                                      paramNomeBloco:
                                                          listViewViewListaBlocosRow
                                                              .nome!,
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          } else if (FFAppState()
                                                  .varTipoIrrigacao ==
                                              3) {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child: WebViewAware(
                                                    child:
                                                        CpLinhaLateralLocalizadaWidget(
                                                      paramIDSetor:
                                                          widget.paramIDSetor!,
                                                      paramCadastrando: false,
                                                      paramIDBloco:
                                                          listViewViewListaBlocosRow
                                                              .id!,
                                                      paramIDProjeto: widget
                                                          .paramIDProjeto!,
                                                      paramNomeSetor: widget
                                                          .paramNomeSetor!,
                                                      paramNomeBloco:
                                                          listViewViewListaBlocosRow
                                                              .nome!,
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          }

                                          safeSetState(() =>
                                              _model.requestCompleter1 = null);
                                          await _model
                                              .waitForRequestCompleted1();
                                          safeSetState(() =>
                                              _model.requestCompleter2 = null);
                                          await _model
                                              .waitForRequestCompleted2();
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            border: Border.all(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: Flex(
                                                  direction: (MediaQuery.sizeOf(
                                                                  context)
                                                              .width >=
                                                          480.0)
                                                      ? Axis.horizontal
                                                      : Axis.vertical,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                valueOrDefault<
                                                                    double>(
                                                                  () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointSmall) {
                                                                      return -1.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointMedium) {
                                                                      return 0.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointLarge) {
                                                                      return 0.0;
                                                                    } else {
                                                                      return 0.0;
                                                                    }
                                                                  }(),
                                                                  0.0,
                                                                ),
                                                                0.0),
                                                        child: Text(
                                                          MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  480.0
                                                              ? '${FFLocalizations.of(context).getVariableText(
                                                                  ptText:
                                                                      'Nome: ',
                                                                  enText:
                                                                      'Name: ',
                                                                  esText:
                                                                      'Nombre: ',
                                                                )}${valueOrDefault<String>(
                                                                  listViewViewListaBlocosRow
                                                                      .nome,
                                                                  '...',
                                                                )}'
                                                              : valueOrDefault<
                                                                  String>(
                                                                  listViewViewListaBlocosRow
                                                                      .nome,
                                                                  '...',
                                                                ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                valueOrDefault<
                                                                    double>(
                                                                  () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointSmall) {
                                                                      return -1.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointMedium) {
                                                                      return 0.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointLarge) {
                                                                      return 0.0;
                                                                    } else {
                                                                      return 0.0;
                                                                    }
                                                                  }(),
                                                                  0.0,
                                                                ),
                                                                0.0),
                                                        child: Visibility(
                                                          visible: (FFAppState()
                                                                      .varTipoIrrigacao ==
                                                                  2) ||
                                                              (FFAppState()
                                                                      .varTipoIrrigacao ==
                                                                  3),
                                                          child: Text(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    480.0
                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                    ptText:
                                                                        'Pressão de Entrada (mca): ',
                                                                    enText:
                                                                        'Input pressure (mca): ',
                                                                    esText:
                                                                        'Presión de entrada (mca): ',
                                                                  )}${valueOrDefault<String>(
                                                                    formatNumber(
                                                                      listViewViewListaBlocosRow
                                                                          .pressaoEntrada,
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    ),
                                                                    '...',
                                                                  )}'
                                                                : valueOrDefault<
                                                                    String>(
                                                                    formatNumber(
                                                                      listViewViewListaBlocosRow
                                                                          .pressaoEntrada,
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    ),
                                                                    '...',
                                                                  ),
                                                            textAlign: TextAlign
                                                                .center,
                                                            maxLines: 1,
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
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                valueOrDefault<
                                                                    double>(
                                                                  () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointSmall) {
                                                                      return -1.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointMedium) {
                                                                      return 0.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointLarge) {
                                                                      return 0.0;
                                                                    } else {
                                                                      return 0.0;
                                                                    }
                                                                  }(),
                                                                  0.0,
                                                                ),
                                                                0.0),
                                                        child: Visibility(
                                                          visible: (FFAppState()
                                                                      .varTipoIrrigacao ==
                                                                  2) ||
                                                              (FFAppState()
                                                                      .varTipoIrrigacao ==
                                                                  3),
                                                          child: Text(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    480.0
                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                    ptText:
                                                                        'Pressão no Fim (mca): ',
                                                                    enText:
                                                                        'Pressure at the End (mca): ',
                                                                    esText:
                                                                        'Presión al final (mca): ',
                                                                  )}${valueOrDefault<String>(
                                                                    formatNumber(
                                                                      listViewViewListaBlocosRow
                                                                          .pressaoFim,
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    ),
                                                                    '...',
                                                                  )}'
                                                                : valueOrDefault<
                                                                    String>(
                                                                    formatNumber(
                                                                      listViewViewListaBlocosRow
                                                                          .pressaoFim,
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    ),
                                                                    '...',
                                                                  ),
                                                            textAlign: TextAlign
                                                                .center,
                                                            maxLines: 1,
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
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                valueOrDefault<
                                                                    double>(
                                                                  () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointSmall) {
                                                                      return -1.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointMedium) {
                                                                      return 0.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointLarge) {
                                                                      return 0.0;
                                                                    } else {
                                                                      return 0.0;
                                                                    }
                                                                  }(),
                                                                  0.0,
                                                                ),
                                                                0.0),
                                                        child: Visibility(
                                                          visible: (FFAppState()
                                                                      .varTipoIrrigacao ==
                                                                  2) ||
                                                              (FFAppState()
                                                                      .varTipoIrrigacao ==
                                                                  3),
                                                          child: Text(
                                                            MediaQuery.sizeOf(
                                                                            context)
                                                                        .width <
                                                                    480.0
                                                                ? '${FFLocalizations.of(context).getVariableText(
                                                                    ptText:
                                                                        'Variação no Bloco (mca): ',
                                                                    enText:
                                                                        'Variation in the Block (mca): ',
                                                                    esText:
                                                                        'Variación en el bloque (mca): ',
                                                                  )}${valueOrDefault<String>(
                                                                    formatNumber(
                                                                      listViewViewListaBlocosRow
                                                                          .variacaoBloco,
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    ),
                                                                    '...',
                                                                  )}'
                                                                : valueOrDefault<
                                                                    String>(
                                                                    formatNumber(
                                                                      listViewViewListaBlocosRow
                                                                          .variacaoBloco,
                                                                      formatType:
                                                                          FormatType
                                                                              .decimal,
                                                                      decimalType:
                                                                          DecimalType
                                                                              .periodDecimal,
                                                                    ),
                                                                    '...',
                                                                  ),
                                                            textAlign: TextAlign
                                                                .center,
                                                            maxLines: 1,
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
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                valueOrDefault<
                                                                    double>(
                                                                  () {
                                                                    if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointSmall) {
                                                                      return -1.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointMedium) {
                                                                      return 0.0;
                                                                    } else if (MediaQuery.sizeOf(context)
                                                                            .width <
                                                                        kBreakpointLarge) {
                                                                      return 0.0;
                                                                    } else {
                                                                      return 0.0;
                                                                    }
                                                                  }(),
                                                                  0.0,
                                                                ),
                                                                0.0),
                                                        child: Text(
                                                          MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  480.0
                                                              ? '${FFLocalizations.of(context).getVariableText(
                                                                  ptText:
                                                                      'Quantidade de Trechos: ',
                                                                  enText:
                                                                      'Quantity of excerpts: ',
                                                                  esText:
                                                                      'Cantidad de extractos: ',
                                                                )}${valueOrDefault<String>(
                                                                  formatNumber(
                                                                    listViewViewListaBlocosRow
                                                                        .quantLinhaDistr,
                                                                    formatType:
                                                                        FormatType
                                                                            .decimal,
                                                                    decimalType:
                                                                        DecimalType
                                                                            .periodDecimal,
                                                                  ),
                                                                  '...',
                                                                )}'
                                                              : valueOrDefault<
                                                                  String>(
                                                                  formatNumber(
                                                                    listViewViewListaBlocosRow
                                                                        .quantLinhaDistr,
                                                                    formatType:
                                                                        FormatType
                                                                            .decimal,
                                                                    decimalType:
                                                                        DecimalType
                                                                            .periodDecimal,
                                                                  ),
                                                                  '...',
                                                                ),
                                                          textAlign:
                                                              TextAlign.center,
                                                          maxLines: 1,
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
                                                        ),
                                                      ),
                                                    ),
                                                  ].divide((MediaQuery.sizeOf(
                                                                  context)
                                                              .width >=
                                                          480.0)
                                                      ? SizedBox(width: 8.0)
                                                      : SizedBox(height: 8.0)),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        6.0, 0.0, 0.0, 0.0),
                                                child: Container(
                                                  width: 70.0,
                                                  decoration: BoxDecoration(),
                                                  child: Flex(
                                                    direction:
                                                        (MediaQuery.sizeOf(
                                                                        context)
                                                                    .width >=
                                                                480.0)
                                                            ? Axis.horizontal
                                                            : Axis.vertical,
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons.mode_edit_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        size: MediaQuery.sizeOf(
                                                                        context)
                                                                    .width <
                                                                480.0
                                                            ? 30.0
                                                            : 24.0,
                                                      ),
                                                      InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          if (listViewIndex <
                                                              (stackViewQuantBlocosRow
                                                                          ?.quantBlocos ??
                                                                      0) -
                                                                  1) {
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (alertDialogContext) {
                                                                return WebViewAware(
                                                                  child:
                                                                      AlertDialog(
                                                                    title: Text(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                      ptText:
                                                                          'Atenção!',
                                                                      enText:
                                                                          'Attention!',
                                                                      esText:
                                                                          '¡Atención!',
                                                                    )),
                                                                    content: Text(
                                                                        FFLocalizations.of(context)
                                                                            .getVariableText(
                                                                      ptText:
                                                                          'Só pode excluir o último bloco.',
                                                                      enText:
                                                                          'You can only delete the last block.',
                                                                      esText:
                                                                          'Solo se puede eliminar el último bloque.',
                                                                    )),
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
                                                          var confirmDialogResponse =
                                                              await showDialog<
                                                                      bool>(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (alertDialogContext) {
                                                                      return WebViewAware(
                                                                        child:
                                                                            AlertDialog(
                                                                          title:
                                                                              Text(FFLocalizations.of(context).getVariableText(
                                                                            ptText:
                                                                                'Atenção!',
                                                                            enText:
                                                                                'Attention!',
                                                                            esText:
                                                                                '¡Atención!',
                                                                          )),
                                                                          content:
                                                                              Text('${FFLocalizations.of(context).getVariableText(
                                                                            ptText:
                                                                                'Deseja excluir o bloco ',
                                                                            enText:
                                                                                'Do you want to delete the block ',
                                                                            esText:
                                                                                '¿Desea eliminar el bloque ',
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
                                                            await TblLinhaDistribuicaoTable()
                                                                .delete(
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
                                                                        listViewViewListaBlocosRow
                                                                            .id,
                                                                      ),
                                                            );
                                                            await TblLinhaLateralTable()
                                                                .delete(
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
                                                                        listViewViewListaBlocosRow
                                                                            .id,
                                                                      ),
                                                            );
                                                            await TblBlocosTable()
                                                                .delete(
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
                                                                        'id',
                                                                        listViewViewListaBlocosRow
                                                                            .id,
                                                                      ),
                                                            );
                                                            safeSetState(() =>
                                                                _model.requestCompleter1 =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted1();
                                                            safeSetState(() =>
                                                                _model.requestCompleter2 =
                                                                    null);
                                                            await _model
                                                                .waitForRequestCompleted2();
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .clearSnackBars();
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'Bloco  excluído com sucesso...',
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        2000),
                                                                backgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondary,
                                                              ),
                                                            );
                                                          }
                                                        },
                                                        child: Icon(
                                                          Icons
                                                              .delete_forever_outlined,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .error,
                                                          size: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  480.0
                                                              ? 30.0
                                                              : 24.0,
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
                          ),
                          if (responsiveVisibility(
                            context: context,
                            phone: false,
                            tablet: false,
                            tabletLandscape: false,
                            desktop: false,
                          ))
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 0.0, 0.0),
                                    child: Text(
                                      'Total Blocos: ${valueOrDefault<String>(
                                        stackViewQuantBlocosRow?.quantBlocos
                                            ?.toString(),
                                        '0',
                                      )}',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 8.0, 0.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        'Maior variação nos blocos: ${valueOrDefault<String>(
                                          formatNumber(
                                            stackViewQuantBlocosRow
                                                ?.maiorVariacaoBloco,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.commaDecimal,
                                          ),
                                          '0',
                                        )}',
                                        '0',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 8.0, 0.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        'Maior perda: ${valueOrDefault<String>(
                                          formatNumber(
                                            stackViewQuantBlocosRow?.maiorPerda,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.commaDecimal,
                                          ),
                                          '0',
                                        )}',
                                        '0',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Builder(
                      builder: (context) => Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 24.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            var _shouldSetState = false;
                            var confirmDialogResponse = await showDialog<bool>(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return WebViewAware(
                                      child: AlertDialog(
                                        title: Text(FFLocalizations.of(context)
                                            .getVariableText(
                                          ptText: 'Atenção!',
                                          enText: 'Attention!',
                                          esText: '¡Atención!',
                                        )),
                                        content: Text(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                          ptText: 'Deseja criar um novo Bloco?',
                                          enText:
                                              'Do you want to create a new block?',
                                          esText:
                                              '¿Desea crear un nuevo bloque?',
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
                            if (!confirmDialogResponse) {
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            _model.resultInsertBloco =
                                await TblBlocosTable().insert({
                              'user_id': currentUserUid,
                              'id_profissional':
                                  FFAppState().varIDProfissionalLogado,
                              'id_projeto': widget.paramIDProjeto,
                              'situacao': false,
                              'id_setor': widget.paramIDSetor,
                              'nome': stackViewQuantBlocosRow?.quantBlocos !=
                                      null
                                  ? 'Bloco ${((stackViewQuantBlocosRow!.quantBlocos!) + 1).toString()}'
                                  : 'Bloco 1',
                            });
                            _shouldSetState = true;
                            if (FFAppState().varTipoIrrigacao == 1) {
                              await showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return Dialog(
                                    elevation: 0,
                                    insetPadding: EdgeInsets.zero,
                                    backgroundColor: Colors.transparent,
                                    alignment: AlignmentDirectional(0.0, 0.0)
                                        .resolve(Directionality.of(context)),
                                    child: WebViewAware(
                                      child: CpLinhaDistribuicaoAsperssaoWidget(
                                        paramIDSetor: widget.paramIDSetor!,
                                        paramCadastrando: true,
                                        paramIDBloco:
                                            _model.resultInsertBloco!.id,
                                        paramIDProjeto: widget.paramIDProjeto!,
                                        paramNomeSetor: widget.paramNomeSetor!,
                                        paramNomeBloco:
                                            _model.resultInsertBloco!.nome!,
                                      ),
                                    ),
                                  );
                                },
                              );
                            } else if (FFAppState().varTipoIrrigacao == 2) {
                              await showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return Dialog(
                                    elevation: 0,
                                    insetPadding: EdgeInsets.zero,
                                    backgroundColor: Colors.transparent,
                                    alignment: AlignmentDirectional(0.0, 0.0)
                                        .resolve(Directionality.of(context)),
                                    child: WebViewAware(
                                      child: CpLinhaLateralTrechoTrechoWidget(
                                        paramIDSetor: widget.paramIDSetor!,
                                        paramCadastrando: true,
                                        paramIDBloco:
                                            _model.resultInsertBloco!.id,
                                        paramIDProjeto: widget.paramIDProjeto!,
                                        paramNomeSetor: widget.paramNomeSetor!,
                                        paramNomeBloco:
                                            _model.resultInsertBloco!.nome!,
                                      ),
                                    ),
                                  );
                                },
                              );
                            } else if (FFAppState().varTipoIrrigacao == 3) {
                              await showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return Dialog(
                                    elevation: 0,
                                    insetPadding: EdgeInsets.zero,
                                    backgroundColor: Colors.transparent,
                                    alignment: AlignmentDirectional(0.0, 0.0)
                                        .resolve(Directionality.of(context)),
                                    child: WebViewAware(
                                      child: CpLinhaLateralLocalizadaWidget(
                                        paramIDSetor: widget.paramIDSetor!,
                                        paramCadastrando: true,
                                        paramIDBloco:
                                            _model.resultInsertBloco!.id,
                                        paramIDProjeto: widget.paramIDProjeto!,
                                        paramNomeSetor: widget.paramNomeSetor!,
                                        paramNomeBloco:
                                            _model.resultInsertBloco!.nome!,
                                      ),
                                    ),
                                  );
                                },
                              );
                            }

                            safeSetState(() => _model.requestCompleter1 = null);
                            await _model.waitForRequestCompleted1();
                            safeSetState(() => _model.requestCompleter2 = null);
                            await _model.waitForRequestCompleted2();
                            if (_shouldSetState) safeSetState(() {});
                          },
                          text: FFLocalizations.of(context).getText(
                            'dxevy3qy' /* Novo Bloco */,
                          ),
                          icon: Icon(
                            Icons.add,
                            size: 15.0,
                          ),
                          options: FFButtonOptions(
                            width: 250.0,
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
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, -1.0),
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: 55.0,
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
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 0.0, 0.0),
                            child: Text(
                              '${FFLocalizations.of(context).getVariableText(
                                ptText: 'Blocos do ',
                                enText: 'Blocks of ',
                                esText: 'Bloques de ',
                              )}${widget.paramNomeSetor}',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).info,
                                    fontSize: 24.0,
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
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              Navigator.pop(context);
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
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
