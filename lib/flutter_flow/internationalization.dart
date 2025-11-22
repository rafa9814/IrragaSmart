import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['pt', 'en', 'es'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? ptText = '',
    String? enText = '',
    String? esText = '',
  }) =>
      [ptText, enText, esText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // pg_01_01_dados
  {
    'ohznl32f': {
      'pt': 'Nome do Proprietário',
      'en': 'Enter Owner Name',
      'es': 'Ingrese el nombre del propietario',
    },
    '92d32922': {
      'pt': 'Nome da Fazenda',
      'en': 'Enter Farm Name',
      'es': 'Ingrese el nombre de la granja',
    },
    'y7dcqrom': {
      'pt': 'Município',
      'en': 'Enter the Municipality',
      'es': 'Ingresar al Municipio',
    },
    'irog7o8s': {
      'pt': 'Telefone',
      'en': 'Enter Phone Number',
      'es': 'Introduzca el número de teléfono',
    },
    'bb0ylmhk': {
      'pt': 'Selecione o tipo de irrigação',
      'en': 'Select the type of irrigation',
      'es': 'Seleccione el tipo de riego',
    },
    'k52tq2fj': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'e6nx4is1': {
      'pt': 'Digite a Eficiência de Irrigação',
      'en': 'Enter Irrigation Efficiency',
      'es': 'Ingrese la eficiencia del riego',
    },
    'ewg2rxmz': {
      'pt': 'Digite a Área Irrigada (ha)',
      'en': 'Enter the Irrigated Area (ha)',
      'es': 'Introduzca la superficie regada (ha)',
    },
    'h0rypcgh': {
      'pt': 'Digite a Cultura',
      'en': 'Enter the Culture',
      'es': 'Entrar en la cultura',
    },
    'u2cfkj9h': {
      'pt': 'Digite o Espaço entre  Plantas (m)',
      'en': 'Enter the Space Between Plants (m)',
      'es': 'Entra en el espacio entre plantas (m)',
    },
    'mjfz23dq': {
      'pt': 'Digite o Espaço entre Linhas de Plantas (m)',
      'en': 'Enter the Space Between Plant Rows (m)',
      'es': 'Ingrese el espacio entre las hileras de plantas (m)',
    },
    '6msf4p6f': {
      'pt': 'Porcentagem de Área Sombreada (adimensional)',
      'en': 'Enter Shaded Area Percentage (dimensionless)',
      'es': 'Introduzca el porcentaje del área sombreada (sin dimensiones)',
    },
    '32l5svdo': {
      'pt': 'Fator de Cobertura (adimensional)',
      'en': 'Coverage Factor (dimensionless)',
      'es': 'Factor de cobertura (adimensional)',
    },
    'yr0nucma': {
      'pt': 'Calcular Lâmina Líquida',
      'en': 'Calculate Net Blade',
      'es': 'Calcular la hoja neta',
    },
    'bj6sou1i': {
      'pt': 'Digite a Lâmina Líquida (mm/dia)',
      'en': 'Enter Net Blade (mm/day)',
      'es': 'Introduzca la hoja neta (mm/día)',
    },
    'zzerynyv': {
      'pt': 'Turno de Rega (dias)',
      'en': 'Irrigation Shift (days)',
      'es': 'Turno de riego (días)',
    },
    'knlzsq3a': {
      'pt': 'Digite o Modelo do Emissor / Bocal',
      'en': 'Enter Emitter/Nozzle Model',
      'es': 'Introduzca el modelo de emisor/boquilla',
    },
    '2fok7j48': {
      'pt': 'Digite a Vazão do Emissor (L/h)',
      'en': 'Enter Emitter Flow Rate (L/h)',
      'es': 'Introduzca el caudal del emisor (L/h)',
    },
    'mw9e21uw': {
      'pt': 'Digite a Pressão de Serviço (mca)',
      'en': 'Enter the Working Pressure (mca)',
      'es': 'Ingrese la presión de trabajo (mca)',
    },
    'btps783q': {
      'pt': 'Digite o Número de Setores',
      'en': 'Enter the Number of Sectors',
      'es': 'Introduzca el número de sectores',
    },
    'xms3cdfv': {
      'pt': 'Digite o Espaçamento entre Emissores (m)',
      'en': 'Enter Emitter Spacing (m)',
      'es': 'Introduzca el espaciado del emisor (m)',
    },
    'md2yw2nu': {
      'pt': 'Digite o Espaçamento entre Laterais (m)',
      'en': 'Enter the Spacing Between Sides (m)',
      'es': 'Introduzca el espaciado entre lados (m)',
    },
    'rneq99wc': {
      'pt': 'Digite a Altura do Emissor (m)',
      'en': 'Enter Emitter Height (m)',
      'es': 'Introduzca la altura del emisor (m)',
    },
    'kvmkwvvx': {
      'pt': 'Digite a Perda de Carga nas Válvulas (mca)',
      'en': 'Enter the Pressure Loss in Valves (mca)',
      'es': 'Introduzca la pérdida de presión en las válvulas (mca)',
    },
    'k97oqq5c': {
      'pt': 'Valor encontrado no catálodo do fabricante.',
      'en': 'No suggestion for the number of emitters, see the drawing.',
      'es': 'Sin sugerencia de número de emisores, ver en el dibujo.',
    },
    'o9sramlk': {
      'pt': 'Digite o Nome da Válvula',
      'en': 'Enter Emitter/Nozzle Model',
      'es': 'Introduzca el modelo de emisor/boquilla',
    },
    'motylsyj': {
      'pt': 'Digite a Vazão Máxima da Válvula (m³/h)',
      'en': 'Enter Emitter Flow Rate (L/h)',
      'es': 'Introduzca el caudal del emisor (L/h)',
    },
    'ctvxekzd': {
      'pt':
          'ATENÇÃO! Dados foram alterados, vá na página Altura Manométrica para atualizar o cálculo.',
      'en':
          'ATTENTION! Data has been changed, go to the Manometric Height page to update the calculation.',
      'es':
          '¡ATENCIÓN! Los datos han cambiado, vaya a la página de encabezado para actualizar el cálculo.',
    },
    'sk7jebny': {
      'pt': 'Calcular',
      'en': 'Calculate',
      'es': 'Calcular',
    },
    '4whp23cj': {
      'pt': 'Lâmina Bruta  (mm)',
      'en': 'Raw Blade (mm)',
      'es': 'Hoja cruda (mm)',
    },
    '58v2m0ew': {
      'pt': 'Volume por Planta (L/planta/dia)',
      'en': 'Volume per Plant (L/plant/day)',
      'es': 'Volumen por planta (L/planta/día)',
    },
    'me2d2hcu': {
      'pt': 'Tempo de Funcionamento do Setor (h)',
      'en': 'Sector Operating Time (h)',
      'es': 'Tiempo de funcionamiento del sector (h)',
    },
    '4dkd3ekm': {
      'pt': 'Tempo de Irrigação por Dia (h)',
      'en': 'Irrigation Time per Day (h)',
      'es': 'Tiempo de riego por día (h)',
    },
    '1qb35mkb': {
      'pt': 'Quantidade de Bloco no Setor',
      'en': 'Sector Operating Time (h)',
      'es': 'Tiempo de funcionamiento del sector (h)',
    },
    'hv2mn089': {
      'pt': 'Quantidade de Emissores no Bloco',
      'en': 'Irrigation Time per Day (h)',
      'es': 'Tiempo de riego por día (h)',
    },
    'o74fy042': {
      'pt': 'Emissores por Setor',
      'en': 'Issuers by Sector',
      'es': 'Emisores por sector',
    },
    'w119rvhd': {
      'pt': 'Emissores na Área',
      'en': 'Emitters in the Area',
      'es': 'Emisores en la zona',
    },
    '3kv94hmh': {
      'pt': 'Área do Setor (ha)',
      'en': 'Sector Area (ha)',
      'es': 'Área del sector (ha)',
    },
    'aypcnh56': {
      'pt': 'Vazão do Setor (m³/h)',
      'en': 'Sector Flow Rate (m³/h)',
      'es': 'Caudal del sector (m³/h)',
    },
    'n40kqbdl': {
      'pt': 'Iniciar pela Sucção',
      'en': 'Start with Suction',
      'es': 'Comience con la succión',
    },
    '20m9w16v': {
      'pt': 'Iniciar pela Linha Lateral',
      'en': 'Start from the Sideline',
      'es': 'Empezar desde la línea lateral',
    },
    'w1qt1e4c': {
      'pt': 'Gerar DXF',
      'en': 'Follow',
      'es': 'Seguir',
    },
    'vnqgg8x5': {
      'pt': 'Seguir',
      'en': 'Follow',
      'es': 'Seguir',
    },
    'hcli8ww5': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'vawb007v': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'njp9pkp8': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'art6zji9': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'b99fqa0b': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'fe3nyi5f': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '25yhfogt': {
      'pt': 'Field is required',
      'en': 'Field is required',
      'es': 'El campo es obligatorio',
    },
    '8q3piymt': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ndalq87q': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'pdvqiioq': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'fbsmwwrv': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ux47awal': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '7qxcaie7': {
      'pt': 'Área irrigada muito grande.',
      'en': 'Very large irrigated area.',
      'es': 'Superficie regada muy amplia.',
    },
    '5gdgaskl': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'svpr0600': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'omtsu4ps': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'vy3v0coi': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ktzas9lh': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'q0q3fxfo': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    't85ptwxm': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'awmgksk5': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'b0z0lynp': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'rafvjkw5': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'i1kb3oty': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'fvrhg8r6': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'hf7uom4r': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '0bm0uq6q': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'o634w1ne': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '4xyj4nxl': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'k3xqttqo': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'yk0avnvc': {
      'pt': 'Lâmina líquida muito alta.',
      'en': 'Liquid blade too high.',
      'es': 'Cuchilla líquida demasiado alta.',
    },
    'zp81hkjt': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'b2wusqcy': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'h3204ndl': {
      'pt': 'Field is required',
      'en': 'Field is required',
      'es': 'El campo es obligatorio',
    },
    'jc3bbjkw': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'oc4004em': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'szmlh1uz': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'znqwpoo0': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'jo52vtbc': {
      'pt': 'Vazão muito alta.',
      'en': 'Flow rate too high.',
      'es': 'Caudal demasiado alto.',
    },
    'uqebkl29': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '8slr1zln': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'kvb1ftzk': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'yvmzbxel': {
      'pt': 'Pressão muito alta.',
      'en': 'Very high pressure.',
      'es': 'Presión muy alta.',
    },
    '7ludocq1': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'key8sxnb': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'u5ay5ozd': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'm7wj42qd': {
      'pt': 'Número de setores muito alto.',
      'en': 'Very high number of sectors.',
      'es': 'Número muy elevado de sectores.',
    },
    '51pxqlz5': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '0qr0venv': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'uxfccrak': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'mo6a6x3h': {
      'pt': 'Espaçamento entre emissores muito grande.',
      'en': 'Spacing between emitters too large.',
      'es': 'El espacio entre emisores es demasiado grande.',
    },
    's2v0se74': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ese7162m': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'gq33o4ne': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'vofkx4zh': {
      'pt': 'Espaçamento entre laterais muito grande.',
      'en': 'Spacing between sides too large.',
      'es': 'El espacio entre los lados es demasiado grande.',
    },
    'y4hblk64': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'bfd04xho': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'fx4kiqhg': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'q251q38l': {
      'pt': 'Altura de emissor muito grande.',
      'en': 'Emitter height too large.',
      'es': 'La altura del emisor es demasiado grande.',
    },
    'kvb4m6r0': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '2tk2psn0': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'pakqelvi': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '3d0r1thf': {
      'pt': 'Perda de carga muito alta.',
      'en': 'Very high pressure drop.',
      'es': 'Caída de presión muy alta.',
    },
    'qs502j24': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '1mt52w6x': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'kws7a50t': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    '8ykw7ez9': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'p1et23py': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'e4h1ugka': {
      'pt': 'Digite um número válido!',
      'en': '',
      'es': '',
    },
    'sxly3qgg': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'n3lkwea3': {
      'pt': 'calc_lamina_bruta is required',
      'en': '',
      'es': '',
    },
    'n1226s92': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'y7xw9g54': {
      'pt': 'volume_p_planta is required',
      'en': '',
      'es': '',
    },
    'y9cdape8': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'fey68bhu': {
      'pt': 'calc_funcionamento_setor is required',
      'en': '',
      'es': '',
    },
    '5zziqkl9': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    '8xqmlf5n': {
      'pt': 'calc_irrigacao_dia is required',
      'en': '',
      'es': '',
    },
    'mwk9cc35': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    's3yudre9': {
      'pt': 'numBloco is required',
      'en': '',
      'es': '',
    },
    '57xx4w0f': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    '1ipam1e4': {
      'pt': 'numEmissorBloco is required',
      'en': '',
      'es': '',
    },
    '0mjdc68n': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'pmvjboo6': {
      'pt': 'calc_aspersores_setor is required',
      'en': '',
      'es': '',
    },
    'fqoon92e': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'pgon0yxm': {
      'pt': 'calc_aspersores_area is required',
      'en': '',
      'es': '',
    },
    'k83nxwgt': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'k04bh4ax': {
      'pt': 'area_setor is required',
      'en': '',
      'es': '',
    },
    '5azpnx1r': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    '97zg2z3i': {
      'pt': 'vazao_setor is required',
      'en': '',
      'es': '',
    },
    'tj2e0gni': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    's2aaabke': {
      'pt': 'Sistema de Irrigação',
      'en': 'Irrigation System',
      'es': 'Sistema de riego',
    },
    'wndt7e17': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_02_05_sucao_recalque
  {
    'y1c47jm9': {
      'pt': 'Vazão Calculada  (m³/h)',
      'en': 'Calculated Flow Rate (m³/h)',
      'es': 'Caudal calculado (m³/h)',
    },
    'gqvviu1u': {
      'pt': 'Número de Emissores no Setor/Bloco',
      'en': 'Number of Issuers in the Sector/Block',
      'es': 'Número de emisores en el sector/bloque',
    },
    'ot9rj5zq': {
      'pt': 'Edite a Vazão do Setor/Bloco (m³/h)',
      'en': 'Edit Sector/Block Flow Rate (m³/h)',
      'es': 'Editar caudal del sector/bloque (m³/h)',
    },
    'ywfxtnsl': {
      'pt': 'Diâmetro Recomendado',
      'en': 'Recommended Diameter',
      'es': 'Diámetro recomendado',
    },
    '0y0ln3pz': {
      'pt': 'Digite o Comprimento da Sucção (m)',
      'en': 'Enter Suction Length (m)',
      'es': 'Introduzca la longitud de succión (m)',
    },
    'kmfz5y0k': {
      'pt': 'Digite o Comprimento do Recalque (m)',
      'en': 'Enter the Discharge Length (m)',
      'es': 'Introduzca la longitud de descarga (m)',
    },
    '8iv72t43': {
      'pt': 'Digite o Desnível de Sucção (m)',
      'en': 'Enter the Suction Level (m)',
      'es': 'Introduzca el nivel de succión (m)',
    },
    '9vwmz0sf': {
      'pt': 'Digite o Desnível de Recalque (m)',
      'en': 'Enter the Settlement Level Difference (m)',
      'es': 'Ingrese la diferencia del nivel de liquidación (m)',
    },
    'ydxj1z8s': {
      'pt': 'Selecione o Coeficiente de Sucção',
      'en': 'Select the Suction Coefficient',
      'es': 'Seleccione el coeficiente de succión',
    },
    'p0v4w443': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'cjwtzauv': {
      'pt': 'Tubo PVC (145)',
      'en': 'PVC pipe (145)',
      'es': 'Tubo de PVC (145)',
    },
    'ygr6vmli': {
      'pt': 'Tubo Aço Zincado (135)',
      'en': 'Zinc Plated Steel Tube (135)',
      'es': 'Tubo de acero galvanizado (135)',
    },
    '3wl6gjoy': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'vorl7u8g': {
      'pt': 'Selecione o Coeficiente de Recalque',
      'en': 'Select the Settlement Coefficient',
      'es': 'Seleccione el coeficiente de asentamiento',
    },
    '8yzmz58b': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'quvw6axi': {
      'pt': 'Tubo PVC (145)',
      'en': 'PVC pipe (145)',
      'es': 'Tubo de PVC (145)',
    },
    'drr54p34': {
      'pt': 'Tubo Aço Zincado (135)',
      'en': 'Zinc Plated Steel Tube (135)',
      'es': 'Tubo de acero galvanizado (135)',
    },
    'xwg63fln': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'ckt2pt0x': {
      'pt': 'Selecione o Diâmetro de Sucção',
      'en': 'Select Suction Diameter',
      'es': 'Seleccione el diámetro de succión',
    },
    'vb3g0par': {
      'pt': 'Pesquisar',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'rrrie5yw': {
      'pt': 'Tubo de 25 mm',
      'en': '25mm tube',
      'es': 'tubo de 25 mm',
    },
    '75ailsxl': {
      'pt': 'Tubo de 32 mm',
      'en': '32mm tube',
      'es': 'tubo de 32 mm',
    },
    'eta1ulsb': {
      'pt': 'Tubo de 35 mm',
      'en': '35mm tube',
      'es': 'tubo de 35 mm',
    },
    'tmsz207g': {
      'pt': 'Tubo de 50 mm',
      'en': '50mm tube',
      'es': 'tubo de 50 mm',
    },
    '76t2rydz': {
      'pt': 'Tubo de 75 mm',
      'en': '75mm tube',
      'es': 'tubo de 75 mm',
    },
    '2c7tbdho': {
      'pt': 'Tubo de 100 mm',
      'en': '100mm tube',
      'es': 'tubo de 100 mm',
    },
    'eskb31n5': {
      'pt': 'Tubo de 125 mm',
      'en': '125mm tube',
      'es': 'tubo de 125 mm',
    },
    '0zyky8xa': {
      'pt': 'Tubo de 150 mm',
      'en': '150mm tube',
      'es': 'tubo de 150 mm',
    },
    'bje4myuq': {
      'pt': 'Tubo de 200 mm',
      'en': '200mm tube',
      'es': 'tubo de 200 mm',
    },
    'lchj7thl': {
      'pt': 'Tubo de 250 mm',
      'en': '250mm tube',
      'es': 'Tubo de 250 mm',
    },
    'e6om0bz0': {
      'pt': 'Tubo de 300 mm',
      'en': '300mm tube',
      'es': 'tubo de 300 mm',
    },
    '55c4wljg': {
      'pt': 'Tubo de 350 mm',
      'en': '350mm tube',
      'es': 'tubo de 350 mm',
    },
    'w878262e': {
      'pt': 'Tubo de 400 mm',
      'en': '400mm tube',
      'es': 'Tubo de 400 mm',
    },
    'jj9nrk25': {
      'pt': 'Selecione o Diâmetro de Recalque',
      'en': 'Select Discharge Diameter',
      'es': 'Seleccione el diámetro de descarga',
    },
    '6b5nkkwb': {
      'pt': 'Pesquisar',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'er8ch6wj': {
      'pt': 'Tubo de 25 mm',
      'en': '25mm tube',
      'es': 'tubo de 25 mm',
    },
    'qsj841bh': {
      'pt': 'Tubo de 32 mm',
      'en': '32mm tube',
      'es': 'tubo de 32 mm',
    },
    '7o222em3': {
      'pt': 'Tubo de 35 mm',
      'en': '35mm tube',
      'es': 'tubo de 35 mm',
    },
    '6y17n570': {
      'pt': 'Tubo de 50 mm',
      'en': '50mm tube',
      'es': 'tubo de 50 mm',
    },
    '9b7d4r3d': {
      'pt': 'Tubo de 75 mm',
      'en': '75mm tube',
      'es': 'tubo de 75 mm',
    },
    'ekwdgr2w': {
      'pt': 'Tubo de 100 mm',
      'en': '100mm tube',
      'es': 'tubo de 100 mm',
    },
    'lrbjje20': {
      'pt': 'Tubo de 125 mm',
      'en': '125mm tube',
      'es': 'tubo de 125 mm',
    },
    'rmtwyxfa': {
      'pt': 'Tubo de 150 mm',
      'en': '150mm tube',
      'es': 'tubo de 150 mm',
    },
    '8kmewjgs': {
      'pt': 'Tubo de 200 mm',
      'en': '200mm tube',
      'es': 'tubo de 200 mm',
    },
    'xsg0yng4': {
      'pt': 'Tubo de 250 mm',
      'en': '250mm tube',
      'es': 'Tubo de 250 mm',
    },
    'uklp8mxs': {
      'pt': 'Tubo de 300 mm',
      'en': '300mm tube',
      'es': 'tubo de 300 mm',
    },
    'clb7pb4b': {
      'pt': 'Tubo de 350 mm',
      'en': '350mm tube',
      'es': 'tubo de 350 mm',
    },
    'kber194y': {
      'pt': 'Tubo de 400 mm',
      'en': '400mm tube',
      'es': 'Tubo de 400 mm',
    },
    '5sam5c9m': {
      'pt': 'Calcular',
      'en': 'Calculate',
      'es': 'Calcular',
    },
    'k82nrbic': {
      'pt': 'Perda de Carga na Sucção (mca)',
      'en': 'Suction Head Loss (mca)',
      'es': 'Pérdida de carga de succión (mca)',
    },
    'l6m2ts0y': {
      'pt': 'Perda de Carga no Recalque (mca)',
      'en': 'Pressure Loss in Discharge (mca)',
      'es': 'Pérdida de presión en la descarga (mca)',
    },
    'euwyy5on': {
      'pt': 'Velocidade na Sucção  (m/s)',
      'en': 'Suction Speed (m/s)',
      'es': 'Velocidad de succión (m/s)',
    },
    '0h5k75tw': {
      'pt': 'Velocidade no Recalque (m/s)',
      'en': 'Speed at Discharge (m/s)',
      'es': 'Velocidad de descarga (m/s)',
    },
    'l2d9w49m': {
      'pt':
          'ATENÇÃO! Dados foram alterados, vá na página Altura Manométrica para atualizar o cálculo.',
      'en':
          'ATTENTION! Data has been changed, go to the Manometric Height page to update the calculation.',
      'es':
          '¡ATENCIÓN! Los datos han cambiado, vaya a la página de encabezado para actualizar el cálculo.',
    },
    'xhijxbjr': {
      'pt': 'Salvar',
      'en': 'Save',
      'es': 'Ahorrar',
    },
    '26yklei3': {
      'pt': 'Seguir',
      'en': 'Follow',
      'es': 'Seguir',
    },
    'pnsjufdc': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '37rwucps': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'm43w837y': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'uq21fa8o': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'cob080mt': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'z9iuzgtt': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'l955w26f': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'sshmmzvt': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'jtb3l7sq': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'zpry7csd': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    't8629tak': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '2csv4up9': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '2na07frh': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'jbdyx9ld': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'yuqrzzd2': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'jdfmlfuc': {
      'pt': 'Sucção - Recalque',
      'en': 'Suction - Discharge',
      'es': 'Succión - Descarga',
    },
    'ayl8na4x': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_04_06_altura_manometrica
  {
    'l8ei45sj': {
      'pt': 'Digite a Perda de Carga no Filtro (mca)',
      'en': 'Enter the Pressure Drop in the Filter',
      'es': 'Introduzca la caída de presión en el filtro',
    },
    '7ox0zyev': {
      'pt': 'Selecione a Linha Principal',
      'en': 'Select Main Line',
      'es': 'Seleccionar línea principal',
    },
    '3o5uf6nm': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'z4kbjj10': {
      'pt': 'Calcular Altura Manométrica',
      'en': 'Calculate Manometric Height',
      'es': 'Calcular la altura manométrica',
    },
    'z7at7ywo': {
      'pt':
          'ATENÇÃO! Dados foram alterados, cliquem em Calcular Altura Manométrica para atualizar',
      'en':
          'ATTENTION! Data has been changed, click on Calculate Manometric Height to update',
      'es':
          '¡ATENCIÓN! Los datos han sido modificados, haga clic en Calcular altura para actualizar',
    },
    '1sxbd5z4': {
      'pt': 'Seleção da Motobomba',
      'en': 'Pump Selection',
      'es': 'Selección de bomba',
    },
    'kk2c0fdm': {
      'pt': 'Bomba Individual',
      'en': 'Single Pump',
      'es': 'Bomba única',
    },
    'mkn9nczb': {
      'pt': 'Bombas em Série',
      'en': 'Series Pumps',
      'es': 'Bombas de serie',
    },
    'lh02303n': {
      'pt': 'Bombas em Paralelo',
      'en': 'Parallel Pumps',
      'es': 'Bombas paralelas',
    },
    'y8pnmerd': {
      'pt': 'Bombas Diferentes',
      'en': 'Different Pumps',
      'es': 'Diferentes bombas',
    },
    'ya7a183v': {
      'pt': 'Altura Manométrica (mca)',
      'en': 'Manometric Height',
      'es': 'Altura manométrica',
    },
    'cbswylu7': {
      'pt': 'Vazão na Principal (m³/h)',
      'en': 'Flow in the Main',
      'es': 'Flujo en la red principal',
    },
    '03avvy9s': {
      'pt': 'Bombeamento Individual',
      'en': 'Individual Pumping',
      'es': 'Bombeo individual',
    },
    'xtyr9u16': {
      'pt': 'Bombeamento em Paralelo',
      'en': 'Parallel Pumping',
      'es': 'Bombeo paralelo',
    },
    'gmrn4eso': {
      'pt': 'Dados Bomba 1',
      'en': 'Data Bomb 1',
      'es': 'Bomba de datos 1',
    },
    '9hrd8p9n': {
      'pt': 'Digite a Pressão Prevista',
      'en': 'Enter the Predicted Pressure',
      'es': 'Introduzca la presión prevista',
    },
    'cqt26pu8': {
      'pt': 'Digite a Vazão  Prevista',
      'en': 'Enter the Expected Flow Rate',
      'es': 'Ingrese el caudal esperado',
    },
    'fd53cdm2': {
      'pt': 'Digite a Marca',
      'en': 'Enter the Brand',
      'es': 'Introduzca la marca',
    },
    '01nc6j8j': {
      'pt': 'Digite o Modelo',
      'en': 'Enter the Model',
      'es': 'Introduzca el modelo',
    },
    'yu0m3jre': {
      'pt': 'Digite o Número de Estágio',
      'en': 'Enter Internship Number',
      'es': 'Ingrese el número de pasantía',
    },
    '89yl8ksx': {
      'pt': 'Digite o Diâmetro do Rotor',
      'en': 'Enter Rotor Diameter',
      'es': 'Introduzca el diámetro del rotor',
    },
    'cf2cf1o3': {
      'pt': 'Digite a Rotação',
      'en': 'Enter Rotation',
      'es': 'Entrar en rotación',
    },
    'og64ew15': {
      'pt': 'Digite o Rendimento',
      'en': 'Enter the Income',
      'es': 'Ingrese los ingresos',
    },
    'mvxi2epg': {
      'pt': 'Dados Bomba 2',
      'en': 'Bomb Data 2',
      'es': 'Datos de la bomba 2',
    },
    'fsdg26kq': {
      'pt': 'Digite a Pressão Prevista',
      'en': 'Enter the Predicted Pressure',
      'es': 'Introduzca la presión prevista',
    },
    'lsxgzns4': {
      'pt': 'Digite a Vazão  Prevista',
      'en': 'Enter the Expected Flow Rate',
      'es': 'Ingrese el caudal esperado',
    },
    'e22nvg0e': {
      'pt': 'Digite a Marca',
      'en': 'Enter the Brand',
      'es': 'Introduzca la marca',
    },
    'zhmrbt2v': {
      'pt': 'Digite o Modelo',
      'en': 'Enter the Model',
      'es': 'Introduzca el modelo',
    },
    '41ov38r1': {
      'pt': 'Digite o Número de Estágio',
      'en': 'Enter Internship Number',
      'es': 'Ingrese el número de pasantía',
    },
    '3s61czll': {
      'pt': 'Digite o Diâmetro do Rotor',
      'en': 'Enter Rotor Diameter',
      'es': 'Introduzca el diámetro del rotor',
    },
    'dhweqlu5': {
      'pt': 'Digite a Rotação',
      'en': 'Enter Rotation',
      'es': 'Entrar en rotación',
    },
    'nk963yra': {
      'pt': 'Digite o Rendimento',
      'en': 'Enter the Income',
      'es': 'Ingrese los ingresos',
    },
    'rwh5ki7s': {
      'pt': 'Dados Bomba 3',
      'en': 'Bomb Data 3',
      'es': 'Datos de la bomba 3',
    },
    'lt2x963e': {
      'pt': 'Digite a Pressão Prevista',
      'en': 'Enter the Predicted Pressure',
      'es': 'Introduzca la presión prevista',
    },
    'bz04r78j': {
      'pt': 'Digite a Vazão  Prevista',
      'en': 'Enter the Expected Flow Rate',
      'es': 'Ingrese el caudal esperado',
    },
    'igaxmjkj': {
      'pt': 'Digite a Marca',
      'en': 'Enter the Brand',
      'es': 'Introduzca la marca',
    },
    'elq0n0gu': {
      'pt': 'Digite o Modelo',
      'en': 'Enter the Model',
      'es': 'Introduzca el modelo',
    },
    'q417rcny': {
      'pt': 'Digite o Número de Estágio',
      'en': 'Enter Internship Number',
      'es': 'Ingrese el número de pasantía',
    },
    'k5ao7q5z': {
      'pt': 'Digite o Diâmetro do Rotor',
      'en': 'Enter Rotor Diameter',
      'es': 'Introduzca el diámetro del rotor',
    },
    '8pw6z47z': {
      'pt': 'Digite a Rotação',
      'en': 'Enter Rotation',
      'es': 'Entrar en rotación',
    },
    '777uteh8': {
      'pt': 'Digite o Rendimento',
      'en': 'Enter the Income',
      'es': 'Ingrese los ingresos',
    },
    'n75hdgys': {
      'pt': 'Dados Bomba 4',
      'en': 'Bomb Data 4',
      'es': 'Datos de la bomba 4',
    },
    'kbly8e1z': {
      'pt': 'Digite a Pressão Prevista',
      'en': 'Enter the Predicted Pressure',
      'es': 'Introduzca la presión prevista',
    },
    '9k1qcv78': {
      'pt': 'Digite a Vazão  Prevista',
      'en': 'Enter the Expected Flow Rate',
      'es': 'Ingrese el caudal esperado',
    },
    'hi7f1eo6': {
      'pt': 'Digite a Marca',
      'en': 'Enter the Brand',
      'es': 'Introduzca la marca',
    },
    '4fx8c29n': {
      'pt': 'Digite o Modelo',
      'en': 'Enter the Model',
      'es': 'Introduzca el modelo',
    },
    '0op90psd': {
      'pt': 'Digite o Número de Estágio',
      'en': 'Enter Internship Number',
      'es': 'Ingrese el número de pasantía',
    },
    'zikimowa': {
      'pt': 'Digite o Diâmetro do Rotor',
      'en': 'Enter Rotor Diameter',
      'es': 'Introduzca el diámetro del rotor',
    },
    '34onym6x': {
      'pt': 'Digite a Rotação',
      'en': 'Enter Rotation',
      'es': 'Entrar en rotación',
    },
    'se225jl3': {
      'pt': 'Digite o Rendimento',
      'en': 'Enter the Income',
      'es': 'Ingrese los ingresos',
    },
    'eoiikqdu': {
      'pt': 'Calcular Potência',
      'en': 'Calculate Power',
      'es': 'Calcular potencia',
    },
    'w97v3oob': {
      'pt': 'Resultado Bomba 1',
      'en': 'Bomb Result 1',
      'es': 'Resultado de bomba 1',
    },
    'jo0v4mf1': {
      'pt': 'Potência da Bomba',
      'en': 'Pump Power',
      'es': 'Potencia de la bomba',
    },
    '08qym1oy': {
      'pt': 'Potência no Motor',
      'en': 'Engine Power',
      'es': 'Potencia del motor',
    },
    'nk4y3iql': {
      'pt': 'Potencia Comercial do  Motor',
      'en': 'Commercial Engine Power',
      'es': 'Potencia del motor comercial',
    },
    '7j917iua': {
      'pt': 'Possui 10% de folga',
      'en': '',
      'es': '',
    },
    'd5ehh0z6': {
      'pt': 'Folga',
      'en': 'Break',
      'es': 'Romper',
    },
    'eo4i7xju': {
      'pt': 'Resultado Bomba 2',
      'en': 'Bomb Result 2',
      'es': 'Resultado de bomba 2',
    },
    '00woe90f': {
      'pt': 'Potência da Bomba',
      'en': 'Pump Power',
      'es': 'Potencia de la bomba',
    },
    '1xa5h3kr': {
      'pt': 'Potência no Motor',
      'en': 'Engine Power',
      'es': 'Potencia del motor',
    },
    'ja8jyeqf': {
      'pt': 'Potencia Comercial do  Motor',
      'en': 'Commercial Engine Power',
      'es': 'Potencia del motor comercial',
    },
    'u849i0b6': {
      'pt': 'Folga',
      'en': 'Break',
      'es': 'Romper',
    },
    '9f6c71nu': {
      'pt': 'Resultado Bomba 3',
      'en': 'Bomb Result 3',
      'es': 'Resultado de la bomba 3',
    },
    'p1exya84': {
      'pt': 'Potência da Bomba',
      'en': 'Pump Power',
      'es': 'Potencia de la bomba',
    },
    'usvtj4g6': {
      'pt': 'Potência no Motor',
      'en': 'Engine Power',
      'es': 'Potencia del motor',
    },
    'fw1ikbit': {
      'pt': 'Potencia Comercial do  Motor',
      'en': 'Commercial Engine Power',
      'es': 'Potencia del motor comercial',
    },
    'la7yazga': {
      'pt': 'Folga',
      'en': 'Break',
      'es': 'Romper',
    },
    'l96cxyko': {
      'pt': 'Resultado Bomba 4',
      'en': 'Bomb Result 4',
      'es': 'Resultado de la bomba 4',
    },
    'd0o42dy8': {
      'pt': 'Potência da Bomba',
      'en': 'Pump Power',
      'es': 'Potencia de la bomba',
    },
    'bg9c7mrs': {
      'pt': 'Potência no Motor',
      'en': 'Engine Power',
      'es': 'Potencia del motor',
    },
    'pgky0opu': {
      'pt': 'Potencia Comercial do  Motor',
      'en': 'Commercial Engine Power',
      'es': 'Potencia del motor comercial',
    },
    'bbetqk69': {
      'pt': 'Folga',
      'en': 'Break',
      'es': 'Romper',
    },
    'ijfak1np': {
      'pt': 'Calcular NPSH',
      'en': 'Calculate NPSH',
      'es': 'Calcular NPSH',
    },
    'qce4pumk': {
      'pt': 'NPSH Disponível (mca)',
      'en': 'NPSH Available (mca)',
      'es': 'NPSH disponible (mca)',
    },
    'sf6q5e0r': {
      'pt': 'Digite o NPSH Requerido (mca)',
      'en': 'Enter the Required NPSH (mca)',
      'es': 'Ingrese el NPSH requerido (mca)',
    },
    'xl4wetyr': {
      'pt': 'Condição de Funcionamento',
      'en': 'Operating Condition',
      'es': 'Condición de funcionamiento',
    },
    '5fcly8h2': {
      'pt': 'Conside mínimo de 10% de folga no NPSH.',
      'en': 'No suggestion for the number of emitters, see the drawing.',
      'es': 'Sin sugerencia de número de emisores, ver en el dibujo.',
    },
    'tsa2zmt3': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'co0174zv': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'nhcpy4b9': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'e9ylueux': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '71c9672m': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ol8ahjnm': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'mk5c1qsp': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'uj8tvmx9': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'q5g53hmq': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ftugjghj': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '7r9uwpqc': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '4myi9h5e': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'cy9k0q5s': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'occln6os': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    't1tvv1el': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '3zowsrat': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '37ic5yxl': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '5up9tozy': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '9pak1art': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '9k7obmfy': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'nhs1217u': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'nmbkejlu': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'eayg3uj9': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'zo1rlkrl': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '0sa8gm5t': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'o8bi91ic': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'nx7lqrqh': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ubmsurl8': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '03doaiwq': {
      'pt': 'Potência da Bomba is required',
      'en': 'Pump Power is required',
      'es': 'Se requiere potencia de bomba',
    },
    'hz1ouk5n': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'xnyburwt': {
      'pt': 'Potência no Motor is required',
      'en': 'Engine Power is required',
      'es': 'Se requiere potencia del motor',
    },
    'xbtptlfs': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'mfsim3hs': {
      'pt': 'Potencia Comercial do  Motor is required',
      'en': 'Commercial Engine Power is required',
      'es': 'Se requiere potencia de motor comercial',
    },
    '73kvaamy': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'qqok49i2': {
      'pt': 'Folga is required',
      'en': 'Time off is required',
      'es': 'Se requiere tiempo libre',
    },
    'vneddn61': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'nbhun8bw': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    't9l650wc': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '7tezbhkd': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'uwpnhez3': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'd4pu1lzt': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'x27um5sp': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'lrwwgalk': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '66dncsei': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'f5rw7w3f': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'id1dbo17': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '3w2pk1cw': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'q9bnoocz': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '8zqvdd05': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'dasorgvq': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'pe7xrj84': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'eeju9pqf': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '6l4i1rik': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'r7ky1gvi': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'tkd3bo1h': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'not2jyp5': {
      'pt': 'Potência da Bomba is required',
      'en': 'Pump Power is required',
      'es': 'Se requiere potencia de bomba',
    },
    'rm4g7sno': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'wuq9amwg': {
      'pt': 'Potência no Motor is required',
      'en': 'Engine Power is required',
      'es': 'Se requiere potencia del motor',
    },
    '7rdt07d2': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'jqsu6vie': {
      'pt': 'Potencia Comercial do  Motor is required',
      'en': 'Commercial Engine Power is required',
      'es': 'Se requiere potencia de motor comercial',
    },
    'pvc2xbe3': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'kzinf2bh': {
      'pt': 'Folga is required',
      'en': 'Time off is required',
      'es': 'Se requiere tiempo libre',
    },
    'j7r8ihfg': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '2uajaaua': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'jvf6ss1r': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'kpsq7s0h': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'z3a75lw5': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'n3zyc4if': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '21r92m99': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'rb9wkpvk': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'ruemcz3a': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'xlmn9mxz': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '0d4uix28': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ias0elif': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '22smohix': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '1j2sta49': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '55o5mbji': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '3sqyvqsb': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '1qtvok1u': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '8d1m687i': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'mq4m4icc': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '712o40g2': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'umgf0s9e': {
      'pt': 'Potência da Bomba is required',
      'en': 'Pump Power is required',
      'es': 'Se requiere potencia de bomba',
    },
    'nno6bjgf': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '4k0ko1zk': {
      'pt': 'Potência no Motor is required',
      'en': 'Engine Power is required',
      'es': 'Se requiere potencia del motor',
    },
    'xjlgstg2': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'lq20el7v': {
      'pt': 'Potencia Comercial do  Motor is required',
      'en': 'Commercial Engine Power is required',
      'es': 'Se requiere potencia de motor comercial',
    },
    '9s6qu4nq': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'voekd2s3': {
      'pt': 'Folga is required',
      'en': 'Time off is required',
      'es': 'Se requiere tiempo libre',
    },
    'znlrqtib': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '3jh9i3f0': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '5686abym': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'zkle3ch0': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'fl15doth': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '58dfladg': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'itak49b8': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'c4x8x53s': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'l3qtp9ca': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '135zl8wq': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'vbasw44b': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'qtldq6ne': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'kd11dmoq': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '9ipr28ez': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'hxkf0a1j': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'xxu5owwn': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '7shaaom0': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '83vbiudb': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'jgcng4kw': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'llzctxl4': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '1b6vzz81': {
      'pt': 'Potência da Bomba is required',
      'en': 'Pump Power is required',
      'es': 'Se requiere potencia de bomba',
    },
    'nqo9z9lw': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    't2hs870u': {
      'pt': 'Potência no Motor is required',
      'en': 'Engine Power is required',
      'es': 'Se requiere potencia del motor',
    },
    'jebqi6sb': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'k37xc9ej': {
      'pt': 'Potencia Comercial do  Motor is required',
      'en': 'Commercial Engine Power is required',
      'es': 'Se requiere potencia de motor comercial',
    },
    'aq1o11w5': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'i7ml6avw': {
      'pt': 'Folga is required',
      'en': 'Time off is required',
      'es': 'Se requiere tiempo libre',
    },
    '643zzhri': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'hqklcwgx': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'do47f0le': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'agkho833': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'ceft9u1u': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    's2525k5j': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'cspu6z08': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'cfifo44e': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'x5itj904': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '9lt6k4x7': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'iosc67b2': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'vii81aw8': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'oi9c5w69': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'z4d42iaq': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '9xfujkz6': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'o06eiem8': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'u3l4kt31': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'pfvhvku2': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'zf5msbro': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'cmeotiw9': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'n8x2isws': {
      'pt': 'Potência da Bomba is required',
      'en': 'Pump Power is required',
      'es': 'Se requiere potencia de bomba',
    },
    'k51y2ekm': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '6rg9rnq9': {
      'pt': 'Potência no Motor is required',
      'en': 'Engine Power is required',
      'es': 'Se requiere potencia del motor',
    },
    'u8gpqssy': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'b86h9fqo': {
      'pt': 'Potencia Comercial do  Motor is required',
      'en': 'Commercial Engine Power is required',
      'es': 'Se requiere potencia de motor comercial',
    },
    'ce6urb56': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'zogfhqpz': {
      'pt': 'Folga is required',
      'en': 'Time off is required',
      'es': 'Se requiere tiempo libre',
    },
    'tmcgh6sz': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'k7vrcw01': {
      'pt': 'Altura Manométrica',
      'en': 'Manometric Height',
      'es': 'Altura manométrica',
    },
    '312ptq9f': {
      'pt': 'TESTE',
      'en': 'TEST',
      'es': 'PRUEBA',
    },
    '6ldt4jvq': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // pg_home
  {
    '6jgudhvm': {
      'pt': 'Pesquisar pelo nome',
      'en': '',
      'es': '',
    },
    '2yqdbyvy': {
      'pt': 'Option 1',
      'en': '',
      'es': '',
    },
    '34ye04bb': {
      'pt': '#',
      'en': '#',
      'es': '#',
    },
    '6zd7ftce': {
      'pt': 'Proprietário',
      'en': 'Owner',
      'es': 'Dueño',
    },
    'x5ow42vw': {
      'pt': 'Fazenda',
      'en': 'Farm',
      'es': 'Granja',
    },
    'h0rq6fpw': {
      'pt': 'Munícípio',
      'en': 'Municipality',
      'es': 'Municipio',
    },
    '3s3h1cey': {
      'pt': 'Tipo Projeto',
      'en': 'Project Type',
      'es': 'Tipo de proyecto',
    },
    'ixiy724j': {
      'pt': 'Data',
      'en': 'Date',
      'es': 'Fecha',
    },
    'i4wte260': {
      'pt': 'Status Projeto',
      'en': 'Project Status',
      'es': 'Estado del proyecto',
    },
    'lebzuoo0': {
      'pt': 'Novo Projeto',
      'en': 'New Project',
      'es': 'Nuevo proyecto',
    },
    '2i9e2jaz': {
      'pt': 'Projetos',
      'en': 'Projects',
      'es': 'Proyectos',
    },
    'coslaye8': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_login
  {
    'z5sy2nvb': {
      'pt': 'Irrigação',
      'en': 'Irrigation',
      'es': 'Riego',
    },
    'lq1mztpy': {
      'pt': 'Entrar',
      'en': 'To enter',
      'es': 'Para entrar',
    },
    'gnknwq0w': {
      'pt': 'Vamos começar preenchendo o formulário abaixo.',
      'en': 'Let\'s start by filling out the form below.',
      'es': 'Comencemos rellenando el formulario que aparece a continuación.',
    },
    'ir5mox97': {
      'pt': 'Email',
      'en': 'E-mail',
      'es': 'Correo electrónico',
    },
    'yxqgddp7': {
      'pt': 'Senha',
      'en': 'Password',
      'es': 'Contraseña',
    },
    '1yr3pxl1': {
      'pt': 'Entrar',
      'en': 'To enter',
      'es': 'Para entrar',
    },
    'ehq3fwfb': {
      'pt': 'Esqueceu sua senha',
      'en': 'Forgot your password?',
      'es': '¿Olvidaste tu contraseña?',
    },
    'vkgo3rhb': {
      'pt': 'Não tem uma conta? Cadastre-se',
      'en': 'Forgot your password?',
      'es': '¿Olvidaste tu contraseña?',
    },
    'kez907uq': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '3gxop68z': {
      'pt': 'Digite um email válido',
      'en': 'Enter a valid email address',
      'es': 'Introduzca una dirección de correo electrónico válida',
    },
    'yflkb6m5': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'xqqttvyn': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    't85pbhqi': {
      'pt': 'Número mínimo de caracteres é 6!',
      'en': 'Minimum number of characters is 6!',
      'es': '¡El número mínimo de caracteres es 6!',
    },
    'zgjukobp': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'xysn8v67': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_03_04_linhas_principais_listas
  {
    'swzynn3i': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    '828jd8yx': {
      'pt': 'Perdas Total (mca)',
      'en': 'Total Losses (mca)',
      'es': 'Pérdidas totales (mca)',
    },
    'kduy94pl': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'guml548l': {
      'pt': 'Comprimento  (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    'bzshhmf3': {
      'pt': 'Quant. Trechos',
      'en': 'Qty. Excerpts',
      'es': 'Cantidad. Extractos',
    },
    '1hlyr8h9': {
      'pt':
          'ATENÇÃO! Dados foram alterados, vá na página Altura Manométrica para atualizar o cálculo.',
      'en':
          'ATTENTION! Data has been changed, go to the Manometric Height page to update the calculation.',
      'es':
          '¡ATENCIÓN! Los datos han cambiado, vaya a la página de encabezado para actualizar el cálculo.',
    },
    'hau62t7w': {
      'pt': 'Nova Linha Principal',
      'en': 'New Main Line',
      'es': 'Nueva línea principal',
    },
    'zf6rcvhu': {
      'pt': 'Seguir',
      'en': 'Follow',
      'es': 'Seguir',
    },
    '5fgl7j36': {
      'pt': 'Linhas Principais',
      'en': 'Main Lines',
      'es': 'Líneas principales',
    },
    '6yq7pr6f': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_relatorio
  {
    'pqh0zc0i': {
      'pt': 'Dados do Cliente',
      'en': 'Customer Data',
      'es': 'Datos del cliente',
    },
    'z27vfu3g': {
      'pt': 'Proprietário',
      'en': 'Owner',
      'es': 'Dueño',
    },
    '0r2pj36b': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'gn05xurm': {
      'pt': 'Município',
      'en': 'Municipality',
      'es': 'Municipio',
    },
    'vsbc0pc4': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '7hba10et': {
      'pt': 'Fazenda',
      'en': 'Farm',
      'es': 'Granja',
    },
    'lvbwehnl': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'l61rudfq': {
      'pt': 'Telefone',
      'en': 'Telephone',
      'es': 'Teléfono',
    },
    'pn1pl0tr': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '35am8kt2': {
      'pt': 'Cultura',
      'en': 'Culture',
      'es': 'Cultura',
    },
    'f18njfbx': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '27eoj6lv': {
      'pt': 'Sistema de Irrigação',
      'en': 'Irrigation System',
      'es': 'Sistema de riego',
    },
    '0jktjzzz': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'w3j1smop': {
      'pt': 'Dados do Projeto',
      'en': 'Project Data',
      'es': 'Datos del proyecto',
    },
    '00zqpit9': {
      'pt': 'Área Sombreada (adimensional)',
      'en': 'Shaded Area (dimensionless)',
      'es': 'Área sombreada (adimensional)',
    },
    '0l91tc3m': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ffk3fa1r': {
      'pt': 'Percentual de Silte (%)',
      'en': 'Silt Percentage (%)',
      'es': 'Porcentaje de sedimentos (%)',
    },
    'envk6ex8': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '2vv0sx86': {
      'pt': 'Percentual de Argila (%)',
      'en': 'Clay Percentage (%)',
      'es': 'Porcentaje de arcilla (%)',
    },
    'e7wtw6i8': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '51uowbsa': {
      'pt': 'Espaço entre Plantas (m)',
      'en': 'Space between plants (m)',
      'es': 'Espacio entre plantas (m)',
    },
    'k0hwa9k9': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'am9evotn': {
      'pt': 'Espaço entre Linha de Plantas (m)',
      'en': 'Space between Plant Rows (m)',
      'es': 'Espacio entre hileras de plantas (m)',
    },
    '7j1oyjvm': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'qqb748cl': {
      'pt': 'Fator de Cobertura',
      'en': 'Coverage Factor',
      'es': 'Factor de cobertura',
    },
    'wbze7acn': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '1ekqiw7f': {
      'pt': 'Capacidade de Campo (%)',
      'en': 'Field Capacity (%)',
      'es': 'Capacidad de campo (%)',
    },
    '8op5hk44': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'mrwpsh0l': {
      'pt': 'Ponto de Murcha Permanente (%)',
      'en': 'Permanent Wilting Point (%)',
      'es': 'Punto de marchitez permanente (%)',
    },
    '6hoxqy0s': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'wdgvg3h7': {
      'pt': 'Profundidade Efetiva (cm)',
      'en': 'Effective Depth (cm)',
      'es': 'Profundidad efectiva (cm)',
    },
    'xntkpx1k': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'v5dzbgex': {
      'pt': 'Fator de Disponibilidade de Água',
      'en': 'Water Availability Factor',
      'es': 'Factor de disponibilidad de agua',
    },
    'v4g40tym': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'rz3qj8fz': {
      'pt': 'Densidade do Solo (g/cm³)',
      'en': 'Soil Density (g/cm³)',
      'es': 'Densidad del suelo (g/cm³)',
    },
    'h3xp9yf5': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'jzgkk84p': {
      'pt': 'Capacidade Real de Água (mm)',
      'en': 'Real Water Capacity (mm)',
      'es': 'Capacidad real de agua (mm)',
    },
    '70cpgqw8': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'wvwcoppl': {
      'pt': 'Evapotranspiração de Referência (mm)',
      'en': 'Reference Evapotranspiration (mm)',
      'es': 'Evapotranspiración de referencia (mm)',
    },
    '7f0d14xk': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '73ewa0v2': {
      'pt': 'Coeficiente da Cultura',
      'en': 'Culture Coefficient',
      'es': 'Coeficiente de cultura',
    },
    '9xioyw1x': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '5n13dsw0': {
      'pt': 'Evapotranpiração da Cultura (mm)',
      'en': 'Crop Evapotranspiration (mm)',
      'es': 'Evapotranspiración del cultivo (mm)',
    },
    'z2in8k7i': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'siwpasd6': {
      'pt': 'Lâmina Líquida (mm)',
      'en': 'Liquid Blade (mm)',
      'es': 'Cuchilla líquida (mm)',
    },
    'vcziqm2t': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'nbro59jg': {
      'pt': 'Eficiência de Irrigação (%)',
      'en': 'Irrigation Efficiency (%)',
      'es': 'Eficiencia de riego (%)',
    },
    'riorlkj5': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'bfopo93d': {
      'pt': 'Lâmina Bruta (mm)',
      'en': 'Raw Blade (mm)',
      'es': 'Hoja cruda (mm)',
    },
    'dthc6dco': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'pttz7gcr': {
      'pt': 'Turno de Rega (dias)',
      'en': 'Irrigation Shift (days)',
      'es': 'Turno de riego (días)',
    },
    'ilbyde39': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'lpt8r9u4': {
      'pt': 'Área Irrigada (ha)',
      'en': 'Irrigated Area (ha)',
      'es': 'Superficie regada (ha)',
    },
    '2xn88pkp': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '9egm6vnu': {
      'pt': 'Número de setores',
      'en': 'Number of sectors',
      'es': 'Número de sectores',
    },
    'wt98we3h': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'w6i6gd7i': {
      'pt': 'Funcionamento do Setor (h)',
      'en': 'Sector Operation (h)',
      'es': 'Operación del Sector (h)',
    },
    'nqlkmzih': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ftukx6k3': {
      'pt': 'Irrigação por Dia (h)',
      'en': 'Irrigation per Day (h)',
      'es': 'Riego por día (h)',
    },
    'gtz5kgxp': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ufhyga3z': {
      'pt': 'Aspersores por Setor',
      'en': 'Sprinklers by Sector',
      'es': 'Rociadores por Sector',
    },
    'ln2bag2r': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '1zth8g3j': {
      'pt': 'Aspersores na Área',
      'en': 'Sprinklers in the Area',
      'es': 'Rociadores en el área',
    },
    'zg9wqekq': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'n0rirdaq': {
      'pt': 'Espaçamento entre Aspersores (m)',
      'en': 'Sprinkler Spacing (m)',
      'es': 'Espaciamiento entre rociadores (m)',
    },
    'yh19u7zq': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'dx0newib': {
      'pt': 'Espaçamento entre Linhas (m)',
      'en': 'Line Spacing (m)',
      'es': 'Espacio entre líneas (m)',
    },
    'hmtcjjid': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '2wochs0v': {
      'pt': 'Características do Emissor',
      'en': 'Issuer Features',
      'es': 'Características del emisor',
    },
    'tki2z0n4': {
      'pt': 'Modelo do Emissor / Bocal',
      'en': 'Emitter/Nozzle Model',
      'es': 'Modelo de emisor/boquilla',
    },
    'i1z4oo7v': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'mnokrri3': {
      'pt': 'Pressão do Emissor (mca)',
      'en': 'Emitter Pressure (mca)',
      'es': 'Presión del emisor (mca)',
    },
    'eluz703i': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '1tpiwh9v': {
      'pt': 'Vazão do Emissor (L/h)',
      'en': 'Emitter Flow Rate (L/h)',
      'es': 'Caudal del emisor (L/h)',
    },
    's6ek7oqv': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'c87zm83i': {
      'pt': 'Altura Manométrica',
      'en': 'Manometric Height',
      'es': 'Altura manométrica',
    },
    'uzptu40h': {
      'pt': 'Perda de Carga na Sucção (mca)',
      'en': 'Suction Head Loss (mca)',
      'es': 'Pérdida de carga de succión (mca)',
    },
    'p1prorh7': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'wsjvj2al': {
      'pt': 'Perda de Carga no Recalque (mca)',
      'en': 'Pressure Loss in Discharge (mca)',
      'es': 'Pérdida de presión en la descarga (mca)',
    },
    'hjmkbui9': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'dc8kzltc': {
      'pt': 'Perda de Carga no Filtro (mca)',
      'en': 'Filter Pressure Loss (mca)',
      'es': 'Pérdida de presión del filtro (mca)',
    },
    'srxmkp40': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'rahym6jv': {
      'pt': 'Perda de Carga na Principal (mca)',
      'en': 'Main Load Loss (mca)',
      'es': 'Pérdida de carga principal (mca)',
    },
    'bhhxbys7': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ro6kv6ba': {
      'pt': 'Perda de Carga nas Válvulas (mca)',
      'en': 'Valve Pressure Loss (mca)',
      'es': 'Pérdida de presión de la válvula (mca)',
    },
    'l8xjirgy': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '7d837t6p': {
      'pt': 'Altura do Emissor (m)',
      'en': 'Emitter Height (m)',
      'es': 'Altura del emisor (m)',
    },
    '7erj6fej': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '240w208q': {
      'pt': 'Pressão de Entrada no Início das Laterais (mca)',
      'en': 'Inlet Pressure at Start of Laterals (mca)',
      'es': 'Presión de entrada al inicio de los laterales (mca)',
    },
    'pwtcu725': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'tkj4gbax': {
      'pt': 'Perdas Diversas (mca)',
      'en': 'Miscellaneous Losses (mca)',
      'es': 'Pérdidas varias (mca)',
    },
    'qsm3x8a1': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ph4s6x7e': {
      'pt': 'Altura Manométrica (mca)',
      'en': 'Manometric Height (mca)',
      'es': 'Altura manométrica (mca)',
    },
    's0krtpsp': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'rdp3vwol': {
      'pt': 'Marca',
      'en': 'Mark',
      'es': 'Marca',
    },
    'l1aek9mc': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '1zvjpin5': {
      'pt': 'Modelo',
      'en': 'Model',
      'es': 'Modelo',
    },
    'jma2rpg5': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'toab57ac': {
      'pt': 'Número de Estágio',
      'en': 'Internship Number',
      'es': 'Número de pasantía',
    },
    'c7a8waom': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'y78pkkf6': {
      'pt': 'Diâmetro do Rotor (mm)',
      'en': 'Rotor Diameter (mm)',
      'es': 'Diámetro del rotor (mm)',
    },
    'ngm87skw': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '1wk1nzds': {
      'pt': 'Rotação (rpm)',
      'en': 'Rotation (rpm)',
      'es': 'Rotación (rpm)',
    },
    'u89frr33': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'mbnhv30s': {
      'pt': 'Rendimento (%)',
      'en': 'Performance (%)',
      'es': 'Actuación (%)',
    },
    'pipmda8j': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '3nv3md1w': {
      'pt': 'Vazão da Bomba (m³/h)',
      'en': 'Pump Flow Rate (m³/h)',
      'es': 'Caudal de la bomba (m³/h)',
    },
    'fw2815tf': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'vi9oycsj': {
      'pt': 'Pressão Prevista (mca)',
      'en': 'Predicted Pressure (mca)',
      'es': 'Presión prevista (mca)',
    },
    'w0vqvihp': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '5byzfvg8': {
      'pt': 'Folga de Pressão (mca)',
      'en': 'Pressure Clearance (mca)',
      'es': 'Holgura de presión (mca)',
    },
    'ws2vcsrj': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '712lylx6': {
      'pt': 'Potencia na Bomba (cv)',
      'en': 'Pump Power (hp)',
      'es': 'Potencia de la bomba (HP)',
    },
    'ifxk7ex5': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '7wtadf14': {
      'pt': 'Potência no Motor (cv)',
      'en': 'Engine Power (hp)',
      'es': 'Potencia del motor (CV)',
    },
    'qvmo4c6w': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'p5rl8to7': {
      'pt': 'Potência Comercial (cv)',
      'en': 'Commercial Power (hp)',
      'es': 'Potencia comercial (HP)',
    },
    'pl4r2f9l': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '3mrerq6x': {
      'pt': 'Características da Bomba 2',
      'en': 'Pump Features 2',
      'es': 'Características de la bomba 2',
    },
    '0ehmm6kn': {
      'pt': 'Marca',
      'en': 'Mark',
      'es': 'Marca',
    },
    'rdd8sk09': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'wn5xz8uf': {
      'pt': 'Modelo',
      'en': 'Model',
      'es': 'Modelo',
    },
    'cmniby9f': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'qsq6rfz2': {
      'pt': 'Número de Estágio',
      'en': 'Internship Number',
      'es': 'Número de pasantía',
    },
    'm93bkzzr': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    't0yx5p04': {
      'pt': 'Diâmetro do Rotor (mm)',
      'en': 'Rotor Diameter (mm)',
      'es': 'Diámetro del rotor (mm)',
    },
    'mwuokm50': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ehhrb90e': {
      'pt': 'Rotação (rpm)',
      'en': 'Rotation (rpm)',
      'es': 'Rotación (rpm)',
    },
    'mzic447j': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'qrkuchu4': {
      'pt': 'Rendimento (%)',
      'en': 'Performance (%)',
      'es': 'Actuación (%)',
    },
    'k9d8xdu6': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ax66avuj': {
      'pt': 'Vazão da Bomba (m³/h)',
      'en': 'Pump Flow Rate (m³/h)',
      'es': 'Caudal de la bomba (m³/h)',
    },
    'l5zki06v': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '2h7fkff9': {
      'pt': 'Pressão Prevista (mca)',
      'en': 'Predicted Pressure (mca)',
      'es': 'Presión prevista (mca)',
    },
    '9ggre5nq': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'gv3yr0m8': {
      'pt': 'Folga de Pressão (mca)',
      'en': 'Pressure Clearance (mca)',
      'es': 'Holgura de presión (mca)',
    },
    'h52fhhgp': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'cgn2zils': {
      'pt': 'Potencia na Bomba (cv)',
      'en': 'Pump Power (hp)',
      'es': 'Potencia de la bomba (HP)',
    },
    '72ufppwb': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'p7p2q144': {
      'pt': 'Potência no Motor (cv)',
      'en': 'Engine Power (hp)',
      'es': 'Potencia del motor (CV)',
    },
    '9e24lq0b': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'swl1vaxs': {
      'pt': 'Potência Comercial (cv)',
      'en': 'Commercial Power (hp)',
      'es': 'Potencia comercial (HP)',
    },
    'gyiemvu0': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'raibxte1': {
      'pt': 'Marca',
      'en': 'Mark',
      'es': 'Marca',
    },
    'w4iuw49k': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '31ms48eu': {
      'pt': 'Modelo',
      'en': 'Model',
      'es': 'Modelo',
    },
    '978v478i': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ttpoiglp': {
      'pt': 'Número de Estágio',
      'en': 'Internship Number',
      'es': 'Número de pasantía',
    },
    '8c8e1nsk': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'rtrqhp0x': {
      'pt': 'Diâmetro do Rotor (mm)',
      'en': 'Rotor Diameter (mm)',
      'es': 'Diámetro del rotor (mm)',
    },
    'zq8ymd4o': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'xun76i9c': {
      'pt': 'Rotação (rpm)',
      'en': 'Rotation (rpm)',
      'es': 'Rotación (rpm)',
    },
    '9iiz5y0m': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'cztfylwb': {
      'pt': 'Rendimento (%)',
      'en': 'Performance (%)',
      'es': 'Actuación (%)',
    },
    'gllafj3d': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'y8x6l36d': {
      'pt': 'Vazão da Bomba (m³/h)',
      'en': 'Pump Flow Rate (m³/h)',
      'es': 'Caudal de la bomba (m³/h)',
    },
    'f7ryo60z': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'abwqy2kp': {
      'pt': 'Pressão Prevista (mca)',
      'en': 'Predicted Pressure (mca)',
      'es': 'Presión prevista (mca)',
    },
    '1p8vqck5': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ceyzchka': {
      'pt': 'Folga de Pressão (mca)',
      'en': 'Pressure Clearance (mca)',
      'es': 'Holgura de presión (mca)',
    },
    'kkms4yf0': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '05n97xxp': {
      'pt': 'Potencia na Bomba (cv)',
      'en': 'Pump Power (hp)',
      'es': 'Potencia de la bomba (HP)',
    },
    'popa4tvl': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '4tqjl4u0': {
      'pt': 'Potência no Motor (cv)',
      'en': 'Engine Power (hp)',
      'es': 'Potencia del motor (CV)',
    },
    'd0oxg71g': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'go8jnt5p': {
      'pt': 'Potência Comercial (cv)',
      'en': 'Commercial Power (hp)',
      'es': 'Potencia comercial (HP)',
    },
    '7hvd31iq': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'oeymhtky': {
      'pt': 'Características da Bomba 4',
      'en': 'Pump Features 4',
      'es': 'Características de la bomba 4',
    },
    '6e0m060j': {
      'pt': 'Marca',
      'en': 'Mark',
      'es': 'Marca',
    },
    '8nge5i6p': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'c5s4xxe3': {
      'pt': 'Modelo',
      'en': 'Model',
      'es': 'Modelo',
    },
    '31z5x00n': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'reluh9wr': {
      'pt': 'Número de Estágio',
      'en': 'Internship Number',
      'es': 'Número de pasantía',
    },
    'rsz2wgv3': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'lttugwwb': {
      'pt': 'Diâmetro do Rotor (mm)',
      'en': 'Rotor Diameter (mm)',
      'es': 'Diámetro del rotor (mm)',
    },
    'bazf2yil': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'i8669ukc': {
      'pt': 'Rotação (rpm)',
      'en': 'Rotation (rpm)',
      'es': 'Rotación (rpm)',
    },
    'rw412kpi': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'dvbz6b6x': {
      'pt': 'Rendimento (%)',
      'en': 'Performance (%)',
      'es': 'Actuación (%)',
    },
    'adfegdka': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'xn1i8g7g': {
      'pt': 'Vazão da Bomba (m³/h)',
      'en': 'Pump Flow Rate (m³/h)',
      'es': 'Caudal de la bomba (m³/h)',
    },
    '3wtjlbl1': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ni416q4p': {
      'pt': 'Pressão Prevista (mca)',
      'en': 'Predicted Pressure (mca)',
      'es': 'Presión prevista (mca)',
    },
    '3p4vfnig': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '58i5h8hj': {
      'pt': 'Folga de Pressão (mca)',
      'en': 'Pressure Clearance (mca)',
      'es': 'Holgura de presión (mca)',
    },
    '0rkkqvqt': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'zmbvfovr': {
      'pt': 'Potencia na Bomba (cv)',
      'en': 'Pump Power (hp)',
      'es': 'Potencia de la bomba (HP)',
    },
    'm141plnm': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'yqo6e0co': {
      'pt': 'Potência no Motor (cv)',
      'en': 'Engine Power (hp)',
      'es': 'Potencia del motor (CV)',
    },
    'surrka08': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '5wqo0o82': {
      'pt': 'Potência Comercial (cv)',
      'en': 'Commercial Power (hp)',
      'es': 'Potencia comercial (HP)',
    },
    '4cm5jbia': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'ypikkg9q': {
      'pt': 'NPSH no Bombeamento',
      'en': 'NPSH in Pumping',
      'es': 'NPSH en bombeo',
    },
    'q67a4lhd': {
      'pt': 'NPSH Disponível',
      'en': 'NPSH Available',
      'es': 'NPSH disponible',
    },
    'ssewv7ky': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '8z2uv68z': {
      'pt': 'NPSH Requerido',
      'en': 'NPSH Required',
      'es': 'Se requiere NPSH',
    },
    'w0151ovd': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    '8t2pel3l': {
      'pt': 'Condição de Funcionamento',
      'en': 'Operating Condition',
      'es': 'Condición de funcionamiento',
    },
    'axwwr57w': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'u4wy56r4': {
      'pt': 'Sucção e Recalque',
      'en': 'Suction and Discharge',
      'es': 'Succión y descarga',
    },
    'j5yb4y9v': {
      'pt': 'Tubulação de Sucção (mm)',
      'en': 'Suction Pipe (mm)',
      'es': 'Tubo de succión (mm)',
    },
    '0xusclpc': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'aolhrgwe': {
      'pt': 'Comprimento de Sucção (m)',
      'en': 'Suction Length (m)',
      'es': 'Longitud de succión (m)',
    },
    'xbdus94u': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'rw7anzh8': {
      'pt': 'Tubulação de Recalque (mm)',
      'en': 'Discharge piping (mm)',
      'es': 'Tubería de descarga (mm)',
    },
    'jky614g8': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'bl8kor2e': {
      'pt': 'Comprimento de Recalque (m)',
      'en': 'Discharge Length (m)',
      'es': 'Longitud de descarga (m)',
    },
    'qmtke9di': {
      'pt': 'TextField',
      'en': 'TextField',
      'es': 'Campo de texto',
    },
    'x5ljfuni': {
      'pt': 'Linha',
      'en': 'Line',
      'es': 'Línea',
    },
    'pwd8pe2q': {
      'pt': 'Diâmetro (mm)',
      'en': 'Diameter (mm)',
      'es': 'Diámetro (mm)',
    },
    'm5we66t9': {
      'pt': 'Comprimento (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    'wh05nhp1': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'tbf8d2yd': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    '9km03x9i': {
      'pt': 'Pressão Início (mca)',
      'en': 'Starting Pressure (mca)',
      'es': 'Presión de arranque (mca)',
    },
    'yrilmvml': {
      'pt': 'Distribuição',
      'en': 'Distribution',
      'es': 'Distribución',
    },
    'y161j9c2': {
      'pt': 'Diâmetro (mm)',
      'en': 'Diameter (mm)',
      'es': 'Diámetro (mm)',
    },
    'zn192a2u': {
      'pt': 'Comprimento (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    'x8f1m03l': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    '0t1hieyq': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    '3841eo2k': {
      'pt': 'Lateral',
      'en': 'Side',
      'es': 'Lado',
    },
    'rm28oxnj': {
      'pt': 'Pressão Entrada(mca)',
      'en': 'Inlet Pressure(mca)',
      'es': 'Presión de entrada (mca)',
    },
    '5den346b': {
      'pt': 'Pressão Fim(mca)',
      'en': 'End Pressure(mca)',
      'es': 'Presión final (mca)',
    },
    'f1o49vu7': {
      'pt': 'Variação Bloco(mca)',
      'en': 'Block Variation(mca)',
      'es': 'Variación de bloque (mca)',
    },
    'bjo3onnr': {
      'pt': 'Gerar Relatório',
      'en': 'Generate Report',
      'es': 'Generar informe',
    },
    '93kdcn1b': {
      'pt': 'Fechar',
      'en': 'To close',
      'es': 'Para cerrar',
    },
    'zhgmxgpp': {
      'pt': 'Resumo Geral',
      'en': 'General Summary',
      'es': 'Resumen general',
    },
    '4a6j83k7': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // RedefinirSenha
  {
    'd6g9rj8l': {
      'pt': 'Back',
      'en': 'Back',
      'es': 'Atrás',
    },
    'tzqeu4h9': {
      'pt': 'Esqueci a Senha',
      'en': 'Forgot Password',
      'es': 'Has olvidado tu contraseña',
    },
    '8endp258': {
      'pt':
          'Insira seu e-mail abaixo para receber um link para redefinir sua senha',
      'en': 'Enter your email below to receive a link to reset your password.',
      'es':
          'Ingrese su correo electrónico a continuación para recibir un enlace para restablecer su contraseña.',
    },
    '4i8ycghb': {
      'pt': 'Insira seu E-mail',
      'en': 'Enter your email',
      'es': 'Introduce tu correo electrónico',
    },
    'pmy0ycav': {
      'pt': 'Enviar Link',
      'en': 'Send Link',
      'es': 'Enviar enlace',
    },
    'n0tpo9nu': {
      'pt': 'Back',
      'en': 'Back',
      'es': 'Atrás',
    },
    'ljvq3d81': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_novaSenha
  {
    '74qg04s5': {
      'pt': 'Irrigação',
      'en': 'Irrigation',
      'es': 'Riego',
    },
    'lpkno0nz': {
      'pt': 'Nova Senha',
      'en': 'New Password',
      'es': 'Nueva contraseña',
    },
    'uiczfg0j': {
      'pt': 'Insira a nova senha ',
      'en': 'Enter new password',
      'es': 'Introduzca una nueva contraseña',
    },
    'f230wjjy': {
      'pt': 'Senha',
      'en': 'Password',
      'es': 'Contraseña',
    },
    'g17zdcqe': {
      'pt': 'Confirmar Senha',
      'en': 'Confirm Password',
      'es': 'confirmar Contraseña',
    },
    'v5zqe5sb': {
      'pt': 'Salvar',
      'en': 'Save',
      'es': 'Ahorrar',
    },
    'vxa8grkf': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'bzv52op3': {
      'pt': 'Digite um email válido!',
      'en': 'Enter a valid email!',
      'es': '¡Introduzca un correo electrónico válido!',
    },
    'nz1e0uwb': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'n68yddzf': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'n54ralrh': {
      'pt': 'Número mínimo de caracteres é 6!',
      'en': 'Minimum number of characters is 6!',
      'es': '¡El número mínimo de caracteres es 6!',
    },
    'g0y2q4vc': {
      'pt': 'As senhas não coincidem.',
      'en': 'Passwords do not match.',
      'es': 'Las contraseñas no coinciden.',
    },
    'yvi8o910': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'u1bckt1y': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '7o1cymlw': {
      'pt': 'Número mínimo de caracteres é 6!',
      'en': 'Minimum number of characters is 6!',
      'es': '¡El número mínimo de caracteres es 6!',
    },
    '3yzjr1n7': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'aywo1e99': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pg_usuario
  {
    'zs3sc0a4': {
      'pt': 'Configurações',
      'en': 'Settings',
      'es': 'Ajustes',
    },
    'ln3vmpfa': {
      'pt': 'Olá,',
      'en': 'Hello,',
      'es': 'Hola,',
    },
    'fry2st1c': {
      'pt': 'Mudar para o Modo Escuro',
      'en': 'Switch to Dark Mode',
      'es': 'Cambiar al modo oscuro',
    },
    '6d99y3st': {
      'pt': 'Mudar para o Modo Claro',
      'en': 'Switch to Light Mode',
      'es': 'Cambiar al modo claro',
    },
    'ufy7knz7': {
      'pt': 'Linguagem',
      'en': 'Language',
      'es': 'Idioma',
    },
    '3chqnrkz': {
      'pt': 'Plano atual',
      'en': '',
      'es': '',
    },
    '8buk9yct': {
      'pt': 'Plano',
      'en': '',
      'es': '',
    },
    'bcnrkq6h': {
      'pt': 'Pagar',
      'en': '',
      'es': '',
    },
    'erianv68': {
      'pt': 'Configurar Assinatura',
      'en': '',
      'es': '',
    },
    '1u5wjuv9': {
      'pt': 'Sair',
      'en': 'To go out',
      'es': 'Salir',
    },
    '1uneoz8g': {
      'pt': '__',
      'en': '__',
      'es': '__',
    },
  },
  // pg_admin
  {
    'sis7i801': {
      'pt': 'Admin',
      'en': 'Projects',
      'es': 'Proyectos',
    },
    's0616h6o': {
      'pt': 'Clientes',
      'en': '',
      'es': '',
    },
    '67wjmfh2': {
      'pt': 'Planos',
      'en': '',
      'es': '',
    },
    'pbse5ia7': {
      'pt': 'Histórico Pagamentos',
      'en': '',
      'es': '',
    },
    'ipnkg4v3': {
      'pt': 'Usuários',
      'en': '',
      'es': '',
    },
    'nghhgvon': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // DELETEpg_verificar_tel
  {
    'ngp1wsr2': {
      'pt': 'Verifique seu telefone',
      'en': '',
      'es': '',
    },
    'hpfxjdrh': {
      'pt':
          'Por favor, verifique a sua caixa de entrada de SMS e insira o código de verificação enviado para o seu número de telefone.',
      'en': '',
      'es': '',
    },
    'hkexfbr1': {
      'pt': 'Confirmar',
      'en': '',
      'es': '',
    },
    '9avfgf7b': {
      'pt': 'Não recebeu a mensagem?',
      'en': '',
      'es': '',
    },
    'cbrd1lup': {
      'pt': 'Reenviar Código',
      'en': '',
      'es': '',
    },
    '2zz6h8q6': {
      'pt': 'Home',
      'en': 'Home',
      'es': 'Hogar',
    },
  },
  // pgLangingPage
  {
    'mtejjvh0': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // pgPdfRelatorio
  {
    '11z1t7at': {
      'pt': 'Relatório',
      'en': '',
      'es': '',
    },
    'iq7aahr4': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // pg_pagamentos
  {
    'vq6vs0cn': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // pgPdftermo
  {
    'n7w78xln': {
      'pt': 'Termo de Uso',
      'en': '',
      'es': '',
    },
    'sc55s0kj': {
      'pt': 'Home',
      'en': '',
      'es': '',
    },
  },
  // cp_add_trecho_linha_princ
  {
    '2e5gt58q': {
      'pt': 'Teste',
      'en': 'Test',
      'es': 'Prueba',
    },
    'mvybeh2h': {
      'pt': 'Número de Emissores',
      'en': 'Enter the Number of Issuers',
      'es': 'Introduzca el número de emisores',
    },
    '853vcw0j': {
      'pt': 'Diâmetro Recomendado',
      'en': 'Recommended Diameter',
      'es': 'Diámetro recomendado',
    },
    'rdeo4rvw': {
      'pt': 'Selecione o Material',
      'en': 'Select Material',
      'es': 'Seleccionar material',
    },
    'g5bgdoch': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    's3dhkjop': {
      'pt': 'Irriga',
      'en': 'irrigates',
      'es': 'irrigar',
    },
    'hdwjqda8': {
      'pt': 'Defofo',
      'en': 'Defofo',
      'es': 'Defofo',
    },
    'g3aik00e': {
      'pt': 'Biax',
      'en': 'Biax',
      'es': 'Biax',
    },
    'w80j3slj': {
      'pt': 'Selecione o Diâmetro da Linha Principal',
      'en': 'Select Main Line Diameter',
      'es': 'Seleccionar el diámetro de la línea principal',
    },
    'z2dcjbgm': {
      'pt': 'Pesquisar',
      'en': '',
      'es': '',
    },
    '2o5kf07s': {
      'pt': 'Tubo de 25 mm',
      'en': '25mm tube',
      'es': 'tubo de 25 mm',
    },
    '1dpq56mx': {
      'pt': 'Tubo de 32 mm',
      'en': '32mm tube',
      'es': 'tubo de 32 mm',
    },
    'ygmkhkig': {
      'pt': 'Tubo de 35 mm',
      'en': '35mm tube',
      'es': 'tubo de 35 mm',
    },
    'fnloew69': {
      'pt': 'Tubo de 50 mm',
      'en': '50mm tube',
      'es': 'tubo de 50 mm',
    },
    '7802m1ao': {
      'pt': 'Tubo de 75 mm',
      'en': '75mm tube',
      'es': 'tubo de 75 mm',
    },
    'evlrrc7r': {
      'pt': 'Tubo de 100 mm',
      'en': '100mm tube',
      'es': 'tubo de 100 mm',
    },
    'fok5cl9d': {
      'pt': 'Tubo de 125 mm',
      'en': '125mm tube',
      'es': 'tubo de 125 mm',
    },
    'acwvzoxr': {
      'pt': 'Tubo de 150 mm',
      'en': '150mm tube',
      'es': 'tubo de 150 mm',
    },
    'x8ibp4x0': {
      'pt': 'Tubo de 200 mm',
      'en': '200mm tube',
      'es': 'tubo de 200 mm',
    },
    'y6dt5wtr': {
      'pt': 'Tubo de 250 mm',
      'en': '250mm tube',
      'es': 'Tubo de 250 mm',
    },
    '7g0by0f9': {
      'pt': 'Tubo de 300 mm',
      'en': '300mm tube',
      'es': 'tubo de 300 mm',
    },
    '6odle4kl': {
      'pt': 'Tubo de 350 mm',
      'en': '350mm tube',
      'es': 'tubo de 350 mm',
    },
    'kd0qhev0': {
      'pt': 'Tubo de 400 mm',
      'en': '400mm tube',
      'es': 'Tubo de 400 mm',
    },
    '09gff9ps': {
      'pt': 'Selecione o PN',
      'en': 'Select PN',
      'es': 'Seleccione PN',
    },
    'azgo75sq': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    '6bi3fjeo': {
      'pt': 'PN 40',
      'en': 'PN 40',
      'es': 'PN 40',
    },
    '1csfcppr': {
      'pt': 'PN 60',
      'en': 'PN 60',
      'es': 'PN 60',
    },
    'k4s8j7s5': {
      'pt': 'PN 80',
      'en': 'PN 80',
      'es': 'PN 80',
    },
    '2kuwlgdt': {
      'pt': 'PN 125',
      'en': 'PN 125',
      'es': 'PN 125',
    },
    '78nfm96n': {
      'pt': 'PN 145',
      'en': 'PN 145',
      'es': 'PN 145',
    },
    '1soildr3': {
      'pt': 'PN 180',
      'en': 'PN 180',
      'es': 'PN 180',
    },
    'c29isqrv': {
      'pt': 'Diâmetro Interno  (mm)',
      'en': 'Inner Diameter (mm)',
      'es': 'Diámetro interior (mm)',
    },
    'vu0qtxpb': {
      'pt': 'Comprimento (m)',
      'en': 'Enter Length (m)',
      'es': 'Introduzca la longitud (m)',
    },
    'ombrylwn': {
      'pt': 'Desnível (m)',
      'en': 'Enter the Difference in Level (m)',
      'es': 'Introduzca la diferencia de nivel (m)',
    },
    'huyltw5g': {
      'pt': 'Pré-visualizar cálculo',
      'en': 'Preview calculation',
      'es': 'Cálculo de vista previa',
    },
    'ovk3x9pn': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'ryd0ojwc': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'iqahtuxk': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'mpquvly7': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'poefbzvx': {
      'pt': 'Selecione uma combinação válida.',
      'en': 'Please select a valid combination.',
      'es': 'Seleccione una combinación válida.',
    },
    '0o78jyff': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    's5gwrdb8': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'mklchrmd': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'nc0s9lyw': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '8891drdu': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'l9uq9as5': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'bxu5p9bv': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
  },
  // cp_aguarde
  {
    'tljeb7eo': {
      'pt': 'Aguarde...',
      'en': 'Wait...',
      'es': 'Esperar...',
    },
  },
  // cp_linha_principal_trechos
  {
    'voix44sc': {
      'pt': 'Linha',
      'en': 'Line',
      'es': 'Línea',
    },
    'p7qa7b9c': {
      'pt': 'Diâmetro (mm)',
      'en': 'Diameter (mm)',
      'es': 'Diámetro (mm)',
    },
    'eyk7406i': {
      'pt': 'Comprimento (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    'lpqz8gey': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'mcapt1el': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'mj4alnhb': {
      'pt': 'Pressão Início (mca)',
      'en': 'Starting Pressure (mca)',
      'es': 'Presión de arranque (mca)',
    },
    'ptukwvwn': {
      'pt': '* Trecho 1 é o mais próximo do emissor.',
      'en': '* Section 1 is closest to the issuer.',
      'es': '*La sección 1 es la más cercana al emisor.',
    },
    'mczl3l9n': {
      'pt': 'Novo Trecho',
      'en': 'New Excerpt',
      'es': 'Nuevo extracto',
    },
  },
  // cp_add_linha_distribuicao
  {
    'zs0v4iow': {
      'pt': 'teste',
      'en': 'test',
      'es': 'prueba',
    },
    '0p2ite7p': {
      'pt': 'Digite o Número de Emissores',
      'en': 'Enter the Number of Issuers',
      'es': 'Introduzca el número de emisores',
    },
    'uvfdvx7y': {
      'pt': 'Diâmetro Recomendado',
      'en': 'Recommended Diameter',
      'es': 'Diámetro recomendado',
    },
    '910h5sni': {
      'pt': 'Selecione o Diâmetro da Distribuição',
      'en': 'Select Distribution Diameter',
      'es': 'Seleccionar diámetro de distribución',
    },
    'ei70z18a': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    'rmw4q1it': {
      'pt': 'Tubo de 25 mm',
      'en': '25mm tube',
      'es': 'tubo de 25 mm',
    },
    '1pbx3p6o': {
      'pt': 'Tubo de 32 mm',
      'en': '32mm tube',
      'es': 'tubo de 32 mm',
    },
    'zoyza0pc': {
      'pt': 'Tubo de 35 mm',
      'en': '35mm tube',
      'es': 'tubo de 35 mm',
    },
    'vbmu5mya': {
      'pt': 'Tubo de 50 mm',
      'en': '50mm tube',
      'es': 'tubo de 50 mm',
    },
    'kmnhk6mc': {
      'pt': 'Tubo de 75 mm',
      'en': '75mm tube',
      'es': 'tubo de 75 mm',
    },
    '03vw5cc3': {
      'pt': 'Tubo de 100 mm',
      'en': '100mm tube',
      'es': 'tubo de 100 mm',
    },
    'av09xucl': {
      'pt': 'Tubo de 125 mm',
      'en': '125mm tube',
      'es': 'tubo de 125 mm',
    },
    '7yb0gfar': {
      'pt': 'Tubo de 150 mm',
      'en': '150mm tube',
      'es': 'tubo de 150 mm',
    },
    'tk7kmkuo': {
      'pt': 'Selecione o PN do Tubo',
      'en': 'Select Pipe PN',
      'es': 'Seleccionar tubería PN',
    },
    'urrvsmxf': {
      'pt': 'Search...',
      'en': 'Search...',
      'es': 'Buscar...',
    },
    '6upta0o7': {
      'pt': 'PN 40',
      'en': 'PN 40',
      'es': 'PN 40',
    },
    'p9kbwb8a': {
      'pt': 'PN 60',
      'en': 'PN 60',
      'es': 'PN 60',
    },
    '7k2trsi9': {
      'pt': 'PN 80',
      'en': 'PN 80',
      'es': 'PN 80',
    },
    '3wftjlsk': {
      'pt': 'Diâmetro Interno',
      'en': 'Internal Diameter',
      'es': 'Diámetro interno',
    },
    '1935o3n6': {
      'pt': 'Digite o Comprimento do Trecho (m)',
      'en': 'Enter the Length of the Section (m)',
      'es': 'Introduzca la longitud de la sección (m)',
    },
    'grxl3l5y': {
      'pt': 'Digite o Desnível (m)',
      'en': 'Enter the Difference in Level (m)',
      'es': 'Introduzca la diferencia de nivel (m)',
    },
    'i1g6699y': {
      'pt': 'Pré-visualizar cálculo',
      'en': 'Preview calculation',
      'es': 'Cálculo de vista previa',
    },
    'ihqe5znc': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'zqkbzxzd': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ch59y5f8': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'turc5s3g': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'nma2c2pr': {
      'pt': 'Selecione uma combinação válida.',
      'en': 'Please select a valid combination.',
      'es': 'Seleccione una combinación válida.',
    },
    'fxk1ddyl': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '08c65l5c': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'mmxesn86': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'zw22eonu': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '1sxrmv9f': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '22g5rhej': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'y9pfyxik': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
  },
  // cp_calcular_lamina_liquida
  {
    'y02hmfvm': {
      'pt': 'Calcular Lâmina Líquida',
      'en': 'Calculate Net Blade',
      'es': 'Calcular la hoja neta',
    },
    'n9yn8upl': {
      'pt': 'Teste',
      'en': 'Test',
      'es': 'Prueba',
    },
    'up1h7i83': {
      'pt': 'Percentual de Silte (%)',
      'en': 'Enter Silt Percentage (%)',
      'es': 'Introduzca el porcentaje de sedimentos (%)',
    },
    '0bk3jqyl': {
      'pt': 'Percentual de Argila (%)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    '3jddkagx': {
      'pt': 'Calcular CC e PMP',
      'en': 'Calculate CC and PMP',
      'es': 'Calcular CC y PMP',
    },
    '1su5je58': {
      'pt': 'Capacidade de Campo (%)',
      'en': 'Field Capacity (%)',
      'es': 'Capacidad de campo (%)',
    },
    'deutskx9': {
      'pt': 'Ponto de Murcha Permanente (%)',
      'en': 'Permanent Wilting Point (%)',
      'es': 'Punto de marchitez permanente (%)',
    },
    'vblucuty': {
      'pt': 'Profundidade Efetiva (cm)',
      'en': 'Effective Depth (cm)',
      'es': 'Profundidad efectiva (cm)',
    },
    'lttspyjc': {
      'pt': 'Fator de Disponibilidade de Água no Solo',
      'en': 'Enter the Soil Water Availability Factor',
      'es': 'Introduzca el factor de disponibilidad de agua del suelo',
    },
    'd7yf5y7e': {
      'pt': 'Densidade do Solo (g/cm³)',
      'en': 'Enter Soil Density (g/cm³)',
      'es': 'Ingrese la densidad del suelo (g/cm³)',
    },
    '6pjj6tuw': {
      'pt': 'Evapotranspiração de Referência (mm)',
      'en': 'Enter Reference Evapotranspiration (mm)',
      'es': 'Introduzca la evapotranspiración de referencia (mm)',
    },
    'l15sjecy': {
      'pt': 'Coeficiente da Cultura',
      'en': 'Enter Crop Coefficient',
      'es': 'Introduzca el coeficiente de cultivo',
    },
    'z610hgk2': {
      'pt': 'Calcular Lâmina Líquida',
      'en': 'Calculate Net Blade',
      'es': 'Calcular la hoja neta',
    },
    'ez5yedog': {
      'pt': 'Capacidade Real de Água (mm)',
      'en': 'Real Water Capacity (mm)',
      'es': 'Capacidad real de agua (mm)',
    },
    'ggx528cz': {
      'pt': 'Etc (mm)',
      'en': 'Etc (mm)',
      'es': 'Etc. (mm)',
    },
    '3zfhy2dz': {
      'pt': 'Turno de Rega Calculado (dias)',
      'en': 'Calculated Irrigation Shift (days)',
      'es': 'Turno de riego calculado (días)',
    },
    'rmsoxo3s': {
      'pt': 'Edite Turno de Rega (dias)',
      'en': 'Edit Watering Shift (days)',
      'es': 'Editar Turno de Riego (días)',
    },
    'vs2z1r55': {
      'pt': 'Lâmina Líquida (mm)',
      'en': 'Liquid Blade (mm)',
      'es': 'Cuchilla líquida (mm)',
    },
    '6r9ea2de': {
      'pt': 'Salvar Valor',
      'en': 'Save Value',
      'es': 'Ahorrar valor',
    },
    'wlyh4ojd': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'em0s4j2d': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '11tj48ed': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'px1rgeoa': {
      'pt': 'Digite o Percentual de Argila (%) is required',
      'en': 'Enter Clay Percentage (%) is required',
      'es': 'Ingrese el porcentaje de arcilla (%) es obligatorio',
    },
    'fwg9dkpi': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ne3b30s1': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'fgfk4lpl': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'h1yjhjci': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'afyoh2yk': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'otj2bybt': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'fwi943zc': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'syus111x': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '32b3k67b': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'yzc8dsx7': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'enixgrpp': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '4lrleex5': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'c83gpt7u': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'b0di7ot4': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '0u2zqolg': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'nn5jg11h': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'h511l66z': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '85rinvmy': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'i75qqmx1': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
  },
  // cp_modelo
  {
    'cl0yfnj2': {
      'pt': 'Titulo',
      'en': 'Title',
      'es': 'Título',
    },
  },
  // cp_05_02_setores_listas
  {
    'bqm57baw': {
      'pt': 'Setores',
      'en': 'Sectors',
      'es': 'Sectores',
    },
    'o4ublra6': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    '29yhj93q': {
      'pt': 'Variação Setor (mca)',
      'en': 'Sector Variation (mca)',
      'es': 'Variación del sector (mca)',
    },
    'u8z4n3yj': {
      'pt': 'Quant. Blocos',
      'en': 'Quantity of Blocks',
      'es': 'Cantidad. Bloques',
    },
    's4wnrqjw': {
      'pt': 'Novo Setor',
      'en': 'New Sector',
      'es': 'Nuevo Sector',
    },
    '49i1py5e': {
      'pt': 'Finalizar Projeto',
      'en': 'Finalize Project',
      'es': 'Finalizar proyecto',
    },
    'bmml0duq': {
      'pt': 'Seguir',
      'en': 'Follow',
      'es': 'Seguir',
    },
  },
  // cp_06_03_blocos_listas
  {
    'v4zxgb39': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    'nb7frfvx': {
      'pt': 'Pressão Entrada (mca)',
      'en': 'Inlet Pressure (mca)',
      'es': 'Presión de entrada (mca)',
    },
    'o413atcm': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    'cdge9ylv': {
      'pt': 'Variação Bloco (mca)',
      'en': 'Block Variation (mca)',
      'es': 'Variación de bloque (mca)',
    },
    '8qp60vxf': {
      'pt': 'Quantidade Trechos',
      'en': 'Quantity Excerpts',
      'es': 'Extractos de cantidad',
    },
    'dxevy3qy': {
      'pt': 'Novo Bloco',
      'en': 'New Block',
      'es': 'Nuevo bloque',
    },
  },
  // cp_linha_lateral_trecho_trecho
  {
    '58azbl1b': {
      'pt': 'Perda de Carga no Bloco',
      'en': 'Block Load Loss',
      'es': 'Pérdida de carga del bloque',
    },
    'clti775p': {
      'pt': 'Pressão de Entrada (mca)',
      'en': 'Inlet Pressure (mca)',
      'es': 'Presión de entrada (mca)',
    },
    'lsy30uk2': {
      'pt': 'Pressão Mínima (mca)',
      'en': 'Minimum Pressure (mca)',
      'es': 'Presión mínima (mca)',
    },
    'qqtbl2ob': {
      'pt': 'Pressão Máxima (mca)',
      'en': 'Maximum Pressure (mca)',
      'es': 'Presión máxima (mca)',
    },
    'j9j9xjqp': {
      'pt': 'Variação Máxima Permitida (mca)',
      'en': 'Maximum Allowable Variation (mca)',
      'es': 'Variación máxima permitida (mca)',
    },
    't49v7olc': {
      'pt': 'Pressão Média  do Emissor (mca)',
      'en': 'Mean Emitter Pressure (mca)',
      'es': 'Presión media del emisor (mca)',
    },
    'jlbz6ur8': {
      'pt': 'Vazão do Emissor (L/h)',
      'en': 'Emitter Flow Rate (L/h)',
      'es': 'Caudal del emisor (L/h)',
    },
    '1kn4pkvq': {
      'pt': 'Espaçamento entre Emissores (m)',
      'en': 'Emitter Spacing (m)',
      'es': 'Espaciado entre emisores (m)',
    },
    'q7odzerg': {
      'pt': 'Espaçamento entre Laterais (m)',
      'en': 'Spacing between Sides (m)',
      'es': 'Espaciado entre lados (m)',
    },
    'm4x1d00m': {
      'pt': 'Linha Lateral',
      'en': 'Side Line',
      'es': 'Línea lateral',
    },
    'zfxez2ao': {
      'pt': 'Linha',
      'en': 'Line',
      'es': 'Línea',
    },
    'hky65oe3': {
      'pt': 'Nº Emissor',
      'en': 'Issuer Number',
      'es': 'Número de emisor',
    },
    'yz2x8smx': {
      'pt': 'Diâmetro (mm)',
      'en': 'Diameter (mm)',
      'es': 'Diámetro (mm)',
    },
    'sqyu1qlk': {
      'pt': 'Comprimento (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    '0r57s3a9': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'pprp6098': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'zrmyy8vc': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    'tc03h6b6': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'yh81kioc': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'tkvlm7fb': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'ty8mjkke': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'sul7q71h': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'u4zgkt6p': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'boad5cdo': {
      'pt': 'Novo Trecho Lateral',
      'en': 'New Side Section',
      'es': 'Nueva sección lateral',
    },
    'qv1yrjrc': {
      'pt': 'Salvar  Bloco',
      'en': 'Save Block',
      'es': 'Guardar bloque',
    },
  },
  // cp_LinhaDistribuicao_asperssao
  {
    't6zwy3id': {
      'pt': 'teste',
      'en': 'test',
      'es': 'prueba',
    },
    '2elgvjh4': {
      'pt': 'Perda de Carga no Bloco',
      'en': 'Block Load Loss',
      'es': 'Pérdida de carga del bloque',
    },
    '801ihr19': {
      'pt': 'Pressão de Entrada (mca)',
      'en': 'Inlet Pressure (mca)',
      'es': 'Presión de entrada (mca)',
    },
    '1fglhv9e': {
      'pt': 'Pressão Mínima (mca)',
      'en': 'Minimum Pressure (mca)',
      'es': 'Presión mínima (mca)',
    },
    'pdaqqh5w': {
      'pt': 'Pressão Máxima (mca)',
      'en': 'Maximum Pressure (mca)',
      'es': 'Presión máxima (mca)',
    },
    'rnud1uwg': {
      'pt': 'Variação Máxima Permitida (mca)',
      'en': 'Maximum Allowable Variation (mca)',
      'es': 'Variación máxima permitida (mca)',
    },
    '8vly1ysn': {
      'pt': 'Espaçamento entre Laterais (m)',
      'en': 'Spacing between Sides (m)',
      'es': 'Espaciado entre lados (m)',
    },
    'e0kfx1da': {
      'pt': 'Espaçamento entre Emissores (m)',
      'en': 'Emitter Spacing (m)',
      'es': 'Espaciado entre emisores (m)',
    },
    'na8scqgz': {
      'pt': 'Vazão do Emissor (L/h)',
      'en': 'Emitter Flow Rate (L/h)',
      'es': 'Caudal del emisor (L/h)',
    },
    'yx3lzs0p': {
      'pt': 'Pressão Média  do Emissor (mca)',
      'en': 'Mean Emitter Pressure (mca)',
      'es': 'Presión media del emisor (mca)',
    },
    'xfin0mjt': {
      'pt': 'Linha Distribuição',
      'en': 'Distribution Line',
      'es': 'Línea de distribución',
    },
    'm79z5pht': {
      'pt': 'Linha',
      'en': 'Line',
      'es': 'Línea',
    },
    'a9xzgqhk': {
      'pt': 'Nº Aspersor',
      'en': 'Sprinkler No.',
      'es': 'Rociador No.',
    },
    'gc071g7p': {
      'pt': 'Diâmetro (mm)',
      'en': 'Diameter (mm)',
      'es': 'Diámetro (mm)',
    },
    '4q4jglzi': {
      'pt': 'Comprimento (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    'r0enplnd': {
      'pt': 'Desnível',
      'en': 'Unevenness',
      'es': 'Desnivel',
    },
    'fmqytzts': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'dlxocldl': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'egjicyn0': {
      'pt': 'Pressão  Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    'md09ym8n': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    's9o2iaet': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '0sncmqvw': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '9ll6w16d': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'lkk1c1dq': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '5ah5r4mk': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'xysec5wv': {
      'pt': 'Novo Trecho Distribuição',
      'en': 'New Section Distribution',
      'es': 'Nueva Distribución de la Sección',
    },
    '4500ihua': {
      'pt': 'Linha Lateral',
      'en': 'Side Line',
      'es': 'Línea lateral',
    },
    'dl9adw09': {
      'pt': 'Digite o Comprimento da Linha Lateral (m)',
      'en': 'Enter Sideline Length (m)',
      'es': 'Introduzca la longitud de la línea lateral (m)',
    },
    'vlmc9byv': {
      'pt': 'Digite o Desnível da Linha Lateral (m)',
      'en': 'Enter the Sideline Slope (m)',
      'es': 'Introduzca la pendiente lateral (m)',
    },
    '2jnkiboh': {
      'pt': 'Pré-Visualizar Cálculo da Lateral',
      'en': 'Preview Lateral Calculation',
      'es': 'Vista previa del cálculo lateral',
    },
    'elqlp5d4': {
      'pt': 'Comprimento 1 (m)',
      'en': 'Length 1 (m)',
      'es': 'Longitud 1 (m)',
    },
    '58ex5i02': {
      'pt': 'Comprimento 2 (m)',
      'en': 'Length 2 (m)',
      'es': 'Longitud 2 (m)',
    },
    'ibv9c8l2': {
      'pt': 'Tubo 1 (mm)',
      'en': 'Tube 1 (mm)',
      'es': 'Tubo 1 (mm)',
    },
    'dt4jmay4': {
      'pt': 'Tubo 2 (mm)',
      'en': 'Tube 2 (mm)',
      'es': 'Tubo 2 (mm)',
    },
    'nx45ane7': {
      'pt': 'Salvar  Bloco',
      'en': 'Save Block',
      'es': 'Guardar bloque',
    },
    'hxjrqr09': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'u35v9l5d': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'pm2wofx1': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'qnev0ker': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    '6wdiyy8a': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '1h74rvvp': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
  },
  // cp_linha_lateral_Localizada
  {
    '6qi24iwg': {
      'pt': 'Teste',
      'en': 'Test',
      'es': 'Prueba',
    },
    'bfe9ba68': {
      'pt': 'Perda de Carga no Bloco',
      'en': 'Block Load Loss',
      'es': 'Pérdida de carga del bloque',
    },
    '3el1gvu3': {
      'pt': 'Pressão de Entrada (mca)',
      'en': 'Inlet Pressure (mca)',
      'es': 'Presión de entrada (mca)',
    },
    '7t8syy7p': {
      'pt': 'Pressão Mínima (mca)',
      'en': 'Minimum Pressure (mca)',
      'es': 'Presión mínima (mca)',
    },
    'uov7mte4': {
      'pt': 'Pressão Máxima (mca)',
      'en': 'Maximum Pressure (mca)',
      'es': 'Presión máxima (mca)',
    },
    'ab31xroo': {
      'pt': 'Variação Máxima Permitida (mca)',
      'en': 'Maximum Allowable Variation (mca)',
      'es': 'Variación máxima permitida (mca)',
    },
    'neo3om3u': {
      'pt': 'Pressão Média do Emissor (mca)',
      'en': 'Mean Emitter Pressure (mca)',
      'es': 'Presión media del emisor (mca)',
    },
    'ef797vub': {
      'pt': 'Vazão do Emissor (L/h)',
      'en': 'Emitter Flow Rate (L/h)',
      'es': 'Caudal del emisor (L/h)',
    },
    '0eymt2b9': {
      'pt': 'Espaçamento entre Emissores (m)',
      'en': 'Emitter Spacing (m)',
      'es': 'Espaciado entre emisores (m)',
    },
    'vbshsi05': {
      'pt': 'Espaçamento entre Laterais (m)',
      'en': 'Spacing between Sides (m)',
      'es': 'Espaciado entre lados (m)',
    },
    'm7cdvpsl': {
      'pt': 'Digite o Número de Emissores no Bloco',
      'en': 'Enter the Number of Issuers in the Block',
      'es': 'Introduzca el número de emisores en el bloque',
    },
    '19jmkol1': {
      'pt': 'Áreas quadradas e retangulares',
      'en': 'No suggestion for the number of emitters, see the drawing.',
      'es': 'Sin sugerencia de número de emisores, ver en el dibujo.',
    },
    '6nfzex1z': {
      'pt': 'Bloco Simétrico',
      'en': 'Symmetrical Areas',
      'es': 'Áreas simétricas',
    },
    '793ca6lv': {
      'pt': 'Áreas triangulares e Trapezoidais',
      'en': 'No suggestion for the number of emitters, see the drawing.',
      'es': 'Sin sugerencia de número de emisores, ver en el dibujo.',
    },
    'kyto3jcr': {
      'pt': 'Bloco Assimétrico',
      'en': 'Asymmetric Areas',
      'es': 'Áreas asimétricas',
    },
    'e8yq7i2d': {
      'pt': 'Selecione o Número de Lados',
      'en': 'Select Number of Sides',
      'es': 'Seleccione el número de lados',
    },
    '7yg7xiwo': {
      'pt': 'Lateral Inicia na Metade do Espaçamento.',
      'en': 'Select Number of Sides',
      'es': 'Seleccione el número de lados',
    },
    '5l903dc9': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    't5or6ehe': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'cuivyzgo': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ndrzam89': {
      'pt': 'Pressão Mínima is required',
      'en': 'Minimum Pressure is required',
      'es': 'Se requiere presión mínima',
    },
    '7fdvdxiz': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '7ljbd3q3': {
      'pt': 'Pressão Máxima is required',
      'en': 'Maximum Pressure is required',
      'es': 'Se requiere presión máxima',
    },
    'rhdv9cok': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'jjxtdcot': {
      'pt': 'Variação Máxima Permitida is required',
      'en': 'Maximum Allowable Variation is required',
      'es': 'Se requiere la variación máxima permitida',
    },
    'rz6tmmrz': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'rbl7ebvt': {
      'pt': 'espacoLaterais is required',
      'en': 'espacoLaterais is required',
      'es': 'Se requiere espacio lateral',
    },
    'z1vx3fzx': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '2keohwmr': {
      'pt': 'espacoEmissor is required',
      'en': 'Issuerspace is required',
      'es': 'Se requiere espacio de emisor',
    },
    'dqesej0e': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'hpkl8zio': {
      'pt': 'Vazão do Emissor is required',
      'en': 'Emitter Flow Rate is required',
      'es': 'Se requiere el caudal del emisor',
    },
    'ilkpfde2': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'hpzn2pxb': {
      'pt': 'Pressão Média do Emissor is required',
      'en': 'Average Emitter Pressure is required',
      'es': 'Se requiere presión promedio del emisor',
    },
    'ps5zg6qy': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'tjio56ik': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'jxsmd8sd': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'p7rld6mj': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'aqlax66c': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'g3udlq00': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'mahww5vg': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '4u50x88t': {
      'pt': 'Digite o Diâmetro da Linha Lateral Inicio (mm)',
      'en': 'Enter the Start Side Line Diameter (mm)',
      'es': 'Introduzca el diámetro de la línea lateral de inicio (mm)',
    },
    'kzm7x5gg': {
      'pt': 'Digite o Comprimento da Linha Lateral (m)',
      'en': 'Enter Sideline Length (m)',
      'es': 'Introduzca la longitud de la línea lateral (m)',
    },
    'mbj3dupw': {
      'pt': 'Digite o Desnível da Linha Lateral (m)',
      'en': 'Enter the Sideline Slope (m)',
      'es': 'Introduzca la pendiente lateral (m)',
    },
    '50f8wu8z': {
      'pt': 'Nº Emissores',
      'en': 'Nº of Issuers',
      'es': 'Nº de emisores',
    },
    'q9v34evd': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'gi1grcz8': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'tk4ir4ye': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    's8u6u5dq': {
      'pt': 'F',
      'en': 'F',
      'es': 'F',
    },
    'op9wg6wo': {
      'pt': 'Lateral Início Esqueda',
      'en': 'Side Home Left',
      'es': 'Lado izquierdo de la casa',
    },
    '2olcdhee': {
      'pt': 'Digite o Diâmetro da Linha Lateral Inicio (mm)',
      'en': 'Enter the Start Side Line Diameter (mm)',
      'es': 'Introduzca el diámetro de la línea lateral de inicio (mm)',
    },
    'cv1is81x': {
      'pt': 'Digite o Comprimento da Linha Lateral (m)',
      'en': 'Enter Sideline Length (m)',
      'es': 'Introduzca la longitud de la línea lateral (m)',
    },
    '95s7fzch': {
      'pt': 'Digite o Desnível da Linha Lateral (m)',
      'en': 'Enter the Sideline Slope (m)',
      'es': 'Introduzca la pendiente lateral (m)',
    },
    'zyx87lr1': {
      'pt': 'Nº Emissores',
      'en': 'Nº of Issuers',
      'es': 'Nº de emisores',
    },
    'igjtu4m1': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    '4hajiu4g': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    '23d87mat': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    '8esqz39k': {
      'pt': 'F',
      'en': 'F',
      'es': 'F',
    },
    'i7cl2qt8': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    '2vonw4t9': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'opqdglwj': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '45kunc5y': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '2pvcoduq': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '2rphvzia': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'bnum2p8z': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    '70thm4jw': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'sef13q3x': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'v09o3r6q': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'o44h3yzb': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '5xrol3wg': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'chdpbeug': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'zx2ix291': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ijfx5gal': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'fpny6obg': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'zr7u4tc5': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'q7mcrszv': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'nedqx5iz': {
      'pt': 'Digite o Diâmetro da Linha Lateral (mm)',
      'en': 'Enter Side Line Diameter (mm)',
      'es': 'Introduzca el diámetro de la línea lateral (mm)',
    },
    '573fmujs': {
      'pt': 'Digite o Comprimento da Linha Lateral (m)',
      'en': 'Enter Sideline Length (m)',
      'es': 'Introduzca la longitud de la línea lateral (m)',
    },
    '8otdkjp9': {
      'pt': 'Digite o Desnível da Linha Lateral (m)',
      'en': 'Enter the Sideline Slope (m)',
      'es': 'Introduzca la pendiente lateral (m)',
    },
    '4jryhp68': {
      'pt': 'Nº Emissores',
      'en': 'Nº of Issuers',
      'es': 'Nº de emisores',
    },
    'pd02wf3p': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'c5hxa9pi': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'v7n2ikxl': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    'rso6ts4s': {
      'pt': 'F',
      'en': 'F',
      'es': 'F',
    },
    'lizy5tu3': {
      'pt': 'Lateral Final Esquerda',
      'en': 'Left Wing',
      'es': 'Ala izquierda',
    },
    'uhguhb09': {
      'pt': 'Digite o Diâmetro da Linha Lateral (mm)',
      'en': 'Enter Side Line Diameter (mm)',
      'es': 'Introduzca el diámetro de la línea lateral (mm)',
    },
    'cd92y908': {
      'pt': 'Digite o Comprimento da Linha Lateral (m)',
      'en': 'Enter Sideline Length (m)',
      'es': 'Introduzca la longitud de la línea lateral (m)',
    },
    'yfvicmvx': {
      'pt': 'Digite o Desnível da Linha Lateral (m)',
      'en': 'Enter the Sideline Slope (m)',
      'es': 'Introduzca la pendiente lateral (m)',
    },
    '56pngsov': {
      'pt': 'Nº Emissores',
      'en': 'Nº of Issuers',
      'es': 'Nº de emisores',
    },
    'pcuwzgo1': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    '2inxrpdr': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'q0ua4rnv': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    '74y2rkoc': {
      'pt': 'F',
      'en': 'F',
      'es': 'F',
    },
    'fvv3h6j4': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'wboxxgp8': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'vewrjbmv': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'qhfevgag': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    '7wvp1tja': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '65hk5qnc': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'e54xgoyn': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'r9yl7t30': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'of02puy3': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'l28d8lhd': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'bh8l1k72': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '4snx990o': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'dxttcs8q': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'l7eauibj': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ez048pyu': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'kfepbrll': {
      'pt': 'Campo Obrigatório!',
      'en': 'Mandatory Field!',
      'es': '¡Campo obligatorio!',
    },
    'bvo36ryy': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '7glo5d03': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'dujotoze': {
      'pt': 'Linha Distribuição',
      'en': 'Distribution Line',
      'es': 'Línea de distribución',
    },
    'vjazy6oe': {
      'pt': 'Linha',
      'en': 'Line',
      'es': 'Línea',
    },
    'wciywgit': {
      'pt': 'Nº Emissores',
      'en': 'Nº of Issuers',
      'es': 'Nº de emisores',
    },
    '7gje9mfx': {
      'pt': 'Diâmetro (mm)',
      'en': 'Diameter (mm)',
      'es': 'Diámetro (mm)',
    },
    'tsabj9yi': {
      'pt': 'Comprimento (m)',
      'en': 'Length (m)',
      'es': 'Longitud (m)',
    },
    '3wnijz1t': {
      'pt': 'Perda Carga (mca)',
      'en': 'Load Loss (mca)',
      'es': 'Pérdida de carga (mca)',
    },
    'v81fph9m': {
      'pt': 'Vazão (m³/h)',
      'en': 'Flow rate (m³/h)',
      'es': 'Caudal (m³/h)',
    },
    'sb6xk64n': {
      'pt': 'Pressão Fim (mca)',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
    '4hsk4hof': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '113jgiu7': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'kxetvp2k': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'vs3cet80': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '8hsphzf0': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'a9whekks': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ompaaz6v': {
      'pt': 'Novo Trecho Distribuição',
      'en': 'New Section Distribution',
      'es': 'Nueva Distribución de la Sección',
    },
    'iit28auu': {
      'pt': 'Salvar  Bloco',
      'en': 'Save Block',
      'es': 'Guardar bloque',
    },
  },
  // cp_calcular_npsh
  {
    '7q682uuf': {
      'pt': 'Calcular NPSH Disponível',
      'en': 'Calculate Available NPSH',
      'es': 'Calcular el NPSH disponible',
    },
    'a6ps1r5o': {
      'pt': 'Teste',
      'en': 'Test',
      'es': 'Prueba',
    },
    '6chf471h': {
      'pt': 'Altitude na Sucção (m)',
      'en': 'Altitude at Suction (m)',
      'es': 'Altitud en la succión (m)',
    },
    '3ilevleh': {
      'pt': 'Pressão Atmosférica (mca)',
      'en': 'Atmospheric Pressure (mca)',
      'es': 'Presión atmosférica (mca)',
    },
    'eunoeyi8': {
      'pt': 'Temperatura da Água (°C)',
      'en': 'Water Temperature (°C)',
      'es': 'Temperatura del agua (°C)',
    },
    '0j5ccwvh': {
      'pt': 'Tensão de Vapor da Água (mca)',
      'en': 'Water Vapor Tension (mca)',
      'es': 'Tensión de vapor de agua (mca)',
    },
    '4s6adn69': {
      'pt': 'Perda de Carga na Sucção (mca)',
      'en': 'Suction Head Loss (mca)',
      'es': 'Pérdida de carga de succión (mca)',
    },
    's3v5tltt': {
      'pt': 'Calcular NPSH',
      'en': 'Calculate NPSH',
      'es': 'Calcular NPSH',
    },
    'n9d4po0r': {
      'pt': 'NPSH Disponível (mca)',
      'en': 'NPSH Available (mca)',
      'es': 'NPSH disponible (mca)',
    },
    '5hm50fqx': {
      'pt': 'Salvar Valor',
      'en': 'Save Value',
      'es': 'Ahorrar valor',
    },
    'zyzzr8ga': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'vcf0s16j': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '65k3u6wm': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'f9v544wp': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '6ptbl77r': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'lhlfhqlp': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'zacp8zul': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'dteh1vwz': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ttbi1je0': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '9vzdv0za': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'du7wntt3': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'r8qal049': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'j3h682gy': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'wsftlm25': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    's7xyoacw': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'lens6htv': {
      'pt': 'NPSH Disponível (mca) is required',
      'en': 'NPSH Available (mca) is required',
      'es': 'Se requiere NPSH disponible (mca)',
    },
    '9qlsfyx6': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
  },
  // cp_admin_clientes
  {
    'u8ot6ycw': {
      'pt': 'Clientes',
      'en': '',
      'es': '',
    },
    'ftiulqjo': {
      'pt': 'Situacao',
      'en': '',
      'es': '',
    },
    'u35vmbi2': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    'tanuxp92': {
      'pt': 'Telefone',
      'en': 'Inlet Pressure (mca)',
      'es': 'Presión de entrada (mca)',
    },
    'bi93xuwb': {
      'pt': 'Data Cadastro',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
  },
  // cp_admin_planos_e_formaspag
  {
    '9ihgwx8r': {
      'pt': 'Planos e Formas de Pagamento',
      'en': '',
      'es': '',
    },
    'rxebhlbx': {
      'pt': 'Situacao',
      'en': '',
      'es': '',
    },
    'ir6zcud6': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    'yi5uixd6': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    'rx8izoww': {
      'pt': 'Valor',
      'en': 'Name',
      'es': 'Nombre',
    },
  },
  // cp_admin_usuarios
  {
    'kba62f59': {
      'pt': 'Usuários Admin',
      'en': '',
      'es': '',
    },
    'jlqbg7uk': {
      'pt': 'Nome',
      'en': 'Name',
      'es': 'Nombre',
    },
    'z1godbo9': {
      'pt': 'Data Cadastro',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
  },
  // cp_admin_historico_pag
  {
    'g122zuwe': {
      'pt': 'Historico de Pagamento',
      'en': '',
      'es': '',
    },
    'zz0ivo7b': {
      'pt': 'Nome Cliente',
      'en': 'Name',
      'es': 'Nombre',
    },
    'mpq5ozci': {
      'pt': 'Plano',
      'en': 'Name',
      'es': 'Nombre',
    },
    'nbedt3rb': {
      'pt': 'Forma Pagamento',
      'en': 'Name',
      'es': 'Nombre',
    },
    '0bnrti2x': {
      'pt': 'Valor',
      'en': 'Name',
      'es': 'Nombre',
    },
    'rdi1m8xw': {
      'pt': 'Data Cadastro',
      'en': 'End Pressure (mca)',
      'es': 'Presión final (mca)',
    },
  },
  // DELETE-cp_pagamento
  {
    'f7gqx1ao': {
      'pt': 'Meu plano',
      'en': '',
      'es': '',
    },
    'wz8nmymd': {
      'pt': 'Selecione um plano',
      'en': '',
      'es': '',
    },
    '8dsu0a17': {
      'pt': 'Search...',
      'en': '',
      'es': '',
    },
    'nupk12he': {
      'pt': 'Selecione uma forma de pagamento',
      'en': '',
      'es': '',
    },
    'kkh40zkv': {
      'pt': 'Search...',
      'en': '',
      'es': '',
    },
    'dviiblx9': {
      'pt': 'Avançar',
      'en': '',
      'es': '',
    },
    'dzhff1bs': {
      'pt': 'Número Cartão',
      'en': '',
      'es': '',
    },
    'my7kh1yj': {
      'pt': 'Nome',
      'en': '',
      'es': '',
    },
    'fekzii9z': {
      'pt': 'Data Validade',
      'en': '',
      'es': '',
    },
    '9r6v7lk7': {
      'pt': 'CVV',
      'en': '',
      'es': '',
    },
    'juqyl541': {
      'pt': 'CPF',
      'en': '',
      'es': '',
    },
    'hovcwfnm': {
      'pt': 'Avançar',
      'en': '',
      'es': '',
    },
    'kc2c71ko': {
      'pt': 'Campo Obrigatório!',
      'en': '',
      'es': '',
    },
    '8ie3ofgq': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '62hsnmyg': {
      'pt': 'Campo Obrigatório!',
      'en': '',
      'es': '',
    },
    'pqjsktml': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '15vq3mqt': {
      'pt': 'Campo Obrigatório!',
      'en': '',
      'es': '',
    },
    'hg90vpus': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'bgu18ruk': {
      'pt': 'Campo Obrigatório!',
      'en': '',
      'es': '',
    },
    'eto90a4w': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '37oljc35': {
      'pt': 'Campo Obrigatório!',
      'en': '',
      'es': '',
    },
    'm5my2gzu': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'ppekjnwc': {
      'pt': 'Pagamento realizado com sucesso',
      'en': '',
      'es': '',
    },
    '8wrbg5qr': {
      'pt': 'Ok',
      'en': '',
      'es': '',
    },
  },
  // LandingPage
  {
    '2b1h66pv': {
      'pt': 'IrrigaSmart',
      'en': '',
      'es': '',
    },
    '6qbf5u0k': {
      'pt': 'Funcionalidades',
      'en': '',
      'es': '',
    },
    'ax2eyeqi': {
      'pt': 'Planos',
      'en': '',
      'es': '',
    },
    'irn4ox58': {
      'pt': 'Galeria',
      'en': '',
      'es': '',
    },
    'wr0ws69r': {
      'pt': 'Como Funciona',
      'en': '',
      'es': '',
    },
    'pne121e5': {
      'pt': 'Login',
      'en': '',
      'es': '',
    },
    '9v2kuxly': {
      'pt': 'Sistema  Inteligente para Projetos de Irrigação',
      'en': '',
      'es': '',
    },
    'y9vkhk5f': {
      'pt':
          'Gerencie projetos de irrigação, calcule com eficiência e otimize o seu tempo com nossa plataforma completa',
      'en': '',
      'es': '',
    },
    '296lxk9r': {
      'pt': 'Começar Agora',
      'en': '',
      'es': '',
    },
    'vjuy62w8': {
      'pt': 'Interface Intuitiva e Poderosa',
      'en': '',
      'es': '',
    },
    'iesjue97': {
      'pt':
          'Gerencie todos os seus projetos de irrigação em uma única plataforma',
      'en': '',
      'es': '',
    },
    'brp7aju9': {
      'pt': 'Funcionalidades Completas',
      'en': '',
      'es': '',
    },
    'x2c7rl19': {
      'pt': 'Cálculos Precisos',
      'en': '',
      'es': '',
    },
    '3d1xjql2': {
      'pt':
          'Calcule tempo de funcionamento da irrigação, lâmina líquida, vazão dos setores e todos os parâmetros técnicos necessários para seu projeto.',
      'en': '',
      'es': '',
    },
    'gevjf1ir': {
      'pt': 'Gestão de Projetos',
      'en': '',
      'es': '',
    },
    'cfkwn5ir': {
      'pt':
          'Organize e gerencie múltiplos projetos de irrigação com informações detalhadas do sistema de irrigação e dados do projeto.',
      'en': '',
      'es': '',
    },
    'dn3qhj9s': {
      'pt': 'Múltiplas Culturas',
      'en': '',
      'es': '',
    },
    'qdlqm53s': {
      'pt':
          'Projete para qualquer tipo de cultura, com parâmetros específicos de irrigação para cada uma.',
      'en': '',
      'es': '',
    },
    'hsrwhryt': {
      'pt': 'Relatório Completo',
      'en': '',
      'es': '',
    },
    'o1n39g3o': {
      'pt':
          'PDF com todas as informações do seu projeto. Um documento único e detalhado para facilitar a implementação, o orçamento e o manejo do sistema.',
      'en': '',
      'es': '',
    },
    '0duw9jqj': {
      'pt': 'Acesso Mobile',
      'en': '',
      'es': '',
    },
    'as1osvcv': {
      'pt':
          'Acesse o sistema de qualquer lugar através de dispositivos móveis com interface responsiva e intuitiva.',
      'en': '',
      'es': '',
    },
    'n2nb1p9p': {
      'pt': 'Armazenamento Seguro',
      'en': '',
      'es': '',
    },
    'r2jfi3ot': {
      'pt':
          'Todos os dados são armazenados de forma segura na nuvem, com alta disponibilidade e acesso controlado.',
      'en': '',
      'es': '',
    },
    'sm4jc2dg': {
      'pt': 'Escolha o Plano Ideal para Você',
      'en': '',
      'es': '',
    },
    'srcrzf2c': {
      'pt':
          'Planos flexíveis para atender poucas e grandes demandas de projetos',
      'en': '',
      'es': '',
    },
    '4sqqri48': {
      'pt': '/mês',
      'en': '',
      'es': '',
    },
    '183neux5': {
      'pt': 'Cálculos automatizados',
      'en': '',
      'es': '',
    },
    'uobntjz5': {
      'pt': 'Armazenamento na nuvem',
      'en': '',
      'es': '',
    },
    'gjmuq4ga': {
      'pt': 'Relatório em PDF',
      'en': '',
      'es': '',
    },
    'rfqk722i': {
      'pt': 'Acesso mobile',
      'en': '',
      'es': '',
    },
    'sfdqg1ca': {
      'pt': 'Desenho em DXF do projeto',
      'en': '',
      'es': '',
    },
    '0d0z3xub': {
      'pt': 'Começar Agora',
      'en': '',
      'es': '',
    },
    '7qwfgf1e': {
      'pt': 'Veja o Sistema em Ação',
      'en': '',
      'es': '',
    },
    'eb9vsfgs': {
      'pt': 'Capturas de tela reais do nosso sistema de irrigação',
      'en': '',
      'es': '',
    },
    'den7l03h': {
      'pt': 'Gestão de Projetos',
      'en': '',
      'es': '',
    },
    'ytfp5mk3': {
      'pt':
          'Centralize todos os seus projetos de irrigação em uma única tela. Acompanhe status em tempo real, desde projetos iniciados até concluídos, com busca avançada e organização por proprietário, fazenda e município.',
      'en': '',
      'es': '',
    },
    'i01y4jcy': {
      'pt': 'Cálculos do Projeto',
      'en': '',
      'es': '',
    },
    'ebun8y64': {
      'pt':
          'Insira parâmetros como eficiência, área irrigada, espaçamentos e outros. O sistema processa automaticamente todos os cálculos complexos de volume por planta, número de emissorees na área, vazão do setor.',
      'en': '',
      'es': '',
    },
    'sldtrsqo': {
      'pt': 'Sucção e Recalque',
      'en': '',
      'es': '',
    },
    'jh7ybj19': {
      'pt':
          'Determine vazões ideais do setor que mais exige e selecione automaticamente diâmetros de tubulação recomendados. O sistema sugere opções de tubos PVC e calcula a perda de carga e velocidade no trecho.',
      'en': '',
      'es': '',
    },
    '3ogg6nrw': {
      'pt': 'Linhas Principais',
      'en': '',
      'es': '',
    },
    'vhd9y5w4': {
      'pt':
          'Dimensione múltiplas linhas principais calculadas trecho a trecho observando a pressão no início do trecho para escolha do PN da tubulação. Escolha também o tipo de tubo (irriga, defofo ou biax) para determinar a perda de carga.',
      'en': '',
      'es': '',
    },
    'd3a8ylqi': {
      'pt': 'Seleção de Bombas',
      'en': '',
      'es': '',
    },
    'mrss9ot1': {
      'pt':
          'Configure o bombeamento de acorde a vazão da linha principal e altura manométrica, selecione o tipo de bombeamento e entre com os dados do catálogo do fabricante, verifique o NPSH de forma fácil.',
      'en': '',
      'es': '',
    },
    'islf6b2j': {
      'pt': 'Setores e Blocos',
      'en': '',
      'es': '',
    },
    'h9g0by6j': {
      'pt':
          'Divida área a ser irrigada em setores ou setores e blocos de acordo em melhores layout e dimencionamento do projeto. Telas de fácil análise, pois contém pressão de entrada, pressão no fim e variação de pressão no bloco.',
      'en': '',
      'es': '',
    },
    '8f36szwg': {
      'pt': 'Linhas Laterais',
      'en': '',
      'es': '',
    },
    'casqojly': {
      'pt':
          'Dimencione linhas laterais para aspersão como para irrigação localizada. Insira os trechos da sua linha lateral e será comparado se a variação máxima permitida está dentro do aceitável, caso não, poderá editar.',
      'en': '',
      'es': '',
    },
    'sk977poh': {
      'pt': 'Exemplo PDF Resumo',
      'en': '',
      'es': '',
    },
    'afh4u0po': {
      'pt':
          'Visualize um resumo completo e profissional do seu projeto de irrigação. Este PDF gerado automaticamente pelo aplicativo compila todos os dados inseridos e cálculos realizados, apresentando um relatório técnico detalhado e pronto para uso.',
      'en': '',
      'es': '',
    },
    '0mr015as': {
      'pt': 'Visualizar PDF',
      'en': '',
      'es': '',
    },
    'poi47v0n': {
      'pt': 'Transforme seus Projetos de Irrigação',
      'en': '',
      'es': '',
    },
    'waa9q8b6': {
      'pt':
          'Pare de perder tempo com outras plataformas! Venha para o IrrigaSmart e tenha controle total de seus projetos.',
      'en': '',
      'es': '',
    },
    'mwgwt82i': {
      'pt': 'Começar Agora',
      'en': '',
      'es': '',
    },
  },
  // DELETEcpLandFuncionalidades
  {
    'e0425lti': {
      'pt': 'IrrigaSmart',
      'en': '',
      'es': '',
    },
    '1qjs3crt': {
      'pt': 'Funcionalidades',
      'en': '',
      'es': '',
    },
    '4lf2t7io': {
      'pt': 'Planos',
      'en': '',
      'es': '',
    },
    '51wka91j': {
      'pt': 'Galeria',
      'en': '',
      'es': '',
    },
    '5hc3bsm4': {
      'pt': 'Como Funciona',
      'en': '',
      'es': '',
    },
    'x6ufazym': {
      'pt': 'Acessar Sistema',
      'en': '',
      'es': '',
    },
  },
  // cpLandInscricao
  {
    'cvh90d0z': {
      'pt': 'IrrigaSmart',
      'en': '',
      'es': '',
    },
    'lj5zlo3w': {
      'pt': 'Como podemos te chamar?',
      'en': '',
      'es': '',
    },
    '9mtxbe3q': {
      'pt': 'Telefone',
      'en': '',
      'es': '',
    },
    'eawumiln': {
      'pt': 'Digite o e-mail',
      'en': '',
      'es': '',
    },
    'fwx4zt1h': {
      'pt': 'Confirme o e-mail',
      'en': '',
      'es': '',
    },
    'e84t3f6l': {
      'pt': 'Senha',
      'en': '',
      'es': '',
    },
    '2ig121tr': {
      'pt': 'Confirmar Senha',
      'en': '',
      'es': '',
    },
    '93abeijo': {
      'pt':
          'Preste atenção ao digitar seu e-mail, pois ele será utilizado para enviar informações importantes',
      'en': '',
      'es': '',
    },
    'dlsnb7ui': {
      'pt': 'Aceito os ',
      'en': '',
      'es': '',
    },
    'ddoaaqyc': {
      'pt': 'termos de uso',
      'en': '',
      'es': '',
    },
    '8zv3p6nm': {
      'pt': 'Continuar',
      'en': '',
      'es': '',
    },
    'o4dq7s7f': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'dvj5sizw': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'hq3pbpap': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'n89crrl5': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    '9cw46tdb': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'xj8z0899': {
      'pt': 'Digite um email válido!',
      'en': '',
      'es': '',
    },
    'pjusn8gr': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'cw3zi8o6': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'n4oo8kxj': {
      'pt': 'Digite um email válido!',
      'en': '',
      'es': '',
    },
    'ilq4zy27': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    '75azeygm': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'fxmxxzi3': {
      'pt': 'Número mínimo de caracteres é 6!',
      'en': '',
      'es': '',
    },
    'xjr85a5e': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'k51qk2ks': {
      'pt': 'Campo obrigatório!',
      'en': '',
      'es': '',
    },
    'z38cyph8': {
      'pt': 'Número mínimo de caracteres é 6!',
      'en': '',
      'es': '',
    },
    '66cyyw9b': {
      'pt': 'Please choose an option from the dropdown',
      'en': '',
      'es': '',
    },
    'z8p87rjt': {
      'pt': 'Escolha o Plano Ideal para Você',
      'en': '',
      'es': '',
    },
    'zzxwdnb6': {
      'pt':
          'Planos flexíveis para atender poucas e grandes demandas de projetos',
      'en': '',
      'es': '',
    },
    'xtkwz6bl': {
      'pt': '/mês',
      'en': '',
      'es': '',
    },
    '2fd7dka7': {
      'pt': 'Cálculos automatizados',
      'en': '',
      'es': '',
    },
    'rc9hvjt2': {
      'pt': 'Armazenamento na nuvem',
      'en': '',
      'es': '',
    },
    '7w3mgdlm': {
      'pt': 'Relatório em PDF',
      'en': '',
      'es': '',
    },
    'lllk9kxx': {
      'pt': 'Acesso mobile',
      'en': '',
      'es': '',
    },
    'hvt9lt6n': {
      'pt': 'Desenho em DXF do projeto',
      'en': '',
      'es': '',
    },
    'a7w7nikj': {
      'pt': 'Começar Agora',
      'en': '',
      'es': '',
    },
    'h4uss4e9': {
      'pt': 'Voltar',
      'en': '',
      'es': '',
    },
  },
  // cp_GerarDXF
  {
    'bq8nxtls': {
      'pt': 'Gerar desenho DXF',
      'en': 'Calculate Net Blade',
      'es': 'Calcular la hoja neta',
    },
    '86fqywda': {
      'pt': 'Teste',
      'en': 'Test',
      'es': 'Prueba',
    },
    '7a20xgs5': {
      'pt': 'Coordenadas área',
      'en': 'Enter Silt Percentage (%)',
      'es': 'Introduzca el porcentaje de sedimentos (%)',
    },
    'q8roaez2': {
      'pt': 'Curva de nível',
      'en': 'Enter Silt Percentage (%)',
      'es': 'Introduzca el porcentaje de sedimentos (%)',
    },
    'c8946hod': {
      'pt': 'Coordenadas bomba',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'ga7krdfr': {
      'pt': 'Nome do dxf',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    '3rzr9j77': {
      'pt': 'Tipo de Irrigação',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'jyddkh1q': {
      'pt': 'Quantidade de faixas na Área',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'wzuscern': {
      'pt': 'Número de Setores',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'koi31qcm': {
      'pt': 'Número de Blocos no Setor',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'xo57rh7t': {
      'pt': 'Número de Faixas no Bloco',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'pt7ldd7e': {
      'pt': 'Escolha o setor mais exigente',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'udfd3him': {
      'pt': 'Espaço entre emissores (m)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'nvr5rj98': {
      'pt': 'Espaço entre linha de emissores (m)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    '3wvg3l7k': {
      'pt': 'Vazão do emissor (L/h)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    '5fsawpj9': {
      'pt': 'Pressão do emissor (mca)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'raiten4h': {
      'pt': 'Altura do emissor (m)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'l53a9x98': {
      'pt': 'Perda de carga na válvula (mca)',
      'en': 'Enter the Clay Percentage (%)',
      'es': 'Introduzca el porcentaje de arcilla (%)',
    },
    'wbzlqp8m': {
      'pt': 'Gerar DXF',
      'en': 'Calculate CC and PMP',
      'es': 'Calcular CC y PMP',
    },
    'z46g5f0f': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'z9s7nemm': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'erb3u16r': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '2cqe41so': {
      'pt': 'Digite o Percentual de Argila (%) is required',
      'en': 'Enter Clay Percentage (%) is required',
      'es': 'Ingrese el porcentaje de arcilla (%) es obligatorio',
    },
    'wzmhhzg0': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'a59arstd': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '6sls6dof': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'dh7g0h8o': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '0uuyxuwh': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'i0013pjz': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'qgrmpx6w': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'jgz66ldm': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'yjm26r9q': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '25f5mgyk': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'jhgi0foq': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    '0ywh1a9l': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'xmmo45s6': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    '590ccmxn': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'l23hbs9y': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    '8u97ptqr': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
    'g17b7si1': {
      'pt': 'Campo obrigatório!',
      'en': 'Mandatory field!',
      'es': '¡Campo obligatorio!',
    },
    'qanbip10': {
      'pt': 'Digite um número válido!',
      'en': 'Enter a valid number!',
      'es': '¡Introduzca un número válido!',
    },
    'ttu1gfnv': {
      'pt': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
      'es': 'Por favor, elija una opción del menú desplegable.',
    },
  },
  // cpPagamentos
  {
    'mg5o2q15': {
      'pt': 'Pagamentos',
      'en': '',
      'es': '',
    },
    's9fwnwmr': {
      'pt': 'Escolha o Plano Ideal para Você',
      'en': '',
      'es': '',
    },
    'g3w4lnr8': {
      'pt':
          'Planos flexíveis para atender poucas e grandes demandas de projetos',
      'en': '',
      'es': '',
    },
    'qhgn26wq': {
      'pt': 'Selecione uma forma de pagamento',
      'en': '',
      'es': '',
    },
    'q34w82f4': {
      'pt': 'Search...',
      'en': '',
      'es': '',
    },
    'mw6z95ws': {
      'pt': '/mês',
      'en': '',
      'es': '',
    },
    'cn34r9op': {
      'pt': 'Cálculos automatizados',
      'en': '',
      'es': '',
    },
    'eftlp26b': {
      'pt': 'Armazenamento na nuvem',
      'en': '',
      'es': '',
    },
    'ix7cqyt8': {
      'pt': 'Relatório em PDF',
      'en': '',
      'es': '',
    },
    'kt42alr7': {
      'pt': 'Acesso mobile',
      'en': '',
      'es': '',
    },
    'fheo55mm': {
      'pt': 'Cem requisições de desenhos por mês',
      'en': '',
      'es': '',
    },
    'her00t9s': {
      'pt': 'Começar Agora',
      'en': '',
      'es': '',
    },
  },
  // Miscellaneous
  {
    'udbu3tia': {
      'pt': 'Erro',
      'en': 'Error',
      'es': 'Error',
    },
    'h67ax9q5': {
      'pt': 'Email de redefinição de senha enviado!',
      'en': 'Password reset email sent!',
      'es': '¡Correo electrónico de restablecimiento de contraseña enviado!',
    },
    'fvjo4pun': {
      'pt': 'Email obrigatório!',
      'en': 'Email required!',
      'es': '¡Se requiere correo electrónico!',
    },
    'ab7hvr80': {
      'pt': 'Número de telefone obrigatório e deve começar com +.',
      'en': 'Phone number is required and must start with +.',
      'es': 'El número de teléfono es obligatorio y debe comenzar con +.',
    },
    'aba5drnv': {
      'pt': 'Senhas não conferem.',
      'en': 'Passwords don\'t match.',
      'es': 'Las contraseñas no coinciden.',
    },
    'f7s6xg3w': {
      'pt': 'Digite o código de verificação por SMS',
      'en': 'Enter verification code via SMS',
      'es': 'Introduzca el código de verificación mediante SMS',
    },
    'iglwu79r': {
      'pt':
          'Muito tempo desde o último acesso. Faça login novamente antes de excluir sua conta.',
      'en':
          'It\'s been too long since you last logged in. Please log in again before deleting your account.',
      'es':
          'Mucho tiempo desde el último acceso. Inicie sesión nuevamente antes de eliminar su cuenta.',
    },
    'gw2dgso6': {
      'pt':
          ' Muito tempo desde o último acesso. Faça login novamente antes de atualizar seu e-mail.',
      'en':
          'It\'s been a long time since you last logged in. Please log in again before updating your email.',
      'es':
          'Mucho tiempo desde el último acceso. Por favor, inicie sesión nuevamente antes de actualizar su correo electrónico.',
    },
    '0b5xufxo': {
      'pt': 'E-mail de confirmação de alteração de e-mail enviado!',
      'en': 'Email change confirmation email sent!',
      'es':
          '¡Correo electrónico de confirmación de cambio de correo electrónico enviado!',
    },
    'qjroyieb': {
      'pt': 'O email já está em uso por outra conta.',
      'en': 'The email is already in use by another account.',
      'es': 'El correo electrónico ya está siendo utilizado por otra cuenta.',
    },
    '2c1qp5l8': {
      'pt':
          'A credencial de autenticação fornecida está incorreta, mal formatada ou expirou.',
      'en':
          'The authentication credential provided is incorrect, poorly formatted, or has expired.',
      'es':
          'La credencial de autenticación proporcionada es incorrecta, está mal formateada o ha expirado.',
    },
    '3i93k26n': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'q6fkclos': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'mju5v10s': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'l6nd7r0f': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'f8kq75zv': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'te4vgoqa': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'sxrgn3vz': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'ecppuihb': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'gqhgwwb1': {
      'pt': '',
      'en': '',
      'es': '',
    },
    '8nrbu719': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'o15h0jrd': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'qfwvwkiw': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'd7pvadv8': {
      'pt': '',
      'en': '',
      'es': '',
    },
    'vg21osb0': {
      'pt': '',
      'en': '',
      'es': '',
    },
  },
].reduce((a, b) => a..addAll(b));
