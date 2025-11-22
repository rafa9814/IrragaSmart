import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'pg_relatorio_widget.dart' show PgRelatorioWidget;
import 'package:flutter/material.dart';

class PgRelatorioModel extends FlutterFlowModel<PgRelatorioWidget> {
  ///  Local state fields for this page.

  List<String> varTuboPrincipal = [];
  void addToVarTuboPrincipal(String item) => varTuboPrincipal.add(item);
  void removeFromVarTuboPrincipal(String item) => varTuboPrincipal.remove(item);
  void removeAtIndexFromVarTuboPrincipal(int index) =>
      varTuboPrincipal.removeAt(index);
  void insertAtIndexInVarTuboPrincipal(int index, String item) =>
      varTuboPrincipal.insert(index, item);
  void updateVarTuboPrincipalAtIndex(int index, Function(String) updateFn) =>
      varTuboPrincipal[index] = updateFn(varTuboPrincipal[index]);

  List<String> varNomePrincipal = [];
  void addToVarNomePrincipal(String item) => varNomePrincipal.add(item);
  void removeFromVarNomePrincipal(String item) => varNomePrincipal.remove(item);
  void removeAtIndexFromVarNomePrincipal(int index) =>
      varNomePrincipal.removeAt(index);
  void insertAtIndexInVarNomePrincipal(int index, String item) =>
      varNomePrincipal.insert(index, item);
  void updateVarNomePrincipalAtIndex(int index, Function(String) updateFn) =>
      varNomePrincipal[index] = updateFn(varNomePrincipal[index]);

  List<String> varcomprimentoPrincipal = [];
  void addToVarcomprimentoPrincipal(String item) =>
      varcomprimentoPrincipal.add(item);
  void removeFromVarcomprimentoPrincipal(String item) =>
      varcomprimentoPrincipal.remove(item);
  void removeAtIndexFromVarcomprimentoPrincipal(int index) =>
      varcomprimentoPrincipal.removeAt(index);
  void insertAtIndexInVarcomprimentoPrincipal(int index, String item) =>
      varcomprimentoPrincipal.insert(index, item);
  void updateVarcomprimentoPrincipalAtIndex(
          int index, Function(String) updateFn) =>
      varcomprimentoPrincipal[index] = updateFn(varcomprimentoPrincipal[index]);

  ///  State fields for stateful widgets in this page.

