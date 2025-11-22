import '/flutter_flow/flutter_flow_util.dart';
import 'd_e_l_e_t_epg_verificar_tel_widget.dart'
    show DELETEpgVerificarTelWidget;
import 'package:flutter/material.dart';

class DELETEpgVerificarTelModel
    extends FlutterFlowModel<DELETEpgVerificarTelWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
