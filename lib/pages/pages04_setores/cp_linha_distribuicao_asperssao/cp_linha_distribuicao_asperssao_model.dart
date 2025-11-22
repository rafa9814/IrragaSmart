import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cp_linha_distribuicao_asperssao_widget.dart'
    show CpLinhaDistribuicaoAsperssaoWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CpLinhaDistribuicaoAsperssaoModel
    extends FlutterFlowModel<CpLinhaDistribuicaoAsperssaoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for txtPressaoEntrada widget.
  FocusNode? txtPressaoEntradaFocusNode;
  TextEditingController? txtPressaoEntradaTextController;
  String? Function(BuildContext, String?)?
      txtPressaoEntradaTextControllerValidator;
  // State field(s) for txtPressaoMinima widget.
  FocusNode? txtPressaoMinimaFocusNode;
  TextEditingController? txtPressaoMinimaTextController;
  String? Function(BuildContext, String?)?
      txtPressaoMinimaTextControllerValidator;
  // State field(s) for txtpressaoMax widget.
  FocusNode? txtpressaoMaxFocusNode;
  TextEditingController? txtpressaoMaxTextController;
  String? Function(BuildContext, String?)? txtpressaoMaxTextControllerValidator;
  // State field(s) for txtVariacaoMax widget.
  FocusNode? txtVariacaoMaxFocusNode;
  TextEditingController? txtVariacaoMaxTextController;
  String? Function(BuildContext, String?)?
      txtVariacaoMaxTextControllerValidator;
  // State field(s) for txtEspLaterais widget.
  FocusNode? txtEspLateraisFocusNode;
  TextEditingController? txtEspLateraisTextController;
  String? Function(BuildContext, String?)?
      txtEspLateraisTextControllerValidator;
  // State field(s) for txtEspEmissores widget.
  FocusNode? txtEspEmissoresFocusNode;
  TextEditingController? txtEspEmissoresTextController;
  String? Function(BuildContext, String?)?
      txtEspEmissoresTextControllerValidator;
  // State field(s) for txtVazaoEmissor widget.
  FocusNode? txtVazaoEmissorFocusNode;
  TextEditingController? txtVazaoEmissorTextController;
  String? Function(BuildContext, String?)?
      txtVazaoEmissorTextControllerValidator;
  // State field(s) for txtpressaoEmissor widget.
  FocusNode? txtpressaoEmissorFocusNode;
  TextEditingController? txtpressaoEmissorTextController;
  String? Function(BuildContext, String?)?
      txtpressaoEmissorTextControllerValidator;
  Completer<List<ViewLinhaDistribuicaoRow>>? requestCompleter2;
  // State field(s) for comprimentolateral widget.
  FocusNode? comprimentolateralFocusNode;
  TextEditingController? comprimentolateralTextController;
  String? Function(BuildContext, String?)?
      comprimentolateralTextControllerValidator;
  String? _comprimentolateralTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hxjrqr09' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'u35v9l5d' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for desnivellateral widget.
  FocusNode? desnivellateralFocusNode;
  TextEditingController? desnivellateralTextController;
  String? Function(BuildContext, String?)?
      desnivellateralTextControllerValidator;
  String? _desnivellateralTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'qnev0ker' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '6wdiyy8a' /* Digite um número válido! */,
      );
    }
    return null;
  }

  @override
  void initState(BuildContext context) {
    comprimentolateralTextControllerValidator =
        _comprimentolateralTextControllerValidator;
    desnivellateralTextControllerValidator =
        _desnivellateralTextControllerValidator;
  }

  @override
  void dispose() {
    txtPressaoEntradaFocusNode?.dispose();
    txtPressaoEntradaTextController?.dispose();

    txtPressaoMinimaFocusNode?.dispose();
    txtPressaoMinimaTextController?.dispose();

    txtpressaoMaxFocusNode?.dispose();
    txtpressaoMaxTextController?.dispose();

    txtVariacaoMaxFocusNode?.dispose();
    txtVariacaoMaxTextController?.dispose();

    txtEspLateraisFocusNode?.dispose();
    txtEspLateraisTextController?.dispose();

    txtEspEmissoresFocusNode?.dispose();
    txtEspEmissoresTextController?.dispose();

    txtVazaoEmissorFocusNode?.dispose();
    txtVazaoEmissorTextController?.dispose();

    txtpressaoEmissorFocusNode?.dispose();
    txtpressaoEmissorTextController?.dispose();

    comprimentolateralFocusNode?.dispose();
    comprimentolateralTextController?.dispose();

    desnivellateralFocusNode?.dispose();
    desnivellateralTextController?.dispose();
  }

  /// Action blocks.
  Future acAtualizarTotais(BuildContext context) async {
    List<ViewQuantLinhasDistrRow>? queryConsTotalBloco;
    List<ViewVariacaoBlocoRow>? queryVariacaoBloco;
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
    queryVariacaoBloco = await ViewVariacaoBlocoTable().queryRows(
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
    await TblBlocosTable().update(
      data: {
        'situacao': true,
        'perda_total': queryConsTotalBloco.firstOrNull?.totalPerdaCarga,
        'pressao_entrada': queryVariacaoBloco.firstOrNull?.pressaoEntrada,
        'variacao_bloco': queryVariacaoBloco.firstOrNull?.variacaoBloco,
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
}