  Completer<List<TblProjetosRow>>? requestCompleter;
  // State field(s) for TextFieldProprietario widget.
  FocusNode? textFieldProprietarioFocusNode;
  TextEditingController? textFieldProprietarioTextController;
  String? Function(BuildContext, String?)?
      textFieldProprietarioTextControllerValidator;
  // State field(s) for TextFieldMunicipio widget.
  FocusNode? textFieldMunicipioFocusNode;
  TextEditingController? textFieldMunicipioTextController;
  String? Function(BuildContext, String?)?
      textFieldMunicipioTextControllerValidator;
  // State field(s) for TextFieldFazenda widget.
  FocusNode? textFieldFazendaFocusNode;
  TextEditingController? textFieldFazendaTextController;
  String? Function(BuildContext, String?)?
      textFieldFazendaTextControllerValidator;
  // State field(s) for TextFieldtelefone widget.
  FocusNode? textFieldtelefoneFocusNode;
  TextEditingController? textFieldtelefoneTextController;
  String? Function(BuildContext, String?)?
      textFieldtelefoneTextControllerValidator;
  // State field(s) for TextFieldCultura widget.
  FocusNode? textFieldCulturaFocusNode;
  TextEditingController? textFieldCulturaTextController;
  String? Function(BuildContext, String?)?
      textFieldCulturaTextControllerValidator;
  // State field(s) for TextFieldSistemaIrrig widget.
  FocusNode? textFieldSistemaIrrigFocusNode;
  TextEditingController? textFieldSistemaIrrigTextController;
  String? Function(BuildContext, String?)?
      textFieldSistemaIrrigTextControllerValidator;
  // State field(s) for TextFieldareaSombreada widget.
  FocusNode? textFieldareaSombreadaFocusNode;
  TextEditingController? textFieldareaSombreadaTextController;
  String? Function(BuildContext, String?)?
      textFieldareaSombreadaTextControllerValidator;
  // State field(s) for TextFieldSilte widget.
  FocusNode? textFieldSilteFocusNode;
  TextEditingController? textFieldSilteTextController;
  String? Function(BuildContext, String?)?
      textFieldSilteTextControllerValidator;
  // State field(s) for TextFieldArgila widget.
  FocusNode? textFieldArgilaFocusNode;
  TextEditingController? textFieldArgilaTextController;
  String? Function(BuildContext, String?)?
      textFieldArgilaTextControllerValidator;
  // State field(s) for TextFieldEspPlanta widget.
  FocusNode? textFieldEspPlantaFocusNode;
  TextEditingController? textFieldEspPlantaTextController;
  String? Function(BuildContext, String?)?
      textFieldEspPlantaTextControllerValidator;
  // State field(s) for TextFieldEspLinhaPlanta widget.
  FocusNode? textFieldEspLinhaPlantaFocusNode;
  TextEditingController? textFieldEspLinhaPlantaTextController;
  String? Function(BuildContext, String?)?
      textFieldEspLinhaPlantaTextControllerValidator;
  // State field(s) for txtFatorCobertura widget.
  FocusNode? txtFatorCoberturaFocusNode;
  TextEditingController? txtFatorCoberturaTextController;
  String? Function(BuildContext, String?)?
      txtFatorCoberturaTextControllerValidator;
  // State field(s) for TextFieldCC widget.
  FocusNode? textFieldCCFocusNode;
  TextEditingController? textFieldCCTextController;
  String? Function(BuildContext, String?)? textFieldCCTextControllerValidator;
  // State field(s) for TextFieldPMP widget.
  FocusNode? textFieldPMPFocusNode;
  TextEditingController? textFieldPMPTextController;
  String? Function(BuildContext, String?)? textFieldPMPTextControllerValidator;
  // State field(s) for TextFieldProfundidade widget.
  FocusNode? textFieldProfundidadeFocusNode;
  TextEditingController? textFieldProfundidadeTextController;
  String? Function(BuildContext, String?)?
      textFieldProfundidadeTextControllerValidator;
  // State field(s) for TextFieldFatorDisponibilidadeAgua widget.
  FocusNode? textFieldFatorDisponibilidadeAguaFocusNode;
  TextEditingController? textFieldFatorDisponibilidadeAguaTextController;
  String? Function(BuildContext, String?)?
      textFieldFatorDisponibilidadeAguaTextControllerValidator;
  // State field(s) for TextFieldDensidade widget.
  FocusNode? textFieldDensidadeFocusNode;
  TextEditingController? textFieldDensidadeTextController;
  String? Function(BuildContext, String?)?
      textFieldDensidadeTextControllerValidator;
  // State field(s) for TextFieldCRA widget.
  FocusNode? textFieldCRAFocusNode;
  TextEditingController? textFieldCRATextController;
  String? Function(BuildContext, String?)? textFieldCRATextControllerValidator;
  // State field(s) for TextFieldevapoReferencia widget.
  FocusNode? textFieldevapoReferenciaFocusNode;
  TextEditingController? textFieldevapoReferenciaTextController;
  String? Function(BuildContext, String?)?
      textFieldevapoReferenciaTextControllerValidator;
  // State field(s) for TextFieldCoefCultura widget.
  FocusNode? textFieldCoefCulturaFocusNode;
  TextEditingController? textFieldCoefCulturaTextController;
  String? Function(BuildContext, String?)?
      textFieldCoefCulturaTextControllerValidator;
  // State field(s) for TextFieldEvapoCultura widget.
  FocusNode? textFieldEvapoCulturaFocusNode;
  TextEditingController? textFieldEvapoCulturaTextController;
  String? Function(BuildContext, String?)?
      textFieldEvapoCulturaTextControllerValidator;
  // State field(s) for TextFieldLaminaLiquida widget.
  FocusNode? textFieldLaminaLiquidaFocusNode;
  TextEditingController? textFieldLaminaLiquidaTextController;
  String? Function(BuildContext, String?)?
      textFieldLaminaLiquidaTextControllerValidator;
  // State field(s) for TextFieldEficienciaIrrigacao widget.
  FocusNode? textFieldEficienciaIrrigacaoFocusNode;
  TextEditingController? textFieldEficienciaIrrigacaoTextController;
  String? Function(BuildContext, String?)?
      textFieldEficienciaIrrigacaoTextControllerValidator;
  // State field(s) for TextFieldLaminaBruta widget.
  FocusNode? textFieldLaminaBrutaFocusNode;
  TextEditingController? textFieldLaminaBrutaTextController;
  String? Function(BuildContext, String?)?
      textFieldLaminaBrutaTextControllerValidator;
  // State field(s) for TextFieldTurnoRega widget.
  FocusNode? textFieldTurnoRegaFocusNode;
  TextEditingController? textFieldTurnoRegaTextController;
  String? Function(BuildContext, String?)?
      textFieldTurnoRegaTextControllerValidator;
  // State field(s) for TextFieldAreaIrrigada widget.
  FocusNode? textFieldAreaIrrigadaFocusNode;
  TextEditingController? textFieldAreaIrrigadaTextController;
  String? Function(BuildContext, String?)?
      textFieldAreaIrrigadaTextControllerValidator;
  // State field(s) for TextFieldNumeroSetor widget.
  FocusNode? textFieldNumeroSetorFocusNode;
  TextEditingController? textFieldNumeroSetorTextController;
  String? Function(BuildContext, String?)?
      textFieldNumeroSetorTextControllerValidator;
  // State field(s) for TextFieldFuncionamentoSetor widget.
  FocusNode? textFieldFuncionamentoSetorFocusNode;
  TextEditingController? textFieldFuncionamentoSetorTextController;
  String? Function(BuildContext, String?)?
      textFieldFuncionamentoSetorTextControllerValidator;
  // State field(s) for TextFieldIrrigacaoDia widget.
  FocusNode? textFieldIrrigacaoDiaFocusNode;
  TextEditingController? textFieldIrrigacaoDiaTextController;
  String? Function(BuildContext, String?)?
      textFieldIrrigacaoDiaTextControllerValidator;
  // State field(s) for TextFieldAspersoresSetor widget.
  FocusNode? textFieldAspersoresSetorFocusNode;
  TextEditingController? textFieldAspersoresSetorTextController;
  String? Function(BuildContext, String?)?
      textFieldAspersoresSetorTextControllerValidator;
  // State field(s) for TextFieldAspersoresArea widget.
  FocusNode? textFieldAspersoresAreaFocusNode;
  TextEditingController? textFieldAspersoresAreaTextController;
  String? Function(BuildContext, String?)?
      textFieldAspersoresAreaTextControllerValidator;
  // State field(s) for TextFieldEspacamenteAsp widget.
  FocusNode? textFieldEspacamenteAspFocusNode;
  TextEditingController? textFieldEspacamenteAspTextController;
  String? Function(BuildContext, String?)?
      textFieldEspacamenteAspTextControllerValidator;
  // State field(s) for TextFieldEspacamentoLinhas widget.
  FocusNode? textFieldEspacamentoLinhasFocusNode;
  TextEditingController? textFieldEspacamentoLinhasTextController;
  String? Function(BuildContext, String?)?
      textFieldEspacamentoLinhasTextControllerValidator;
  // State field(s) for TextFieldModeloEmissor widget.
  FocusNode? textFieldModeloEmissorFocusNode;
  TextEditingController? textFieldModeloEmissorTextController;
  String? Function(BuildContext, String?)?
      textFieldModeloEmissorTextControllerValidator;
  // State field(s) for TextFieldPressaoEmissor widget.
  FocusNode? textFieldPressaoEmissorFocusNode;
  TextEditingController? textFieldPressaoEmissorTextController;
  String? Function(BuildContext, String?)?
      textFieldPressaoEmissorTextControllerValidator;
  // State field(s) for TextFieldVazaoEmissor widget.
  FocusNode? textFieldVazaoEmissorFocusNode;
  TextEditingController? textFieldVazaoEmissorTextController;
  String? Function(BuildContext, String?)?
      textFieldVazaoEmissorTextControllerValidator;
  // State field(s) for TextFieldPerdaSucao widget.
  FocusNode? textFieldPerdaSucaoFocusNode;
  TextEditingController? textFieldPerdaSucaoTextController;
  String? Function(BuildContext, String?)?
      textFieldPerdaSucaoTextControllerValidator;
  // State field(s) for TextFieldPerdaRecalque widget.
  FocusNode? textFieldPerdaRecalqueFocusNode;
  TextEditingController? textFieldPerdaRecalqueTextController;
  String? Function(BuildContext, String?)?
      textFieldPerdaRecalqueTextControllerValidator;
  // State field(s) for TextFieldPerdaFiltro widget.
  FocusNode? textFieldPerdaFiltroFocusNode;
  TextEditingController? textFieldPerdaFiltroTextController;
  String? Function(BuildContext, String?)?
      textFieldPerdaFiltroTextControllerValidator;
  // State field(s) for TextFieldPerdaPrincipal widget.
  FocusNode? textFieldPerdaPrincipalFocusNode;
  TextEditingController? textFieldPerdaPrincipalTextController;
  String? Function(BuildContext, String?)?
      textFieldPerdaPrincipalTextControllerValidator;
  // State field(s) for TextFieldPerdaValvula widget.
  FocusNode? textFieldPerdaValvulaFocusNode;
  TextEditingController? textFieldPerdaValvulaTextController;
  String? Function(BuildContext, String?)?
      textFieldPerdaValvulaTextControllerValidator;
  // State field(s) for TextFieldAlturaEmissor widget.
  FocusNode? textFieldAlturaEmissorFocusNode;
  TextEditingController? textFieldAlturaEmissorTextController;
  String? Function(BuildContext, String?)?
      textFieldAlturaEmissorTextControllerValidator;
  // State field(s) for TextFieldPressaoLaterais widget.
  FocusNode? textFieldPressaoLateraisFocusNode;
  TextEditingController? textFieldPressaoLateraisTextController;
  String? Function(BuildContext, String?)?
      textFieldPressaoLateraisTextControllerValidator;
  // State field(s) for TextFieldPerdasDiversas widget.
  FocusNode? textFieldPerdasDiversasFocusNode;
  TextEditingController? textFieldPerdasDiversasTextController;
  String? Function(BuildContext, String?)?
      textFieldPerdasDiversasTextControllerValidator;
  // State field(s) for TextFieldAlturaManometrica widget.
  FocusNode? textFieldAlturaManometricaFocusNode;
  TextEditingController? textFieldAlturaManometricaTextController;
  String? Function(BuildContext, String?)?
      textFieldAlturaManometricaTextControllerValidator;
  // State field(s) for TextFieldMarcaSerie1 widget.
  FocusNode? textFieldMarcaSerie1FocusNode;
  TextEditingController? textFieldMarcaSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldMarcaSerie1TextControllerValidator;
  // State field(s) for TextFieldModeloSerie1 widget.
  FocusNode? textFieldModeloSerie1FocusNode;
  TextEditingController? textFieldModeloSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldModeloSerie1TextControllerValidator;
  // State field(s) for TextFieldNumeroEstagioSerie1 widget.
  FocusNode? textFieldNumeroEstagioSerie1FocusNode;
  TextEditingController? textFieldNumeroEstagioSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldNumeroEstagioSerie1TextControllerValidator;
  // State field(s) for TextFieldDiametroRotorSerie1 widget.
  FocusNode? textFieldDiametroRotorSerie1FocusNode;
  TextEditingController? textFieldDiametroRotorSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldDiametroRotorSerie1TextControllerValidator;
  // State field(s) for TextFieldRotacaoSerie1 widget.
  FocusNode? textFieldRotacaoSerie1FocusNode;
  TextEditingController? textFieldRotacaoSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldRotacaoSerie1TextControllerValidator;
  // State field(s) for TextFieldRedimentoSerie1 widget.
  FocusNode? textFieldRedimentoSerie1FocusNode;
  TextEditingController? textFieldRedimentoSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldRedimentoSerie1TextControllerValidator;
  // State field(s) for TextFieldVazaoSerie1 widget.
  FocusNode? textFieldVazaoSerie1FocusNode;
  TextEditingController? textFieldVazaoSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldVazaoSerie1TextControllerValidator;
  // State field(s) for TextFieldPressaoPrevistaSerie1 widget.
  FocusNode? textFieldPressaoPrevistaSerie1FocusNode;
  TextEditingController? textFieldPressaoPrevistaSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldPressaoPrevistaSerie1TextControllerValidator;
  // State field(s) for TextFieldFolgaSerie1 widget.
  FocusNode? textFieldFolgaSerie1FocusNode;
  TextEditingController? textFieldFolgaSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldFolgaSerie1TextControllerValidator;
  // State field(s) for TextFieldPotenciaBombaSerie1 widget.
  FocusNode? textFieldPotenciaBombaSerie1FocusNode;
  TextEditingController? textFieldPotenciaBombaSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaBombaSerie1TextControllerValidator;
  // State field(s) for TextFieldPotenciaMotorSerie1 widget.
  FocusNode? textFieldPotenciaMotorSerie1FocusNode;
  TextEditingController? textFieldPotenciaMotorSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaMotorSerie1TextControllerValidator;
  // State field(s) for TextFieldPotenciaComercialSerie1 widget.
  FocusNode? textFieldPotenciaComercialSerie1FocusNode;
  TextEditingController? textFieldPotenciaComercialSerie1TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaComercialSerie1TextControllerValidator;
  // State field(s) for TextFieldMarcaSerie2 widget.
  FocusNode? textFieldMarcaSerie2FocusNode;
  TextEditingController? textFieldMarcaSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldMarcaSerie2TextControllerValidator;
  // State field(s) for TextFieldModeloSerie2 widget.
  FocusNode? textFieldModeloSerie2FocusNode;
  TextEditingController? textFieldModeloSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldModeloSerie2TextControllerValidator;
  // State field(s) for TextFieldNumeroEstagioSerie2 widget.
  FocusNode? textFieldNumeroEstagioSerie2FocusNode;
  TextEditingController? textFieldNumeroEstagioSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldNumeroEstagioSerie2TextControllerValidator;
  // State field(s) for TextFieldDiametroRotorSerie2 widget.
  FocusNode? textFieldDiametroRotorSerie2FocusNode;
  TextEditingController? textFieldDiametroRotorSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldDiametroRotorSerie2TextControllerValidator;
  // State field(s) for TextFieldRotacaoSerie2 widget.
  FocusNode? textFieldRotacaoSerie2FocusNode;
  TextEditingController? textFieldRotacaoSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldRotacaoSerie2TextControllerValidator;
  // State field(s) for TextFieldRedimentoSerie2 widget.
  FocusNode? textFieldRedimentoSerie2FocusNode;
  TextEditingController? textFieldRedimentoSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldRedimentoSerie2TextControllerValidator;
  // State field(s) for TextFieldVazaoSerie2 widget.
  FocusNode? textFieldVazaoSerie2FocusNode;
  TextEditingController? textFieldVazaoSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldVazaoSerie2TextControllerValidator;
  // State field(s) for TextFieldPressaoPrevistaSerie2 widget.
  FocusNode? textFieldPressaoPrevistaSerie2FocusNode;
  TextEditingController? textFieldPressaoPrevistaSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldPressaoPrevistaSerie2TextControllerValidator;
  // State field(s) for TextFieldFolgaSerie2 widget.
  FocusNode? textFieldFolgaSerie2FocusNode;
  TextEditingController? textFieldFolgaSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldFolgaSerie2TextControllerValidator;
  // State field(s) for TextFieldPotenciaBombaSerie2 widget.
  FocusNode? textFieldPotenciaBombaSerie2FocusNode;
  TextEditingController? textFieldPotenciaBombaSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaBombaSerie2TextControllerValidator;
  // State field(s) for TextFieldPotenciaMotorSerie2 widget.
  FocusNode? textFieldPotenciaMotorSerie2FocusNode;
  TextEditingController? textFieldPotenciaMotorSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaMotorSerie2TextControllerValidator;
  // State field(s) for TextFieldPotenciaComercialSerie2 widget.
  FocusNode? textFieldPotenciaComercialSerie2FocusNode;
  TextEditingController? textFieldPotenciaComercialSerie2TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaComercialSerie2TextControllerValidator;
  // State field(s) for TextFieldMarcaParalelo1 widget.
  FocusNode? textFieldMarcaParalelo1FocusNode;
  TextEditingController? textFieldMarcaParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldMarcaParalelo1TextControllerValidator;
  // State field(s) for TextFieldModeloParalelo1 widget.
  FocusNode? textFieldModeloParalelo1FocusNode;
  TextEditingController? textFieldModeloParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldModeloParalelo1TextControllerValidator;
  // State field(s) for TextFieldNumeroEstagioParalelo1 widget.
  FocusNode? textFieldNumeroEstagioParalelo1FocusNode;
  TextEditingController? textFieldNumeroEstagioParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldNumeroEstagioParalelo1TextControllerValidator;
  // State field(s) for TextFieldDiametroRotorParalelo1 widget.
  FocusNode? textFieldDiametroRotorParalelo1FocusNode;
  TextEditingController? textFieldDiametroRotorParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldDiametroRotorParalelo1TextControllerValidator;
  // State field(s) for TextFieldRotacaoParalelo1 widget.
  FocusNode? textFieldRotacaoParalelo1FocusNode;
  TextEditingController? textFieldRotacaoParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldRotacaoParalelo1TextControllerValidator;
  // State field(s) for TextFieldRedimentoParalelo1 widget.
  FocusNode? textFieldRedimentoParalelo1FocusNode;
  TextEditingController? textFieldRedimentoParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldRedimentoParalelo1TextControllerValidator;
  // State field(s) for TextFieldVazaoParalelo1 widget.
  FocusNode? textFieldVazaoParalelo1FocusNode;
  TextEditingController? textFieldVazaoParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldVazaoParalelo1TextControllerValidator;
  // State field(s) for TextFieldPressaoPrevistaParalelo1 widget.
  FocusNode? textFieldPressaoPrevistaParalelo1FocusNode;
  TextEditingController? textFieldPressaoPrevistaParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldPressaoPrevistaParalelo1TextControllerValidator;
  // State field(s) for TextFieldFolgaParalelo1 widget.
  FocusNode? textFieldFolgaParalelo1FocusNode;
  TextEditingController? textFieldFolgaParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldFolgaParalelo1TextControllerValidator;
  // State field(s) for TextFieldPotenciaBombaParalelo1 widget.
  FocusNode? textFieldPotenciaBombaParalelo1FocusNode;
  TextEditingController? textFieldPotenciaBombaParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaBombaParalelo1TextControllerValidator;
  // State field(s) for TextFieldPotenciaMotorParalelo1 widget.
  FocusNode? textFieldPotenciaMotorParalelo1FocusNode;
  TextEditingController? textFieldPotenciaMotorParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaMotorParalelo1TextControllerValidator;
  // State field(s) for TextFieldPotenciaComercialParalelo1 widget.
  FocusNode? textFieldPotenciaComercialParalelo1FocusNode;
  TextEditingController? textFieldPotenciaComercialParalelo1TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaComercialParalelo1TextControllerValidator;
  // State field(s) for TextFieldMarcaParalelo2 widget.
  FocusNode? textFieldMarcaParalelo2FocusNode1;
  TextEditingController? textFieldMarcaParalelo2TextController1;
  String? Function(BuildContext, String?)?
      textFieldMarcaParalelo2TextController1Validator;
  // State field(s) for TextFieldModeloParalelo2 widget.
  FocusNode? textFieldModeloParalelo2FocusNode1;
  TextEditingController? textFieldModeloParalelo2TextController1;
  String? Function(BuildContext, String?)?
      textFieldModeloParalelo2TextController1Validator;
  // State field(s) for TextFieldNumeroEstagioParalelo2 widget.
  FocusNode? textFieldNumeroEstagioParalelo2FocusNode1;
  TextEditingController? textFieldNumeroEstagioParalelo2TextController1;
  String? Function(BuildContext, String?)?
      textFieldNumeroEstagioParalelo2TextController1Validator;
  // State field(s) for TextFieldDiametroRotorParalelo2 widget.
  FocusNode? textFieldDiametroRotorParalelo2FocusNode;
  TextEditingController? textFieldDiametroRotorParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldDiametroRotorParalelo2TextControllerValidator;
  // State field(s) for TextFieldRotacaoParalelo2 widget.
  FocusNode? textFieldRotacaoParalelo2FocusNode;
  TextEditingController? textFieldRotacaoParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldRotacaoParalelo2TextControllerValidator;
  // State field(s) for TextFieldRedimentoParalelo2 widget.
  FocusNode? textFieldRedimentoParalelo2FocusNode;
  TextEditingController? textFieldRedimentoParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldRedimentoParalelo2TextControllerValidator;
  // State field(s) for TextFieldVazaoParalelo2 widget.
  FocusNode? textFieldVazaoParalelo2FocusNode;
  TextEditingController? textFieldVazaoParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldVazaoParalelo2TextControllerValidator;
  // State field(s) for TextFieldPressaoPrevistaParalelo2 widget.
  FocusNode? textFieldPressaoPrevistaParalelo2FocusNode;
  TextEditingController? textFieldPressaoPrevistaParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldPressaoPrevistaParalelo2TextControllerValidator;
  // State field(s) for TextFieldFolgaParalelo2 widget.
  FocusNode? textFieldFolgaParalelo2FocusNode;
  TextEditingController? textFieldFolgaParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldFolgaParalelo2TextControllerValidator;
  // State field(s) for TextFieldPotenciaBombaParalelo2 widget.
  FocusNode? textFieldPotenciaBombaParalelo2FocusNode;
  TextEditingController? textFieldPotenciaBombaParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaBombaParalelo2TextControllerValidator;
  // State field(s) for TextFieldPotenciaMotorParalelo2 widget.
  FocusNode? textFieldPotenciaMotorParalelo2FocusNode;
  TextEditingController? textFieldPotenciaMotorParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaMotorParalelo2TextControllerValidator;
  // State field(s) for TextFieldPotenciaComercialParalelo2 widget.
  FocusNode? textFieldPotenciaComercialParalelo2FocusNode;
  TextEditingController? textFieldPotenciaComercialParalelo2TextController;
  String? Function(BuildContext, String?)?
      textFieldPotenciaComercialParalelo2TextControllerValidator;
  // State field(s) for TextFieldMarcaParalelo2 widget.
  FocusNode? textFieldMarcaParalelo2FocusNode2;
  TextEditingController? textFieldMarcaParalelo2TextController2;
  String? Function(BuildContext, String?)?
      textFieldMarcaParalelo2TextController2Validator;
  // State field(s) for TextFieldModeloParalelo2 widget.
  FocusNode? textFieldModeloParalelo2FocusNode2;
  TextEditingController? textFieldModeloParalelo2TextController2;
  String? Function(BuildContext, String?)?
      textFieldModeloParalelo2TextController2Validator;
  // State field(s) for TextFieldNumeroEstagioParalelo2 widget.
  FocusNode? textFieldNumeroEstagioParalelo2FocusNode2;
  TextEditingController? textFieldNumeroEstagioParalelo2TextController2;
  String? Function(BuildContext, String?)?
      textFieldNumeroEstagioParalelo2TextController2Validator;
  // State field(s) for TextFieldTuboSuccao widget.
  FocusNode? textFieldTuboSuccaoFocusNode;
  TextEditingController? textFieldTuboSuccaoTextController;
  String? Function(BuildContext, String?)?
      textFieldTuboSuccaoTextControllerValidator;
  // State field(s) for TextFieldComprimentoSuc widget.
  FocusNode? textFieldComprimentoSucFocusNode;
  TextEditingController? textFieldComprimentoSucTextController;
  String? Function(BuildContext, String?)?
      textFieldComprimentoSucTextControllerValidator;
  // State field(s) for TextFieldTuboRec widget.
  FocusNode? textFieldTuboRecFocusNode;
  TextEditingController? textFieldTuboRecTextController;
  String? Function(BuildContext, String?)?
      textFieldTuboRecTextControllerValidator;
  // State field(s) for TextFieldComprimentoRec widget.
  FocusNode? textFieldComprimentoRecFocusNode;
  TextEditingController? textFieldComprimentoRecTextController;
  String? Function(BuildContext, String?)?
      textFieldComprimentoRecTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<TblAlturaManometricaRow>? queryAlturaManom;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<TblLinhaPrincipalRow>? queryLinhaPrincipal;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<ViewListaTblLinhaPrincipalTrechosRow>? queryLinhaPrincipalTrechos;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<TblSetoresRow>? queryTblSetores;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<TblBlocosRow>? queryTblBlocos;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<TblLinhaDistribuicaoRow>? queryTblLinhaDistribuicao;
  // Stores action output result for [Backend Call - Query Rows] action in ButtonGerarRelatorio widget.
  List<ViewListaBlocosRow>? queryViewListaBlocos;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldProprietarioFocusNode?.dispose();
    textFieldProprietarioTextController?.dispose();

