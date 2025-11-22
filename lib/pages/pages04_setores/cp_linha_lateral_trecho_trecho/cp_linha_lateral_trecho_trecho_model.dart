import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cp_linha_lateral_trecho_trecho_widget.dart'
    show CpLinhaLateralTrechoTrechoWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CpLinhaLateralTrechoTrechoModel
    extends FlutterFlowModel<CpLinhaLateralTrechoTrechoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtPressaoEntrada widget.
  FocusNode? txtPressaoEntradaFocusNode;
  TextEditingController? txtPressaoEntradaTextController;
  String? Function(BuildContext, String?)?
      txtPressaoEntradaTextControllerValidator;
  Completer<List<ViewLinhaDistribuicaoRow>>? requestCompleter3;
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
  Completer<List<ViewVariacaoBlocoRow>>? requestCompleter1;
  Completer<List<ViewQuantLinhasDistrRow>>? requestCompleter2;

  @override
  void initState(BuildContext context) {}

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

    txtpressaoEmissorFocusNode?.dispose();
    txtpressaoEmissorTextController?.dispose();

    txtVazaoEmissorFocusNode?.dispose();
    txtVazaoEmissorTextController?.dispose();

    txtEspEmissoresFocusNode?.dispose();
    txtEspEmissoresTextController?.dispose();

    txtEspLateraisFocusNode?.dispose();
    txtEspLateraisTextController?.dispose();
  }

  /// Action blocks.
  Future acAtualizarTotais(BuildContext context) async {
    List<ViewQuantLinhasDistrRow>? queryConsTotalBloco;
    List<ViewLinhaDistribuicaoRow>? querylinhaDistri;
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
    querylinhaDistri = await ViewLinhaDistribuicaoTable().queryRows(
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
        'pressao_entrada':
            double.tryParse(txtPressaoEntradaTextController.text),
        'variacao_bloco': queryVariacaoBloco.firstOrNull?.variacaoBloco,
        'pressao_fim': querylinhaDistri.lastOrNull?.pressaoFimVariavel,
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
}
