import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'pg_usuario_widget.dart' show PgUsuarioWidget;
import 'package:flutter/material.dart';

class PgUsuarioModel extends FlutterFlowModel<PgUsuarioWidget> {
  ///  State fields for stateful widgets in this page.

  Completer<List<ViewHistoricoPagamentoRow>>? requestCompleter;
  // Stores action output result for [Backend Call - API (Stripe Portal)] action in Button widget.
  ApiCallResponse? apiResulPortalCli;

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