    textFieldMunicipioFocusNode?.dispose();
    textFieldMunicipioTextController?.dispose();

    textFieldFazendaFocusNode?.dispose();
    textFieldFazendaTextController?.dispose();

    textFieldtelefoneFocusNode?.dispose();
    textFieldtelefoneTextController?.dispose();

    textFieldCulturaFocusNode?.dispose();
    textFieldCulturaTextController?.dispose();

    textFieldSistemaIrrigFocusNode?.dispose();
    textFieldSistemaIrrigTextController?.dispose();

    textFieldareaSombreadaFocusNode?.dispose();
    textFieldareaSombreadaTextController?.dispose();

    textFieldSilteFocusNode?.dispose();
    textFieldSilteTextController?.dispose();

    textFieldArgilaFocusNode?.dispose();
    textFieldArgilaTextController?.dispose();

    textFieldEspPlantaFocusNode?.dispose();
    textFieldEspPlantaTextController?.dispose();

    textFieldEspLinhaPlantaFocusNode?.dispose();
    textFieldEspLinhaPlantaTextController?.dispose();

    txtFatorCoberturaFocusNode?.dispose();
    txtFatorCoberturaTextController?.dispose();

    textFieldCCFocusNode?.dispose();
    textFieldCCTextController?.dispose();

