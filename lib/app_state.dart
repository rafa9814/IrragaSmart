import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _varTblCalcPerdaCargaPrincipal = prefs
              .getStringList('ff_varTblCalcPerdaCargaPrincipal')
              ?.map((x) {
                try {
                  return TblCalcPerdaCargaStruct.fromSerializableMap(
                      jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _varTblCalcPerdaCargaPrincipal;
    });
    _safeInit(() {
      _varTblCalcPerdaCargaDistribuicao = prefs
              .getStringList('ff_varTblCalcPerdaCargaDistribuicao')
              ?.map((x) {
                try {
                  return TblCalcPerdaCargaStruct.fromSerializableMap(
                      jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _varTblCalcPerdaCargaDistribuicao;
    });
    _safeInit(() {
      _varTblSetores = prefs
              .getStringList('ff_varTblSetores')
              ?.map((x) {
                try {
                  return TblSetoresStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _varTblSetores;
    });
    _safeInit(() {
      _varTblLinhaLateral = prefs
              .getStringList('ff_varTblLinhaLateral')
              ?.map((x) {
                try {
                  return TblLinhaLateralStruct.fromSerializableMap(
                      jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _varTblLinhaLateral;
    });
    _safeInit(() {
      _varTblBlocos = prefs
              .getStringList('ff_varTblBlocos')
              ?.map((x) {
                try {
                  return TblBlocosStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _varTblBlocos;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  int _varIDProfissionalLogado = 0;
  int get varIDProfissionalLogado => _varIDProfissionalLogado;
  set varIDProfissionalLogado(int value) {
    _varIDProfissionalLogado = value;
  }

  double _vazaoSetor = 0.0;
  double get vazaoSetor => _vazaoSetor;
  set vazaoSetor(double value) {
    _vazaoSetor = value;
  }

  double _pressaoEmissor = 0.0;
  double get pressaoEmissor => _pressaoEmissor;
  set pressaoEmissor(double value) {
    _pressaoEmissor = value;
  }

  double _vazaoEmissor = 0.0;
  double get vazaoEmissor => _vazaoEmissor;
  set vazaoEmissor(double value) {
    _vazaoEmissor = value;
  }

  double _alturaEmissor = 0.0;
  double get alturaEmissor => _alturaEmissor;
  set alturaEmissor(double value) {
    _alturaEmissor = value;
  }

  double _perdaValvula = 0.0;
  double get perdaValvula => _perdaValvula;
  set perdaValvula(double value) {
    _perdaValvula = value;
  }

  double _perdaPrincipal = 0.0;
  double get perdaPrincipal => _perdaPrincipal;
  set perdaPrincipal(double value) {
    _perdaPrincipal = value;
  }

  double _perdaSucao = 0.0;
  double get perdaSucao => _perdaSucao;
  set perdaSucao(double value) {
    _perdaSucao = value;
  }

  double _perdaRecalque = 0.0;
  double get perdaRecalque => _perdaRecalque;
  set perdaRecalque(double value) {
    _perdaRecalque = value;
  }

  double _alturaManometrica = 0.0;
  double get alturaManometrica => _alturaManometrica;
  set alturaManometrica(double value) {
    _alturaManometrica = value;
  }

  double _somaResultadosTrechosPrin = 0.0;
  double get somaResultadosTrechosPrin => _somaResultadosTrechosPrin;
  set somaResultadosTrechosPrin(double value) {
    _somaResultadosTrechosPrin = value;
  }

  double _perdaDistribuicao = 0.0;
  double get perdaDistribuicao => _perdaDistribuicao;
  set perdaDistribuicao(double value) {
    _perdaDistribuicao = value;
  }

  double _perdaPrincipalManometrica = 0.0;
  double get perdaPrincipalManometrica => _perdaPrincipalManometrica;
  set perdaPrincipalManometrica(double value) {
    _perdaPrincipalManometrica = value;
  }

  double _espacoEmissor = 0.0;
  double get espacoEmissor => _espacoEmissor;
  set espacoEmissor(double value) {
    _espacoEmissor = value;
  }

  double _perdaDistribuicaoManometrica = 0.0;
  double get perdaDistribuicaoManometrica => _perdaDistribuicaoManometrica;
  set perdaDistribuicaoManometrica(double value) {
    _perdaDistribuicaoManometrica = value;
  }

  List<TblCalcPerdaCargaStruct> _varTblCalcPerdaCargaPrincipal = [];
  List<TblCalcPerdaCargaStruct> get varTblCalcPerdaCargaPrincipal =>
      _varTblCalcPerdaCargaPrincipal;
  set varTblCalcPerdaCargaPrincipal(List<TblCalcPerdaCargaStruct> value) {
    _varTblCalcPerdaCargaPrincipal = value;
    prefs.setStringList('ff_varTblCalcPerdaCargaPrincipal',
        value.map((x) => x.serialize()).toList());
  }

  void addToVarTblCalcPerdaCargaPrincipal(TblCalcPerdaCargaStruct value) {
    varTblCalcPerdaCargaPrincipal.add(value);
    prefs.setStringList('ff_varTblCalcPerdaCargaPrincipal',
        _varTblCalcPerdaCargaPrincipal.map((x) => x.serialize()).toList());
  }

  void removeFromVarTblCalcPerdaCargaPrincipal(TblCalcPerdaCargaStruct value) {
    varTblCalcPerdaCargaPrincipal.remove(value);
    prefs.setStringList('ff_varTblCalcPerdaCargaPrincipal',
        _varTblCalcPerdaCargaPrincipal.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromVarTblCalcPerdaCargaPrincipal(int index) {
    varTblCalcPerdaCargaPrincipal.removeAt(index);
    prefs.setStringList('ff_varTblCalcPerdaCargaPrincipal',
        _varTblCalcPerdaCargaPrincipal.map((x) => x.serialize()).toList());
  }

  void updateVarTblCalcPerdaCargaPrincipalAtIndex(
    int index,
    TblCalcPerdaCargaStruct Function(TblCalcPerdaCargaStruct) updateFn,
  ) {
    varTblCalcPerdaCargaPrincipal[index] =
        updateFn(_varTblCalcPerdaCargaPrincipal[index]);
    prefs.setStringList('ff_varTblCalcPerdaCargaPrincipal',
        _varTblCalcPerdaCargaPrincipal.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInVarTblCalcPerdaCargaPrincipal(
      int index, TblCalcPerdaCargaStruct value) {
    varTblCalcPerdaCargaPrincipal.insert(index, value);
    prefs.setStringList('ff_varTblCalcPerdaCargaPrincipal',
        _varTblCalcPerdaCargaPrincipal.map((x) => x.serialize()).toList());
  }

  List<TblCalcPerdaCargaStruct> _varTblCalcPerdaCargaDistribuicao = [];
  List<TblCalcPerdaCargaStruct> get varTblCalcPerdaCargaDistribuicao =>
      _varTblCalcPerdaCargaDistribuicao;
  set varTblCalcPerdaCargaDistribuicao(List<TblCalcPerdaCargaStruct> value) {
    _varTblCalcPerdaCargaDistribuicao = value;
    prefs.setStringList('ff_varTblCalcPerdaCargaDistribuicao',
        value.map((x) => x.serialize()).toList());
  }

  void addToVarTblCalcPerdaCargaDistribuicao(TblCalcPerdaCargaStruct value) {
    varTblCalcPerdaCargaDistribuicao.add(value);
    prefs.setStringList('ff_varTblCalcPerdaCargaDistribuicao',
        _varTblCalcPerdaCargaDistribuicao.map((x) => x.serialize()).toList());
  }

  void removeFromVarTblCalcPerdaCargaDistribuicao(
      TblCalcPerdaCargaStruct value) {
    varTblCalcPerdaCargaDistribuicao.remove(value);
    prefs.setStringList('ff_varTblCalcPerdaCargaDistribuicao',
        _varTblCalcPerdaCargaDistribuicao.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromVarTblCalcPerdaCargaDistribuicao(int index) {
    varTblCalcPerdaCargaDistribuicao.removeAt(index);
    prefs.setStringList('ff_varTblCalcPerdaCargaDistribuicao',
        _varTblCalcPerdaCargaDistribuicao.map((x) => x.serialize()).toList());
  }

  void updateVarTblCalcPerdaCargaDistribuicaoAtIndex(
    int index,
    TblCalcPerdaCargaStruct Function(TblCalcPerdaCargaStruct) updateFn,
  ) {
    varTblCalcPerdaCargaDistribuicao[index] =
        updateFn(_varTblCalcPerdaCargaDistribuicao[index]);
    prefs.setStringList('ff_varTblCalcPerdaCargaDistribuicao',
        _varTblCalcPerdaCargaDistribuicao.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInVarTblCalcPerdaCargaDistribuicao(
      int index, TblCalcPerdaCargaStruct value) {
    varTblCalcPerdaCargaDistribuicao.insert(index, value);
    prefs.setStringList('ff_varTblCalcPerdaCargaDistribuicao',
        _varTblCalcPerdaCargaDistribuicao.map((x) => x.serialize()).toList());
  }

  List<TblSetoresStruct> _varTblSetores = [];
  List<TblSetoresStruct> get varTblSetores => _varTblSetores;
  set varTblSetores(List<TblSetoresStruct> value) {
    _varTblSetores = value;
    prefs.setStringList(
        'ff_varTblSetores', value.map((x) => x.serialize()).toList());
  }

  void addToVarTblSetores(TblSetoresStruct value) {
    varTblSetores.add(value);
    prefs.setStringList(
        'ff_varTblSetores', _varTblSetores.map((x) => x.serialize()).toList());
  }

  void removeFromVarTblSetores(TblSetoresStruct value) {
    varTblSetores.remove(value);
    prefs.setStringList(
        'ff_varTblSetores', _varTblSetores.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromVarTblSetores(int index) {
    varTblSetores.removeAt(index);
    prefs.setStringList(
        'ff_varTblSetores', _varTblSetores.map((x) => x.serialize()).toList());
  }

  void updateVarTblSetoresAtIndex(
    int index,
    TblSetoresStruct Function(TblSetoresStruct) updateFn,
  ) {
    varTblSetores[index] = updateFn(_varTblSetores[index]);
    prefs.setStringList(
        'ff_varTblSetores', _varTblSetores.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInVarTblSetores(int index, TblSetoresStruct value) {
    varTblSetores.insert(index, value);
    prefs.setStringList(
        'ff_varTblSetores', _varTblSetores.map((x) => x.serialize()).toList());
  }

  List<TblLinhaLateralStruct> _varTblLinhaLateral = [];
  List<TblLinhaLateralStruct> get varTblLinhaLateral => _varTblLinhaLateral;
  set varTblLinhaLateral(List<TblLinhaLateralStruct> value) {
    _varTblLinhaLateral = value;
    prefs.setStringList(
        'ff_varTblLinhaLateral', value.map((x) => x.serialize()).toList());
  }

  void addToVarTblLinhaLateral(TblLinhaLateralStruct value) {
    varTblLinhaLateral.add(value);
    prefs.setStringList('ff_varTblLinhaLateral',
        _varTblLinhaLateral.map((x) => x.serialize()).toList());
  }

  void removeFromVarTblLinhaLateral(TblLinhaLateralStruct value) {
    varTblLinhaLateral.remove(value);
    prefs.setStringList('ff_varTblLinhaLateral',
        _varTblLinhaLateral.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromVarTblLinhaLateral(int index) {
    varTblLinhaLateral.removeAt(index);
    prefs.setStringList('ff_varTblLinhaLateral',
        _varTblLinhaLateral.map((x) => x.serialize()).toList());
  }

  void updateVarTblLinhaLateralAtIndex(
    int index,
    TblLinhaLateralStruct Function(TblLinhaLateralStruct) updateFn,
  ) {
    varTblLinhaLateral[index] = updateFn(_varTblLinhaLateral[index]);
    prefs.setStringList('ff_varTblLinhaLateral',
        _varTblLinhaLateral.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInVarTblLinhaLateral(
      int index, TblLinhaLateralStruct value) {
    varTblLinhaLateral.insert(index, value);
    prefs.setStringList('ff_varTblLinhaLateral',
        _varTblLinhaLateral.map((x) => x.serialize()).toList());
  }

  List<TblBlocosStruct> _varTblBlocos = [];
  List<TblBlocosStruct> get varTblBlocos => _varTblBlocos;
  set varTblBlocos(List<TblBlocosStruct> value) {
    _varTblBlocos = value;
    prefs.setStringList(
        'ff_varTblBlocos', value.map((x) => x.serialize()).toList());
  }

  void addToVarTblBlocos(TblBlocosStruct value) {
    varTblBlocos.add(value);
    prefs.setStringList(
        'ff_varTblBlocos', _varTblBlocos.map((x) => x.serialize()).toList());
  }

  void removeFromVarTblBlocos(TblBlocosStruct value) {
    varTblBlocos.remove(value);
    prefs.setStringList(
        'ff_varTblBlocos', _varTblBlocos.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromVarTblBlocos(int index) {
    varTblBlocos.removeAt(index);
    prefs.setStringList(
        'ff_varTblBlocos', _varTblBlocos.map((x) => x.serialize()).toList());
  }

  void updateVarTblBlocosAtIndex(
    int index,
    TblBlocosStruct Function(TblBlocosStruct) updateFn,
  ) {
    varTblBlocos[index] = updateFn(_varTblBlocos[index]);
    prefs.setStringList(
        'ff_varTblBlocos', _varTblBlocos.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInVarTblBlocos(int index, TblBlocosStruct value) {
    varTblBlocos.insert(index, value);
    prefs.setStringList(
        'ff_varTblBlocos', _varTblBlocos.map((x) => x.serialize()).toList());
  }

  double _varMaiorPerdaPrinc = 0.0;
  double get varMaiorPerdaPrinc => _varMaiorPerdaPrinc;
  set varMaiorPerdaPrinc(double value) {
    _varMaiorPerdaPrinc = value;
  }

  double _espacoLaterais = 0.0;
  double get espacoLaterais => _espacoLaterais;
  set espacoLaterais(double value) {
    _espacoLaterais = value;
  }

  int _varTipoIrrigacao = 0;
  int get varTipoIrrigacao => _varTipoIrrigacao;
  set varTipoIrrigacao(int value) {
    _varTipoIrrigacao = value;
  }

  bool _varAtualizarAlturaManometrica = false;
  bool get varAtualizarAlturaManometrica => _varAtualizarAlturaManometrica;
  set varAtualizarAlturaManometrica(bool value) {
    _varAtualizarAlturaManometrica = value;
  }

  int _varEscolherInicio = 0;
  int get varEscolherInicio => _varEscolherInicio;
  set varEscolherInicio(int value) {
    _varEscolherInicio = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
