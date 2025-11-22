import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cp_gerar_d_x_f_widget.dart' show CpGerarDXFWidget;
import 'package:flutter/material.dart';

class CpGerarDXFModel extends FlutterFlowModel<CpGerarDXFWidget> {
  ///  Local state fields for this component.

  bool varVerificarAlteracao = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for txtPoligono widget.
  FocusNode? txtPoligonoFocusNode;
  TextEditingController? txtPoligonoTextController;
  String? Function(BuildContext, String?)? txtPoligonoTextControllerValidator;
  // State field(s) for txtcurvaNivel widget.
  FocusNode? txtcurvaNivelFocusNode;
  TextEditingController? txtcurvaNivelTextController;
  String? Function(BuildContext, String?)? txtcurvaNivelTextControllerValidator;
  // State field(s) for txtBomba widget.
  FocusNode? txtBombaFocusNode;
  TextEditingController? txtBombaTextController;
  String? Function(BuildContext, String?)? txtBombaTextControllerValidator;
  // State field(s) for txtNomeDXF widget.
  FocusNode? txtNomeDXFFocusNode;
  TextEditingController? txtNomeDXFTextController;
  String? Function(BuildContext, String?)? txtNomeDXFTextControllerValidator;
  // State field(s) for txtTipoIrrigacaoDXF widget.
  FocusNode? txtTipoIrrigacaoDXFFocusNode;
  TextEditingController? txtTipoIrrigacaoDXFTextController;
  String? Function(BuildContext, String?)?
      txtTipoIrrigacaoDXFTextControllerValidator;
  // State field(s) for txtNumFaixasDXF widget.
  FocusNode? txtNumFaixasDXFFocusNode;
  TextEditingController? txtNumFaixasDXFTextController;
  String? Function(BuildContext, String?)?
      txtNumFaixasDXFTextControllerValidator;
  // State field(s) for txtNmerodeSetores widget.
  FocusNode? txtNmerodeSetoresFocusNode;
  TextEditingController? txtNmerodeSetoresTextController;
  String? Function(BuildContext, String?)?
      txtNmerodeSetoresTextControllerValidator;
  // State field(s) for txtNmerodeBlocos widget.
  FocusNode? txtNmerodeBlocosFocusNode;
  TextEditingController? txtNmerodeBlocosTextController;
  String? Function(BuildContext, String?)?
      txtNmerodeBlocosTextControllerValidator;
  // State field(s) for txtNmerodeFaixasBloco widget.
  FocusNode? txtNmerodeFaixasBlocoFocusNode;
  TextEditingController? txtNmerodeFaixasBlocoTextController;
  String? Function(BuildContext, String?)?
      txtNmerodeFaixasBlocoTextControllerValidator;
  // State field(s) for txtSetorExigente widget.
  FocusNode? txtSetorExigenteFocusNode;
  TextEditingController? txtSetorExigenteTextController;
  String? Function(BuildContext, String?)?
      txtSetorExigenteTextControllerValidator;
  // State field(s) for txtEspEmissor widget.
  FocusNode? txtEspEmissorFocusNode;
  TextEditingController? txtEspEmissorTextController;
  String? Function(BuildContext, String?)? txtEspEmissorTextControllerValidator;
  // State field(s) for txtEspLinhaEmissor widget.
  FocusNode? txtEspLinhaEmissorFocusNode;
  TextEditingController? txtEspLinhaEmissorTextController;
  String? Function(BuildContext, String?)?
      txtEspLinhaEmissorTextControllerValidator;
  // State field(s) for txtvazaoEmissor widget.
  FocusNode? txtvazaoEmissorFocusNode;
  TextEditingController? txtvazaoEmissorTextController;
  String? Function(BuildContext, String?)?
      txtvazaoEmissorTextControllerValidator;
  // State field(s) for txtpressaoEmissor widget.
  FocusNode? txtpressaoEmissorFocusNode;
  TextEditingController? txtpressaoEmissorTextController;
  String? Function(BuildContext, String?)?
      txtpressaoEmissorTextControllerValidator;
  // State field(s) for txtAlturaEmissor widget.
  FocusNode? txtAlturaEmissorFocusNode;
  TextEditingController? txtAlturaEmissorTextController;
  String? Function(BuildContext, String?)?
      txtAlturaEmissorTextControllerValidator;
  // State field(s) for txtPerdaValvula widget.
  FocusNode? txtPerdaValvulaFocusNode;
  TextEditingController? txtPerdaValvulaTextController;
  String? Function(BuildContext, String?)?
      txtPerdaValvulaTextControllerValidator;
  // Stores action output result for [Backend Call - API (GerarDXF)] action in buttonCC widget.
  ApiCallResponse? apiGerarDXF;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtPoligonoFocusNode?.dispose();
    txtPoligonoTextController?.dispose();

    txtcurvaNivelFocusNode?.dispose();
    txtcurvaNivelTextController?.dispose();

    txtBombaFocusNode?.dispose();
    txtBombaTextController?.dispose();

    txtNomeDXFFocusNode?.dispose();
    txtNomeDXFTextController?.dispose();

    txtTipoIrrigacaoDXFFocusNode?.dispose();
    txtTipoIrrigacaoDXFTextController?.dispose();

    txtNumFaixasDXFFocusNode?.dispose();
    txtNumFaixasDXFTextController?.dispose();

    txtNmerodeSetoresFocusNode?.dispose();
    txtNmerodeSetoresTextController?.dispose();

    txtNmerodeBlocosFocusNode?.dispose();
    txtNmerodeBlocosTextController?.dispose();

    txtNmerodeFaixasBlocoFocusNode?.dispose();
    txtNmerodeFaixasBlocoTextController?.dispose();

    txtSetorExigenteFocusNode?.dispose();
    txtSetorExigenteTextController?.dispose();

    txtEspEmissorFocusNode?.dispose();
    txtEspEmissorTextController?.dispose();

    txtEspLinhaEmissorFocusNode?.dispose();
    txtEspLinhaEmissorTextController?.dispose();

    txtvazaoEmissorFocusNode?.dispose();
    txtvazaoEmissorTextController?.dispose();

    txtpressaoEmissorFocusNode?.dispose();
    txtpressaoEmissorTextController?.dispose();

    txtAlturaEmissorFocusNode?.dispose();
    txtAlturaEmissorTextController?.dispose();

    txtPerdaValvulaFocusNode?.dispose();
    txtPerdaValvulaTextController?.dispose();
  }
}