    textFieldPMPFocusNode?.dispose();
    textFieldPMPTextController?.dispose();

    textFieldProfundidadeFocusNode?.dispose();
    textFieldProfundidadeTextController?.dispose();

    textFieldFatorDisponibilidadeAguaFocusNode?.dispose();
    textFieldFatorDisponibilidadeAguaTextController?.dispose();

    textFieldDensidadeFocusNode?.dispose();
    textFieldDensidadeTextController?.dispose();

    textFieldCRAFocusNode?.dispose();
    textFieldCRATextController?.dispose();

    textFieldevapoReferenciaFocusNode?.dispose();
    textFieldevapoReferenciaTextController?.dispose();

    textFieldCoefCulturaFocusNode?.dispose();
    textFieldCoefCulturaTextController?.dispose();

    textFieldEvapoCulturaFocusNode?.dispose();
    textFieldEvapoCulturaTextController?.dispose();

    textFieldLaminaLiquidaFocusNode?.dispose();
    textFieldLaminaLiquidaTextController?.dispose();

    textFieldEficienciaIrrigacaoFocusNode?.dispose();
    textFieldEficienciaIrrigacaoTextController?.dispose();

    textFieldLaminaBrutaFocusNode?.dispose();
    textFieldLaminaBrutaTextController?.dispose();

