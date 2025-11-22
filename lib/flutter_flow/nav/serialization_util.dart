import 'dart:convert';

import 'package:flutter/material.dart';

import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';

import '../../flutter_flow/place.dart';
import '../../flutter_flow/uploaded_file.dart';

/// SERIALIZATION HELPERS

String dateTimeRangeToString(DateTimeRange dateTimeRange) {
  final startStr = dateTimeRange.start.millisecondsSinceEpoch.toString();
  final endStr = dateTimeRange.end.millisecondsSinceEpoch.toString();
  return '$startStr|$endStr';
}

String placeToString(FFPlace place) => jsonEncode({
      'latLng': place.latLng.serialize(),
      'name': place.name,
      'address': place.address,
      'city': place.city,
      'state': place.state,
      'country': place.country,
      'zipCode': place.zipCode,
    });

String uploadedFileToString(FFUploadedFile uploadedFile) =>
    uploadedFile.serialize();

String? serializeParam(
  dynamic param,
  ParamType paramType, {
  bool isList = false,
}) {
  try {
    if (param == null) {
      return null;
    }
    if (isList) {
      final serializedValues = (param as Iterable)
          .map((p) => serializeParam(p, paramType, isList: false))
          .where((p) => p != null)
          .map((p) => p!)
          .toList();
      return json.encode(serializedValues);
    }
    String? data;
    switch (paramType) {
      case ParamType.int:
        data = param.toString();
      case ParamType.double:
        data = param.toString();
      case ParamType.String:
        data = param;
      case ParamType.bool:
        data = param ? 'true' : 'false';
      case ParamType.DateTime:
        data = (param as DateTime).millisecondsSinceEpoch.toString();
      case ParamType.DateTimeRange:
        data = dateTimeRangeToString(param as DateTimeRange);
      case ParamType.LatLng:
        data = (param as LatLng).serialize();
      case ParamType.Color:
        data = (param as Color).toCssString();
      case ParamType.FFPlace:
        data = placeToString(param as FFPlace);
      case ParamType.FFUploadedFile:
        data = uploadedFileToString(param as FFUploadedFile);
      case ParamType.JSON:
        data = json.encode(param);

      case ParamType.DataStruct:
        data = param is BaseStruct ? param.serialize() : null;

      case ParamType.Enum:
        data = (param is Enum) ? param.serialize() : null;

      case ParamType.SupabaseRow:
        return json.encode((param as SupabaseDataRow).data);

      default:
        data = null;
    }
    return data;
  } catch (e) {
    print('Error serializing parameter: $e');
    return null;
  }
}

/// END SERIALIZATION HELPERS

/// DESERIALIZATION HELPERS

DateTimeRange? dateTimeRangeFromString(String dateTimeRangeStr) {
  final pieces = dateTimeRangeStr.split('|');
  if (pieces.length != 2) {
    return null;
  }
  return DateTimeRange(
    start: DateTime.fromMillisecondsSinceEpoch(int.parse(pieces.first)),
    end: DateTime.fromMillisecondsSinceEpoch(int.parse(pieces.last)),
  );
}

LatLng? latLngFromString(String? latLngStr) {
  final pieces = latLngStr?.split(',');
  if (pieces == null || pieces.length != 2) {
    return null;
  }
  return LatLng(
    double.parse(pieces.first.trim()),
    double.parse(pieces.last.trim()),
  );
}

FFPlace placeFromString(String placeStr) {
  final serializedData = jsonDecode(placeStr) as Map<String, dynamic>;
  final data = {
    'latLng': serializedData.containsKey('latLng')
        ? latLngFromString(serializedData['latLng'] as String)
        : const LatLng(0.0, 0.0),
    'name': serializedData['name'] ?? '',
    'address': serializedData['address'] ?? '',
    'city': serializedData['city'] ?? '',
    'state': serializedData['state'] ?? '',
    'country': serializedData['country'] ?? '',
    'zipCode': serializedData['zipCode'] ?? '',
  };
  return FFPlace(
    latLng: data['latLng'] as LatLng,
    name: data['name'] as String,
    address: data['address'] as String,
    city: data['city'] as String,
    state: data['state'] as String,
    country: data['country'] as String,
    zipCode: data['zipCode'] as String,
  );
}

FFUploadedFile uploadedFileFromString(String uploadedFileStr) =>
    FFUploadedFile.deserialize(uploadedFileStr);

enum ParamType {
  int,
  double,
  String,
  bool,
  DateTime,
  DateTimeRange,
  LatLng,
  Color,
  FFPlace,
  FFUploadedFile,
  JSON,

  DataStruct,
  Enum,
  SupabaseRow,
}

