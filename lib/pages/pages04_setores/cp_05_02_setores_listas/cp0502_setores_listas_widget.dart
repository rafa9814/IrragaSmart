import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/pages04_setores/cp_06_03_blocos_listas/cp0603_blocos_listas_widget.dart';
import '/index.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cp0502_setores_listas_model.dart';
export 'cp0502_setores_listas_model.dart';

class Cp0502SetoresListasWidget extends StatefulWidget {
  const Cp0502SetoresListasWidget({
    super.key,
    required this.paramIDProjeto,
  });

  final int? paramIDProjeto;

  @override
  State<Cp0502SetoresListasWidget> createState() =>
      _Cp0502SetoresListasWidgetState();
}

class _Cp0502SetoresListasWidgetState extends State<Cp0502SetoresListasWidget> {
  late Cp0502SetoresListasModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Cp0502SetoresListasModel());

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
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: FutureBuilder<List<ViewQuantSetoresRow>>(
            future: (_model.requestCompleter2 ??=
                    Completer<List<ViewQuantSetoresRow>>()
                      ..complete(ViewQuantSetoresTable().querySingleRow(
                        queryFn: (q) => q.eqOrNull(
                          'id_projeto',
                          widget.paramIDProjeto,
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
              List<ViewQuantSetoresRow> stackViewQuantSetoresRowList =
                  snapshot.data!;

              final stackViewQuantSetoresRow =
                  stackViewQuantSetoresRowList.isNotEmpty
                      ? stackViewQuantSetoresRowList.first
                      : null;

              return Stack(
                alignment: AlignmentDirectional(0.0, 1.0),
                children: [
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
                                FFLocalizations.of(context).getText(
                                  'bqm57baw' /* Setores */,
                                ),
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
                  Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 55.0, 0.0, 0.0),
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
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                    borderRadius: BorderRadius.circular(8.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            'o4ublra6' /* Nome */,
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
                                      if ((FFAppState().varTipoIrrigacao ==
                                              2) ||
                                          (FFAppState().varTipoIrrigacao == 3))
                                        Expanded(
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              '29yhj93q' /* Variação Setor (mca) */,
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
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      Expanded(
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            'u8z4n3yj' /* Quant. Blocos */,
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
                                      Container(
                                        width: 65.0,
                                        height: 10.0,
                                        decoration: BoxDecoration(),
                                      ),
                                    ].divide(SizedBox(width: 8.0)),
                                  ),
                                ),
                              ),
                            Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: FutureBuilder<List<ViewListaSetoresRow>>(
                                future: (_model.requestCompleter1 ??=
                                        Completer<List<ViewListaSetoresRow>>()
                                          ..complete(
                                              ViewListaSetoresTable().queryRows(
                                            queryFn: (q) => q
                                                .eqOrNull(
                                                  'id_projeto',
                                                  widget.paramIDProjeto,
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
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  List<ViewListaSetoresRow>
                                      listViewViewListaSetoresRowList =
                                      snapshot.data!;

                                  return ListView.separated(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount:
                                        listViewViewListaSetoresRowList.length,
                                    separatorBuilder: (_, __) =>
                                        SizedBox(height: 8.0),
                                    itemBuilder: (context, listViewIndex) {
                                      final listViewViewListaSetoresRow =
                                          listViewViewListaSetoresRowList[
                                              listViewIndex];
                                      return Builder(
                                        builder: (context) => InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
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
                                                        Cp0603BlocosListasWidget(
                                                      paramIDProjeto: widget
                                                          .paramIDProjeto!,
                                                      paramIDSetor:
                                                          listViewViewListaSetoresRow
                                                              .id!,
                                                      paramNomeSetor:
                                                          listViewViewListaSetoresRow
                                                              .nome!,
                                                    ),
                                                  ),
                                                );
                                              },
                                            );

                                            safeSetState(() => _model
                                                .requestCompleter1 = null);
                                            await _model
                                                .waitForRequestCompleted1();
                                            safeSetState(() => _model
                                                .requestCompleter2 = null);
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
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Flex(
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
                                                                    listViewViewListaSetoresRow
                                                                        .nome,
                                                                    '...',
                                                                  )}'
                                                                : valueOrDefault<
                                                                    String>(
                                                                    listViewViewListaSetoresRow
                                                                        .nome,
                                                                    '...',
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
                                                                          'Variação no Setor (mca): ',
                                                                      enText:
                                                                          'Variation in the Sector (mca): ',
                                                                      esText:
                                                                          'Variación en el sector (mca): ',
                                                                    )}${valueOrDefault<String>(
                                                                      formatNumber(
                                                                        listViewViewListaSetoresRow
                                                                            .maiorVariacaoBloco,
                                                                        formatType:
                                                                            FormatType.decimal,
                                                                        decimalType:
                                                                            DecimalType.periodDecimal,
                                                                      ),
                                                                      '...',
                                                                    )}'
                                                                  : valueOrDefault<
                                                                      String>(
                                                                      formatNumber(
                                                                        listViewViewListaSetoresRow
                                                                            .maiorVariacaoBloco,
                                                                        formatType:
                                                                            FormatType.decimal,
                                                                        decimalType:
                                                                            DecimalType.periodDecimal,
                                                                      ),
                                                                      '...',
                                                                    ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                        'Quantidade de Blocos: ',
                                                                    enText:
                                                                        'Quantity of blocks: ',
                                                                    esText:
                                                                        'Cantidad de bloques: ',
                                                                  )}${valueOrDefault<String>(
                                                                    listViewViewListaSetoresRow
                                                                        .quantBlocos
                                                                        ?.toString(),
                                                                    '...',
                                                                  )}'
                                                                : valueOrDefault<
                                                                    String>(
                                                                    listViewViewListaSetoresRow
                                                                        .quantBlocos
                                                                        ?.toString(),
                                                                    '...',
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
                                                        : SizedBox(
                                                            height: 8.0)),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          5.0, 0.0, 0.0, 0.0),
                                                  child: Container(
                                                    width: 65.0,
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
                                                          Icons
                                                              .mode_edit_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          size: MediaQuery.sizeOf(
                                                                          context)
                                                                      .width <
                                                                  480.0
                                                              ? 30.0
                                                              : 24.0,
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            if (listViewIndex <
                                                                ((stackViewQuantSetoresRow!
                                                                        .quantSetores!) -
                                                                    1)) {
                                                              await showDialog(
                                                                context:
                                                                    context,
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
                                                                            'Só pode excluir o último setor.',
                                                                        enText:
                                                                            'You can only delete the last sector.',
                                                                        esText:
                                                                            'Solo se puede eliminar el último sector.',
                                                                      )),
                                                                      actions: [
                                                                        TextButton(
                                                                          onPressed: () =>
                                                                              Navigator.pop(alertDialogContext),
                                                                          child:
                                                                              Text('Ok'),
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
                                                                              ptText: 'Atenção!',
                                                                              enText: 'Attention!',
                                                                              esText: '¡Atención!',
                                                                            )),
                                                                            content:
                                                                                Text('${FFLocalizations.of(context).getVariableText(
                                                                              ptText: 'Deseja excluir o setor ',
                                                                              enText: 'Do you want to delete the sector ',
                                                                              esText: '¿Desea eliminar el sector ',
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
                                                                          listViewViewListaSetoresRow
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
                                                                          listViewViewListaSetoresRow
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
                                                                          listViewViewListaSetoresRow
                                                                              .id,
                                                                        ),
                                                              );
                                                              await TblSetoresTable()
                                                                  .delete(
                                                                matchingRows:
                                                                    (rows) => rows
                                                                        .eqOrNull(
                                                                          'id',
                                                                          listViewViewListaSetoresRow
                                                                              .id,
                                                                        )
                                                                        .eqOrNull(
                                                                          'id_projeto',
                                                                          widget
                                                                              .paramIDProjeto,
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
                                                                    'Setor excluído com sucesso...',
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
                                                          ? SizedBox(width: 6.0)
                                                          : SizedBox(
                                                              height: 6.0)),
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
                                        'Total Setores: ${valueOrDefault<String>(
                                          stackViewQuantSetoresRow?.quantSetores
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
                                        'Maior perda dos setores: ${valueOrDefault<String>(
                                          formatNumber(
                                            stackViewQuantSetoresRow
                                                ?.maiorPerdaCarga,
                                            formatType: FormatType.decimal,
                                            decimalType:
                                                DecimalType.commaDecimal,
                                          ),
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
                                ],
                              ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 150.0,
                              decoration: BoxDecoration(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 200.0,
                    decoration: BoxDecoration(),
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: Flex(
                      direction: (MediaQuery.sizeOf(context).width >= 480.0)
                          ? Axis.horizontal
                          : Axis.vertical,
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Builder(
                          builder: (context) => Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 10.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                var _shouldSetState = false;
                                var confirmDialogResponse = await showDialog<
                                        bool>(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return WebViewAware(
                                          child: AlertDialog(
                                            title: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                              ptText: 'Atenção!',
                                              enText: 'Attention!',
                                              esText: '¡Atención!',
                                            )),
                                            content: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                              ptText:
                                                  'Deseja criar um novo Setor?',
                                              enText:
                                                  'Do you want to create a new sector?',
                                              esText:
                                                  '¿Desea crear un nuevo sector?',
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
                                _model.resultInsertSetor =
                                    await TblSetoresTable().insert({
                                  'user_id': currentUserUid,
                                  'id_profissional':
                                      FFAppState().varIDProfissionalLogado,
                                  'id_projeto': widget.paramIDProjeto,
                                  'situacao': false,
                                  'nome': stackViewQuantSetoresRow
                                              ?.quantSetores !=
                                          null
                                      ? 'Setor ${((stackViewQuantSetoresRow!.quantSetores!) + 1).toString()}'
                                      : 'Setor 1',
                                });
                                _shouldSetState = true;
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
                                        child: Cp0603BlocosListasWidget(
                                          paramIDProjeto:
                                              widget.paramIDProjeto!,
                                          paramIDSetor:
                                              _model.resultInsertSetor!.id,
                                          paramNomeSetor:
                                              _model.resultInsertSetor!.nome!,
                                        ),
                                      ),
                                    );
                                  },
                                );

                                safeSetState(
                                    () => _model.requestCompleter1 = null);
                                await _model.waitForRequestCompleted1();
                                safeSetState(
                                    () => _model.requestCompleter2 = null);
                                await _model.waitForRequestCompleted2();
                                if (_shouldSetState) safeSetState(() {});
                              },
                              text: FFLocalizations.of(context).getText(
                                's4wnrqjw' /* Novo Setor */,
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
                        Visibility(
                          visible: FFAppState().varEscolherInicio == 1,
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 10.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                var confirmDialogResponse = await showDialog<
                                        bool>(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return WebViewAware(
                                          child: AlertDialog(
                                            title: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                              ptText: 'Atenção!',
                                              enText: 'Attention!',
                                              esText: '¡Atención!',
                                            )),
                                            content: Text(
                                                FFLocalizations.of(context)
                                                    .getVariableText(
                                              ptText:
                                                  'Deseja Finalizar o projeto?',
                                              enText:
                                                  'Do you want to finish the project?',
                                              esText:
                                                  '¿Desea finalizar el proyecto?',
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
                                  await TblProjetosTable().update(
                                    data: {
                                      'projeto_finalizado': true,
                                    },
                                    matchingRows: (rows) => rows.eqOrNull(
                                      'id',
                                      widget.paramIDProjeto,
                                    ),
                                  );

                                  context.pushNamed(
                                    PgRelatorioWidget.routeName,
                                    queryParameters: {
                                      'paramIDProjeto': serializeParam(
                                        widget.paramIDProjeto,
                                        ParamType.int,
                                      ),
                                    }.withoutNulls,
                                  );
                                }
                              },
                              text: FFLocalizations.of(context).getText(
                                '49i1py5e' /* Finalizar Projeto */,
                              ),
                              icon: Icon(
                                Icons.check_sharp,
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
                        Visibility(
                          visible: FFAppState().varEscolherInicio == 2,
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 10.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                context.pushNamed(
                                  Pg0304LinhasPrincipaisListasWidget.routeName,
                                  queryParameters: {
                                    'paramIDProjeto': serializeParam(
                                      widget.paramIDProjeto,
                                      ParamType.int,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              text: FFLocalizations.of(context).getText(
                                'bmml0duq' /* Seguir */,
                              ),
                              icon: Icon(
                                Icons.arrow_forward,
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
                      ].divide((MediaQuery.sizeOf(context).width >= 480.0)
                          ? SizedBox(width: 8.0)
                          : SizedBox(height: 8.0)),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