    textFieldTurnoRegaFocusNode?.dispose();
    textFieldTurnoRegaTextController?.dispose();

    textFieldAreaIrrigadaFocusNode?.dispose();
    textFieldAreaIrrigadaTextController?.dispose();

    textFieldNumeroSetorFocusNode?.dispose();
    textFieldNumeroSetorTextController?.dispose();

    textFieldFuncionamentoSetorFocusNode?.dispose();
    textFieldFuncionamentoSetorTextController?.dispose();

    textFieldIrrigacaoDiaFocusNode?.dispose();
    textFieldIrrigacaoDiaTextController?.dispose();

    textFieldAspersoresSetorFocusNode?.dispose();
    textFieldAspersoresSetorTextController?.dispose();

    textFieldAspersoresAreaFocusNode?.dispose();
    textFieldAspersoresAreaTextController?.dispose();

    textFieldEspacamenteAspFocusNode?.dispose();
    textFieldEspacamenteAspTextController?.dispose();

    textFieldEspacamentoLinhasFocusNode?.dispose();
    textFieldEspacamentoLinhasTextController?.dispose();

    textFieldModeloEmissorFocusNode?.dispose();
    textFieldModeloEmissorTextController?.dispose();

    textFieldPressaoEmissorFocusNode?.dispose();
    textFieldPressaoEmissorTextController?.dispose();

