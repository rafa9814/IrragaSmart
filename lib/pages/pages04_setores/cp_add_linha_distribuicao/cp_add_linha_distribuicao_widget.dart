import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cp_add_linha_distribuicao_model.dart';
export 'cp_add_linha_distribuicao_model.dart';

class CpAddLinhaDistribuicaoWidget extends StatefulWidget {
  const CpAddLinhaDistribuicaoWidget({
    super.key,
    required this.paramCadastro,
    required this.paramIDProjeto,
    required this.paramIDSetor,
    required this.paramIDBloco,
    required this.paramIDLinhaDistribuicao,
    required this.paramTipoLinha,
    required this.paramLateralLocalizada,
    this.paramNumEmissorBlocoLocalizada,
    this.paramNumEmissorLaterais,
    required this.paramTrechoTrecho,
    required this.paramPressaoInicio,
    bool? tipoBlocoLoc,
  }) : this.tipoBlocoLoc = tipoBlocoLoc ?? false;

  final bool? paramCadastro;
  final int? paramIDProjeto;
  final int? paramIDSetor;
  final int? paramIDBloco;
  final int? paramIDLinhaDistribuicao;
  final String? paramTipoLinha;
  final bool? paramLateralLocalizada;
  final int? paramNumEmissorBlocoLocalizada;
  final double? paramNumEmissorLaterais;
  final bool? paramTrechoTrecho;
  final double? paramPressaoInicio;
  final bool tipoBlocoLoc;

  @override
  State<CpAddLinhaDistribuicaoWidget> createState() =>
      _CpAddLinhaDistribuicaoWidgetState();
}