dynamic deserializeParam<T>(
  String? param,
  ParamType paramType,
  bool isList, {
  StructBuilder<T>? structBuilder,
}) {
  try {
    if (param == null) {
      return null;
    }
    if (isList) {
      final paramValues = json.decode(param);
      if (paramValues is! Iterable || paramValues.isEmpty) {
        return null;
      }
      return paramValues
          .where((p) => p is String)
          .map((p) => p as String)
          .map((p) => deserializeParam<T>(
                p,
                paramType,
                false,
                structBuilder: structBuilder,
              ))
          .where((p) => p != null)
          .map((p) => p! as T)
          .toList();
    }
    switch (paramType) {
      case ParamType.int:
        return int.tryParse(param);
      case ParamType.double:
        return double.tryParse(param);
      case ParamType.String:
        return param;
      case ParamType.bool:
        return param == 'true';
      case ParamType.DateTime:
        final milliseconds = int.tryParse(param);
        return milliseconds != null
            ? DateTime.fromMillisecondsSinceEpoch(milliseconds)
            : null;
      case ParamType.DateTimeRange:
        return dateTimeRangeFromString(param);
      case ParamType.LatLng:
        return latLngFromString(param);
      case ParamType.Color:
        return fromCssColor(param);
      case ParamType.FFPlace:
        return placeFromString(param);
      case ParamType.FFUploadedFile:
        return uploadedFileFromString(param);
      case ParamType.JSON:
        return json.decode(param);

      case ParamType.SupabaseRow:
        final data = json.decode(param) as Map<String, dynamic>;
        switch (T) {
          case TblProfissionalRow:
            return TblProfissionalRow(data);
          case ViewMaiorPerdaPrinListaRow:
            return ViewMaiorPerdaPrinListaRow(data);
          case TblBlocosRow:
            return TblBlocosRow(data);
          case BdAtivoRow:
            return BdAtivoRow(data);
          case ViewMaxPerdaCargaBlocosRow:
            return ViewMaxPerdaCargaBlocosRow(data);
          case TblTiposIrrigacaoRow:
            return TblTiposIrrigacaoRow(data);
          case TblAlturaManometricaRow:
            return TblAlturaManometricaRow(data);
          case ViewQuantSetoresRow:
            return ViewQuantSetoresRow(data);
          case TblProjetosRow:
            return TblProjetosRow(data);
          case TblLinhaPrincipalRow:
            return TblLinhaPrincipalRow(data);
          case ViewQuantListaLinhasPrincRow:
            return ViewQuantListaLinhasPrincRow(data);
          case TblFormasPagamentoRow:
            return TblFormasPagamentoRow(data);
          case ViewMaiorPerdaPrincRow:
            return ViewMaiorPerdaPrincRow(data);
          case ViewToalPerdaCargaPrincRow:
            return ViewToalPerdaCargaPrincRow(data);
          case ViewTblPagamentosRow:
            return ViewTblPagamentosRow(data);
          case ViewQuantProfissionaisRow:
            return ViewQuantProfissionaisRow(data);
          case TblUsuariosRow:
            return TblUsuariosRow(data);
          case ViewPerdaAcumLinhasDistrRow:
            return ViewPerdaAcumLinhasDistrRow(data);
          case ViewQuantLinhasDistrRow:
            return ViewQuantLinhasDistrRow(data);
          case TblPagamentosRow:
            return TblPagamentosRow(data);
          case TblLinhaLateralRow:
            return TblLinhaLateralRow(data);
          case ViewListaAlturaManometricaRow:
            return ViewListaAlturaManometricaRow(data);
          case TblConfiguracoesSistemaRow:
            return TblConfiguracoesSistemaRow(data);
          case TblLinhaPrincipalTrechosRow:
            return TblLinhaPrincipalTrechosRow(data);
          case TblPlanosRow:
            return TblPlanosRow(data);
          case TblSetoresRow:
            return TblSetoresRow(data);
          case ViewListaLinhasPrincRow:
            return ViewListaLinhasPrincRow(data);
          case ViewListaSetoresRow:
            return ViewListaSetoresRow(data);
          case ViewHistoricoPagamentoRow:
            return ViewHistoricoPagamentoRow(data);
          case ViewQuantAspersorLocalizadaRow:
            return ViewQuantAspersorLocalizadaRow(data);
          case TblPagamentosStripeLogRow:
            return TblPagamentosStripeLogRow(data);
          case ViewMaiorPerdaPrinc2Row:
            return ViewMaiorPerdaPrinc2Row(data);
          case ViewSomaAcumuladaPerdaCargaRow:
            return ViewSomaAcumuladaPerdaCargaRow(data);
          case TblLinhaDistribuicaoRow:
            return TblLinhaDistribuicaoRow(data);
          case ViewVariacaoBlocoRow:
            return ViewVariacaoBlocoRow(data);
          case UsuarioRow:
            return UsuarioRow(data);
          case ViewQuantLinhasPrincTrechoRow:
            return ViewQuantLinhasPrincTrechoRow(data);
          case ViewListaLinhasPrincNomeRow:
            return ViewListaLinhasPrincNomeRow(data);
          case ViewQuantLinhasBlocosLnDistRow:
            return ViewQuantLinhasBlocosLnDistRow(data);
          case ViewQuantBlocosRow:
            return ViewQuantBlocosRow(data);
          case ViewLinhaDistribuicaoRow:
            return ViewLinhaDistribuicaoRow(data);
          case ViewListaTblLinhaPrincipalTrechosRow:
            return ViewListaTblLinhaPrincipalTrechosRow(data);
          case ViewListaTblProjetosRow:
            return ViewListaTblProjetosRow(data);
          case ViewTblLinhaPrincipalTrechosRow:
            return ViewTblLinhaPrincipalTrechosRow(data);
          case ViewMaxCargaLinhasPrincRow:
            return ViewMaxCargaLinhasPrincRow(data);
          case ViewQuantLinhasPrincRow:
            return ViewQuantLinhasPrincRow(data);
          case ViewListaBlocosRow:
            return ViewListaBlocosRow(data);
          default:
            return null;
        }

      case ParamType.DataStruct:
        final data = json.decode(param) as Map<String, dynamic>? ?? {};
        return structBuilder != null ? structBuilder(data) : null;

      case ParamType.Enum:
        return deserializeEnum<T>(param);

      default:
        return null;
    }
  } catch (e) {
    print('Error deserializing parameter: $e');
    return null;
  }
}