    textFieldVazaoEmissorFocusNode?.dispose();
    textFieldVazaoEmissorTextController?.dispose();

    textFieldPerdaSucaoFocusNode?.dispose();
    textFieldPerdaSucaoTextController?.dispose();

    textFieldPerdaRecalqueFocusNode?.dispose();
    textFieldPerdaRecalqueTextController?.dispose();

    textFieldPerdaFiltroFocusNode?.dispose();
    textFieldPerdaFiltroTextController?.dispose();

    textFieldPerdaPrincipalFocusNode?.dispose();
    textFieldPerdaPrincipalTextController?.dispose();

    textFieldPerdaValvulaFocusNode?.dispose();
    textFieldPerdaValvulaTextController?.dispose();

    textFieldAlturaEmissorFocusNode?.dispose();
    textFieldAlturaEmissorTextController?.dispose();

    textFieldPressaoLateraisFocusNode?.dispose();
    textFieldPressaoLateraisTextController?.dispose();

    textFieldPerdasDiversasFocusNode?.dispose();
    textFieldPerdasDiversasTextController?.dispose();

    textFieldAlturaManometricaFocusNode?.dispose();
    textFieldAlturaManometricaTextController?.dispose();

    textFieldMarcaSerie1FocusNode?.dispose();
    textFieldMarcaSerie1TextController?.dispose();

