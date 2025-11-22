import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/pages/pages01/cp_calcular_lamina_liquida/cp_calcular_lamina_liquida_widget.dart';
import '/pages/pages01/cp_gerar_d_x_f/cp_gerar_d_x_f_widget.dart';
import '/pages/pages04_setores/cp_05_02_setores_listas/cp0502_setores_listas_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:aligned_tooltip/aligned_tooltip.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'pg0101_dados_model.dart';
export 'pg0101_dados_model.dart';

class Pg0101DadosWidget extends StatefulWidget {
  const Pg0101DadosWidget({
    super.key,
    required this.paramCadastro,
    this.paramIDProjeto,
  });

  final bool? paramCadastro;
  final int? paramIDProjeto;

  static String routeName = 'pg_01_01_dados';
  static String routePath = '/dados';

  @override
  State<Pg0101DadosWidget> createState() => _Pg0101DadosWidgetState();
}

class _Pg0101DadosWidgetState extends State<Pg0101DadosWidget> {
  late Pg0101DadosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Pg0101DadosModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      FFAppState().varAtualizarAlturaManometrica = false;
      safeSetState(() {});
    });

    _model.proprietarioFocusNode ??= FocusNode();

    _model.fazendaFocusNode ??= FocusNode();

    _model.municipioFocusNode ??= FocusNode();

    _model.telefoneFocusNode ??= FocusNode();

    _model.telefoneMask = MaskTextInputFormatter(mask: '(##) #####-####');

    _model.txteficienciaIrrigacaoFocusNode ??= FocusNode();

    _model.areairrigadaFocusNode ??= FocusNode();

    _model.culturaFocusNode ??= FocusNode();

    _model.txtespacoentrePlanFocusNode ??= FocusNode();

    _model.txtespacoLinhasPlanFocusNode ??= FocusNode();

    _model.txtAreaSobreadaFocusNode ??= FocusNode();
    _model.txtAreaSobreadaFocusNode!.addListener(
      () async {
        safeSetState(() {
          _model.txtAreaSobreadaTextController?.text = ((String vartexto) {
            return double.parse(vartexto.replaceAll(',', '.'));
          }(_model.txtAreaSobreadaTextController.text))
              .toString();
        });
        safeSetState(() {
          _model.txtFatorCoberturaTextController?.text =
              (double.parse(_model.txtAreaSobreadaTextController.text) +
                      (0.15 *
                          (1 -
                              double.parse(
                                  _model.txtAreaSobreadaTextController.text))))
                  .toString();
        });
      },
    );

    _model.txtFatorCoberturaFocusNode ??= FocusNode();

    _model.laminaliquidaFocusNode ??= FocusNode();

    _model.turnoregaFocusNode ??= FocusNode();

    _model.modeloemissorFocusNode ??= FocusNode();

    _model.vazaoemissorFocusNode ??= FocusNode();

    _model.pressaoservicoFocusNode ??= FocusNode();

    _model.numerosetoresFocusNode ??= FocusNode();

    _model.espacamentoemissoresFocusNode ??= FocusNode();

    _model.espacamentolateraisFocusNode ??= FocusNode();

    _model.alturaEmissorFocusNode ??= FocusNode();

    _model.perdadecargavalvulaFocusNode ??= FocusNode();

    _model.txtNomeValvulaFocusNode ??= FocusNode();

    _model.txtvazaomaxValvulaFocusNode ??= FocusNode();

    _model.txtLaminaBrutaFocusNode ??= FocusNode();

    _model.txtVolumePlantaFocusNode ??= FocusNode();

    _model.txtFuncSetorFocusNode ??= FocusNode();

    _model.txtIrrigacaoDiaFocusNode ??= FocusNode();

    _model.txtNumBlocosFocusNode ??= FocusNode();

    _model.txtEmissoresBlocoFocusNode ??= FocusNode();

    _model.txtemissorSetorFocusNode ??= FocusNode();

    _model.txtEmissorAreaFocusNode ??= FocusNode();

    _model.txtAreaSetorFocusNode ??= FocusNode();

    _model.txtVazaoSetorFocusNode ??= FocusNode();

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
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
                  if (_model.varVerificarAlteracaoDados == true) {
                    var confirmDialogResponse = await showDialog<bool>(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                title: Text(
                                    FFLocalizations.of(context).getVariableText(
                                  ptText: 'Dados alterados!',
                                  enText: 'Data altered!',
                                  esText: '¡Datos alterados!',
                                )),
                                content: Text(
                                    FFLocalizations.of(context).getVariableText(
                                  ptText: 'Deseja salvar alterações?',
                                  enText: 'Do you want to save changes?',
                                  esText: '¿Desea guardar los cambios?',
                                )),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(
                                        alertDialogContext, false),
                                    child: Text(FFLocalizations.of(context)
                                        .getVariableText(
                                      ptText: 'Não',
                                      enText: 'No',
                                      esText: 'No',
                                    )),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext, true),
                                    child: Text(FFLocalizations.of(context)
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
                      await _model.acSalvar(context);
                      context.safePop();
                    } else {
                      context.safePop();
                    }
                  } else {
                    context.safePop();
                  }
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
                    's2aaabke' /* Sistema de Irrigação */,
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
          child: FutureBuilder<List<TblProjetosRow>>(
            future: TblProjetosTable().querySingleRow(
              queryFn: (q) => q.eqOrNull(
                'id',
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
              List<TblProjetosRow> columnGeralDadosTblProjetosRowList =
                  snapshot.data!;

              final columnGeralDadosTblProjetosRow =
                  columnGeralDadosTblProjetosRowList.isNotEmpty
                      ? columnGeralDadosTblProjetosRowList.first
                      : null;

              return Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Flexible(
                    child: Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: Form(
                        key: _model.formKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              15.0, 10.0, 15.0, 10.0),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 10.0, 0.0, 0.0),
                                  child: Flex(
                                    direction:
                                        (MediaQuery.sizeOf(context).width >=
                                                480.0)
                                            ? Axis.horizontal
                                            : Axis.vertical,
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        child: Container(
                                          width: double.infinity,
                                          child: TextFormField(
                                            controller: _model
                                                    .proprietarioTextController ??=
                                                TextEditingController(
                                              text: kDebugMode &&
                                                      widget.paramCadastro!
                                                  ? 'TESTE DEBUG ${random_data.randomInteger(100, 999).toString()}'
                                                  : columnGeralDadosTblProjetosRow
                                                      ?.nomeProprietario,
                                            ),
                                            focusNode:
                                                _model.proprietarioFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.proprietarioTextController',
                                              Duration(milliseconds: 1),
                                              () async {
                                                _model.varVerificarAlteracaoDados =
                                                    true;
                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            autofillHints: [AutofillHints.name],
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'ohznl32f' /* Nome do Proprietário */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 14.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            validator: _model
                                                .proprietarioTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Container(
                                          width: double.infinity,
                                          child: TextFormField(
                                            controller:
                                                _model.fazendaTextController ??=
                                                    TextEditingController(
                                              text: kDebugMode &&
                                                      widget.paramCadastro!
                                                  ? 'TESTE DEBUG'
                                                  : columnGeralDadosTblProjetosRow
                                                      ?.nomeFazenda,
                                            ),
                                            focusNode: _model.fazendaFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.fazendaTextController',
                                              Duration(milliseconds: 1),
                                              () async {
                                                _model.varVerificarAlteracaoDados =
                                                    true;
                                                safeSetState(() {});
                                              },
                                            ),
                                            autofocus: false,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              isDense: true,
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '92d32922' /* Nome da Fazenda */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 14.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .error,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                            cursorColor:
                                                FlutterFlowTheme.of(context)
                                                    .primaryText,
                                            validator: _model
                                                .fazendaTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ),
                                    ].divide(
                                        (MediaQuery.sizeOf(context).width >=
                                                480.0)
                                            ? SizedBox(width: 8.0)
                                            : SizedBox(height: 8.0)),
                                  ),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller:
                                              _model.municipioTextController ??=
                                                  TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? 'TESTE DEBUG'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.municipio,
                                          ),
                                          focusNode: _model.municipioFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.municipioTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'y7dcqrom' /* Município */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .municipioTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller:
                                              _model.telefoneTextController ??=
                                                  TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '(38) 99999-9999'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.telefone,
                                          ),
                                          focusNode: _model.telefoneFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.telefoneTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          autofillHints: [
                                            AutofillHints
                                                .telephoneNumberNational
                                          ],
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'irog7o8s' /* Telefone */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: TextInputType.phone,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .telefoneTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            _model.telefoneMask
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: FutureBuilder<
                                          List<TblTiposIrrigacaoRow>>(
                                        future:
                                            TblTiposIrrigacaoTable().queryRows(
                                          queryFn: (q) => q
                                              .eqOrNull(
                                                'situacao',
                                                true,
                                              )
                                              .order('id', ascending: true),
                                        ),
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
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                          List<TblTiposIrrigacaoRow>
                                              dropTipoIrrigacaoTblTiposIrrigacaoRowList =
                                              snapshot.data!;

                                          return FlutterFlowDropDown<int>(
                                            controller: _model
                                                    .dropTipoIrrigacaoValueController ??=
                                                FormFieldController<int>(
                                              _model.dropTipoIrrigacaoValue ??=
                                                  columnGeralDadosTblProjetosRow
                                                      ?.idTipoIrrigacao,
                                            ),
                                            options: List<int>.from(
                                                dropTipoIrrigacaoTblTiposIrrigacaoRowList
                                                    .map((e) => e.id)
                                                    .toList()),
                                            optionLabels:
                                                dropTipoIrrigacaoTblTiposIrrigacaoRowList
                                                    .map((e) => e.nome)
                                                    .withoutNulls
                                                    .toList(),
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                      .dropTipoIrrigacaoValue =
                                                  val);
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              if ((_model.dropTipoIrrigacaoValue ==
                                                      1) ||
                                                  (_model.dropTipoIrrigacaoValue ==
                                                      2)) {
                                                safeSetState(() {
                                                  _model
                                                      .txtAreaSobreadaTextController
                                                      ?.text = '1';
                                                });
                                                safeSetState(() {
                                                  _model
                                                      .txtFatorCoberturaTextController
                                                      ?.text = '1';
                                                });
                                                safeSetState(() {
                                                  _model
                                                      .txteficienciaIrrigacaoTextController
                                                      ?.text = '85';
                                                });
                                              } else {
                                                safeSetState(() {
                                                  _model
                                                      .txtAreaSobreadaTextController
                                                      ?.text = '';
                                                });
                                                safeSetState(() {
                                                  _model
                                                      .txtFatorCoberturaTextController
                                                      ?.text = '';
                                                });
                                                safeSetState(() {
                                                  _model
                                                      .txteficienciaIrrigacaoTextController
                                                      ?.text = '95';
                                                });
                                              }
                                            },
                                            width: double.infinity,
                                            height: () {
                                              if (MediaQuery.sizeOf(context)
                                                      .width <
                                                  kBreakpointSmall) {
                                                return 50.0;
                                              } else if (MediaQuery.sizeOf(
                                                          context)
                                                      .width <
                                                  kBreakpointMedium) {
                                                return 50.0;
                                              } else if (MediaQuery.sizeOf(
                                                          context)
                                                      .width <
                                                  kBreakpointLarge) {
                                                return 40.0;
                                              } else {
                                                return 40.0;
                                              }
                                            }(),
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'bb0ylmhk' /* Selecione o tipo de irrigação */,
                                            ),
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            elevation: 2.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryText,
                                            borderWidth: 1.0,
                                            borderRadius: 8.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                          );
                                        },
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txteficienciaIrrigacaoTextController ??=
                                              TextEditingController(
                                            text: (kDebugMode &&
                                                        widget.paramCadastro!
                                                    ? 90.0
                                                    : columnGeralDadosTblProjetosRow
                                                        ?.eficienciaIrrigacao)
                                                ?.toString(),
                                          ),
                                          focusNode: _model
                                              .txteficienciaIrrigacaoFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txteficienciaIrrigacaoTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'e6nx4is1' /* Digite a Eficiência de Irrigaç... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txteficienciaIrrigacaoTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .areairrigadaTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '3.26'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.areaIrrigada
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.areairrigadaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.areairrigadaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'ewg2rxmz' /* Digite a Área Irrigada (ha) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .areairrigadaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller:
                                              _model.culturaTextController ??=
                                                  TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? 'TESTE DEBUG'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.cultura,
                                          ),
                                          focusNode: _model.culturaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.culturaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'h0rypcgh' /* Digite a Cultura */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .culturaTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtespacoentrePlanTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '1'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.espacoEntrePlan
                                                    ?.toString(),
                                          ),
                                          focusNode: _model
                                              .txtespacoentrePlanFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtespacoentrePlanTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'u2cfkj9h' /* Digite o Espaço entre  Plantas... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtespacoentrePlanTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtespacoLinhasPlanTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '1'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.espacoLinhasPlan
                                                    ?.toString(),
                                          ),
                                          focusNode: _model
                                              .txtespacoLinhasPlanFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtespacoLinhasPlanTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'mjfz23dq' /* Digite o Espaço entre Linhas d... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtespacoLinhasPlanTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtAreaSobreadaTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '1'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.areaSobreada
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtAreaSobreadaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtAreaSobreadaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '6msf4p6f' /* Porcentagem de Área Sombreada ... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtAreaSobreadaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtFatorCoberturaTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '6.3'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.fatorCobertura
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtFatorCoberturaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtFatorCoberturaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '32l5svdo' /* Fator de Cobertura (adimension... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtFatorCoberturaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 5.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        await showModalBottomSheet(
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          enableDrag: false,
                                          context: context,
                                          builder: (context) {
                                            return WebViewAware(
                                              child: GestureDetector(
                                                onTap: () {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                },
                                                child: Padding(
                                                  padding:
                                                      MediaQuery.viewInsetsOf(
                                                          context),
                                                  child:
                                                      CpCalcularLaminaLiquidaWidget(
                                                    paramIDProjeto:
                                                        widget.paramIDProjeto!,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ).then((value) => safeSetState(() =>
                                            _model.varRetornoLaminaLiquida =
                                                value));

                                        if (_model.laminaliquidaTextController
                                                .text !=
                                            _model.varRetornoLaminaLiquida
                                                .toString()) {
                                          _model.varVerificarAlteracaoDados =
                                              true;
                                          safeSetState(() {});
                                        }
                                        safeSetState(() {
                                          _model.laminaliquidaTextController
                                              ?.text = (_model
                                                  .varRetornoLaminaLiquida!
                                                  .elementAtOrNull(1))
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.turnoregaTextController?.text =
                                              (_model.varRetornoLaminaLiquida!
                                                      .elementAtOrNull(0))
                                                  .toString();
                                        });

                                        safeSetState(() {});
                                      },
                                      text: FFLocalizations.of(context).getText(
                                        'yr0nucma' /* Calcular Lâmina Líquida */,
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
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .laminaliquidaTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '6.3'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.laminaLiquida
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.laminaliquidaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.laminaliquidaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'bj6sou1i' /* Digite a Lâmina Líquida (mm/di... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .laminaliquidaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller:
                                              _model.turnoregaTextController ??=
                                                  TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '1'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.turnoRega
                                                    ?.toString(),
                                          ),
                                          focusNode: _model.turnoregaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.turnoregaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'zzerynyv' /* Turno de Rega (dias) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .turnoregaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .modeloemissorTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? 'TESTE DEBUG'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.modeloEmissor,
                                          ),
                                          focusNode:
                                              _model.modeloemissorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.modeloemissorTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'knlzsq3a' /* Digite o Modelo do Emissor / B... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .modeloemissorTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .vazaoemissorTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '913'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.vazaoEmissor
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.vazaoemissorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.vazaoemissorTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '2fok7j48' /* Digite a Vazão do Emissor (L/h... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .vazaoemissorTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .pressaoservicoTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '25'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.pressaoServico
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.pressaoservicoFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.pressaoservicoTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'mw9e21uw' /* Digite a Pressão de Serviço (m... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .pressaoservicoTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .numerosetoresTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '6'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.numeroSetores
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.numerosetoresFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.numerosetoresTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'btps783q' /* Digite o Número de Setores */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .numerosetoresTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .espacamentoemissoresTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '15'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.espacamentoEmissores
                                                    ?.toString(),
                                          ),
                                          focusNode: _model
                                              .espacamentoemissoresFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.espacamentoemissoresTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'xms3cdfv' /* Digite o Espaçamento entre Emi... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .espacamentoemissoresTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .espacamentolateraisTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '15'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.espacamentoLaterais
                                                    ?.toString(),
                                          ),
                                          focusNode: _model
                                              .espacamentolateraisFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.espacamentolateraisTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'md2yw2nu' /* Digite o Espaçamento entre Lat... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .espacamentolateraisTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .alturaEmissorTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '3'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.alturaEmissor
                                                    ?.toString(),
                                          ),
                                          focusNode:
                                              _model.alturaEmissorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.alturaEmissorTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'rneq99wc' /* Digite a Altura do Emissor (m) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .alturaEmissorTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Stack(
                                        children: [
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  1.0,
                                              child: TextFormField(
                                                controller: _model
                                                        .perdadecargavalvulaTextController ??=
                                                    TextEditingController(
                                                  text: kDebugMode &&
                                                          widget.paramCadastro!
                                                      ? '3'
                                                      : columnGeralDadosTblProjetosRow
                                                          ?.perdaCargaValvula
                                                          ?.toString(),
                                                ),
                                                focusNode: _model
                                                    .perdadecargavalvulaFocusNode,
                                                onChanged: (_) =>
                                                    EasyDebounce.debounce(
                                                  '_model.perdadecargavalvulaTextController',
                                                  Duration(milliseconds: 1),
                                                  () async {
                                                    _model.varVerificarAlteracaoDados =
                                                        true;
                                                    safeSetState(() {});
                                                    FFAppState()
                                                            .varAtualizarAlturaManometrica =
                                                        true;
                                                    safeSetState(() {});
                                                  },
                                                ),
                                                autofocus: false,
                                                obscureText: false,
                                                decoration: InputDecoration(
                                                  isDense: true,
                                                  labelText: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'kvmkwvvx' /* Digite a Perda de Carga nas Vá... */,
                                                  ),
                                                  labelStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 14.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                  hintStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  errorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .error,
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  focusedErrorBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .error,
                                                      width: 1.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                  filled: true,
                                                  fillColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                keyboardType:
                                                    const TextInputType
                                                        .numberWithOptions(
                                                        decimal: true),
                                                cursorColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                validator: _model
                                                    .perdadecargavalvulaTextControllerValidator
                                                    .asValidator(context),
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .allow(RegExp('[0-9.,]'))
                                                ],
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment: AlignmentDirectional(
                                                -1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(1.0, 4.0, 0.0, 0.0),
                                              child: AlignedTooltip(
                                                content: Padding(
                                                  padding: EdgeInsets.all(4.0),
                                                  child: Text(
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                      'k97oqq5c' /* Valor encontrado no catálodo d... */,
                                                    ),
                                                    textAlign: TextAlign.start,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                                offset: 4.0,
                                                preferredDirection:
                                                    AxisDirection.up,
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                elevation: 4.0,
                                                tailBaseWidth: 24.0,
                                                tailLength: 12.0,
                                                waitDuration:
                                                    Duration(milliseconds: 100),
                                                showDuration: Duration(
                                                    milliseconds: 1500),
                                                triggerMode: TooltipTriggerMode
                                                    .longPress,
                                                child: FaIcon(
                                                  FontAwesomeIcons.asterisk,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  size: 12.0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtNomeValvulaTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? 'TESTE DEBUG'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.nomeValvula,
                                          ),
                                          focusNode:
                                              _model.txtNomeValvulaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtNomeValvulaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'o9sramlk' /* Digite o Nome da Válvula */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtNomeValvulaTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtvazaomaxValvulaTextController ??=
                                              TextEditingController(
                                            text: kDebugMode &&
                                                    widget.paramCadastro!
                                                ? '25'
                                                : columnGeralDadosTblProjetosRow
                                                    ?.vazaoValvula
                                                    ?.toString(),
                                          ),
                                          focusNode: _model
                                              .txtvazaomaxValvulaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtvazaomaxValvulaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
                                                  true;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'motylsyj' /* Digite a Vazão Máxima da Válvu... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtvazaomaxValvulaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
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
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 0.0, 0.0),
                                    child: Container(
                                      width: MediaQuery.sizeOf(context).width *
                                          1.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .warning,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(4.0),
                                        child: Text(
                                          FFLocalizations.of(context).getText(
                                            'ctvxekzd' /* ATENÇÃO! Dados foram alterados... */,
                                          ),
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 5.0),
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        safeSetState(() {
                                          _model.laminaliquidaTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model.laminaliquidaTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model.numerosetoresTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model.numerosetoresTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .txteficienciaIrrigacaoTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .txteficienciaIrrigacaoTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model.pressaoservicoTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model.pressaoservicoTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model.vazaoemissorTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model.vazaoemissorTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model.areairrigadaTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model.areairrigadaTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .espacamentoemissoresTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .espacamentoemissoresTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .espacamentolateraisTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .espacamentolateraisTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model.alturaEmissorTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model.alturaEmissorTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .perdadecargavalvulaTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .perdadecargavalvulaTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model.txtFatorCoberturaTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .txtFatorCoberturaTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .txtespacoentrePlanTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .txtespacoentrePlanTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .txtespacoLinhasPlanTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .txtespacoLinhasPlanTextController
                                              .text));
                                        });
                                        safeSetState(() {
                                          _model
                                              .txtvazaomaxValvulaTextController
                                              ?.text = ((String vartexto) {
                                            return vartexto.replaceAll(
                                                ',', '.');
                                          }(_model
                                              .txtvazaomaxValvulaTextController
                                              .text));
                                        });
                                        if (_model.formKey.currentState ==
                                                null ||
                                            !_model.formKey.currentState!
                                                .validate()) {
                                          return;
                                        }
                                        if (_model.dropTipoIrrigacaoValue ==
                                            null) {
                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return WebViewAware(
                                                child: AlertDialog(
                                                  title: Text('Atenção!'),
                                                  content: Text(
                                                      'Selecione o tipo de Irrigação.'),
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
                                        safeSetState(() {
                                          _model.txtLaminaBrutaTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(0))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtVolumePlantaTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(6))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtFuncSetorTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(1))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtemissorSetorTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(4))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtIrrigacaoDiaTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(2))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtEmissorAreaTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(3))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtVazaoSetorTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(5))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtAreaSetorTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(7))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtNumBlocosTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(8))!)
                                              .toString();
                                        });
                                        safeSetState(() {
                                          _model.txtEmissoresBlocoTextController?.text = functions
                                              .caConverterStringPDouble((functions
                                                  .calculardados(
                                                      double.tryParse(_model
                                                          .laminaliquidaTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .txteficienciaIrrigacaoTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .vazaoemissorTextController
                                                          .text),
                                                      double.tryParse(_model
                                                          .espacamentoemissoresTextController
                                                          .text),
                                                      double.tryParse(
                                                          _model.espacamentolateraisTextController.text),
                                                      double.tryParse(_model.areairrigadaTextController.text),
                                                      double.tryParse(_model.numerosetoresTextController.text),
                                                      false,
                                                      double.parse(_model.txtFatorCoberturaTextController.text),
                                                      double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                      double.parse(_model.txtespacoentrePlanTextController.text),
                                                      double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                  .elementAtOrNull(9))!)
                                              .toString();
                                        });
                                        FFAppState().vazaoSetor = functions.vazaoSetor(
                                            double.tryParse(_model
                                                .laminaliquidaTextController
                                                .text),
                                            double.tryParse(_model
                                                .txteficienciaIrrigacaoTextController
                                                .text),
                                            double.tryParse(_model
                                                .espacamentoemissoresTextController
                                                .text),
                                            double.tryParse(_model
                                                .espacamentolateraisTextController
                                                .text),
                                            double.tryParse(_model
                                                .areairrigadaTextController
                                                .text),
                                            double.tryParse(_model.numerosetoresTextController.text),
                                            double.tryParse(_model.vazaoemissorTextController.text))!;
                                        safeSetState(() {});
                                      },
                                      text: FFLocalizations.of(context).getText(
                                        'sk7jebny' /* Calcular */,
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
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtLaminaBrutaTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.calcLaminaBruta
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtLaminaBrutaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtLaminaBrutaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '4whp23cj' /* Lâmina Bruta  (mm) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtLaminaBrutaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtVolumePlantaTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.volumePPlanta
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtVolumePlantaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtVolumePlantaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '58v2m0ew' /* Volume por Planta (L/planta/di... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtVolumePlantaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtFuncSetorTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.calcFuncionamentoSetor
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtFuncSetorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtFuncSetorTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'me2d2hcu' /* Tempo de Funcionamento do Seto... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtFuncSetorTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtIrrigacaoDiaTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.calcIrrigacaoDia
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtIrrigacaoDiaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtIrrigacaoDiaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '4dkd3ekm' /* Tempo de Irrigação por Dia (h) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtIrrigacaoDiaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtNumBlocosTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.numBloco
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtNumBlocosFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtNumBlocosTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '1qb35mkb' /* Quantidade de Bloco no Setor */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtNumBlocosTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtEmissoresBlocoTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.numEmissorBloco
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtEmissoresBlocoFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtEmissoresBlocoTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'hv2mn089' /* Quantidade de Emissores no Blo... */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtEmissoresBlocoTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtemissorSetorTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.calcAspersoresSetor
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtemissorSetorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtemissorSetorTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'o74fy042' /* Emissores por Setor */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtemissorSetorTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9.,]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtEmissorAreaTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.calcAspersoresArea
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtEmissorAreaFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtEmissorAreaTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'w119rvhd' /* Emissores na Área */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtEmissorAreaTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Flex(
                                  direction:
                                      (MediaQuery.sizeOf(context).width >=
                                              480.0)
                                          ? Axis.horizontal
                                          : Axis.vertical,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtAreaSetorTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.areaSetor
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtAreaSetorFocusNode,
                                          onFieldSubmitted: (_) async {
                                            _model.varVerificarAlteracaoDados =
                                                true;
                                            safeSetState(() {});
                                            FFAppState()
                                                    .varAtualizarAlturaManometrica =
                                                true;
                                            safeSetState(() {});
                                          },
                                          autofocus: false,
                                          readOnly: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelText:
                                                FFLocalizations.of(context)
                                                    .getText(
                                              '3kv94hmh' /* Área do Setor (ha) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtAreaSetorTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                1.0,
                                        child: TextFormField(
                                          controller: _model
                                                  .txtVazaoSetorTextController ??=
                                              TextEditingController(
                                            text: columnGeralDadosTblProjetosRow
                                                ?.vazaoSetor
                                                ?.toString(),
                                          ),
                                          focusNode:
                                              _model.txtVazaoSetorFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.txtVazaoSetorTextController',
                                            Duration(milliseconds: 1),
                                            () async {
                                              _model.varVerificarAlteracaoDados =
                                                  true;
                                              safeSetState(() {});
                                              FFAppState()
                                                      .varAtualizarAlturaManometrica =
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                              'aypcnh56' /* Vazão do Setor (m³/h) */,
                                            ),
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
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
                                          keyboardType: const TextInputType
                                              .numberWithOptions(decimal: true),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          validator: _model
                                              .txtVazaoSetorTextControllerValidator
                                              .asValidator(context),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp('[0-9,.]'))
                                          ],
                                        ),
                                      ),
                                    ),
                                  ].divide((MediaQuery.sizeOf(context).width >=
                                          480.0)
                                      ? SizedBox(width: 8.0)
                                      : SizedBox(height: 8.0)),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flex(
                                      direction:
                                          (MediaQuery.sizeOf(context).width >=
                                                  480.0)
                                              ? Axis.horizontal
                                              : Axis.vertical,
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Theme(
                                              data: ThemeData(
                                                checkboxTheme:
                                                    CheckboxThemeData(
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4.0),
                                                  ),
                                                ),
                                                unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                              ),
                                              child: Checkbox(
                                                value: _model
                                                        .checkboxSuccaoValue ??=
                                                    (columnGeralDadosTblProjetosRow
                                                                    ?.escolherInicio ==
                                                                null) ||
                                                            (columnGeralDadosTblProjetosRow
                                                                    ?.escolherInicio ==
                                                                0)
                                                        ? true
                                                        : (columnGeralDadosTblProjetosRow
                                                                ?.escolherInicio ==
                                                            1),
                                                onChanged: (newValue) async {
                                                  safeSetState(() => _model
                                                          .checkboxSuccaoValue =
                                                      newValue!);
                                                  if (newValue!) {
                                                    safeSetState(() {
                                                      _model.checkboxLataeralValue =
                                                          false;
                                                    });
                                                    _model.varVerificarAlteracaoDados =
                                                        true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                side: (FlutterFlowTheme.of(
                                                                context)
                                                            .alternate !=
                                                        null)
                                                    ? BorderSide(
                                                        width: 2,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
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
                                              FFLocalizations.of(context)
                                                  .getText(
                                                'n40kqbdl' /* Iniciar pela Sucção */,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Theme(
                                              data: ThemeData(
                                                checkboxTheme:
                                                    CheckboxThemeData(
                                                  visualDensity:
                                                      VisualDensity.compact,
                                                  materialTapTargetSize:
                                                      MaterialTapTargetSize
                                                          .shrinkWrap,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4.0),
                                                  ),
                                                ),
                                                unselectedWidgetColor:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                              ),
                                              child: Checkbox(
                                                value: _model
                                                        .checkboxLataeralValue ??=
                                                    columnGeralDadosTblProjetosRow
                                                            ?.escolherInicio ==
                                                        2,
                                                onChanged: (newValue) async {
                                                  safeSetState(() => _model
                                                          .checkboxLataeralValue =
                                                      newValue!);
                                                  if (newValue!) {
                                                    safeSetState(() {
                                                      _model.checkboxSuccaoValue =
                                                          false;
                                                    });
                                                    _model.varVerificarAlteracaoDados =
                                                        true;
                                                    safeSetState(() {});
                                                  }
                                                },
                                                side: (FlutterFlowTheme.of(
                                                                context)
                                                            .alternate !=
                                                        null)
                                                    ? BorderSide(
                                                        width: 2,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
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
                                              FFLocalizations.of(context)
                                                  .getText(
                                                '20m9w16v' /* Iniciar pela Linha Lateral */,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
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
                                      FFButtonWidget(
                                        onPressed: () async {
                                          safeSetState(() {
                                            _model.laminaliquidaTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model.laminaliquidaTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model.numerosetoresTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model.numerosetoresTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .txteficienciaIrrigacaoTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .txteficienciaIrrigacaoTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model.pressaoservicoTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .pressaoservicoTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model.vazaoemissorTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model.vazaoemissorTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model.areairrigadaTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model.areairrigadaTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .espacamentoemissoresTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .espacamentoemissoresTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .espacamentolateraisTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .espacamentolateraisTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model.alturaEmissorTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model.alturaEmissorTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .perdadecargavalvulaTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .perdadecargavalvulaTextController
                                                .text));
                                          });
                                          safeSetState(() {
                                            _model
                                                .txtFatorCoberturaTextController
                                                ?.text = ((String vartexto) {
                                              return vartexto.replaceAll(
                                                  ',', '.');
                                            }(_model
                                                .txtFatorCoberturaTextController
                                                .text));
                                          });
                                          if (_model.formKey.currentState ==
                                                  null ||
                                              !_model.formKey.currentState!
                                                  .validate()) {
                                            return;
                                          }
                                          if (_model.dropTipoIrrigacaoValue ==
                                              null) {
                                            await showDialog(
                                              context: context,
                                              builder: (alertDialogContext) {
                                                return WebViewAware(
                                                  child: AlertDialog(
                                                    title: Text('Atenção!'),
                                                    content: Text(
                                                        'Selecione o tipo de Irrigação.'),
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
                                          if ((double.tryParse(_model
                                                      .txtIrrigacaoDiaTextController
                                                      .text) ??
                                                  0) >
                                              21) {
                                            await showDialog(
                                              context: context,
                                              builder: (alertDialogContext) {
                                                return WebViewAware(
                                                  child: AlertDialog(
                                                    title: Text(
                                                        FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                      ptText:
                                                          'Tempo de Irrigação maior que 21 h.',
                                                      enText:
                                                          'Irrigation time greater than 21 h.',
                                                      esText:
                                                          'Tiempo de riego superior a 21 h.',
                                                    )),
                                                    content: Text(
                                                        (String varIdioma) {
                                                      return varIdioma == 'pt'
                                                          ? 'Possíveis soluções:\nAumente a vazão do emissor;\nDiminua o número de setores;\nSe turno de rega maior que 1, diminua, ajustando também a lâmina líquida.'
                                                          : varIdioma == 'en'
                                                              ? 'Possible solutions:\nIncrease emitter flow rate;\nDecrease number of sectors;\nIf irrigation shift is greater than 1, decrease it, also adjusting the net water depth.'
                                                              : varIdioma ==
                                                                      'es'
                                                                  ? 'Posibles soluciones:\nAumente el caudal del emisor;\nDisminuya el número de sectores;\nSi el turno de riego es mayor que 1, disminúyalo, ajustando también la lámina neta.'
                                                                  : 'Possíveis soluções:\nAumente a vazão do emissor;\nDiminua o número de setores;\nSe turno de rega maior que 1, diminua, ajustando também a lâmina líquida.';
                                                    }(FFLocalizations.of(
                                                                context)
                                                            .languageCode)),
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
                                          }
                                          FFAppState().vazaoEmissor =
                                              double.parse(_model
                                                  .vazaoemissorTextController
                                                  .text);
                                          FFAppState().varTipoIrrigacao =
                                              _model.dropTipoIrrigacaoValue!;
                                          safeSetState(() {});
                                          FFAppState().pressaoEmissor =
                                              double.parse(_model
                                                  .pressaoservicoTextController
                                                  .text);
                                          safeSetState(() {});
                                          FFAppState().espacoEmissor =
                                              double.parse(_model
                                                  .espacamentoemissoresTextController
                                                  .text);
                                          safeSetState(() {});
                                          FFAppState().espacoLaterais =
                                              double.parse(_model
                                                  .espacamentolateraisTextController
                                                  .text);
                                          safeSetState(() {});
                                          FFAppState().alturaEmissor =
                                              double.parse(_model
                                                  .alturaEmissorTextController
                                                  .text);
                                          safeSetState(() {});
                                          FFAppState().perdaValvula =
                                              double.parse(_model
                                                  .perdadecargavalvulaTextController
                                                  .text);
                                          safeSetState(() {});
                                          FFAppState().vazaoSetor = functions.vazaoSetor(
                                              double.tryParse(_model
                                                  .laminaliquidaTextController
                                                  .text),
                                              double.tryParse(_model
                                                  .txteficienciaIrrigacaoTextController
                                                  .text),
                                              double.tryParse(_model
                                                  .espacamentoemissoresTextController
                                                  .text),
                                              double.tryParse(_model
                                                  .espacamentolateraisTextController
                                                  .text),
                                              double.tryParse(_model
                                                  .areairrigadaTextController
                                                  .text),
                                              double.tryParse(_model.numerosetoresTextController.text),
                                              double.tryParse(_model.vazaoemissorTextController.text))!;
                                          FFAppState().varEscolherInicio =
                                              _model.checkboxSuccaoValue!
                                                  ? 1
                                                  : 2;
                                          safeSetState(() {});
                                          await showModalBottomSheet(
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            enableDrag: false,
                                            context: context,
                                            builder: (context) {
                                              return WebViewAware(
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(context)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        MediaQuery.viewInsetsOf(
                                                            context),
                                                    child: CpGerarDXFWidget(
                                                      paramIDProjeto: widget
                                                          .paramIDProjeto!,
                                                      paramSistemaIrrigacao: _model
                                                          .dropTipoIrrigacaoValue!,
                                                      paramNumSetor: int.parse(
                                                          _model
                                                              .numerosetoresTextController
                                                              .text),
                                                      paramEspEmissor:
                                                          double.parse(_model
                                                              .espacamentoemissoresTextController
                                                              .text),
                                                      paramEspLinhaEmissor:
                                                          double.parse(_model
                                                              .espacamentolateraisTextController
                                                              .text),
                                                      paramVazaoEmissor:
                                                          double.parse(_model
                                                              .vazaoemissorTextController
                                                              .text),
                                                      paramPressaoEmissor:
                                                          double.parse(_model
                                                              .pressaoservicoTextController
                                                              .text),
                                                      paramAlturaEmissor:
                                                          double.parse(_model
                                                              .alturaEmissorTextController
                                                              .text),
                                                      paramPerdaValvula:
                                                          double.parse(_model
                                                              .perdadecargavalvulaTextController
                                                              .text),
                                                      paramNumBlocos: int.parse(
                                                          _model
                                                              .txtNumBlocosTextController
                                                              .text),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ).then(
                                              (value) => safeSetState(() {}));
                                        },
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'w1qt1e4c' /* Gerar DXF */,
                                        ),
                                        icon: Icon(
                                          Icons.east,
                                          size: 24.0,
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
                                      Builder(
                                        builder: (context) => FFButtonWidget(
                                          onPressed: () async {
                                            safeSetState(() {
                                              _model.laminaliquidaTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .laminaliquidaTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model.numerosetoresTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .numerosetoresTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model
                                                  .txteficienciaIrrigacaoTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .txteficienciaIrrigacaoTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model
                                                  .pressaoservicoTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .pressaoservicoTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model.vazaoemissorTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .vazaoemissorTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model.areairrigadaTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .areairrigadaTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model
                                                  .espacamentoemissoresTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .espacamentoemissoresTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model
                                                  .espacamentolateraisTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .espacamentolateraisTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model.alturaEmissorTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .alturaEmissorTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model
                                                  .perdadecargavalvulaTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .perdadecargavalvulaTextController
                                                  .text));
                                            });
                                            safeSetState(() {
                                              _model
                                                  .txtFatorCoberturaTextController
                                                  ?.text = ((String vartexto) {
                                                return vartexto.replaceAll(
                                                    ',', '.');
                                              }(_model
                                                  .txtFatorCoberturaTextController
                                                  .text));
                                            });
                                            if (_model.formKey.currentState ==
                                                    null ||
                                                !_model.formKey.currentState!
                                                    .validate()) {
                                              return;
                                            }
                                            if (_model.dropTipoIrrigacaoValue ==
                                                null) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return WebViewAware(
                                                    child: AlertDialog(
                                                      title: Text('Atenção!'),
                                                      content: Text(
                                                          'Selecione o tipo de Irrigação.'),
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
                                            if ((double.tryParse(_model
                                                        .txtIrrigacaoDiaTextController
                                                        .text) ??
                                                    0) >
                                                21) {
                                              await showDialog(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return WebViewAware(
                                                    child: AlertDialog(
                                                      title: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                        ptText:
                                                            'Tempo de Irrigação maior que 21 h.',
                                                        enText:
                                                            'Irrigation time greater than 21 h.',
                                                        esText:
                                                            'Tiempo de riego superior a 21 h.',
                                                      )),
                                                      content: Text(
                                                          (String varIdioma) {
                                                        return varIdioma == 'pt'
                                                            ? 'Possíveis soluções:\nAumente a vazão do emissor;\nDiminua o número de setores;\nSe turno de rega maior que 1, diminua, ajustando também a lâmina líquida.'
                                                            : varIdioma == 'en'
                                                                ? 'Possible solutions:\nIncrease emitter flow rate;\nDecrease number of sectors;\nIf irrigation shift is greater than 1, decrease it, also adjusting the net water depth.'
                                                                : varIdioma ==
                                                                        'es'
                                                                    ? 'Posibles soluciones:\nAumente el caudal del emisor;\nDisminuya el número de sectores;\nSi el turno de riego es mayor que 1, disminúyalo, ajustando también la lámina neta.'
                                                                    : 'Possíveis soluções:\nAumente a vazão do emissor;\nDiminua o número de setores;\nSe turno de rega maior que 1, diminua, ajustando também a lâmina líquida.';
                                                      }(FFLocalizations.of(
                                                                  context)
                                                              .languageCode)),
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
                                            }
                                            FFAppState().vazaoEmissor =
                                                double.parse(_model
                                                    .vazaoemissorTextController
                                                    .text);
                                            FFAppState().varTipoIrrigacao =
                                                _model.dropTipoIrrigacaoValue!;
                                            safeSetState(() {});
                                            FFAppState().pressaoEmissor =
                                                double.parse(_model
                                                    .pressaoservicoTextController
                                                    .text);
                                            safeSetState(() {});
                                            FFAppState().espacoEmissor =
                                                double.parse(_model
                                                    .espacamentoemissoresTextController
                                                    .text);
                                            safeSetState(() {});
                                            FFAppState().espacoLaterais =
                                                double.parse(_model
                                                    .espacamentolateraisTextController
                                                    .text);
                                            safeSetState(() {});
                                            FFAppState().alturaEmissor =
                                                double.parse(_model
                                                    .alturaEmissorTextController
                                                    .text);
                                            safeSetState(() {});
                                            FFAppState().perdaValvula =
                                                double.parse(_model
                                                    .perdadecargavalvulaTextController
                                                    .text);
                                            safeSetState(() {});
                                            FFAppState().vazaoSetor = functions.vazaoSetor(
                                                double.tryParse(_model
                                                    .laminaliquidaTextController
                                                    .text),
                                                double.tryParse(_model
                                                    .txteficienciaIrrigacaoTextController
                                                    .text),
                                                double.tryParse(_model
                                                    .espacamentoemissoresTextController
                                                    .text),
                                                double.tryParse(_model
                                                    .espacamentolateraisTextController
                                                    .text),
                                                double.tryParse(_model
                                                    .areairrigadaTextController
                                                    .text),
                                                double.tryParse(_model.numerosetoresTextController.text),
                                                double.tryParse(_model.vazaoemissorTextController.text))!;
                                            FFAppState().varEscolherInicio =
                                                _model.checkboxSuccaoValue!
                                                    ? 1
                                                    : 2;
                                            safeSetState(() {});
                                            if ((widget.paramCadastro ==
                                                    true) &&
                                                (_model.varCadastroSalvo ==
                                                    false)) {
                                              _model.resultInsertProjetos =
                                                  await TblProjetosTable()
                                                      .insert({
                                                'nome_proprietario': _model
                                                    .proprietarioTextController
                                                    .text,
                                                'nome_fazenda': _model
                                                    .fazendaTextController.text,
                                                'municipio': _model
                                                    .municipioTextController
                                                    .text,
                                                'cultura': _model
                                                    .culturaTextController.text,
                                                'telefone': _model
                                                    .telefoneTextController
                                                    .text,
                                                'id_profissional': FFAppState()
                                                    .varIDProfissionalLogado,
                                                'user_id': currentUserUid,
                                                'situacao': true,
                                                'lamina_liquida':
                                                    double.tryParse(_model
                                                        .laminaliquidaTextController
                                                        .text),
                                                'turno_rega': int.tryParse(
                                                    _model
                                                        .turnoregaTextController
                                                        .text),
                                                'eficiencia_irrigacao':
                                                    double.tryParse(_model
                                                        .txteficienciaIrrigacaoTextController
                                                        .text),
                                                'numero_setores': int.tryParse(
                                                    _model
                                                        .numerosetoresTextController
                                                        .text),
                                                'modelo_emissor': _model
                                                    .modeloemissorTextController
                                                    .text,
                                                'pressao_servico':
                                                    double.tryParse(_model
                                                        .pressaoservicoTextController
                                                        .text),
                                                'vazao_emissor':
                                                    double.tryParse(_model
                                                        .vazaoemissorTextController
                                                        .text),
                                                'area_irrigada':
                                                    double.tryParse(_model
                                                        .areairrigadaTextController
                                                        .text),
                                                'espacamento_emissores':
                                                    double.tryParse(_model
                                                        .espacamentoemissoresTextController
                                                        .text),
                                                'espacamento_laterais':
                                                    double.tryParse(_model
                                                        .espacamentolateraisTextController
                                                        .text),
                                                'altura_emissor':
                                                    double.tryParse(_model
                                                        .alturaEmissorTextController
                                                        .text),
                                                'perda_carga_valvula':
                                                    double.tryParse(_model
                                                        .perdadecargavalvulaTextController
                                                        .text),
                                                'calc_lamina_bruta': functions.caConverterStringPDouble((functions
                                                    .calculardados(
                                                        double.tryParse(_model
                                                            .laminaliquidaTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .txteficienciaIrrigacaoTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .vazaoemissorTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentoemissoresTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentolateraisTextController
                                                            .text),
                                                        double.tryParse(_model.areairrigadaTextController.text),
                                                        double.tryParse(_model.numerosetoresTextController.text),
                                                        false,
                                                        double.parse(_model.txtFatorCoberturaTextController.text),
                                                        double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                        double.parse(_model.txtespacoentrePlanTextController.text),
                                                        double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                    .elementAtOrNull(0))!),
                                                'calc_funcionamento_setor': functions.caConverterStringPDouble((functions
                                                    .calculardados(
                                                        double.tryParse(_model
                                                            .laminaliquidaTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .txteficienciaIrrigacaoTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .vazaoemissorTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentoemissoresTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentolateraisTextController
                                                            .text),
                                                        double.tryParse(_model.areairrigadaTextController.text),
                                                        double.tryParse(_model.numerosetoresTextController.text),
                                                        false,
                                                        double.parse(_model.txtFatorCoberturaTextController.text),
                                                        double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                        double.parse(_model.txtespacoentrePlanTextController.text),
                                                        double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                    .elementAtOrNull(1))!),
                                                'calc_irrigacao_dia': functions.caConverterStringPDouble((functions
                                                    .calculardados(
                                                        double.tryParse(_model
                                                            .laminaliquidaTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .txteficienciaIrrigacaoTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .vazaoemissorTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentoemissoresTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentolateraisTextController
                                                            .text),
                                                        double.tryParse(_model.areairrigadaTextController.text),
                                                        double.tryParse(_model.numerosetoresTextController.text),
                                                        false,
                                                        double.parse(_model.txtFatorCoberturaTextController.text),
                                                        double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                        double.parse(_model.txtespacoentrePlanTextController.text),
                                                        double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                    .elementAtOrNull(2))!),
                                                'calc_aspersores_area': functions.caConverterStringPDouble((functions
                                                    .calculardados(
                                                        double.tryParse(_model
                                                            .laminaliquidaTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .txteficienciaIrrigacaoTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .vazaoemissorTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentoemissoresTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentolateraisTextController
                                                            .text),
                                                        double.tryParse(_model.areairrigadaTextController.text),
                                                        double.tryParse(_model.numerosetoresTextController.text),
                                                        false,
                                                        double.parse(_model.txtFatorCoberturaTextController.text),
                                                        double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                        double.parse(_model.txtespacoentrePlanTextController.text),
                                                        double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                    .elementAtOrNull(3))!),
                                                'calc_aspersores_setor': functions.caConverterStringPDouble((functions
                                                    .calculardados(
                                                        double.tryParse(_model
                                                            .laminaliquidaTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .txteficienciaIrrigacaoTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .vazaoemissorTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentoemissoresTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentolateraisTextController
                                                            .text),
                                                        double.tryParse(_model.areairrigadaTextController.text),
                                                        double.tryParse(_model.numerosetoresTextController.text),
                                                        false,
                                                        double.parse(_model.txtFatorCoberturaTextController.text),
                                                        double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                        double.parse(_model.txtespacoentrePlanTextController.text),
                                                        double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                    .elementAtOrNull(4))!),
                                                'sistema_irrigacao': () {
                                                  if ((_model.dropTipoIrrigacaoValue ==
                                                          1) ||
                                                      (_model.dropTipoIrrigacaoValue ==
                                                          2)) {
                                                    return 'Aspersão Convencional';
                                                  } else if (_model
                                                          .dropTipoIrrigacaoValue ==
                                                      3) {
                                                    return 'Localizada';
                                                  } else {
                                                    return '';
                                                  }
                                                }(),
                                                'id_tipo_irrigacao': _model
                                                    .dropTipoIrrigacaoValue,
                                                'area_sobreada':
                                                    double.tryParse(_model
                                                        .txtAreaSobreadaTextController
                                                        .text),
                                                'fator_cobertura':
                                                    double.tryParse(_model
                                                        .txtFatorCoberturaTextController
                                                        .text),
                                                'volume_p_planta': functions.caConverterStringPDouble((functions
                                                    .calculardados(
                                                        double.tryParse(_model
                                                            .laminaliquidaTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .txteficienciaIrrigacaoTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .vazaoemissorTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentoemissoresTextController
                                                            .text),
                                                        double.tryParse(_model
                                                            .espacamentolateraisTextController
                                                            .text),
                                                        double.tryParse(_model.areairrigadaTextController.text),
                                                        double.tryParse(_model.numerosetoresTextController.text),
                                                        false,
                                                        double.parse(_model.txtFatorCoberturaTextController.text),
                                                        double.parse(_model.txtespacoLinhasPlanTextController.text),
                                                        double.parse(_model.txtespacoentrePlanTextController.text),
                                                        double.parse(_model.txtvazaomaxValvulaTextController.text))!
                                                    .elementAtOrNull(6))!),
                                                'espaco_linhas_plan':
                                                    double.tryParse(_model
                                                        .txtespacoLinhasPlanTextController
                                                        .text),
                                                'espaco_entre_plan':
                                                    double.tryParse(_model
                                                        .txtespacoentrePlanTextController
                                                        .text),
                                                'vazao_setor': functions.vazaoSetor(
                                                    double.tryParse(_model
                                                        .laminaliquidaTextController
                                                        .text),
                                                    double.tryParse(_model
                                                        .txteficienciaIrrigacaoTextController
                                                        .text),
                                                    double.tryParse(_model
                                                        .espacamentoemissoresTextController
                                                        .text),
                                                    double.tryParse(_model
                                                        .espacamentolateraisTextController
                                                        .text),
                                                    double.tryParse(_model
                                                        .areairrigadaTextController
                                                        .text),
                                                    double.tryParse(_model
                                                        .numerosetoresTextController
                                                        .text),
                                                    double.tryParse(_model.vazaoemissorTextController.text)),
                                                'area_setor': double.tryParse(
                                                    _model
                                                        .txtAreaSetorTextController
                                                        .text),
                                                'escolher_inicio': () {
                                                  if (_model
                                                          .checkboxSuccaoValue ==
                                                      true) {
                                                    return 1;
                                                  } else if (_model
                                                          .checkboxLataeralValue ==
                                                      true) {
                                                    return 2;
                                                  } else {
                                                    return 0;
                                                  }
                                                }(),
                                                'numBloco': int.tryParse(_model
                                                    .txtNumBlocosTextController
                                                    .text),
                                                'numEmissorBloco': int.tryParse(
                                                    _model
                                                        .txtEmissoresBlocoTextController
                                                        .text),
                                                'nomeValvula': _model
                                                    .txtNomeValvulaTextController
                                                    .text,
                                                'vazaoValvula': double.tryParse(
                                                    _model
                                                        .txtvazaomaxValvulaTextController
                                                        .text),
                                              });
                                              _model.varIDProjeto = _model
                                                  .resultInsertProjetos?.id;
                                              _model.varCadastroSalvo = true;
                                              safeSetState(() {});
                                              await TblAlturaManometricaTable()
                                                  .insert({
                                                'user_id': currentUserUid,
                                                'id_profissional': FFAppState()
                                                    .varIDProfissionalLogado,
                                                'id_projeto': _model
                                                    .resultInsertProjetos?.id,
                                                'situacao': false,
                                                'bomba': 'BOMBA 01',
                                              });
                                              await TblAlturaManometricaTable()
                                                  .insert({
                                                'user_id': currentUserUid,
                                                'id_profissional': FFAppState()
                                                    .varIDProfissionalLogado,
                                                'id_projeto': _model
                                                    .resultInsertProjetos?.id,
                                                'situacao': false,
                                                'bomba': 'BOMBA 02',
                                              });
                                              await TblAlturaManometricaTable()
                                                  .insert({
                                                'user_id': currentUserUid,
                                                'id_profissional': FFAppState()
                                                    .varIDProfissionalLogado,
                                                'id_projeto': _model
                                                    .resultInsertProjetos?.id,
                                                'situacao': false,
                                                'bomba': 'BOMBA 03',
                                              });
                                              await TblAlturaManometricaTable()
                                                  .insert({
                                                'user_id': currentUserUid,
                                                'id_profissional': FFAppState()
                                                    .varIDProfissionalLogado,
                                                'id_projeto': _model
                                                    .resultInsertProjetos?.id,
                                                'situacao': false,
                                                'bomba': 'BOMBA 04',
                                              });
                                              await TblAlturaManometricaTable()
                                                  .insert({
                                                'user_id': currentUserUid,
                                                'id_profissional': FFAppState()
                                                    .varIDProfissionalLogado,
                                                'id_projeto': _model
                                                    .resultInsertProjetos?.id,
                                                'situacao': true,
                                                'bomba': 'BOMBA 05',
                                              });
                                              if (_model.checkboxSuccaoValue!) {
                                                context.pushNamed(
                                                  Pg0205SucaoRecalqueWidget
                                                      .routeName,
                                                  queryParameters: {
                                                    'paramIDProjeto':
                                                        serializeParam(
                                                      _model
                                                          .resultInsertProjetos
                                                          ?.id,
                                                      ParamType.int,
                                                    ),
                                                    'paramCadastro':
                                                        serializeParam(
                                                      true,
                                                      ParamType.bool,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              } else {
                                                await showDialog(
                                                  barrierColor:
                                                      Color(0x4C14181B),
                                                  context: context,
                                                  builder: (dialogContext) {
                                                    return Dialog(
                                                      elevation: 0,
                                                      insetPadding:
                                                          EdgeInsets.zero,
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
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child:
                                                              Cp0502SetoresListasWidget(
                                                            paramIDProjeto: _model
                                                                .resultInsertProjetos!
                                                                .id,
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              }
                                            } else {
                                              if (_model
                                                      .varVerificarAlteracaoDados ==
                                                  true) {
                                                await _model.acSalvar(context);
                                              }
                                              if (_model.checkboxSuccaoValue!) {
                                                context.pushNamed(
                                                  Pg0205SucaoRecalqueWidget
                                                      .routeName,
                                                  queryParameters: {
                                                    'paramIDProjeto':
                                                        serializeParam(
                                                      widget.paramCadastro!
                                                          ? _model.varIDProjeto
                                                          : widget
                                                              .paramIDProjeto,
                                                      ParamType.int,
                                                    ),
                                                    'paramCadastro':
                                                        serializeParam(
                                                      false,
                                                      ParamType.bool,
                                                    ),
                                                  }.withoutNulls,
                                                );
                                              } else {
                                                await showDialog(
                                                  barrierColor:
                                                      Color(0x4C14181B),
                                                  context: context,
                                                  builder: (dialogContext) {
                                                    return Dialog(
                                                      elevation: 0,
                                                      insetPadding:
                                                          EdgeInsets.zero,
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
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child:
                                                              Cp0502SetoresListasWidget(
                                                            paramIDProjeto: widget
                                                                    .paramCadastro!
                                                                ? _model
                                                                    .varIDProjeto!
                                                                : widget
                                                                    .paramIDProjeto!,
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              }
                                            }

                                            safeSetState(() {});
                                          },
                                          text: FFLocalizations.of(context)
                                              .getText(
                                            'vnqgg8x5' /* Seguir */,
                                          ),
                                          icon: Icon(
                                            Icons.east,
                                            size: 24.0,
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
                                    ].divide(
                                        (MediaQuery.sizeOf(context).width >=
                                                480.0)
                                            ? SizedBox(width: 8.0)
                                            : SizedBox(height: 8.0)),
                                  ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ),
                        ),
                      ),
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
