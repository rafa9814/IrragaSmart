import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cp_add_trecho_linha_princ_model.dart';
export 'cp_add_trecho_linha_princ_model.dart';

class CpAddTrechoLinhaPrincWidget extends StatefulWidget {
  const CpAddTrechoLinhaPrincWidget({
    super.key,
    required this.paramCadastro,
    required this.paramIDProjeto,
    required this.paramIDLinhaPrincipal,
    this.paramIDTrecho,
  });

  final bool? paramCadastro;
  final int? paramIDProjeto;
  final int? paramIDLinhaPrincipal;
  final int? paramIDTrecho;

  @override
  State<CpAddTrechoLinhaPrincWidget> createState() =>
      _CpAddTrechoLinhaPrincWidgetState();
}

class _CpAddTrechoLinhaPrincWidgetState
    extends State<CpAddTrechoLinhaPrincWidget> {
  late CpAddTrechoLinhaPrincModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CpAddTrechoLinhaPrincModel());

    _model.numeroaspersoresPrinFocusNode ??= FocusNode();

    _model.txtDiametroInternoFocusNode ??= FocusNode();

    _model.txtcomprimentoPrinFocusNode ??= FocusNode();

    _model.desnivelPrinFocusNode ??= FocusNode();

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
      child: FutureBuilder<List<TblLinhaPrincipalTrechosRow>>(
        future: TblLinhaPrincipalTrechosTable().querySingleRow(
          queryFn: (q) => q.eqOrNull(
            'id',
            widget.paramIDTrecho,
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
          List<TblLinhaPrincipalTrechosRow>
              containerTblLinhaPrincipalTrechosRowList = snapshot.data!;

          final containerTblLinhaPrincipalTrechosRow =
              containerTblLinhaPrincipalTrechosRowList.isNotEmpty
                  ? containerTblLinhaPrincipalTrechosRowList.first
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
                              : 'Salvar ${containerTblLinhaPrincipalTrechosRow?.nome}',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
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
                        if (kDebugMode &&
                            responsiveVisibility(
                              context: context,
                              phone: false,
                            ))
                          FFButtonWidget(
                            onPressed: () async {
                              safeSetState(() {
                                _model.numeroaspersoresPrinTextController
                                    ?.text = '20';
                              });
                              safeSetState(() {
                                _model.dropDownMaterialValueController?.value =
                                    0.0;
                              });
                              safeSetState(() {
                                _model.desnivelPrinTextController?.text = '2';
                              });
                              safeSetState(() {
                                _model.dropDownDiametroprincipalValueController
                                    ?.value = 75.0;
                              });
                              safeSetState(() {
                                _model.dropDownPNValueController?.value = 60.0;
                              });
                              safeSetState(() {
                                _model.txtcomprimentoPrinTextController?.text =
                                    '50';
                              });
                            },
                            text: FFLocalizations.of(context).getText(
                              '2e5gt58q' /* Teste */,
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
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.close,
                            color: FlutterFlowTheme.of(context).primaryText,
                            size: 24.0,
                          ),
                        ),
                      ],
                    ),
                    Form(
                      key: _model.formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                child: TextFormField(
                                  controller: _model
                                          .numeroaspersoresPrinTextController ??=
                                      TextEditingController(
                                    text: containerTblLinhaPrincipalTrechosRow
                                        ?.numAspessores
                                        ?.toString(),
                                  ),
                                  focusNode:
                                      _model.numeroaspersoresPrinFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.numeroaspersoresPrinTextController',
                                    Duration(milliseconds: 1),
                                    () async {
                                      FFAppState()
                                          .varAtualizarAlturaManometrica = true;
                                      safeSetState(() {});
                                    },
                                  ),
                                  autofocus: false,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    labelText:
                                        FFLocalizations.of(context).getText(
                                      'mvybeh2h' /* Número de Emissores */,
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
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  keyboardType: TextInputType.number,
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  validator: _model
                                      .numeroaspersoresPrinTextControllerValidator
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
                              child: FFButtonWidget(
                                onPressed: () async {
                                  safeSetState(() {
                                    _model.numeroaspersoresPrinTextController
                                        ?.text = ((String vartexto) {
                                      return vartexto.replaceAll(',', '.');
                                    }(_model.numeroaspersoresPrinTextController
                                        .text));
                                  });
                                  if (_model.numeroaspersoresPrinTextController
                                              .text ==
                                          '') {
                                    await showDialog(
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
                                                  'Digite o número de aspersores!',
                                              enText:
                                                  'Enter the number of sprinklers!',
                                              esText:
                                                  '¡Ingrese el número de aspersores!',
                                            )),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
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
                                          title: Text('Resultado'),
                                          content: Text(
                                              functions.diametrorecomendadoprin(
                                                  FFAppState().vazaoEmissor,
                                                  double.tryParse(_model
                                                      .numeroaspersoresPrinTextController
                                                      .text),
                                                  FFLocalizations.of(context)
                                                      .languageCode)!),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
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
                                  '853vcw0j' /* Diâmetro Recomendado */,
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
                            FlutterFlowDropDown<double>(
                              controller:
                                  _model.dropDownMaterialValueController ??=
                                      FormFieldController<double>(
                                _model.dropDownMaterialValue ??=
                                    containerTblLinhaPrincipalTrechosRow
                                        ?.material,
                              ),
                              options: List<double>.from([0.0, 1.0, 2.0]),
                              optionLabels: [
                                FFLocalizations.of(context).getText(
                                  's3dhkjop' /* Irriga */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'hdwjqda8' /* Defofo */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'g3aik00e' /* Biax */,
                                )
                              ],
                              onChanged: (val) async {
                                safeSetState(
                                    () => _model.dropDownMaterialValue = val);
                                if (((_model.dropDownDiametroprincipalValue !=
                                                null) &&
                                            (_model.dropDownPNValue != null)
                                        ? functions
                                            .selecionarDiametroInterno(
                                                _model
                                                    .dropDownDiametroprincipalValue!,
                                                _model.dropDownPNValue!,
                                                _model.dropDownMaterialValue!)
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
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.text = '0';
                                  });
                                } else {
                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.text = ((_model
                                                    .dropDownDiametroprincipalValue !=
                                                null) &&
                                            (_model.dropDownPNValue != null)
                                        ? functions
                                            .selecionarDiametroInterno(
                                                _model
                                                    .dropDownDiametroprincipalValue!,
                                                _model.dropDownPNValue!,
                                                _model.dropDownMaterialValue!)
                                            .toString()
                                        : '0');
                                  });
                                }

                                FFAppState().varAtualizarAlturaManometrica =
                                    true;
                                safeSetState(() {});
                              },
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              textStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              hintText: FFLocalizations.of(context).getText(
                                'rdeo4rvw' /* Selecione o Material */,
                              ),
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 24.0,
                              ),
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              elevation: 2.0,
                              borderColor:
                                  FlutterFlowTheme.of(context).secondaryText,
                              borderWidth: 0.0,
                              borderRadius: 8.0,
                              margin: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 12.0, 0.0),
                              hidesUnderline: true,
                              isOverButton: false,
                              isSearchable: false,
                              isMultiSelect: false,
                            ),
                            FlutterFlowDropDown<double>(
                              controller: _model
                                      .dropDownDiametroprincipalValueController ??=
                                  FormFieldController<double>(
                                _model.dropDownDiametroprincipalValue ??=
                                    containerTblLinhaPrincipalTrechosRow
                                        ?.diametro,
                              ),
                              options: List<double>.from([
                                25.0,
                                32.0,
                                35.0,
                                50.0,
                                75.0,
                                100.0,
                                125.0,
                                150.0,
                                200.0,
                                250.0,
                                300.0,
                                350.0,
                                400.0
                              ]),
                              optionLabels: [
                                FFLocalizations.of(context).getText(
                                  '2o5kf07s' /* Tubo de 25 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '1dpq56mx' /* Tubo de 32 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'ygmkhkig' /* Tubo de 35 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'fnloew69' /* Tubo de 50 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '7802m1ao' /* Tubo de 75 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'evlrrc7r' /* Tubo de 100 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'fok5cl9d' /* Tubo de 125 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'acwvzoxr' /* Tubo de 150 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'x8ibp4x0' /* Tubo de 200 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'y6dt5wtr' /* Tubo de 250 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '7g0by0f9' /* Tubo de 300 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '6odle4kl' /* Tubo de 350 mm */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'kd0qhev0' /* Tubo de 400 mm */,
                                )
                              ],
                              onChanged: (val) async {
                                safeSetState(() => _model
                                    .dropDownDiametroprincipalValue = val);
                                if (((_model.dropDownPNValue != null) &&
                                            (_model.dropDownMaterialValue !=
                                                null)
                                        ? functions
                                            .selecionarDiametroInterno(
                                                _model
                                                    .dropDownDiametroprincipalValue!,
                                                _model.dropDownPNValue!,
                                                _model.dropDownMaterialValue!)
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
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.text = '0';
                                  });
                                } else {
                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.text = ((_model.dropDownPNValue !=
                                                null) &&
                                            (_model.dropDownMaterialValue !=
                                                null)
                                        ? functions
                                            .selecionarDiametroInterno(
                                                _model
                                                    .dropDownDiametroprincipalValue!,
                                                _model.dropDownPNValue!,
                                                _model.dropDownMaterialValue!)
                                            .toString()
                                        : '0');
                                  });
                                }

                                FFAppState().varAtualizarAlturaManometrica =
                                    true;
                                safeSetState(() {});
                              },
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              maxHeight: 250.0,
                              searchHintTextStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                              searchTextStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              textStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              hintText: FFLocalizations.of(context).getText(
                                'w80j3slj' /* Selecione o Diâmetro da Linha ... */,
                              ),
                              searchHintText:
                                  FFLocalizations.of(context).getText(
                                'z2dcjbgm' /* Pesquisar */,
                              ),
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 24.0,
                              ),
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              elevation: 2.0,
                              borderColor:
                                  FlutterFlowTheme.of(context).secondaryText,
                              borderWidth: 0.0,
                              borderRadius: 8.0,
                              margin: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 12.0, 0.0),
                              hidesUnderline: true,
                              isOverButton: false,
                              isSearchable: true,
                              isMultiSelect: false,
                            ),
                            FlutterFlowDropDown<double>(
                              controller: _model.dropDownPNValueController ??=
                                  FormFieldController<double>(
                                _model.dropDownPNValue ??=
                                    containerTblLinhaPrincipalTrechosRow?.pn,
                              ),
                              options: List<double>.from(
                                  [40.0, 60.0, 80.0, 125.0, 145.0, 180.0]),
                              optionLabels: [
                                FFLocalizations.of(context).getText(
                                  '6bi3fjeo' /* PN 40 */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '1csfcppr' /* PN 60 */,
                                ),
                                FFLocalizations.of(context).getText(
                                  'k4s8j7s5' /* PN 80 */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '2kuwlgdt' /* PN 125 */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '78nfm96n' /* PN 145 */,
                                ),
                                FFLocalizations.of(context).getText(
                                  '1soildr3' /* PN 180 */,
                                )
                              ],
                              onChanged: (val) async {
                                safeSetState(
                                    () => _model.dropDownPNValue = val);
                                if (((_model.dropDownDiametroprincipalValue !=
                                                null) &&
                                            (_model.dropDownMaterialValue !=
                                                null)
                                        ? functions
                                            .selecionarDiametroInterno(
                                                _model
                                                    .dropDownDiametroprincipalValue!,
                                                _model.dropDownPNValue!,
                                                _model.dropDownMaterialValue!)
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
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.text = '0';
                                  });
                                } else {
                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.text = ((_model
                                                    .dropDownDiametroprincipalValue !=
                                                null) &&
                                            (_model.dropDownMaterialValue !=
                                                null)
                                        ? functions
                                            .selecionarDiametroInterno(
                                                _model
                                                    .dropDownDiametroprincipalValue!,
                                                _model.dropDownPNValue!,
                                                _model.dropDownMaterialValue!)
                                            .toString()
                                        : '0');
                                  });
                                }

                                FFAppState().varAtualizarAlturaManometrica =
                                    true;
                                safeSetState(() {});
                              },
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              textStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              hintText: FFLocalizations.of(context).getText(
                                '09gff9ps' /* Selecione o PN */,
                              ),
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 24.0,
                              ),
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              elevation: 2.0,
                              borderColor:
                                  FlutterFlowTheme.of(context).secondaryText,
                              borderWidth: 0.0,
                              borderRadius: 8.0,
                              margin: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 12.0, 0.0),
                              hidesUnderline: true,
                              isOverButton: false,
                              isSearchable: false,
                              isMultiSelect: false,
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              child: TextFormField(
                                controller:
                                    _model.txtDiametroInternoTextController ??=
                                        TextEditingController(
                                  text: containerTblLinhaPrincipalTrechosRow
                                      ?.diametroInterno
                                      ?.toString(),
                                ),
                                focusNode: _model.txtDiametroInternoFocusNode,
                                onChanged: (_) => EasyDebounce.debounce(
                                  '_model.txtDiametroInternoTextController',
                                  Duration(milliseconds: 2000),
                                  () async {
                                    FFAppState().varAtualizarAlturaManometrica =
                                        true;
                                    safeSetState(() {});
                                  },
                                ),
                                autofocus: false,
                                readOnly: true,
                                obscureText: false,
                                decoration: InputDecoration(
                                  isDense: true,
                                  labelText:
                                      FFLocalizations.of(context).getText(
                                    'c29isqrv' /* Diâmetro Interno  (mm) */,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  filled: true,
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                cursorColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                validator: _model
                                    .txtDiametroInternoTextControllerValidator
                                    .asValidator(context),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9.,]'))
                                ],
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              child: TextFormField(
                                controller:
                                    _model.txtcomprimentoPrinTextController ??=
                                        TextEditingController(
                                  text: containerTblLinhaPrincipalTrechosRow
                                      ?.comprimento
                                      ?.toString(),
                                ),
                                focusNode: _model.txtcomprimentoPrinFocusNode,
                                onChanged: (_) => EasyDebounce.debounce(
                                  '_model.txtcomprimentoPrinTextController',
                                  Duration(milliseconds: 1),
                                  () async {
                                    FFAppState().varAtualizarAlturaManometrica =
                                        true;
                                    safeSetState(() {});
                                  },
                                ),
                                autofocus: false,
                                obscureText: false,
                                decoration: InputDecoration(
                                  isDense: true,
                                  labelText:
                                      FFLocalizations.of(context).getText(
                                    'vu0qtxpb' /* Comprimento (m) */,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  filled: true,
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                cursorColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                validator: _model
                                    .txtcomprimentoPrinTextControllerValidator
                                    .asValidator(context),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9.,]'))
                                ],
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              child: TextFormField(
                                controller:
                                    _model.desnivelPrinTextController ??=
                                        TextEditingController(
                                  text: containerTblLinhaPrincipalTrechosRow
                                      ?.desnivel
                                      ?.toString(),
                                ),
                                focusNode: _model.desnivelPrinFocusNode,
                                onChanged: (_) => EasyDebounce.debounce(
                                  '_model.desnivelPrinTextController',
                                  Duration(milliseconds: 1),
                                  () async {
                                    FFAppState().varAtualizarAlturaManometrica =
                                        true;
                                    safeSetState(() {});
                                  },
                                ),
                                autofocus: false,
                                obscureText: false,
                                decoration: InputDecoration(
                                  isDense: true,
                                  labelText:
                                      FFLocalizations.of(context).getText(
                                    'ombrylwn' /* Desnível (m) */,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  filled: true,
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        signed: true, decimal: true),
                                cursorColor:
                                    FlutterFlowTheme.of(context).primaryText,
                                validator: _model
                                    .desnivelPrinTextControllerValidator
                                    .asValidator(context),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp('[0-9.,-]'))
                                ],
                              ),
                            ),
                            if (widget.paramCadastro == true)
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    safeSetState(() {
                                      _model.numeroaspersoresPrinTextController
                                          ?.text = ((String vartexto) {
                                        return vartexto.replaceAll(',', '.');
                                      }(_model
                                          .numeroaspersoresPrinTextController
                                          .text));
                                    });
                                    safeSetState(() {
                                      _model.txtcomprimentoPrinTextController
                                          ?.text = ((String vartexto) {
                                        return vartexto.replaceAll(',', '.');
                                      }(_model.txtcomprimentoPrinTextController
                                          .text));
                                    });
                                    safeSetState(() {
                                      _model.desnivelPrinTextController?.text =
                                          ((String vartexto) {
                                        return vartexto.replaceAll(',', '.');
                                      }(_model.desnivelPrinTextController
                                              .text));
                                    });
                                    if (_model.formKey.currentState == null ||
                                        !_model.formKey.currentState!
                                            .validate()) {
                                      return;
                                    }
                                    if (_model.dropDownMaterialValue == null) {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return WebViewAware(
                                            child: AlertDialog(
                                              title: Text('Atenção!'),
                                              content:
                                                  Text('Selecione o Material'),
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
                                    if (_model.dropDownDiametroprincipalValue ==
                                        null) {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return WebViewAware(
                                            child: AlertDialog(
                                              title: Text('Atensão!'),
                                              content:
                                                  Text('Selecione o diâmetro'),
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
                                              content: Text('Selecione o PN'),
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
                                    _model.queryQuantTrechosPrinc3 =
                                        await ViewQuantLinhasPrincTrechoTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'id_projeto',
                                            widget.paramIDProjeto,
                                          )
                                          .eqOrNull(
                                            'user_id',
                                            currentUserUid,
                                          )
                                          .eqOrNull(
                                            'id_linha_principal',
                                            widget.paramIDLinhaPrincipal,
                                          ),
                                    );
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
                                            content:
                                                Text(valueOrDefault<String>(
                                              functions.perdaCargaPrin(
                                                  double.parse(_model
                                                      .txtDiametroInternoTextController
                                                      .text),
                                                  double.parse(_model
                                                      .txtcomprimentoPrinTextController
                                                      .text),
                                                  double.parse(_model
                                                      .desnivelPrinTextController
                                                      .text),
                                                  double.parse(_model
                                                      .numeroaspersoresPrinTextController
                                                      .text),
                                                  FFAppState().vazaoEmissor,
                                                  FFAppState().alturaEmissor,
                                                  FFAppState().perdaValvula,
                                                  FFAppState().pressaoEmissor,
                                                  FFAppState().perdaPrincipal,
                                                  _model
                                                      .queryQuantTrechosPrinc3
                                                      ?.firstOrNull
                                                      ?.quantLinhas,
                                                  FFLocalizations.of(context)
                                                      .languageCode),
                                              '0',
                                            )),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
                                                    alertDialogContext),
                                                child: Text('Ok'),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    );

                                    safeSetState(() {});
                                  },
                                  text: FFLocalizations.of(context).getText(
                                    'huyltw5g' /* Pré-visualizar cálculo */,
                                  ),
                                  icon: Icon(
                                    Icons.newspaper_sharp,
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
                              ),
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  var _shouldSetState = false;
                                  safeSetState(() {
                                    _model.numeroaspersoresPrinTextController
                                        ?.text = ((String vartexto) {
                                      return vartexto.replaceAll(',', '.');
                                    }(_model.numeroaspersoresPrinTextController
                                        .text));
                                  });
                                  safeSetState(() {
                                    _model.txtcomprimentoPrinTextController
                                        ?.text = ((String vartexto) {
                                      return vartexto.replaceAll(',', '.');
                                    }(_model.txtcomprimentoPrinTextController
                                        .text));
                                  });
                                  safeSetState(() {
                                    _model.desnivelPrinTextController?.text =
                                        ((String vartexto) {
                                      return vartexto.replaceAll(',', '.');
                                    }(_model.desnivelPrinTextController.text));
                                  });
                                  if (_model.formKey.currentState == null ||
                                      !_model.formKey.currentState!
                                          .validate()) {
                                    return;
                                  }
                                  if (_model.dropDownMaterialValue == null) {
                                    await showDialog(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return WebViewAware(
                                          child: AlertDialog(
                                            title: Text('Atenção!'),
                                            content:
                                                Text('Selecione o Material'),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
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
                                  if (_model.dropDownDiametroprincipalValue ==
                                      null) {
                                    await showDialog(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return WebViewAware(
                                          child: AlertDialog(
                                            title: Text('Atensão!'),
                                            content:
                                                Text('Selecione o diâmetro'),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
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
                                            content: Text('Selecione o PN'),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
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
                                  if ((_model.dropDownDiametroprincipalValue ==
                                          0.0) ||
                                      (_model.dropDownDiametroprincipalValue ==
                                          null)) {
                                    await showDialog(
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
                                              ptText: 'Selecione o diâmetro',
                                              enText: 'Select the diameter',
                                              esText: 'Seleccione el diámetro',
                                            )),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(
                                                    alertDialogContext),
                                                child: Text('Ok'),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  if (widget.paramCadastro!) {
                                    _model.queryQuantTrechosPrinc =
                                        await ViewQuantLinhasPrincTrechoTable()
                                            .queryRows(
                                      queryFn: (q) => q
                                          .eqOrNull(
                                            'id_projeto',
                                            widget.paramIDProjeto,
                                          )
                                          .eqOrNull(
                                            'user_id',
                                            currentUserUid,
                                          )
                                          .eqOrNull(
                                            'id_linha_principal',
                                            widget.paramIDLinhaPrincipal,
                                          ),
                                    );
                                    _shouldSetState = true;
                                    await TblLinhaPrincipalTrechosTable()
                                        .insert({
                                      'id_projeto': widget.paramIDProjeto,
                                      'user_id': currentUserUid,
                                      'id_profissional':
                                          FFAppState().varIDProfissionalLogado,
                                      'nome': _model.queryQuantTrechosPrinc!
                                                  .length >
                                              0
                                          ? 'Trecho ${((_model.queryQuantTrechosPrinc!.firstOrNull!.quantLinhas!) + 1).toString()}'
                                          : 'Trecho 1',
                                      'num_aspessores': int.tryParse(_model
                                          .numeroaspersoresPrinTextController
                                          .text),
                                      'diametro':
                                          _model.dropDownDiametroprincipalValue,
                                      'comprimento': double.tryParse(_model
                                          .txtcomprimentoPrinTextController
                                          .text),
                                      'desnivel': double.tryParse(_model
                                          .desnivelPrinTextController.text),
                                      'perda_carga': functions.perdaCargaPrinDouble(
                                          double.parse(_model
                                              .txtDiametroInternoTextController
                                              .text),
                                          double.parse(_model
                                              .txtcomprimentoPrinTextController
                                              .text),
                                          double.parse(_model
                                              .desnivelPrinTextController.text),
                                          double.parse(_model
                                              .numeroaspersoresPrinTextController
                                              .text),
                                          FFAppState().vazaoEmissor,
                                          FFAppState()
                                              .somaResultadosTrechosPrin),
                                      'vazao': FFAppState().vazaoEmissor,
                                      'situacao': true,
                                      'id_linha_principal':
                                          widget.paramIDLinhaPrincipal,
                                      'pn': _model.dropDownPNValue,
                                      'material': _model.dropDownMaterialValue,
                                      'diametro_interno': double.tryParse(_model
                                          .txtDiametroInternoTextController
                                          .text),
                                      'nome_tubo': (double diametro,
                                              double material, double pn) {
                                        return diametro.toString() +
                                            (material == 0
                                                ? ' Irriga'
                                                : material == 1
                                                    ? ' Defofo'
                                                    : material == 2
                                                        ? ' Biax'
                                                        : '') +
                                            ' PN' +
                                            pn.toString();
                                      }(
                                          _model
                                              .dropDownDiametroprincipalValue!,
                                          _model.dropDownMaterialValue!,
                                          _model.dropDownPNValue!),
                                    });
                                    await TblLinhaPrincipalTable().update(
                                      data: {
                                        'situacao': true,
                                      },
                                      matchingRows: (rows) => rows.eqOrNull(
                                        'id',
                                        widget.paramIDLinhaPrincipal,
                                      ),
                                    );
                                  } else {
                                    await TblLinhaPrincipalTrechosTable()
                                        .update(
                                      data: {
                                        'num_aspessores': int.tryParse(_model
                                            .numeroaspersoresPrinTextController
                                            .text),
                                        'diametro': _model
                                            .dropDownDiametroprincipalValue,
                                        'comprimento': double.tryParse(_model
                                            .txtcomprimentoPrinTextController
                                            .text),
                                        'desnivel': double.tryParse(_model
                                            .desnivelPrinTextController.text),
                                        'perda_carga': functions.perdaCargaPrinDouble(
                                            double.parse(_model
                                                .txtDiametroInternoTextController
                                                .text),
                                            double.parse(_model
                                                .txtcomprimentoPrinTextController
                                                .text),
                                            double.parse(_model
                                                .desnivelPrinTextController
                                                .text),
                                            double.parse(_model
                                                .numeroaspersoresPrinTextController
                                                .text),
                                            FFAppState().vazaoEmissor,
                                            FFAppState()
                                                .somaResultadosTrechosPrin),
                                        'vazao': FFAppState().vazaoEmissor,
                                        'situacao': true,
                                        'pn': _model.dropDownPNValue,
                                        'material':
                                            _model.dropDownMaterialValue,
                                        'diametro_interno': double.tryParse(
                                            _model
                                                .txtDiametroInternoTextController
                                                .text),
                                        'nome_tubo': (double diametro,
                                                double material, double pn) {
                                          return diametro.toString() +
                                              (material == 0
                                                  ? ' Irriga'
                                                  : material == 1
                                                      ? ' Defofo'
                                                      : material == 2
                                                          ? ' Biax'
                                                          : '') +
                                              ' PN' +
                                              pn.toString();
                                        }(
                                            _model
                                                .dropDownDiametroprincipalValue!,
                                            _model.dropDownMaterialValue!,
                                            _model.dropDownPNValue!),
                                      },
                                      matchingRows: (rows) => rows
                                          .eqOrNull(
                                            'user_id',
                                            currentUserUid,
                                          )
                                          .eqOrNull(
                                            'id',
                                            widget.paramIDTrecho,
                                          ),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            ptText:
                                                'Edição realizada com sucesso!',
                                            enText:
                                                'Edit completed successfully!',
                                            esText:
                                                '¡Edición realizada con éxito!',
                                          ),
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  }

                                  safeSetState(() {
                                    _model.txtDiametroInternoTextController
                                        ?.clear();
                                    _model.desnivelPrinTextController?.clear();
                                    _model.numeroaspersoresPrinTextController
                                        ?.clear();
                                    _model.txtcomprimentoPrinTextController
                                        ?.clear();
                                  });
                                  FFAppState().varAtualizarAlturaManometrica =
                                      true;
                                  safeSetState(() {});
                                  Navigator.pop(context);
                                  if (_shouldSetState) safeSetState(() {});
                                },
                                text: widget.paramCadastro!
                                    ? FFLocalizations.of(context)
                                        .getVariableText(
                                        ptText: 'Adicionar Trecho',
                                        enText: 'Add Section',
                                        esText: 'Agregar Tramo',
                                      )
                                    : FFLocalizations.of(context)
                                        .getVariableText(
                                        ptText: 'Salvar  Trecho',
                                        enText: 'Save Section',
                                        esText: 'Guardar Tramo',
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
                          ].divide(SizedBox(height: 10.0)),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(height: 10.0)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
