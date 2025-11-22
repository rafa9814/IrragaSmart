import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'pg0406_altura_manometrica_widget.dart'
    show Pg0406AlturaManometricaWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Pg0406AlturaManometricaModel
    extends FlutterFlowModel<Pg0406AlturaManometricaWidget> {
  ///  Local state fields for this page.

  bool varVerificarAlteracao = false;

  bool varCadastroSalvo = false;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  Completer<List<ViewListaLinhasPrincRow>>? requestCompleter4;
  // State field(s) for perdafiltro widget.
  FocusNode? perdafiltroFocusNode;
  TextEditingController? perdafiltroTextController;
  String? Function(BuildContext, String?)? perdafiltroTextControllerValidator;
  String? _perdafiltroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'tsa2zmt3' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'co0174zv' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for DropDown widget.
  int? dropDownValue;
  FormFieldController<int>? dropDownValueController;
  Completer<List<TblAlturaManometricaRow>>? requestCompleter3;
  // State field(s) for CheckboxSimples widget.
  bool? checkboxSimplesValue;
  // State field(s) for CheckboxSerie widget.
  bool? checkboxSerieValue;
  // State field(s) for CountControllerSerie widget.
  int? countControllerSerieValue;
  // State field(s) for CheckboxParalelo widget.
  bool? checkboxParaleloValue;
  // State field(s) for CountControllerParalelo widget.
  int? countControllerParaleloValue;
  // State field(s) for CheckboxBombaDiferente widget.
  bool? checkboxBombaDiferenteValue;
  // State field(s) for txtAlturaManometrica widget.
  FocusNode? txtAlturaManometricaFocusNode;
  TextEditingController? txtAlturaManometricaTextController;
  String? Function(BuildContext, String?)?
      txtAlturaManometricaTextControllerValidator;
  String? _txtAlturaManometricaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'e9ylueux' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '71c9672m' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtvazao widget.
  FocusNode? txtvazaoFocusNode;
  TextEditingController? txtvazaoTextController;
  String? Function(BuildContext, String?)? txtvazaoTextControllerValidator;
  String? _txtvazaoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'mk5c1qsp' /* Campo Obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'uj8tvmx9' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for pressaoprevistaSerie1 widget.
  FocusNode? pressaoprevistaSerie1FocusNode;
  TextEditingController? pressaoprevistaSerie1TextController;
  String? Function(BuildContext, String?)?
      pressaoprevistaSerie1TextControllerValidator;
  String? _pressaoprevistaSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'eayg3uj9' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'zo1rlkrl' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtvazaoPrevistaSerie1 widget.
  FocusNode? txtvazaoPrevistaSerie1FocusNode;
  TextEditingController? txtvazaoPrevistaSerie1TextController;
  String? Function(BuildContext, String?)?
      txtvazaoPrevistaSerie1TextControllerValidator;
  String? _txtvazaoPrevistaSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'o8bi91ic' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'nx7lqrqh' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for marcaSerie1 widget.
  FocusNode? marcaSerie1FocusNode;
  TextEditingController? marcaSerie1TextController;
  String? Function(BuildContext, String?)? marcaSerie1TextControllerValidator;
  String? _marcaSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ftugjghj' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for modeloSerie1 widget.
  FocusNode? modeloSerie1FocusNode;
  TextEditingController? modeloSerie1TextController;
  String? Function(BuildContext, String?)? modeloSerie1TextControllerValidator;
  String? _modeloSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '4myi9h5e' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for numeroestagioSerie1 widget.
  FocusNode? numeroestagioSerie1FocusNode;
  TextEditingController? numeroestagioSerie1TextController;
  String? Function(BuildContext, String?)?
      numeroestagioSerie1TextControllerValidator;
  String? _numeroestagioSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'occln6os' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotorSerie1 widget.
  FocusNode? rotorSerie1FocusNode;
  TextEditingController? rotorSerie1TextController;
  String? Function(BuildContext, String?)? rotorSerie1TextControllerValidator;
  String? _rotorSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '3zowsrat' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotacaoSerie1 widget.
  FocusNode? rotacaoSerie1FocusNode;
  TextEditingController? rotacaoSerie1TextController;
  String? Function(BuildContext, String?)? rotacaoSerie1TextControllerValidator;
  String? _rotacaoSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '5up9tozy' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rendimentoSerie1 widget.
  FocusNode? rendimentoSerie1FocusNode;
  TextEditingController? rendimentoSerie1TextController;
  String? Function(BuildContext, String?)?
      rendimentoSerie1TextControllerValidator;
  String? _rendimentoSerie1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9k7obmfy' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'nhs1217u' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for pressaoprevistaSerie2 widget.
  FocusNode? pressaoprevistaSerie2FocusNode;
  TextEditingController? pressaoprevistaSerie2TextController;
  String? Function(BuildContext, String?)?
      pressaoprevistaSerie2TextControllerValidator;
  String? _pressaoprevistaSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'dasorgvq' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'pe7xrj84' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtvazaoPrevistaSerie2 widget.
  FocusNode? txtvazaoPrevistaSerie2FocusNode;
  TextEditingController? txtvazaoPrevistaSerie2TextController;
  String? Function(BuildContext, String?)?
      txtvazaoPrevistaSerie2TextControllerValidator;
  String? _txtvazaoPrevistaSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '6l4i1rik' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'r7ky1gvi' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for marcaSerie2 widget.
  FocusNode? marcaSerie2FocusNode;
  TextEditingController? marcaSerie2TextController;
  String? Function(BuildContext, String?)? marcaSerie2TextControllerValidator;
  String? _marcaSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'nbhun8bw' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for modeloSerie2 widget.
  FocusNode? modeloSerie2FocusNode;
  TextEditingController? modeloSerie2TextController;
  String? Function(BuildContext, String?)? modeloSerie2TextControllerValidator;
  String? _modeloSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '7tezbhkd' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for numeroestagioSerie2 widget.
  FocusNode? numeroestagioSerie2FocusNode;
  TextEditingController? numeroestagioSerie2TextController;
  String? Function(BuildContext, String?)?
      numeroestagioSerie2TextControllerValidator;
  String? _numeroestagioSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'd4pu1lzt' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotorSerie2 widget.
  FocusNode? rotorSerie2FocusNode;
  TextEditingController? rotorSerie2TextController;
  String? Function(BuildContext, String?)? rotorSerie2TextControllerValidator;
  String? _rotorSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'lrwwgalk' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotacaoSerie2 widget.
  FocusNode? rotacaoSerie2FocusNode;
  TextEditingController? rotacaoSerie2TextController;
  String? Function(BuildContext, String?)? rotacaoSerie2TextControllerValidator;
  String? _rotacaoSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'f5rw7w3f' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rendimentoSerie2 widget.
  FocusNode? rendimentoSerie2FocusNode;
  TextEditingController? rendimentoSerie2TextController;
  String? Function(BuildContext, String?)?
      rendimentoSerie2TextControllerValidator;
  String? _rendimentoSerie2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '3w2pk1cw' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'q9bnoocz' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for pressaoprevistaparalelo1 widget.
  FocusNode? pressaoprevistaparalelo1FocusNode;
  TextEditingController? pressaoprevistaparalelo1TextController;
  String? Function(BuildContext, String?)?
      pressaoprevistaparalelo1TextControllerValidator;
  String? _pressaoprevistaparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '55o5mbji' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '3sqyvqsb' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtvazaoPrevistaparalelo1 widget.
  FocusNode? txtvazaoPrevistaparalelo1FocusNode;
  TextEditingController? txtvazaoPrevistaparalelo1TextController;
  String? Function(BuildContext, String?)?
      txtvazaoPrevistaparalelo1TextControllerValidator;
  String? _txtvazaoPrevistaparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '8d1m687i' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'mq4m4icc' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for marcaparalelo1 widget.
  FocusNode? marcaparalelo1FocusNode;
  TextEditingController? marcaparalelo1TextController;
  String? Function(BuildContext, String?)?
      marcaparalelo1TextControllerValidator;
  String? _marcaparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '2uajaaua' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for modeloparalelo1 widget.
  FocusNode? modeloparalelo1FocusNode;
  TextEditingController? modeloparalelo1TextController;
  String? Function(BuildContext, String?)?
      modeloparalelo1TextControllerValidator;
  String? _modeloparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'kpsq7s0h' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for numeroestagioparalelo1 widget.
  FocusNode? numeroestagioparalelo1FocusNode;
  TextEditingController? numeroestagioparalelo1TextController;
  String? Function(BuildContext, String?)?
      numeroestagioparalelo1TextControllerValidator;
  String? _numeroestagioparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'n3zyc4if' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotorparalelo1 widget.
  FocusNode? rotorparalelo1FocusNode;
  TextEditingController? rotorparalelo1TextController;
  String? Function(BuildContext, String?)?
      rotorparalelo1TextControllerValidator;
  String? _rotorparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'rb9wkpvk' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotacaoparalelo1 widget.
  FocusNode? rotacaoparalelo1FocusNode;
  TextEditingController? rotacaoparalelo1TextController;
  String? Function(BuildContext, String?)?
      rotacaoparalelo1TextControllerValidator;
  String? _rotacaoparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'xlmn9mxz' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rendimentoparalelo1 widget.
  FocusNode? rendimentoparalelo1FocusNode;
  TextEditingController? rendimentoparalelo1TextController;
  String? Function(BuildContext, String?)?
      rendimentoparalelo1TextControllerValidator;
  String? _rendimentoparalelo1TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ias0elif' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '22smohix' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for pressaoprevistaparalelo2 widget.
  FocusNode? pressaoprevistaparalelo2FocusNode;
  TextEditingController? pressaoprevistaparalelo2TextController;
  String? Function(BuildContext, String?)?
      pressaoprevistaparalelo2TextControllerValidator;
  String? _pressaoprevistaparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'hxkf0a1j' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'xxu5owwn' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtvazaoPrevistaparalelo2 widget.
  FocusNode? txtvazaoPrevistaparalelo2FocusNode;
  TextEditingController? txtvazaoPrevistaparalelo2TextController;
  String? Function(BuildContext, String?)?
      txtvazaoPrevistaparalelo2TextControllerValidator;
  String? _txtvazaoPrevistaparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '83vbiudb' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'jgcng4kw' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for marcaparalelo2 widget.
  FocusNode? marcaparalelo2FocusNode;
  TextEditingController? marcaparalelo2TextController;
  String? Function(BuildContext, String?)?
      marcaparalelo2TextControllerValidator;
  String? _marcaparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '3jh9i3f0' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for modeloparalelo2 widget.
  FocusNode? modeloparalelo2FocusNode;
  TextEditingController? modeloparalelo2TextController;
  String? Function(BuildContext, String?)?
      modeloparalelo2TextControllerValidator;
  String? _modeloparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'zkle3ch0' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for numeroestagioparalelo2 widget.
  FocusNode? numeroestagioparalelo2FocusNode;
  TextEditingController? numeroestagioparalelo2TextController;
  String? Function(BuildContext, String?)?
      numeroestagioparalelo2TextControllerValidator;
  String? _numeroestagioparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '58dfladg' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotorparalelo2 widget.
  FocusNode? rotorparalelo2FocusNode;
  TextEditingController? rotorparalelo2TextController;
  String? Function(BuildContext, String?)?
      rotorparalelo2TextControllerValidator;
  String? _rotorparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'c4x8x53s' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rotacaoparalelo2 widget.
  FocusNode? rotacaoparalelo2FocusNode;
  TextEditingController? rotacaoparalelo2TextController;
  String? Function(BuildContext, String?)?
      rotacaoparalelo2TextControllerValidator;
  String? _rotacaoparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '135zl8wq' /* Campo obrigatório! */,
      );
    }

    return null;
  }

  // State field(s) for rendimentoparalelo2 widget.
  FocusNode? rendimentoparalelo2FocusNode;
  TextEditingController? rendimentoparalelo2TextController;
  String? Function(BuildContext, String?)?
      rendimentoparalelo2TextControllerValidator;
  String? _rendimentoparalelo2TextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'qtldq6ne' /* Campo obrigatório! */,
      );
    }

    if (!RegExp('^(?!.*\\.\\..*)\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'kd11dmoq' /* Digite um número válido! */,
      );
    }
    return null;
  }

  // State field(s) for txtPotenciaBombaSerie1 widget.
  FocusNode? txtPotenciaBombaSerie1FocusNode;
  TextEditingController? txtPotenciaBombaSerie1TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaBombaSerie1TextControllerValidator;
  // State field(s) for txtPotenciaMotorSerie1 widget.
  FocusNode? txtPotenciaMotorSerie1FocusNode;
  TextEditingController? txtPotenciaMotorSerie1TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaMotorSerie1TextControllerValidator;
  // State field(s) for txtPotenciaComercialSerie1 widget.
  FocusNode? txtPotenciaComercialSerie1FocusNode;
  TextEditingController? txtPotenciaComercialSerie1TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaComercialSerie1TextControllerValidator;
  // State field(s) for txtfolgaSerie1 widget.
  FocusNode? txtfolgaSerie1FocusNode;
  TextEditingController? txtfolgaSerie1TextController;
  String? Function(BuildContext, String?)?
      txtfolgaSerie1TextControllerValidator;
  // State field(s) for txtPotenciaBombaSerie2 widget.
  FocusNode? txtPotenciaBombaSerie2FocusNode;
  TextEditingController? txtPotenciaBombaSerie2TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaBombaSerie2TextControllerValidator;
  // State field(s) for txtPotenciaMotorSerie2 widget.
  FocusNode? txtPotenciaMotorSerie2FocusNode;
  TextEditingController? txtPotenciaMotorSerie2TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaMotorSerie2TextControllerValidator;
  // State field(s) for txtPotenciaComercialSerie2 widget.
  FocusNode? txtPotenciaComercialSerie2FocusNode;
  TextEditingController? txtPotenciaComercialSerie2TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaComercialSerie2TextControllerValidator;
  // State field(s) for txtfolgaSerie2 widget.
  FocusNode? txtfolgaSerie2FocusNode;
  TextEditingController? txtfolgaSerie2TextController;
  String? Function(BuildContext, String?)?
      txtfolgaSerie2TextControllerValidator;
  // State field(s) for txtPotenciaBombaparalelo1 widget.
  FocusNode? txtPotenciaBombaparalelo1FocusNode;
  TextEditingController? txtPotenciaBombaparalelo1TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaBombaparalelo1TextControllerValidator;
  // State field(s) for txtPotenciaMotorparalelo1 widget.
  FocusNode? txtPotenciaMotorparalelo1FocusNode;
  TextEditingController? txtPotenciaMotorparalelo1TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaMotorparalelo1TextControllerValidator;
  // State field(s) for txtPotenciaComercialparalelo1 widget.
  FocusNode? txtPotenciaComercialparalelo1FocusNode;
  TextEditingController? txtPotenciaComercialparalelo1TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaComercialparalelo1TextControllerValidator;
  // State field(s) for txtfolgaparalelo1 widget.
  FocusNode? txtfolgaparalelo1FocusNode;
  TextEditingController? txtfolgaparalelo1TextController;
  String? Function(BuildContext, String?)?
      txtfolgaparalelo1TextControllerValidator;
  // State field(s) for txtPotenciaBombaparalelo2 widget.
  FocusNode? txtPotenciaBombaparalelo2FocusNode;
  TextEditingController? txtPotenciaBombaparalelo2TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaBombaparalelo2TextControllerValidator;
  // State field(s) for txtPotenciaMotorparalelo2 widget.
  FocusNode? txtPotenciaMotorparalelo2FocusNode;
  TextEditingController? txtPotenciaMotorparalelo2TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaMotorparalelo2TextControllerValidator;
  // State field(s) for txtPotenciaComercialparalelo2 widget.
  FocusNode? txtPotenciaComercialparalelo2FocusNode;
  TextEditingController? txtPotenciaComercialparalelo2TextController;
  String? Function(BuildContext, String?)?
      txtPotenciaComercialparalelo2TextControllerValidator;
  // State field(s) for txtfolgaparalelo2 widget.
  FocusNode? txtfolgaparalelo2FocusNode;
  TextEditingController? txtfolgaparalelo2TextController;
  String? Function(BuildContext, String?)?
      txtfolgaparalelo2TextControllerValidator;
  // Stores action output result for [Bottom Sheet - cp_calcular_npsh] action in Button widget.
  double? resultadoCompNpshDisp;
  // State field(s) for txtNpshDispSerie1 widget.
  FocusNode? txtNpshDispSerie1FocusNode;
  TextEditingController? txtNpshDispSerie1TextController;
  String? Function(BuildContext, String?)?
      txtNpshDispSerie1TextControllerValidator;
  // State field(s) for TextNpshReqSerie1 widget.
  FocusNode? textNpshReqSerie1FocusNode;
  TextEditingController? textNpshReqSerie1TextController;
  String? Function(BuildContext, String?)?
      textNpshReqSerie1TextControllerValidator;
  // State field(s) for txtNpshValidoSerie1 widget.
  FocusNode? txtNpshValidoSerie1FocusNode;
  TextEditingController? txtNpshValidoSerie1TextController;
  String? Function(BuildContext, String?)?
      txtNpshValidoSerie1TextControllerValidator;

  @override
  void initState(BuildContext context) {
    perdafiltroTextControllerValidator = _perdafiltroTextControllerValidator;
    txtAlturaManometricaTextControllerValidator =
        _txtAlturaManometricaTextControllerValidator;
    txtvazaoTextControllerValidator = _txtvazaoTextControllerValidator;
    pressaoprevistaSerie1TextControllerValidator =
        _pressaoprevistaSerie1TextControllerValidator;
    txtvazaoPrevistaSerie1TextControllerValidator =
        _txtvazaoPrevistaSerie1TextControllerValidator;
    marcaSerie1TextControllerValidator = _marcaSerie1TextControllerValidator;
    modeloSerie1TextControllerValidator = _modeloSerie1TextControllerValidator;
    numeroestagioSerie1TextControllerValidator =
        _numeroestagioSerie1TextControllerValidator;
    rotorSerie1TextControllerValidator = _rotorSerie1TextControllerValidator;
    rotacaoSerie1TextControllerValidator =
        _rotacaoSerie1TextControllerValidator;
    rendimentoSerie1TextControllerValidator =
        _rendimentoSerie1TextControllerValidator;
    pressaoprevistaSerie2TextControllerValidator =
        _pressaoprevistaSerie2TextControllerValidator;
    txtvazaoPrevistaSerie2TextControllerValidator =
        _txtvazaoPrevistaSerie2TextControllerValidator;
    marcaSerie2TextControllerValidator = _marcaSerie2TextControllerValidator;
    modeloSerie2TextControllerValidator = _modeloSerie2TextControllerValidator;
    numeroestagioSerie2TextControllerValidator =
        _numeroestagioSerie2TextControllerValidator;
    rotorSerie2TextControllerValidator = _rotorSerie2TextControllerValidator;
    rotacaoSerie2TextControllerValidator =
        _rotacaoSerie2TextControllerValidator;
    rendimentoSerie2TextControllerValidator =
        _rendimentoSerie2TextControllerValidator;
    pressaoprevistaparalelo1TextControllerValidator =
        _pressaoprevistaparalelo1TextControllerValidator;
    txtvazaoPrevistaparalelo1TextControllerValidator =
        _txtvazaoPrevistaparalelo1TextControllerValidator;
    marcaparalelo1TextControllerValidator =
        _marcaparalelo1TextControllerValidator;
    modeloparalelo1TextControllerValidator =
        _modeloparalelo1TextControllerValidator;
    numeroestagioparalelo1TextControllerValidator =
        _numeroestagioparalelo1TextControllerValidator;
    rotorparalelo1TextControllerValidator =
        _rotorparalelo1TextControllerValidator;
    rotacaoparalelo1TextControllerValidator =
        _rotacaoparalelo1TextControllerValidator;
    rendimentoparalelo1TextControllerValidator =
        _rendimentoparalelo1TextControllerValidator;
    pressaoprevistaparalelo2TextControllerValidator =
        _pressaoprevistaparalelo2TextControllerValidator;
    txtvazaoPrevistaparalelo2TextControllerValidator =
        _txtvazaoPrevistaparalelo2TextControllerValidator;
    marcaparalelo2TextControllerValidator =
        _marcaparalelo2TextControllerValidator;
    modeloparalelo2TextControllerValidator =
        _modeloparalelo2TextControllerValidator;
    numeroestagioparalelo2TextControllerValidator =
        _numeroestagioparalelo2TextControllerValidator;
    rotorparalelo2TextControllerValidator =
        _rotorparalelo2TextControllerValidator;
    rotacaoparalelo2TextControllerValidator =
        _rotacaoparalelo2TextControllerValidator;
    rendimentoparalelo2TextControllerValidator =
        _rendimentoparalelo2TextControllerValidator;
  }

  @override
  void dispose() {
    perdafiltroFocusNode?.dispose();
    perdafiltroTextController?.dispose();

    txtAlturaManometricaFocusNode?.dispose();
    txtAlturaManometricaTextController?.dispose();

    txtvazaoFocusNode?.dispose();
    txtvazaoTextController?.dispose();

    pressaoprevistaSerie1FocusNode?.dispose();
    pressaoprevistaSerie1TextController?.dispose();

    txtvazaoPrevistaSerie1FocusNode?.dispose();
    txtvazaoPrevistaSerie1TextController?.dispose();

    marcaSerie1FocusNode?.dispose();
    marcaSerie1TextController?.dispose();

    modeloSerie1FocusNode?.dispose();
    modeloSerie1TextController?.dispose();

    numeroestagioSerie1FocusNode?.dispose();
    numeroestagioSerie1TextController?.dispose();

    rotorSerie1FocusNode?.dispose();
    rotorSerie1TextController?.dispose();

    rotacaoSerie1FocusNode?.dispose();
    rotacaoSerie1TextController?.dispose();

    rendimentoSerie1FocusNode?.dispose();
    rendimentoSerie1TextController?.dispose();

    pressaoprevistaSerie2FocusNode?.dispose();
    pressaoprevistaSerie2TextController?.dispose();

    txtvazaoPrevistaSerie2FocusNode?.dispose();
    txtvazaoPrevistaSerie2TextController?.dispose();

    marcaSerie2FocusNode?.dispose();
    marcaSerie2TextController?.dispose();

    modeloSerie2FocusNode?.dispose();
    modeloSerie2TextController?.dispose();

    numeroestagioSerie2FocusNode?.dispose();
    numeroestagioSerie2TextController?.dispose();

    rotorSerie2FocusNode?.dispose();
    rotorSerie2TextController?.dispose();

    rotacaoSerie2FocusNode?.dispose();
    rotacaoSerie2TextController?.dispose();

    rendimentoSerie2FocusNode?.dispose();
    rendimentoSerie2TextController?.dispose();

    pressaoprevistaparalelo1FocusNode?.dispose();
    pressaoprevistaparalelo1TextController?.dispose();

    txtvazaoPrevistaparalelo1FocusNode?.dispose();
    txtvazaoPrevistaparalelo1TextController?.dispose();

    marcaparalelo1FocusNode?.dispose();
    marcaparalelo1TextController?.dispose();

    modeloparalelo1FocusNode?.dispose();
    modeloparalelo1TextController?.dispose();

    numeroestagioparalelo1FocusNode?.dispose();
    numeroestagioparalelo1TextController?.dispose();

    rotorparalelo1FocusNode?.dispose();
    rotorparalelo1TextController?.dispose();

    rotacaoparalelo1FocusNode?.dispose();
    rotacaoparalelo1TextController?.dispose();

    rendimentoparalelo1FocusNode?.dispose();
    rendimentoparalelo1TextController?.dispose();

    pressaoprevistaparalelo2FocusNode?.dispose();
    pressaoprevistaparalelo2TextController?.dispose();

    txtvazaoPrevistaparalelo2FocusNode?.dispose();
    txtvazaoPrevistaparalelo2TextController?.dispose();

    marcaparalelo2FocusNode?.dispose();
    marcaparalelo2TextController?.dispose();

    modeloparalelo2FocusNode?.dispose();
    modeloparalelo2TextController?.dispose();

    numeroestagioparalelo2FocusNode?.dispose();
    numeroestagioparalelo2TextController?.dispose();

    rotorparalelo2FocusNode?.dispose();
    rotorparalelo2TextController?.dispose();

    rotacaoparalelo2FocusNode?.dispose();
    rotacaoparalelo2TextController?.dispose();

    rendimentoparalelo2FocusNode?.dispose();
    rendimentoparalelo2TextController?.dispose();

    txtPotenciaBombaSerie1FocusNode?.dispose();
    txtPotenciaBombaSerie1TextController?.dispose();

    txtPotenciaMotorSerie1FocusNode?.dispose();
    txtPotenciaMotorSerie1TextController?.dispose();

    txtPotenciaComercialSerie1FocusNode?.dispose();
    txtPotenciaComercialSerie1TextController?.dispose();

    txtfolgaSerie1FocusNode?.dispose();
    txtfolgaSerie1TextController?.dispose();

    txtPotenciaBombaSerie2FocusNode?.dispose();
    txtPotenciaBombaSerie2TextController?.dispose();

    txtPotenciaMotorSerie2FocusNode?.dispose();
    txtPotenciaMotorSerie2TextController?.dispose();

    txtPotenciaComercialSerie2FocusNode?.dispose();
    txtPotenciaComercialSerie2TextController?.dispose();

    txtfolgaSerie2FocusNode?.dispose();
    txtfolgaSerie2TextController?.dispose();

    txtPotenciaBombaparalelo1FocusNode?.dispose();
    txtPotenciaBombaparalelo1TextController?.dispose();

    txtPotenciaMotorparalelo1FocusNode?.dispose();
    txtPotenciaMotorparalelo1TextController?.dispose();

    txtPotenciaComercialparalelo1FocusNode?.dispose();
    txtPotenciaComercialparalelo1TextController?.dispose();

    txtfolgaparalelo1FocusNode?.dispose();
    txtfolgaparalelo1TextController?.dispose();

    txtPotenciaBombaparalelo2FocusNode?.dispose();
    txtPotenciaBombaparalelo2TextController?.dispose();

    txtPotenciaMotorparalelo2FocusNode?.dispose();
    txtPotenciaMotorparalelo2TextController?.dispose();

    txtPotenciaComercialparalelo2FocusNode?.dispose();
    txtPotenciaComercialparalelo2TextController?.dispose();

    txtfolgaparalelo2FocusNode?.dispose();
    txtfolgaparalelo2TextController?.dispose();

    txtNpshDispSerie1FocusNode?.dispose();
    txtNpshDispSerie1TextController?.dispose();

    textNpshReqSerie1FocusNode?.dispose();
    textNpshReqSerie1TextController?.dispose();

    txtNpshValidoSerie1FocusNode?.dispose();
    txtNpshValidoSerie1TextController?.dispose();
  }

  /// Action blocks.
  Future acSalvar(BuildContext context) async {
    List<ViewListaLinhasPrincRow>? queryListaLinhaPrinc;

    queryListaLinhaPrinc = await ViewListaLinhasPrincTable().queryRows(
      queryFn: (q) => q
          .eqOrNull(
            'id_projeto',
            widget!.paramIDProjeto,
          )
          .eqOrNull(
            'user_id',
            currentUserUid,
          ),
    );
    if ((checkboxSimplesValue == true) ||
        (checkboxSerieValue == true) ||
        (checkboxParaleloValue == true)) {
      await TblAlturaManometricaTable().update(
        data: {
          'marca': marcaSerie1TextController.text,
          'modelo': modeloSerie1TextController.text,
          'numero_estagio':
              int.tryParse(numeroestagioSerie1TextController.text),
          'rotor': double.tryParse(rotorSerie1TextController.text),
          'rotacao': double.tryParse(rotacaoSerie1TextController.text),
          'rendimento': double.tryParse(rendimentoSerie1TextController.text),
          'pressao_prevista':
              double.tryParse(pressaoprevistaSerie1TextController.text),
          'calc_potencia_bomba':
              double.tryParse(txtPotenciaBombaSerie1TextController.text),
          'calc_potencia_motor':
              double.tryParse(txtPotenciaMotorSerie1TextController.text),
          'calc_potencia_comercial':
              double.tryParse(txtPotenciaComercialSerie1TextController.text),
          'calc_folga_bomba':
              double.tryParse(txtfolgaSerie1TextController.text),
          'vazao_prevista':
              double.tryParse(txtvazaoPrevistaSerie1TextController.text),
          'situacao': true,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 01',
            ),
      );
    } else {
      await TblAlturaManometricaTable().update(
        data: {
          'situacao': false,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 01',
            ),
      );
    }

    if ((checkboxSerieValue == true) && (checkboxBombaDiferenteValue == true)) {
      await TblAlturaManometricaTable().update(
        data: {
          'marca': marcaSerie2TextController.text,
          'modelo': modeloSerie2TextController.text,
          'numero_estagio':
              int.tryParse(numeroestagioSerie2TextController.text),
          'rotor': double.tryParse(rotorSerie2TextController.text),
          'rotacao': double.tryParse(rotacaoSerie2TextController.text),
          'rendimento': double.tryParse(rendimentoSerie2TextController.text),
          'pressao_prevista':
              double.tryParse(pressaoprevistaSerie2TextController.text),
          'calc_potencia_bomba':
              double.tryParse(txtPotenciaBombaSerie2TextController.text),
          'calc_potencia_motor':
              double.tryParse(txtPotenciaMotorSerie2TextController.text),
          'calc_potencia_comercial':
              double.tryParse(txtPotenciaComercialSerie2TextController.text),
          'calc_folga_bomba': 0.0,
          'vazao_prevista':
              double.tryParse(txtvazaoPrevistaSerie2TextController.text),
          'situacao': true,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 02',
            ),
      );
    } else {
      await TblAlturaManometricaTable().update(
        data: {
          'situacao': false,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 02',
            ),
      );
    }

    if ((checkboxParaleloValue == true) &&
        (checkboxBombaDiferenteValue == true)) {
      await TblAlturaManometricaTable().update(
        data: {
          'marca': marcaparalelo1TextController.text,
          'modelo': modeloparalelo1TextController.text,
          'numero_estagio':
              int.tryParse(numeroestagioparalelo1TextController.text),
          'rotor': double.tryParse(rotorparalelo1TextController.text),
          'rotacao': double.tryParse(rotacaoparalelo1TextController.text),
          'rendimento': double.tryParse(rendimentoparalelo1TextController.text),
          'pressao_prevista':
              double.tryParse(pressaoprevistaparalelo1TextController.text),
          'calc_potencia_bomba':
              double.tryParse(txtPotenciaBombaparalelo1TextController.text),
          'calc_potencia_motor':
              double.tryParse(txtPotenciaMotorparalelo1TextController.text),
          'calc_potencia_comercial':
              double.tryParse(txtPotenciaComercialparalelo1TextController.text),
          'calc_folga_bomba':
              double.tryParse(txtfolgaparalelo1TextController.text),
          'vazao_prevista':
              double.tryParse(txtvazaoPrevistaparalelo1TextController.text),
          'situacao': true,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 03',
            ),
      );
      await TblAlturaManometricaTable().update(
        data: {
          'marca': marcaparalelo2TextController.text,
          'modelo': modeloparalelo2TextController.text,
          'numero_estagio':
              int.tryParse(numeroestagioparalelo2TextController.text),
          'rotor': double.tryParse(rotorparalelo2TextController.text),
          'rotacao': double.tryParse(rotacaoparalelo2TextController.text),
          'rendimento': double.tryParse(rendimentoparalelo2TextController.text),
          'pressao_prevista':
              double.tryParse(pressaoprevistaparalelo2TextController.text),
          'calc_potencia_bomba':
              double.tryParse(txtPotenciaMotorparalelo2TextController.text),
          'calc_potencia_motor':
              double.tryParse(txtPotenciaMotorparalelo2TextController.text),
          'calc_potencia_comercial':
              double.tryParse(txtPotenciaComercialparalelo2TextController.text),
          'calc_folga_bomba': 0.0,
          'vazao_prevista':
              double.tryParse(txtvazaoPrevistaparalelo2TextController.text),
          'situacao': true,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 04',
            ),
      );
    } else {
      await TblAlturaManometricaTable().update(
        data: {
          'situacao': false,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 03',
            ),
      );
      await TblAlturaManometricaTable().update(
        data: {
          'situacao': false,
        },
        matchingRows: (rows) => rows
            .eqOrNull(
              'id_projeto',
              widget!.paramIDProjeto,
            )
            .eqOrNull(
              'bomba',
              'BOMBA 04',
            ),
      );
    }

    await TblAlturaManometricaTable().update(
      data: {
        'perda_filtro': double.tryParse(perdafiltroTextController.text),
        'calc_perda_sucao': functions.caConverterStringPDouble((functions
            .alturaManometrica(
                FFAppState().pressaoEmissor,
                double.parse(perdafiltroTextController.text),
                FFAppState().perdaValvula,
                FFAppState().alturaEmissor,
                queryListaLinhaPrinc
                    .where((e) => e.id == dropDownValue)
                    .toList()
                    .firstOrNull!
                    .totalPerdaCarga!,
                FFAppState().perdaSucao,
                FFAppState().perdaRecalque,
                false,
                FFLocalizations.of(context).languageCode)!
            .elementAtOrNull(0))!),
        'calc_perda_recalque': functions.caConverterStringPDouble((functions
            .alturaManometrica(
                FFAppState().pressaoEmissor,
                double.parse(perdafiltroTextController.text),
                FFAppState().perdaValvula,
                FFAppState().alturaEmissor,
                queryListaLinhaPrinc
                    .where((e) => e.id == dropDownValue)
                    .toList()
                    .firstOrNull!
                    .totalPerdaCarga!,
                FFAppState().perdaSucao,
                FFAppState().perdaRecalque,
                false,
                FFLocalizations.of(context).languageCode)!
            .elementAtOrNull(1))!),
        'calc_perda_principal': functions.caConverterStringPDouble((functions
            .alturaManometrica(
                FFAppState().pressaoEmissor,
                double.parse(perdafiltroTextController.text),
                FFAppState().perdaValvula,
                FFAppState().alturaEmissor,
                queryListaLinhaPrinc
                    .where((e) => e.id == dropDownValue)
                    .toList()
                    .firstOrNull!
                    .totalPerdaCarga!,
                FFAppState().perdaSucao,
                FFAppState().perdaRecalque,
                false,
                FFLocalizations.of(context).languageCode)!
            .elementAtOrNull(3))!),
        'calc_pressao_entrada_lat': functions.caConverterStringPDouble(
            (functions
                .alturaManometrica(
                    FFAppState().pressaoEmissor,
                    double.parse(perdafiltroTextController.text),
                    FFAppState().perdaValvula,
                    FFAppState().alturaEmissor,
                    queryListaLinhaPrinc
                        .where((e) => e.id == dropDownValue)
                        .toList()
                        .firstOrNull!
                        .totalPerdaCarga!,
                    FFAppState().perdaSucao,
                    FFAppState().perdaRecalque,
                    false,
                    FFLocalizations.of(context).languageCode)!
                .elementAtOrNull(6))!),
        'calc_perdas_diversas': functions.caConverterStringPDouble((functions
            .alturaManometrica(
                FFAppState().pressaoEmissor,
                double.parse(perdafiltroTextController.text),
                FFAppState().perdaValvula,
                FFAppState().alturaEmissor,
                queryListaLinhaPrinc
                    .where((e) => e.id == dropDownValue)
                    .toList()
                    .firstOrNull!
                    .totalPerdaCarga!,
                FFAppState().perdaSucao,
                FFAppState().perdaRecalque,
                false,
                FFLocalizations.of(context).languageCode)!
            .elementAtOrNull(7))!),
        'calc_vazao_manometrica': valueOrDefault<double>(
          double.tryParse(txtvazaoTextController.text),
          0.0,
        ),
        'calc_altura_manometrica': valueOrDefault<double>(
          double.tryParse(txtAlturaManometricaTextController.text),
          0.0,
        ),
        'id_linha_principal': dropDownValue,
        'tipo_bombeamento': () {
          if ((checkboxSerieValue == true) &&
              (checkboxParaleloValue == true) &&
              (checkboxBombaDiferenteValue == true)) {
            return 234;
          } else if ((checkboxSerieValue == true) &&
              (checkboxBombaDiferenteValue == true)) {
            return 24;
          } else if ((checkboxBombaDiferenteValue == true) &&
              (checkboxParaleloValue == true)) {
            return 34;
          } else if ((checkboxSerieValue == true) &&
              (checkboxParaleloValue == true)) {
            return 23;
          } else if (checkboxSerieValue == true) {
            return 2;
          } else if (checkboxParaleloValue == true) {
            return 3;
          } else if (checkboxSimplesValue == true) {
            return 1;
          } else {
            return 0;
          }
        }(),
        'count_serie': countControllerSerieValue,
        'count_paralelo': countControllerParaleloValue,
        'npsh_requerido': double.tryParse(textNpshReqSerie1TextController.text),
        'condicao_npsh': txtNpshValidoSerie1TextController.text,
      },
      matchingRows: (rows) => rows.eqOrNull(
        'id_projeto',
        widget!.paramIDProjeto,
      ),
    );
    varVerificarAlteracao = false;
    if (kDebugMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Salvo com sucesso...',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).secondary,
        ),
      );
    }
  }

  /// Additional helper methods.
  Future waitForRequestCompleted4({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter4?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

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
}
