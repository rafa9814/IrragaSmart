import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pg_home_widget.dart' show PgHomeWidget;
import 'package:flutter/material.dart';

class PgHomeModel extends FlutterFlowModel<PgHomeWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldpesquisa widget.
  final textFieldpesquisaKey = GlobalKey();
  FocusNode? textFieldpesquisaFocusNode;
  TextEditingController? textFieldpesquisaTextController;
  String? textFieldpesquisaSelectedOption;
  String? Function(BuildContext, String?)?
      textFieldpesquisaTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldpesquisaFocusNode?.dispose();
  }
}