class _CpAddLinhaDistribuicaoWidgetState
    extends State<CpAddLinhaDistribuicaoWidget> {
  late CpAddLinhaDistribuicaoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CpAddLinhaDistribuicaoModel());

    _model.numeroaspdistribuicaoFocusNode ??= FocusNode();

    _model.txtDiametroInternoFocusNode ??= FocusNode();

    _model.comprimentodistribuicaoFocusNode ??= FocusNode();

    _model.desniveldistribuicaoFocusNode ??= FocusNode();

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
      child: FutureBuilder<List<ViewPerdaAcumLinhasDistrRow>>(
        future: ViewPerdaAcumLinhasDistrTable().querySingleRow(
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
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            );
          }
          List<ViewPerdaAcumLinhasDistrRow>
              containerViewPerdaAcumLinhasDistrRowList = snapshot.data!;

          final containerViewPerdaAcumLinhasDistrRow =
              containerViewPerdaAcumLinhasDistrRowList.isNotEmpty
                  ? containerViewPerdaAcumLinhasDistrRowList.first
                  : null;

          return Container(
            decoration: BoxDecoration(),
            child: FutureBuilder<List<TblLinhaDistribuicaoRow>>(
              future: TblLinhaDistribuicaoTable().querySingleRow(
                queryFn: (q) => q.eqOrNull(
                  'id',
                  widget.paramIDLinhaDistribuicao,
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
                List<TblLinhaDistribuicaoRow>
                    containerTblLinhaDistribuicaoRowList = snapshot.data!;

                final containerTblLinhaDistribuicaoRow =
                    containerTblLinhaDistribuicaoRowList.isNotEmpty
                        ? containerTblLinhaDistribuicaoRowList.first
                        : null;

                return Container(
                  width: 450.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                widget.paramCadastro!
                                    ? 'Adicionar novo trecho'
                                    : 'Salvar trecho',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      fontSize: 18.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              if (kDebugMode)
                                FFButtonWidget(
                                  onPressed: () async {
                                    safeSetState(() {
                                      _model.numeroaspdistribuicaoTextController
                                          ?.text = '20';
                                    });
                                    safeSetState(() {
                                      _model
                                          .comprimentodistribuicaoTextController
                                          ?.text = '50';
                                    });
                                    safeSetState(() {
                                      _model.desniveldistribuicaoTextController
                                          ?.text = '2';
                                    });
                                    safeSetState(() {
                                      _model
                                          .dropDownDiametrodistribuicaoValueController
                                          ?.value = 75.0;
                                    });
                                    safeSetState(() {
                                      _model.dropDownPNValueController?.value =
                                          40.0;
                                    });
                                  },
                                  text: FFLocalizations.of(context).getText(
                                    'zs0v4iow' /* teste */,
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
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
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
                                    borderRadius: BorderRadius.circular(8.0),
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
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  size: 24.0,
                                ),
                              ),
                            ],
                          ),
                          Form(
                            key: _model.formKey,
                            autovalidateMode: AutovalidateMode.disabled,
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    child: TextFormField(
                                      controller: _model
                                              .numeroaspdistribuicaoTextController ??=
                                          TextEditingController(
                                        text: () {
                                          if ((widget.paramLateralLocalizada ==
                                                  true) &&
                                              (widget.paramCadastro == true) &&
                                              (widget.tipoBlocoLoc == false)) {
                                            return formatNumber(
                                              ((widget.paramNumEmissorBlocoLocalizada!) -
                                                      (widget
                                                          .paramNumEmissorLaterais!))
                                                  .round(),
                                              formatType: FormatType.custom,
                                              format: '#######',
                                              locale: '',
                                            );
                                          } else if ((widget
                                                      .paramLateralLocalizada ==
                                                  true) &&
                                              (widget.paramCadastro == true) &&
                                              (widget.tipoBlocoLoc == true)) {
                                            return formatNumber(
                                              (widget.paramNumEmissorBlocoLocalizada!) -
                                                  ((containerViewPerdaAcumLinhasDistrRow
                                                                      ?.comprimentoAcumulado ??
                                                                  0) /
                                                              FFAppState()
                                                                  .espacoLaterais)
                                                          .round() *
                                                      (widget.paramNumEmissorLaterais ??
                                                              0)
                                                          .round(),
                                              formatType: FormatType.custom,
                                              format: '###########',
                                              locale: '',
                                            );
                                          } else {
                                            return containerTblLinhaDistribuicaoRow
                                                ?.numeroAspersores
                                                ?.toString();
                                          }
                                        }(),
                                      ),
                                      focusNode:
                                          _model.numeroaspdistribuicaoFocusNode,
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          '0p2ite7p' /* Digite o Número de Emissores */,
                                        ),
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      keyboardType: TextInputType.number,
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      validator: _model
                                          .numeroaspdistribuicaoTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9]'))
                                      ],
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 0.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        safeSetState(() {
                                          _model
                                              .numeroaspdistribuicaoTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .numeroaspdistribuicaoTextController
                                              .text));
                                        });
                                        if (_model.numeroaspdistribuicaoTextController
                                                    .text ==
                                                '') {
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
                                                        'Digite o número de emissores!',
                                                    enText:
                                                        'Enter the number of emitters!',
                                                    esText:
                                                        '¡Ingrese el número de emisores!',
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
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return WebViewAware(
                                              child: AlertDialog(
                                                title: Text(
                                                    FFLocalizations.of(context)
                                                        .getVariableText(
                                                  ptText: 'Resultado',
                                                  enText: 'Result',
                                                  esText: 'Resultado',
                                                )),
                                                content: Text(functions
                                                    .diametrorecomendadoprin(
                                                        FFAppState()
                                                            .vazaoEmissor,
                                                        double.tryParse(_model
                                                            .numeroaspdistribuicaoTextController
                                                            .text),
                                                        FFLocalizations.of(
                                                                context)
                                                            .languageCode)!),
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
                                      },
                                      text: FFLocalizations.of(context).getText(
                                        'uvfdvx7y' /* Diâmetro Recomendado */,
                                      ),
                                      options: FFButtonOptions(
                                        width: 250.0,
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: FlutterFlowDropDown<double>(
                                    controller: _model
                                            .dropDownDiametrodistribuicaoValueController ??=
                                        FormFieldController<double>(
                                      _model.dropDownDiametrodistribuicaoValue ??=
                                          containerTblLinhaDistribuicaoRow
                                              ?.diametroTubo,
                                    ),
                                    options: List<double>.from([
                                      25.0,
                                      32.0,
                                      35.0,
                                      50.0,
                                      75.0,
                                      100.0,
                                      125.0,
                                      150.0
                                    ]),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        'rmw4q1it' /* Tubo de 25 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '1pbx3p6o' /* Tubo de 32 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'zoyza0pc' /* Tubo de 35 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'vbmu5mya' /* Tubo de 50 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'kmnhk6mc' /* Tubo de 75 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '03vw5cc3' /* Tubo de 100 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'av09xucl' /* Tubo de 125 mm */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '7yb0gfar' /* Tubo de 150 mm */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(() => _model
                                              .dropDownDiametrodistribuicaoValue =
                                          val);
                                      if ((_model.dropDownPNValue != null
                                              ? functions
                                                  .selecionarDiametroInterno(
                                                      _model
                                                          .dropDownDiametrodistribuicaoValue!,
                                                      _model.dropDownPNValue!,
                                                      0.0)
                                                  .toString()
                                              : '') ==
                                          '0') {
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return WebViewAware(
                                              child: AlertDialog(
                                                title: Text('Atenção!'),
                                                content: Text(
                                                    'Selecione uma combinação possível.'),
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
                                        safeSetState(() {
                                          _model
                                              .txtDiametroInternoTextController
                                              ?.text = '0';
                                        });
                                      } else {
                                        safeSetState(() {
                                          _model
                                              .txtDiametroInternoTextController
                                              ?.text = (_model.dropDownPNValue !=
                                                  null
                                              ? functions
                                                  .selecionarDiametroInterno(
                                                      _model
                                                          .dropDownDiametrodistribuicaoValue!,
                                                      _model.dropDownPNValue!,
                                                      0.0)
                                                  .toString()
                                              : '0');
                                        });
                                      }
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    maxHeight: 250.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      '910h5sni' /* Selecione o Diâmetro da Distri... */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    borderWidth: 0.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: FlutterFlowDropDown<double>(
                                    controller:
                                        _model.dropDownPNValueController ??=
                                            FormFieldController<double>(
                                      _model.dropDownPNValue ??=
                                          containerTblLinhaDistribuicaoRow?.pn,
                                    ),
                                    options:
                                        List<double>.from([40.0, 60.0, 80.0]),
                                    optionLabels: [
                                      FFLocalizations.of(context).getText(
                                        '6upta0o7' /* PN 40 */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        'p9kbwb8a' /* PN 60 */,
                                      ),
                                      FFLocalizations.of(context).getText(
                                        '7k2trsi9' /* PN 80 */,
                                      )
                                    ],
                                    onChanged: (val) async {
                                      safeSetState(
                                          () => _model.dropDownPNValue = val);
                                      if ((_model.dropDownDiametrodistribuicaoValue !=
                                                  null
                                              ? functions
                                                  .selecionarDiametroInterno(
                                                      _model
                                                          .dropDownDiametrodistribuicaoValue!,
                                                      _model.dropDownPNValue!,
                                                      0.0)
                                                  .toString()
                                              : '') ==
                                          '0') {
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return WebViewAware(
                                              child: AlertDialog(
                                                title: Text('Atenção!'),
                                                content: Text(
                                                    'Selecione uma combinação possível.'),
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
                                        safeSetState(() {
                                          _model
                                              .txtDiametroInternoTextController
                                              ?.text = '0';
                                        });
                                      } else {
                                        safeSetState(() {
                                          _model
                                              .txtDiametroInternoTextController
                                              ?.text = (_model
                                                      .dropDownDiametrodistribuicaoValue !=
                                                  null
                                              ? functions
                                                  .selecionarDiametroInterno(
                                                      _model
                                                          .dropDownDiametrodistribuicaoValue!,
                                                      _model.dropDownPNValue!,
                                                      0.0)
                                                  .toString()
                                              : '0');
                                        });
                                      }
                                    },
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'tk7kmkuo' /* Selecione o PN do Tubo */,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    elevation: 2.0,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    borderWidth: 0.0,
                                    borderRadius: 8.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: false,
                                    isMultiSelect: false,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    child: TextFormField(
                                      controller: _model
                                              .txtDiametroInternoTextController ??=
                                          TextEditingController(
                                        text: formatNumber(
                                          containerTblLinhaDistribuicaoRow
                                              ?.diametroInterno,
                                          formatType: FormatType.custom,
                                          format: '####.0#',
                                          locale: '',
                                        ),
                                      ),
                                      focusNode:
                                          _model.txtDiametroInternoFocusNode,
                                      autofocus: false,
                                      readOnly: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          '3wftjlsk' /* Diâmetro Interno */,
                                        ),
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      validator: _model
                                          .txtDiametroInternoTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9.,]'))
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    child: TextFormField(
                                      controller: _model
                                              .comprimentodistribuicaoTextController ??=
                                          TextEditingController(
                                        text: (widget.paramCadastro == true) &&
                                                (widget.paramTrechoTrecho ==
                                                    true)
                                            ? FFAppState()
                                                .espacoEmissor
                                                .toString()
                                            : containerTblLinhaDistribuicaoRow
                                                ?.comprimento
                                                ?.toString(),
                                      ),
                                      focusNode: _model
                                          .comprimentodistribuicaoFocusNode,
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          '1935o3n6' /* Digite o Comprimento do Trecho... */,
                                        ),
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      validator: _model
                                          .comprimentodistribuicaoTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9.,]'))
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 1.0,
                                    child: TextFormField(
                                      controller: _model
                                              .desniveldistribuicaoTextController ??=
                                          TextEditingController(
                                        text: containerTblLinhaDistribuicaoRow
                                            ?.desnivel
                                            ?.toString(),
                                      ),
                                      focusNode:
                                          _model.desniveldistribuicaoFocusNode,
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'grxl3l5y' /* Digite o Desnível (m) */,
                                        ),
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              signed: true, decimal: true),
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      validator: _model
                                          .desniveldistribuicaoTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9.,-]'))
                                      ],
                                    ),
                                  ),
                                ),
                                if (widget.paramCadastro ?? true)
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 0.0),
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          safeSetState(() {
                                            _model
                                                .numeroaspdistribuicaoTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .numeroaspdistribuicaoTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .comprimentodistribuicaoTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .comprimentodistribuicaoTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .desniveldistribuicaoTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .desniveldistribuicaoTextController
                                                .text));
                                          });
                                          if (_model.formKey.currentState ==
                                                  null ||
                                              !_model.formKey.currentState!
                                                  .validate()) {
                                            return;
                                          }
                                          if (_model
                                                  .dropDownDiametrodistribuicaoValue ==
                                              null) {
                                            await showDialog(
                                              context: context,
                                              builder: (alertDialogContext) {
                                                return WebViewAware(
                                                  child: AlertDialog(
                                                    title: Text('Ateção!'),
                                                    content: Text(
                                                        'Selecione o diâmetro.'),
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
                                          if (_model.dropDownPNValue == null) {
                                            await showDialog(
                                              context: context,
                                              builder: (alertDialogContext) {
                                                return WebViewAware(
                                                  child: AlertDialog(
                                                    title: Text('Atenção!'),
                                                    content:
                                                        Text('Selecione o PN.'),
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
                                          if (_model
                                                  .dropDownDiametrodistribuicaoValue ==
                                              null) {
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
                                                          'Escolha o diâmetro da tubulação!',
                                                      enText:
                                                          'Choose the diameter of the pipe!',
                                                      esText:
                                                          '¡Elija el diámetro de la tubería!',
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
                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return WebViewAware(
                                                child: AlertDialog(
                                                  title: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                    ptText: 'Resultado',
                                                    enText: 'Result',
                                                    esText: 'Resultado',
                                                  )),
                                                  content: Text(functions.fcConverterListaParaString(
                                                      functions
                                                          .perdaCargaDistr(
                                                              double.parse(_model
                                                                  .txtDiametroInternoTextController
                                                                  .text),
                                                              double.parse(_model
                                                                  .comprimentodistribuicaoTextController
                                                                  .text),
                                                              double.parse(_model
                                                                  .desniveldistribuicaoTextController
                                                                  .text),
                                                              double.parse(_model
                                                                  .numeroaspdistribuicaoTextController
                                                                  .text),
                                                              FFAppState()
                                                                  .vazaoEmissor,
                                                              valueOrDefault<
                                                                  double>(
                                                                containerViewPerdaAcumLinhasDistrRow
                                                                    ?.totalPerdaCarga,
                                                                0.0,
                                                              ),
                                                              FFAppState()
                                                                  .pressaoEmissor,
                                                              true,
                                                              widget
                                                                  .paramLateralLocalizada!,
                                                              FFAppState()
                                                                  .espacoLaterais,
                                                              widget.paramPressaoInicio!,
                                                              FFLocalizations.of(context).languageCode)!
                                                          .toList())),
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
                                        },
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'i1g6699y' /* Pré-visualizar cálculo */,
                                        ),
                                        icon: Icon(
                                          Icons.text_snippet,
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
                                    ),
                                  ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 10.0, 0.0, 10.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        var _shouldSetState = false;
                                        safeSetState(() {
                                          _model
                                              .numeroaspdistribuicaoTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .numeroaspdistribuicaoTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .comprimentodistribuicaoTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .comprimentodistribuicaoTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .desniveldistribuicaoTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .desniveldistribuicaoTextController
                                              .text));
                                        });
                                        if (_model.formKey.currentState ==
                                                null ||
                                            !_model.formKey.currentState!
                                                .validate()) {
                                          return;
                                        }
                                        if (_model
                                                .dropDownDiametrodistribuicaoValue ==
                                            null) {
                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return WebViewAware(
                                                child: AlertDialog(
                                                  title: Text('Ateção!'),
                                                  content: Text(
                                                      'Selecione o diâmetro.'),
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
                                        if (_model.dropDownPNValue == null) {
                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return WebViewAware(
                                                child: AlertDialog(
                                                  title: Text('Atenção!'),
                                                  content:
                                                      Text('Selecione o PN.'),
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
                                        if ((_model.dropDownDiametrodistribuicaoValue ==
                                                0.0) ||
                                            (_model.dropDownDiametrodistribuicaoValue ==
                                                null)) {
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
                                                        'Selecione o diâmetro.',
                                                    enText:
                                                        'Select the diameter.',
                                                    esText:
                                                        'Seleccione el diámetro.',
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
                                          if (_shouldSetState)
                                            safeSetState(() {});
                                          return;
                                        }
                                        if (widget.paramCadastro == true) {
                                          _model.queryQuantTrechosBloco =
                                              await ViewQuantLinhasBlocosLnDistTable()
                                                  .queryRows(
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
                                          );
                                          _shouldSetState = true;
                                          await TblLinhaDistribuicaoTable()
                                              .insert({
                                            'id_projeto':
                                                widget.paramIDProjeto,
                                            'id_profissional': FFAppState()
                                                .varIDProfissionalLogado,
                                            'comprimento': double.tryParse(_model
                                                .comprimentodistribuicaoTextController
                                                .text),
                                            'desnivel': double.tryParse(_model
                                                .desniveldistribuicaoTextController
                                                .text),
                                            'perda_carga': functions.caConverterStringPDouble(functions
                                                .perdaCargaDistr(
                                                    double.parse(_model
                                                        .txtDiametroInternoTextController
                                                        .text),
                                                    double.parse(_model
                                                        .comprimentodistribuicaoTextController
                                                        .text),
                                                    double.parse(_model
                                                        .desniveldistribuicaoTextController
                                                        .text),
                                                    double.parse(_model
                                                        .numeroaspdistribuicaoTextController
                                                        .text),
                                                    FFAppState().vazaoEmissor,
                                                    0.0,
                                                    FFAppState().pressaoEmissor,
                                                    false,
                                                    widget
                                                        .paramLateralLocalizada!,
                                                    FFAppState().espacoLaterais,
                                                    widget.paramPressaoInicio!,
                                                    FFLocalizations.of(context)
                                                        .languageCode)!
                                                .firstOrNull!),
                                            'vazao': (FFAppState()
                                                        .vazaoEmissor ??
                                                    0) *
                                                (int.tryParse(_model
                                                        .numeroaspdistribuicaoTextController
                                                        .text) ??
                                                    0) /
                                                1000,
                                            'situacao': true,
                                            'user_id': currentUserUid,
                                            'id_setor': widget.paramIDSetor,
                                            'id_bloco': widget.paramIDBloco,
                                            'nome': _model
                                                        .queryQuantTrechosBloco!
                                                        .length >
                                                    0
                                                ? 'Trecho ${((_model.queryQuantTrechosBloco!.firstOrNull!.quantLinhas!) + 1).toString()}'
                                                : 'Trecho 1',
                                            'numero_aspersores': int.tryParse(_model
                                                .numeroaspdistribuicaoTextController
                                                .text),
                                            'diametro_tubo': _model
                                                .dropDownDiametrodistribuicaoValue,
                                            'denivel': double.tryParse(_model
                                                .desniveldistribuicaoTextController
                                                .text),
                                            'diametro_interno': double.tryParse(
                                                _model
                                                    .txtDiametroInternoTextController
                                                    .text),
                                            'pn': _model.dropDownPNValue,
                                            'pressao_fim': functions.caConverterStringPDouble(
                                                functions
                                                    .perdaCargaDistr(
                                                        double.parse(_model
                                                            .txtDiametroInternoTextController
                                                            .text),
                                                        double.parse(_model
                                                            .comprimentodistribuicaoTextController
                                                            .text),
                                                        double.parse(_model
                                                            .desniveldistribuicaoTextController
                                                            .text),
                                                        double.parse(_model
                                                            .numeroaspdistribuicaoTextController
                                                            .text),
                                                        FFAppState()
                                                            .vazaoEmissor,
                                                        valueOrDefault<double>(
                                                          containerViewPerdaAcumLinhasDistrRow
                                                              ?.perdaAcumulada,
                                                          0.0,
                                                        ),
                                                        FFAppState()
                                                            .pressaoEmissor,
                                                        false,
                                                        widget
                                                            .paramLateralLocalizada!,
                                                        FFAppState()
                                                            .espacoLaterais,
                                                        widget
                                                            .paramPressaoInicio!,
                                                        FFLocalizations.of(
                                                                context)
                                                            .languageCode)!
                                                    .lastOrNull!),
                                            'tipo_linha':
                                                widget.paramTipoLinha,
                                            'id_distribuicao': widget
                                                .paramIDLinhaDistribuicao,
                                          });
                                        } else {
                                          await TblLinhaDistribuicaoTable()
                                              .update(
                                            data: {
                                              'comprimento': double.tryParse(_model
                                                  .comprimentodistribuicaoTextController
                                                  .text),
                                              'desnivel': double.tryParse(_model
                                                  .desniveldistribuicaoTextController
                                                  .text),
                                              'perda_carga': functions.caConverterStringPDouble(functions
                                                  .perdaCargaDistr(
                                                      double.parse(_model
                                                          .txtDiametroInternoTextController
                                                          .text),
                                                      double.parse(_model
                                                          .comprimentodistribuicaoTextController
                                                          .text),
                                                      double.parse(_model
                                                          .desniveldistribuicaoTextController
                                                          .text),
                                                      double.parse(_model
                                                          .numeroaspdistribuicaoTextController
                                                          .text),
                                                      FFAppState().vazaoEmissor,
                                                      0.0,
                                                      FFAppState()
                                                          .pressaoEmissor,
                                                      false,
                                                      widget
                                                          .paramLateralLocalizada!,
                                                      FFAppState()
                                                          .espacoLaterais,
                                                      widget
                                                          .paramPressaoInicio!,
                                                      FFLocalizations.of(context)
                                                          .languageCode)!
                                                  .firstOrNull!),
                                              'vazao': (FFAppState()
                                                          .vazaoEmissor ??
                                                      0) *
                                                  (int.tryParse(_model
                                                          .numeroaspdistribuicaoTextController
                                                          .text) ??
                                                      0) /
                                                  1000,
                                              'situacao': true,
                                              'numero_aspersores': int.tryParse(
                                                  _model
                                                      .numeroaspdistribuicaoTextController
                                                      .text),
                                              'diametro_tubo': _model
                                                  .dropDownDiametrodistribuicaoValue,
                                              'denivel': double.tryParse(_model
                                                  .desniveldistribuicaoTextController
                                                  .text),
                                              'diametro_interno':
                                                  double.tryParse(_model
                                                      .txtDiametroInternoTextController
                                                      .text),
                                              'pn': _model.dropDownPNValue,
                                              'pressao_fim': functions.caConverterStringPDouble(
                                                  functions
                                                      .perdaCargaDistr(
                                                          double.parse(_model
                                                              .txtDiametroInternoTextController
                                                              .text),
                                                          double.parse(_model
                                                              .comprimentodistribuicaoTextController
                                                              .text),
                                                          double.parse(_model
                                                              .desniveldistribuicaoTextController
                                                              .text),
                                                          double.parse(_model
                                                              .numeroaspdistribuicaoTextController
                                                              .text),
                                                          FFAppState()
                                                              .vazaoEmissor,
                                                          valueOrDefault<
                                                              double>(
                                                            containerViewPerdaAcumLinhasDistrRow
                                                                ?.perdaAcumulada,
                                                            0.0,
                                                          ),
                                                          FFAppState()
                                                              .pressaoEmissor,
                                                          false,
                                                          widget
                                                              .paramLateralLocalizada!,
                                                          FFAppState()
                                                              .espacoLaterais,
                                                          widget
                                                              .paramPressaoInicio!,
                                                          FFLocalizations.of(context)
                                                              .languageCode)!
                                                      .lastOrNull!),
                                              'id_distribuicao': widget
                                                  .paramIDLinhaDistribuicao,
                                            },
                                            matchingRows: (rows) =>
                                                rows.eqOrNull(
                                              'id',
                                              widget.paramIDLinhaDistribuicao,
                                            ),
                                          );
                                        }

                                        Navigator.pop(context);
                                        if (_shouldSetState)
                                          safeSetState(() {});
                                      },
                                      text: widget.paramCadastro!
                                          ? 'Adicionar Trecho'
                                          : 'Salvar  Trecho',
                                      icon: Icon(
                                        Icons.check_sharp,
                                        size: 15.0,
                                      ),
                                      options: FFButtonOptions(
                                        width: 250.0,
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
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
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