    textFieldModeloSerie1FocusNode?.dispose();
    textFieldModeloSerie1TextController?.dispose();

    textFieldNumeroEstagioSerie1FocusNode?.dispose();
    textFieldNumeroEstagioSerie1TextController?.dispose();

    textFieldDiametroRotorSerie1FocusNode?.dispose();
    textFieldDiametroRotorSerie1TextController?.dispose();

    textFieldRotacaoSerie1FocusNode?.dispose();
    textFieldRotacaoSerie1TextController?.dispose();

    textFieldRedimentoSerie1FocusNode?.dispose();
    textFieldRedimentoSerie1TextController?.dispose();

    textFieldVazaoSerie1FocusNode?.dispose();
    textFieldVazaoSerie1TextController?.dispose();

    textFieldPressaoPrevistaSerie1FocusNode?.dispose();
    textFieldPressaoPrevistaSerie1TextController?.dispose();

    textFieldFolgaSerie1FocusNode?.dispose();
    textFieldFolgaSerie1TextController?.dispose();

    textFieldPotenciaBombaSerie1FocusNode?.dispose();
    textFieldPotenciaBombaSerie1TextController?.dispose();

    textFieldPotenciaMotorSerie1FocusNode?.dispose();
    textFieldPotenciaMotorSerie1TextController?.dispose();

    textFieldPotenciaComercialSerie1FocusNode?.dispose();
    textFieldPotenciaComercialSerie1TextController?.dispose();

    textFieldMarcaSerie2FocusNode?.dispose();
    textFieldMarcaSerie2TextController?.dispose();

    textFieldModeloSerie2FocusNode?.dispose();
    textFieldModeloSerie2TextController?.dispose();

    textFieldNumeroEstagioSerie2FocusNode?.dispose();
    textFieldNumeroEstagioSerie2TextController?.dispose();

