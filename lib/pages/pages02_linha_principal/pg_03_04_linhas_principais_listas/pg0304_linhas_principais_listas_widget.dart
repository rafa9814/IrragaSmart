import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/pages02_linha_principal/cp_linha_principal_trechos/cp_linha_principal_trechos_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'pg0304_linhas_principais_listas_model.dart';
export 'pg0304_linhas_principais_listas_model.dart';

class Pg0304LinhasPrincipaisListasWidget extends StatefulWidget {
  const Pg0304LinhasPrincipaisListasWidget({
    super.key,
    required this.paramIDProjeto,
  });

  final int? paramIDProjeto;

  static String routeName = 'pg_03_04_linhas_principais_listas';
  static String routePath = '/pg0304LinhasPrincipaisListas';

  @override
  State<Pg0304LinhasPrincipaisListasWidget> createState() =>
      _Pg0304LinhasPrincipaisListasWidgetState();
}

class _Pg0304LinhasPrincipaisListasWidgetState
    extends State<Pg0304LinhasPrincipaisListasWidget> {
  late Pg0304LinhasPrincipaisListasModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Pg0304LinhasPrincipaisListasModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  context.safePop();
                },
                child: Icon(
                  Icons.arrow_back_sharp,
                  color: FlutterFlowTheme.of(context).info,
                  size: 28.0,
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                child: Text(
                  FFLocalizations.of(context).getText(
                    '5fgl7j36' /* Linhas Principais */,
                  ),
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).titleLarge.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).info,
                        fontSize: 24.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                ),
              ),
            ],
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Container(
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: FutureBuilder<List<ViewMaiorPerdaPrinc2Row>>(
              future: ViewMaiorPerdaPrinc2Table().querySingleRow(
                queryFn: (q) => q
                    .eqOrNull(
                      'id_profissional',
                      FFAppState().varIDProfissionalLogado,
                    )
                    .eqOrNull(
                      'user_id',
                      currentUserUid,
                    )
                    .eqOrNull(
                      'id_projeto',
                      widget.paramIDProjeto,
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
                        valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  );
                }
                List<ViewMaiorPerdaPrinc2Row>
                    columnViewMaiorPerdaPrinc2RowList = snapshot.data!;

                final columnViewMaiorPerdaPrinc2Row =
                    columnViewMaiorPerdaPrinc2RowList.isNotEmpty
                        ? columnViewMaiorPerdaPrinc2RowList.first
                        : null;

                return SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12.0),
                        child: FutureBuilder<List<ViewQuantLinhasPrincRow>>(
                          future: ViewQuantLinhasPrincTable().querySingleRow(
                            queryFn: (q) => q
                                .eqOrNull(
                                  'id_profissional',
                                  FFAppState().varIDProfissionalLogado,
                                )
                                .eqOrNull(
                                  'user_id',
                                  currentUserUid,
                                )
                                .eqOrNull(
                                  'id_projeto',
                                  widget.paramIDProjeto,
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
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                ),
                              );
                            }
                            List<ViewQuantLinhasPrincRow>
                                stackViewQuantLinhasPrincRowList =
                                snapshot.data!;

                            final stackViewQuantLinhasPrincRow =
                                stackViewQuantLinhasPrincRowList.isNotEmpty
                                    ? stackViewQuantLinhasPrincRowList.first
                                    : null;

                            return Stack(
                              alignment: AlignmentDirectional(0.0, 1.0),
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, -1.0),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        if (responsiveVisibility(
                                          context: context,
                                          phone: false,
                                        ))
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, -1.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                -1.0, 0.0),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Text(
                                                            FFLocalizations.of(
                                                                    context)
                                                                .getText(
                                                              'swzynn3i' /* Nome */,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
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
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            '828jd8yx' /* Perdas Total (mca) */,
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
                                                  ),
                                                  Expanded(
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              valueOrDefault<
                                                                  double>(
                                                                () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      kBreakpointSmall) {
                                                                    return -1.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      kBreakpointMedium) {
                                                                    return 0.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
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
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'kduy94pl' /* Vazão (m³/h) */,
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
                                                  ),
                                                  Expanded(
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              valueOrDefault<
                                                                  double>(
                                                                () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      kBreakpointSmall) {
                                                                    return -1.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      kBreakpointMedium) {
                                                                    return 0.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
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
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'guml548l' /* Comprimento  (m) */,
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
                                                  ),
                                                  Expanded(
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              valueOrDefault<
                                                                  double>(
                                                                () {
                                                                  if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      kBreakpointSmall) {
                                                                    return -1.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
                                                                          .width <
                                                                      kBreakpointMedium) {
                                                                    return 0.0;
                                                                  } else if (MediaQuery.sizeOf(
                                                                              context)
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
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                            'bzshhmf3' /* Quant. Trechos */,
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
                                          alignment:
                                              AlignmentDirectional(0.0, -1.0),
                                          child: FutureBuilder<
                                              List<ViewListaLinhasPrincRow>>(
                                            future: (_model.requestCompleter ??=
                                                    Completer<
                                                        List<
                                                            ViewListaLinhasPrincRow>>()
                                                      ..complete(
                                                          ViewListaLinhasPrincTable()
                                                              .queryRows(
                                                        queryFn: (q) => q
                                                            .eqOrNull(
                                                              'user_id',
                                                              currentUserUid,
                                                            )
                                                            .eqOrNull(
                                                              'id_projeto',
                                                              widget
                                                                  .paramIDProjeto,
                                                            )
                                                            .order('id',
                                                                ascending:
                                                                    true),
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
                                              List<ViewListaLinhasPrincRow>
                                                  listViewViewListaLinhasPrincRowList =
                                                  snapshot.data!;

                                              return ListView.separated(
                                                padding: EdgeInsets.zero,
                                                primary: false,
                                                shrinkWrap: true,
                                                scrollDirection: Axis.vertical,
                                                itemCount:
                                                    listViewViewListaLinhasPrincRowList
                                                        .length,
                                                separatorBuilder: (_, __) =>
                                                    SizedBox(height: 8.0),
                                                itemBuilder:
                                                    (context, listViewIndex) {
                                                  final listViewViewListaLinhasPrincRow =
                                                      listViewViewListaLinhasPrincRowList[
                                                          listViewIndex];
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
                                                      onTap: () async {
                                                        await showDialog(
                                                          barrierColor:
                                                              Color(0xE614181B),
                                                          context: context,
                                                          builder:
                                                              (dialogContext) {
                                                            return Dialog(
                                                              elevation: 0,
                                                              insetPadding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              backgroundColor:
                                                                  Colors
                                                                      .transparent,
                                                              alignment: AlignmentDirectional(
                                                                      0.0, 0.0)
                                                                  .resolve(
                                                                      Directionality.of(
                                                                          context)),
                                                              child:
                                                                  WebViewAware(
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    FocusScope.of(
                                                                            dialogContext)
                                                                        .unfocus();
                                                                    FocusManager
                                                                        .instance
                                                                        .primaryFocus
                                                                        ?.unfocus();
                                                                  },
                                                                  child:
                                                                      CpLinhaPrincipalTrechosWidget(
                                                                    paramCadastro:
                                                                        false,
                                                                    paramIDProjeto:
                                                                        widget
                                                                            .paramIDProjeto!,
                                                                    paramIDLinhaPrincipal:
                                                                        listViewViewListaLinhasPrincRow
                                                                            .id!,
                                                                    paramNomeLnPrincipal:
                                                                        listViewViewListaLinhasPrincRow
                                                                            .nome!,
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        );

                                                        safeSetState(() => _model
                                                                .requestCompleter =
                                                            null);
                                                        await _model
                                                            .waitForRequestCompleted();
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .alternate,
                                                          ),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: Flex(
                                                                direction: (MediaQuery.sizeOf(context)
                                                                            .width >=
                                                                        480.0)
                                                                    ? Axis
                                                                        .horizontal
                                                                    : Axis
                                                                        .vertical,
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Flexible(
                                                                    child:
                                                                        Container(
                                                                      width: double
                                                                          .infinity,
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
                                                                        MediaQuery.sizeOf(context).width <
                                                                                480.0
                                                                            ? '${FFLocalizations.of(context).getVariableText(
                                                                                ptText: 'Nome: ',
                                                                                enText: 'Name: ',
                                                                                esText: 'Nombre: ',
                                                                              )}${valueOrDefault<String>(
                                                                                listViewViewListaLinhasPrincRow.nome,
                                                                                '...',
                                                                              )}'
                                                                            : valueOrDefault<String>(
                                                                                listViewViewListaLinhasPrincRow.nome,
                                                                                '...',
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
                                                                        MediaQuery.sizeOf(context).width <
                                                                                480.0
                                                                            ? '${FFLocalizations.of(context).getVariableText(
                                                                                ptText: 'Perdas Total (mca): ',
                                                                                enText: 'Total Losses (mca): ',
                                                                                esText: 'Pérdidas totales (mca): ',
                                                                              )}${valueOrDefault<String>(
                                                                                formatNumber(
                                                                                  listViewViewListaLinhasPrincRow.totalPerdaCarga,
                                                                                  formatType: FormatType.decimal,
                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                ),
                                                                                '...',
                                                                              )}'
                                                                            : valueOrDefault<String>(
                                                                                formatNumber(
                                                                                  listViewViewListaLinhasPrincRow.totalPerdaCarga,
                                                                                  formatType: FormatType.decimal,
                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                ),
                                                                                '...',
                                                                              ),
                                                                        textAlign:
                                                                            TextAlign.center,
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
                                                                        MediaQuery.sizeOf(context).width <
                                                                                480.0
                                                                            ? '${FFLocalizations.of(context).getVariableText(
                                                                                ptText: 'Vazão (m³/h): ',
                                                                                enText: 'flow (m³/h): ',
                                                                                esText: 'fluir (m³/h): ',
                                                                              )}${valueOrDefault<String>(
                                                                                formatNumber(
                                                                                  listViewViewListaLinhasPrincRow.maiorVazao,
                                                                                  formatType: FormatType.decimal,
                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                ),
                                                                                '...',
                                                                              )}'
                                                                            : valueOrDefault<String>(
                                                                                formatNumber(
                                                                                  listViewViewListaLinhasPrincRow.maiorVazao,
                                                                                  formatType: FormatType.decimal,
                                                                                  decimalType: DecimalType.periodDecimal,
                                                                                ),
                                                                                '...',
                                                                              ),
                                                                        textAlign:
                                                                            TextAlign.center,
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
                                                                        MediaQuery.sizeOf(context).width <
                                                                                480.0
                                                                            ? '${FFLocalizations.of(context).getVariableText(
                                                                                ptText: 'Comprimento Total (m): ',
                                                                                enText: 'Length (m): ',
                                                                                esText: 'Longitud (m): ',
                                                                              )}${valueOrDefault<String>(
                                                                                listViewViewListaLinhasPrincRow.totalComprimento.toString(),
                                                                                '...',
                                                                              )}'
                                                                            : valueOrDefault<String>(
                                                                                listViewViewListaLinhasPrincRow.totalComprimento?.toString(),
                                                                                '...',
                                                                              ),
                                                                        textAlign:
                                                                            TextAlign.center,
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
                                                                        MediaQuery.sizeOf(context).width <
                                                                                480.0
                                                                            ? '${FFLocalizations.of(context).getVariableText(
                                                                                ptText: 'Quantidade Trechos: ',
                                                                                enText: 'Quantity Excerpts: ',
                                                                                esText: 'Extractos de cantidad: ',
                                                                              )}${valueOrDefault<String>(
                                                                                listViewViewListaLinhasPrincRow.quantTrechos?.toString(),
                                                                                '...',
                                                                              )}'
                                                                            : valueOrDefault<String>(
                                                                                listViewViewListaLinhasPrincRow.quantTrechos?.toString(),
                                                                                '...',
                                                                              ),
                                                                        textAlign:
                                                                            TextAlign.center,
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
                                                                    ),
                                                                  ),
                                                                ].divide((MediaQuery.sizeOf(context)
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
                                                            Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      0.0),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            6.0,
                                                                            0.0),
                                                                child:
                                                                    Container(
                                                                  width: 70.0,
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child: Flex(
                                                                    direction: (MediaQuery.sizeOf(context).width >=
                                                                            480.0)
                                                                        ? Axis
                                                                            .horizontal
                                                                        : Axis
                                                                            .vertical,
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      Icon(
                                                                        Icons
                                                                            .mode_edit_rounded,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryText,
                                                                        size: MediaQuery.sizeOf(context).width <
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
                                                                        onTap:
                                                                            () async {
                                                                          if (listViewIndex <
                                                                              ((stackViewQuantLinhasPrincRow!.quantLinhas!) - 1)) {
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
                                                                                      ptText: 'Só pode excluir a última linha principal',
                                                                                      enText: 'You can only delete the last main line',
                                                                                      esText: 'Solo se puede eliminar la última línea principal',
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
                                                                                      title: Text('Atenção!'),
                                                                                      content: Text('${FFLocalizations.of(context).getVariableText(
                                                                                        ptText: 'Deseja excluir a linha principal ',
                                                                                        enText: 'Do you want to delete the main line ',
                                                                                        esText: '¿Desea eliminar la línea principal ',
                                                                                      )}${functions.fcSomarNumerosInteiros(listViewIndex, 1).toString()}?'),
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
                                                                            await TblLinhaPrincipalTable().update(
                                                                              data: {
                                                                                'situacao': false,
                                                                              },
                                                                              matchingRows: (rows) => rows
                                                                                  .eqOrNull(
                                                                                    'user_id',
                                                                                    currentUserUid,
                                                                                  )
                                                                                  .eqOrNull(
                                                                                    'id',
                                                                                    listViewViewListaLinhasPrincRow.id,
                                                                                  ),
                                                                            );
                                                                            await TblLinhaPrincipalTrechosTable().update(
                                                                              data: {
                                                                                'situacao': false,
                                                                              },
                                                                              matchingRows: (rows) => rows
                                                                                  .eqOrNull(
                                                                                    'user_id',
                                                                                    currentUserUid,
                                                                                  )
                                                                                  .eqOrNull(
                                                                                    'id_linha_principal',
                                                                                    listViewViewListaLinhasPrincRow.id,
                                                                                  ),
                                                                            );
                                                                            safeSetState(() =>
                                                                                _model.requestCompleter = null);
                                                                            await _model.waitForRequestCompleted();
                                                                            ScaffoldMessenger.of(context).clearSnackBars();
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              SnackBar(
                                                                                content: Text(
                                                                                  'Linha principal  excluída com sucesso...',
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
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .delete_forever_outlined,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).error,
                                                                          size: MediaQuery.sizeOf(context).width < 480.0
                                                                              ? 30.0
                                                                              : 24.0,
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
                                        Flex(
                                          direction: (MediaQuery.sizeOf(context)
                                                      .width >=
                                                  480.0)
                                              ? Axis.horizontal
                                              : Axis.vertical,
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Visibility(
                                              visible: responsiveVisibility(
                                                context: context,
                                                phone: false,
                                                tablet: false,
                                                tabletLandscape: false,
                                                desktop: false,
                                              ),
                                              child: Align(
                                                alignment: AlignmentDirectional(
                                                    -1.0, 0.0),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 8.0, 0.0, 0.0),
                                                  child: Text(
                                                    'Total Linhas Principais: ${valueOrDefault<String>(
                                                      stackViewQuantLinhasPrincRow
                                                          ?.quantLinhas
                                                          ?.toString(),
                                                      '0',
                                                    )}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 8.0, 0.0, 0.0),
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    '${FFLocalizations.of(context).getVariableText(
                                                      ptText:
                                                          'Maior Perda na Principal (mca): ',
                                                      enText:
                                                          'Greater loss in the main (mca): ',
                                                      esText:
                                                          'Mayor pérdida en el principal (mca): ',
                                                    )}${valueOrDefault<String>(
                                                      formatNumber(
                                                        columnViewMaiorPerdaPrinc2Row
                                                            ?.maiorPerda,
                                                        formatType:
                                                            FormatType.decimal,
                                                        decimalType: DecimalType
                                                            .periodDecimal,
                                                      ),
                                                      '0',
                                                    )}',
                                                    '0',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  -1.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 8.0, 0.0, 0.0),
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    '${FFLocalizations.of(context).getVariableText(
                                                      ptText:
                                                          'Pressão na Válvula (mca): ',
                                                      enText:
                                                          'Valve Pressure (mca): ',
                                                      esText:
                                                          'Presión de la válvula (mca): ',
                                                    )}${valueOrDefault<String>(
                                                      formatNumber(
                                                        FFAppState()
                                                                .alturaEmissor +
                                                            FFAppState()
                                                                .perdaValvula +
                                                            (FFAppState()
                                                                    .pressaoEmissor *
                                                                1.1),
                                                        formatType:
                                                            FormatType.decimal,
                                                        decimalType: DecimalType
                                                            .periodDecimal,
                                                      ),
                                                      '0',
                                                    )}',
                                                    '0',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ].divide((MediaQuery.sizeOf(context)
                                                      .width >=
                                                  480.0)
                                              ? SizedBox(width: 16.0)
                                              : SizedBox(height: 16.0)),
                                        ),
                                        if (FFAppState()
                                                .varAtualizarAlturaManometrica &&
                                            responsiveVisibility(
                                              context: context,
                                              phone: false,
                                              tablet: false,
                                              tabletLandscape: false,
                                              desktop: false,
                                            ))
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 0.0, 0.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .warning,
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(4.0),
                                                child: Text(
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    '1hlyr8h9' /* ATENÇÃO! Dados foram alterados... */,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  1.0,
                                          height: 150.0,
                                          decoration: BoxDecoration(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.95),
                                  child: Flex(
                                    direction:
                                        (MediaQuery.sizeOf(context).width >=
                                                480.0)
                                            ? Axis.horizontal
                                            : Axis.vertical,
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Builder(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            var _shouldSetState = false;
                                            var confirmDialogResponse =
                                                await showDialog<bool>(
                                                      context: context,
                                                      builder:
                                                          (alertDialogContext) {
                                                        return WebViewAware(
                                                          child: AlertDialog(
                                                            title: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              ptText:
                                                                  'Atenção!',
                                                              enText:
                                                                  'Attention!',
                                                              esText:
                                                                  '¡Atención!',
                                                            )),
                                                            content: Text(
                                                                FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                              ptText:
                                                                  'Deseja criar um nova linha principal?',
                                                              enText:
                                                                  'Do you want to create a new main line?',
                                                              esText:
                                                                  '¿Desea crear una nueva línea principal?',
                                                            )),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        false),
                                                                child: Text(FFLocalizations.of(
                                                                        context)
                                                                    .getVariableText(
                                                                  ptText: 'Não',
                                                                  enText: 'No',
                                                                  esText: 'No',
                                                                )),
                                                              ),
                                                              TextButton(
                                                                onPressed: () =>
                                                                    Navigator.pop(
                                                                        alertDialogContext,
                                                                        true),
                                                                child: Text(FFLocalizations.of(
                                                                        context)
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
                                              if (_shouldSetState)
                                                safeSetState(() {});
                                              return;
                                            }
                                            _model.resultInsertLinhaPrincipal =
                                                await TblLinhaPrincipalTable()
                                                    .insert({
                                              'user_id': currentUserUid,
                                              'id_profissional': FFAppState()
                                                  .varIDProfissionalLogado,
                                              'id_projeto':
                                                  widget.paramIDProjeto,
                                              'nome': stackViewQuantLinhasPrincRow
                                                          ?.quantLinhas !=
                                                      null
                                                  ? 'Linha Principal ${functions.fcSomarNumerosInteiros(stackViewQuantLinhasPrincRow!.quantLinhas!, 1).toString()}'
                                                  : 'Linha principal 1',
                                              'quant_trechos': 0,
                                              'perda': 0.0,
                                              'comprimento': 0.0,
                                              'vazao': 0.0,
                                              'aspessores': 0,
                                              'situacao': false,
                                              'desnivel': 0.0,
                                            });
                                            _shouldSetState = true;
                                            await showDialog(
                                              barrierColor: Color(0xE614181B),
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
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        FocusScope.of(
                                                                dialogContext)
                                                            .unfocus();
                                                        FocusManager.instance
                                                            .primaryFocus
                                                            ?.unfocus();
                                                      },
                                                      child:
                                                          CpLinhaPrincipalTrechosWidget(
                                                        paramCadastro: true,
                                                        paramIDProjeto: widget
                                                            .paramIDProjeto!,
                                                        paramIDLinhaPrincipal:
                                                            _model
                                                                .resultInsertLinhaPrincipal!
                                                                .id,
                                                        paramNomeLnPrincipal: _model
                                                            .resultInsertLinhaPrincipal!
                                                            .nome!,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            );

                                            safeSetState(() =>
                                                _model.requestCompleter = null);
                                            await _model
                                                .waitForRequestCompleted();
                                            if (_shouldSetState)
                                              safeSetState(() {});
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'hau62t7w' /* Nova Linha Principal */,
                                          ),
                                          icon: Icon(
                                            Icons.add,
                                            size: 15.0,
                                          ),
                                          options: FFButtonOptions(
                                            width: 250.0,
                                            height: 40.0,
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 0.0),
                                            iconPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 0.0),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            textStyle: FlutterFlowTheme.of(
                                                    context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                            elevation: 0.0,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                        ),
                                      ),
                                      FFButtonWidget(
                                        onPressed: () async {
                                          if ((stackViewQuantLinhasPrincRow
                                                      ?.quantLinhas ==
                                                  null) ||
                                              (stackViewQuantLinhasPrincRow
                                                      ?.quantLinhas ==
                                                  0)) {
                                            await showDialog(
                                              context: context,
                                              builder: (alertDialogContext) {
                                                return WebViewAware(
                                                  child: AlertDialog(
                                                    title: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                      ptText: 'Atenção!',
                                                      enText: 'Attention!',
                                                      esText: '¡Atención!',
                                                    )),
                                                    content: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                      ptText:
                                                          'Insira pelo menos uma Linha Principal.',
                                                      enText:
                                                          'Insert at least one main line.',
                                                      esText:
                                                          'Inserte al menos una línea principal.',
                                                    )),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                                alertDialogContext),
                                                        child: Text('Ok'),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                            return;
                                          }
                                          if (FFAppState().varEscolherInicio ==
                                              1) {
                                            context.pushNamed(
                                              Pg0406AlturaManometricaWidget
                                                  .routeName,
                                              queryParameters: {
                                                'paramIDProjeto':
                                                    serializeParam(
                                                  widget.paramIDProjeto,
                                                  ParamType.int,
                                                ),
                                              }.withoutNulls,
                                            );
                                          } else {
                                            context.pushNamed(
                                              Pg0205SucaoRecalqueWidget
                                                  .routeName,
                                              queryParameters: {
                                                'paramIDProjeto':
                                                    serializeParam(
                                                  widget.paramIDProjeto,
                                                  ParamType.int,
                                                ),
                                                'paramCadastro': serializeParam(
                                                  true,
                                                  ParamType.bool,
                                                ),
                                              }.withoutNulls,
                                            );
                                          }

                                          FFAppState().varMaiorPerdaPrinc =
                                              columnViewMaiorPerdaPrinc2Row!
                                                  .maiorPerda!;
                                          safeSetState(() {});
                                        },
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'zf6rcvhu' /* Seguir */,
                                        ),
                                        icon: Icon(
                                          Icons.east,
                                          size: 15.0,
                                        ),
                                        options: FFButtonOptions(
                                          width: 250.0,
                                          height: 40.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 0.0, 16.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.interTight(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ].divide(
                                        (MediaQuery.sizeOf(context).width >=
                                                480.0)
                                            ? SizedBox(width: 8.0)
                                            : SizedBox(height: 8.0)),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
