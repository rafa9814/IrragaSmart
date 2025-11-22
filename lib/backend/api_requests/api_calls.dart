import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Supabase Group Code

class SupabaseGroup {
  static String getBaseUrl({
    String? token = '',
  }) =>
      'https://spvesptjuxgctlnoptzg.supabase.co/rest/v1/rpc/';
  static Map<String, String> headers = {
    'apikey':
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNwdmVzcHRqdXhnY3Rsbm9wdHpnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjc3MDIwMTksImV4cCI6MjA0MzI3ODAxOX0.GTG21B1pZmseyeeRbK_uqqKxXETspjNHtTfChBIXYWw',
    'Content-Type': 'application/json',
    'Authorization': 'Bearer [token]',
  };
  static FcconsultaremailCall fcconsultaremailCall = FcconsultaremailCall();
}

class FcconsultaremailCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? token = '',
  }) async {
    final baseUrl = SupabaseGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "param_email": "${escapeStringForJson(email)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'fcconsultaremail',
      apiUrl: '${baseUrl}fc_consultar_email',
      callType: ApiCallType.POST,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNwdmVzcHRqdXhnY3Rsbm9wdHpnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Mjc3MDIwMTksImV4cCI6MjA0MzI3ODAxOX0.GTG21B1pZmseyeeRbK_uqqKxXETspjNHtTfChBIXYWw',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  bool? cadastrado(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$[:].cadastrado''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

/// End Supabase Group Code

/// Start Supabase Edge Functions Group Code

class SupabaseEdgeFunctionsGroup {
  static String getBaseUrl({
    String? token = '',
  }) =>
      'https://spvesptjuxgctlnoptzg.supabase.co/functions/v1/';
  static Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer [token]',
  };
  static StripePortalCall stripePortalCall = StripePortalCall();
}

class StripePortalCall {
  Future<ApiCallResponse> call({
    String? customerId = '',
    String? token = '',
  }) async {
    final baseUrl = SupabaseEdgeFunctionsGroup.getBaseUrl(
      token: token,
    );

    final ffApiRequestBody = '''
{
  "customer_id": "${escapeStringForJson(customerId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Stripe Portal',
      apiUrl: '${baseUrl}stripe_portal_cli',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? url(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.url''',
      ));
}

/// End Supabase Edge Functions Group Code

class GerarDXFCall {
  static Future<ApiCallResponse> call({
    dynamic poligonoJson,
    dynamic bombaJson,
    int? espacamentoEntreEmissores,
    int? espacamentoEntreLinhas,
    String? nomeDxf = '',
    int? numSetores,
    String? seuToken = '',
    dynamic curvanivelJson,
    double? pressaoEmissorMca,
    double? vazaoEmissorLh,
    String? tipoIrrigacao = '',
    int? numFaixas,
    double? perdaCargaValvula,
    double? alturaEmissor,
    int? setorExigenteId,
    int? numFaixasBloco,
    int? numBlocos,
  }) async {
    final poligono = _serializeJson(poligonoJson);
    final bomba = _serializeJson(bombaJson);
    final curvanivel = _serializeJson(curvanivelJson);
    final ffApiRequestBody = '''
{
  "poligono": ${poligono},
  "bomba": ${bomba},
  "espacamentoX": ${espacamentoEntreEmissores},
  "espacamentoY": ${espacamentoEntreLinhas},
  "nomeDxf": "${escapeStringForJson(nomeDxf)}",
  "numSetores": ${numSetores},
  "larguraLongitudinalAlvo": 75,
  "curva_nivel": ${curvanivel},
  "pressaoEmissorMca": ${pressaoEmissorMca},
  "vazaoEmissorLh": ${vazaoEmissorLh},
  "tipoIrrigacao": "${escapeStringForJson(tipoIrrigacao)}",
  "numFaixas": ${numFaixas},
  "perdaCargaValvula": ${perdaCargaValvula},
  "alturaEmissor": ${alturaEmissor},
  "setorExigenteId": ${setorExigenteId},
  "quantidadeBlocos": ${numBlocos},
  "faixasBlocos": ${numFaixasBloco},
  "autoExtenderDerivacaoBorda": true,
  "zigzagRatioThreshold": 1,
  "maxIterExtensaoDerivacao": 1
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GerarDXF',
      apiUrl:
          'https://spvesptjuxgctlnoptzg.supabase.co/functions/v1/polygon-divider-v10',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${seuToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? descricaoErro(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.error''',
      ));
  static String? urlDXF(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.downloadUrl''',
      ));
  static String? erroMensagem(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