    textFieldDiametroRotorSerie2FocusNode?.dispose();
    textFieldDiametroRotorSerie2TextController?.dispose();

    textFieldRotacaoSerie2FocusNode?.dispose();
    textFieldRotacaoSerie2TextController?.dispose();

    textFieldRedimentoSerie2FocusNode?.dispose();
    textFieldRedimentoSerie2TextController?.dispose();

    textFieldVazaoSerie2FocusNode?.dispose();
    textFieldVazaoSerie2TextController?.dispose();

    textFieldPressaoPrevistaSerie2FocusNode?.dispose();
    textFieldPressaoPrevistaSerie2TextController?.dispose();

    textFieldFolgaSerie2FocusNode?.dispose();
    textFieldFolgaSerie2TextController?.dispose();

    textFieldPotenciaBombaSerie2FocusNode?.dispose();
    textFieldPotenciaBombaSerie2TextController?.dispose();

    textFieldPotenciaMotorSerie2FocusNode?.dispose();
    textFieldPotenciaMotorSerie2TextController?.dispose();

    textFieldPotenciaComercialSerie2FocusNode?.dispose();
    textFieldPotenciaComercialSerie2TextController?.dispose();

    textFieldMarcaParalelo1FocusNode?.dispose();
    textFieldMarcaParalelo1TextController?.dispose();

    textFieldModeloParalelo1FocusNode?.dispose();
    textFieldModeloParalelo1TextController?.dispose();

    textFieldNumeroEstagioParalelo1FocusNode?.dispose();
    textFieldNumeroEstagioParalelo1TextController?.dispose();

    textFieldDiametroRotorParalelo1FocusNode?.dispose();
    textFieldDiametroRotorParalelo1TextController?.dispose();

    textFieldRotacaoParalelo1FocusNode?.dispose();
    textFieldRotacaoParalelo1TextController?.dispose();

    textFieldRedimentoParalelo1FocusNode?.dispose();
    textFieldRedimentoParalelo1TextController?.dispose();

    textFieldVazaoParalelo1FocusNode?.dispose();
    textFieldVazaoParalelo1TextController?.dispose();

    textFieldPressaoPrevistaParalelo1FocusNode?.dispose();
    textFieldPressaoPrevistaParalelo1TextController?.dispose();

    textFieldFolgaParalelo1FocusNode?.dispose();
    textFieldFolgaParalelo1TextController?.dispose();

    textFieldPotenciaBombaParalelo1FocusNode?.dispose();
    textFieldPotenciaBombaParalelo1TextController?.dispose();

    textFieldPotenciaMotorParalelo1FocusNode?.dispose();
    textFieldPotenciaMotorParalelo1TextController?.dispose();

    textFieldPotenciaComercialParalelo1FocusNode?.dispose();
    textFieldPotenciaComercialParalelo1TextController?.dispose();

    textFieldMarcaParalelo2FocusNode1?.dispose();
    textFieldMarcaParalelo2TextController1?.dispose();

    textFieldModeloParalelo2FocusNode1?.dispose();
    textFieldModeloParalelo2TextController1?.dispose();

    textFieldNumeroEstagioParalelo2FocusNode1?.dispose();
    textFieldNumeroEstagioParalelo2TextController1?.dispose();

    textFieldDiametroRotorParalelo2FocusNode?.dispose();
    textFieldDiametroRotorParalelo2TextController?.dispose();

    textFieldRotacaoParalelo2FocusNode?.dispose();
    textFieldRotacaoParalelo2TextController?.dispose();

    textFieldRedimentoParalelo2FocusNode?.dispose();
    textFieldRedimentoParalelo2TextController?.dispose();

    textFieldVazaoParalelo2FocusNode?.dispose();
    textFieldVazaoParalelo2TextController?.dispose();

    textFieldPressaoPrevistaParalelo2FocusNode?.dispose();
    textFieldPressaoPrevistaParalelo2TextController?.dispose();

    textFieldFolgaParalelo2FocusNode?.dispose();
    textFieldFolgaParalelo2TextController?.dispose();

    textFieldPotenciaBombaParalelo2FocusNode?.dispose();
    textFieldPotenciaBombaParalelo2TextController?.dispose();

    textFieldPotenciaMotorParalelo2FocusNode?.dispose();
    textFieldPotenciaMotorParalelo2TextController?.dispose();

    textFieldPotenciaComercialParalelo2FocusNode?.dispose();
    textFieldPotenciaComercialParalelo2TextController?.dispose();

    textFieldMarcaParalelo2FocusNode2?.dispose();
    textFieldMarcaParalelo2TextController2?.dispose();

    textFieldModeloParalelo2FocusNode2?.dispose();
    textFieldModeloParalelo2TextController2?.dispose();

    textFieldNumeroEstagioParalelo2FocusNode2?.dispose();
    textFieldNumeroEstagioParalelo2TextController2?.dispose();

    textFieldTuboSuccaoFocusNode?.dispose();
    textFieldTuboSuccaoTextController?.dispose();

    textFieldComprimentoSucFocusNode?.dispose();
    textFieldComprimentoSucTextController?.dispose();

    textFieldTuboRecFocusNode?.dispose();
    textFieldTuboRecTextController?.dispose();

    textFieldComprimentoRecFocusNode?.dispose();
    textFieldComprimentoRecTextController?.dispose();
  }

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
