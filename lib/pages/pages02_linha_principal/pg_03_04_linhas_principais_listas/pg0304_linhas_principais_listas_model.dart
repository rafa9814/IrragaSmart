import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'pg0304_linhas_principais_listas_widget.dart'
    show Pg0304LinhasPrincipaisListasWidget;
import 'package:flutter/material.dart';

class Pg0304LinhasPrincipaisListasModel
    extends FlutterFlowModel<Pg0304LinhasPrincipaisListasWidget> {
  ///  Local state fields for this page.

  int varContador = 0;

  ///  State fields for stateful widgets in this page.

  Completer<List<ViewListaLinhasPrincRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  TblLinhaPrincipalRow? resultInsertLinhaPrincipal;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
