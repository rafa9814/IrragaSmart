import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

List<String>? calculardados(
  double? laminaLiquida,
  double? eficienciaIrrigacao,
  double? vazao,
  double? espacaAspersores,
  double? espacoLaterais,
  double? area,
  double? setores,
  bool retornarMensagem,
  double fatorCobertura,
  double espacoLatPlanta,
  double espacoEntrePlanta,
  double vazaoValvula,
) {
  // Verifica se algum dos parâmetros é nulo e retorna uma mensagem de erro
  if (laminaLiquida == null ||
      eficienciaIrrigacao == null ||
      vazao == null ||
      espacaAspersores == null ||
      espacoLaterais == null ||
      area == null ||
      setores == null) {
    return [
      'Por favor, preencha todos os campos obrigatórios com valores válidos.'
    ];
  }

  double laminaBruta = laminaLiquida / eficienciaIrrigacao * 100;
  double volumePPlanta =
      laminaBruta * fatorCobertura * espacoEntrePlanta * espacoLatPlanta;
  double tempoFuncionamentoSetor = laminaBruta *
      fatorCobertura /
      (vazao / (espacaAspersores * espacoLaterais));
  double numeroAspersoresNaArea =
      (area * 10000) / (espacaAspersores * espacoLaterais);
  double numeroAspersoresPorSetor = numeroAspersoresNaArea / setores;
  double vazaoSetor = (numeroAspersoresPorSetor * vazao) / 1000;
  double tempoIrrigacaoPorDia = tempoFuncionamentoSetor * setores;
  double areaSetor = area / setores;
  double numBlocos = (vazaoSetor / vazaoValvula);
  double numEmissorBloco = (numeroAspersoresPorSetor / numBlocos);

  // Formatação do resultado como string

  if (retornarMensagem == true) {
    return [
      "Resultados dos Cálculos:\n"
          "Lâmina Bruta: ${laminaBruta.toStringAsFixed(2)} mm\n"
          "Volume por Planta: ${volumePPlanta.toStringAsFixed(2)} L/planta/dia\n"
          "Tempo de Funcionamento do Setor: ${tempoFuncionamentoSetor.toStringAsFixed(2)} h\n"
          "Tempo de Irrigação por Dia: ${tempoIrrigacaoPorDia.toStringAsFixed(2)} h\n"
          "Emissores na Área: ${numeroAspersoresNaArea.toStringAsFixed(2)}\n"
          "Emissores por Setor: ${numeroAspersoresPorSetor.toStringAsFixed(2)}\n"
          "Área do Setor: ${areaSetor.toStringAsFixed(2)} m²\n"
          "Vazão do Setor: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
          "Número de blocos: ${numBlocos.toStringAsFixed(2)}\n"
          "Número de emissores no bloco: ${numEmissorBloco.toStringAsFixed(2)}\n"
    ];
  }

  if (retornarMensagem == false) {
    return [
      "${laminaBruta.toStringAsFixed(2)}",
      "${tempoFuncionamentoSetor.toStringAsFixed(2)}",
      "${tempoIrrigacaoPorDia.toStringAsFixed(2)}",
      "${numeroAspersoresNaArea.toStringAsFixed(0)}",
      "${numeroAspersoresPorSetor.toStringAsFixed(0)}",
      "${vazaoSetor.toStringAsFixed(2)}",
      "${volumePPlanta.toStringAsFixed(2)}",
      "${areaSetor.toStringAsFixed(2)}",
      "${numBlocos.toStringAsFixed(2)}",
      "${numEmissorBloco.toStringAsFixed(2)}"
    ];
  }
}

List<String>? potenciaBomba(
  double alturaManometrica,
  double vazaoSetor,
  double pressaoPrevista,
  double rendimento,
  bool retornarMensagem,
) {
  double potenciaBomba = (vazaoSetor * pressaoPrevista) / (2.7 * rendimento);
  double potenciaMoto = 1.1 * potenciaBomba;
  List<double> potenciasComerciais = [
    0.50,
    0.75,
    1.00,
    1.50,
    2.00,
    3.00,
    4.00,
    5.00,
    7.50,
    10.00,
    12.50,
    15.00,
    20.00,
    25.00,
    30.00,
    40.00,
    50.00,
    60.00,
    75.00,
    100.00
  ];
  double folgaBomba = pressaoPrevista - alturaManometrica;

  double potenciaComercial = potenciasComerciais.firstWhere(
      (p) => p > potenciaMoto,
      orElse: () => double.nan); // Usando double.nan

  if (retornarMensagem == true) {
    return [
      'Vazão do Setor: ${vazaoSetor.toStringAsFixed(2)} m³/s\n'
          'Altura Manométrica: ${alturaManometrica.toStringAsFixed(2)} mca\n'
          'Potencia Bomba: ${potenciaBomba.toStringAsFixed(2)} cv\n'
          'Potencia Moto: ${potenciaMoto.toStringAsFixed(2)} cv\n'
          'Potencia Comercial: ${potenciaComercial.isNaN ? 'N/A' : potenciaComercial.toStringAsFixed(2)} cv\n'
          'Folga Bomba: ${folgaBomba.toStringAsFixed(2)} mca'
    ];
  }

  if (retornarMensagem == false) {
    return [
      '${vazaoSetor.toStringAsFixed(2)}',
      '${alturaManometrica.toStringAsFixed(2)}',
      '${potenciaBomba.toStringAsFixed(2)}',
      '${potenciaMoto.toStringAsFixed(2)}',
      '${potenciaComercial.isNaN ? 'N/A' : potenciaComercial.toStringAsFixed(2)}',
      '${folgaBomba.toStringAsFixed(2)}',
    ];
  }
}

List<String>? alturaManometrica(
  double pressaoEmissor,
  double perdeCargaFiltro,
  double perdaCargaValvula,
  double alturaEmissor,
  double perdaPrincipal,
  double perdaSucao,
  double? perdaRecalque,
  bool retornarMensagem,
  String varIdioma,
) {
  // Cálculo da pressão de entrada
  double pressaoEntrada = pressaoEmissor * 1.1;

  // Cálculo da soma dos valores
  double somaValores = perdeCargaFiltro +
      perdaCargaValvula +
      alturaEmissor +
      pressaoEntrada +
      perdaPrincipal +
      perdaSucao +
      (perdaRecalque ?? 0);

  // Cálculo das perdas diversas
  double perdasDiversas = (perdaCargaValvula +
          alturaEmissor +
          perdaPrincipal +
          perdaSucao +
          (perdaRecalque ?? 0) +
          perdeCargaFiltro +
          pressaoEntrada) *
      0.05;

  // Cálculo da altura manométrica
  double alturaManometrica = somaValores + perdasDiversas;

  // Montagem da string de resultados
  if (retornarMensagem == true) {
    switch (varIdioma) {
      case 'pt':
        return [
          'Resultado Sucção: ${perdaSucao.toStringAsFixed(2)} mca\n'
              'Resultado Recalque: ${(perdaRecalque ?? 0).toStringAsFixed(2)} mca\n'
              'Perda de Carga no Filtro: ${perdeCargaFiltro.toStringAsFixed(2)} mca\n'
              'Resultado Final Linha Principal: ${perdaPrincipal.toStringAsFixed(2)} mca\n'
              'Perda de Carga na Válvula: ${perdaCargaValvula.toStringAsFixed(2)} mca\n'
              'Altura do Emissor: ${alturaEmissor.toStringAsFixed(2)} m\n'
              'Pressão de Entrada: ${pressaoEntrada.toStringAsFixed(2)} mca\n'
              'Perdas Diversas: ${perdasDiversas.toStringAsFixed(2)} mca\n\n'
              'Altura Manométrica: ${alturaManometrica.toStringAsFixed(2)} mca\n'
        ];
      case 'en':
        return [
          'Suction Result: ${perdaSucao.toStringAsFixed(2)} mca\n'
              'Lift Result: ${(perdaRecalque ?? 0).toStringAsFixed(2)} mca\n'
              'Filter Head Loss: ${perdeCargaFiltro.toStringAsFixed(2)} mca\n'
              'Final Result of Main Line: ${perdaPrincipal.toStringAsFixed(2)} mca\n'
              'Head Loss in Valve: ${perdaCargaValvula.toStringAsFixed(2)} mca\n'
              'Emitter Height: ${alturaEmissor.toStringAsFixed(2)} m\n'
              'Entry Pressure: ${pressaoEntrada.toStringAsFixed(2)} mca\n'
              'Various Losses: ${perdasDiversas.toStringAsFixed(2)} mca\n\n'
              'Manometric Height: ${alturaManometrica.toStringAsFixed(2)} mca\n'
        ];
      case 'es':
        return [
          'Resultado de Sución: ${perdaSucao.toStringAsFixed(2)} mca\n'
              'Resultado de Recalque: ${(perdaRecalque ?? 0).toStringAsFixed(2)} mca\n'
              'Pérdida de Carga en el Filtro: ${perdeCargaFiltro.toStringAsFixed(2)} mca\n'
              'Resultado Final de la Línea Principal: ${perdaPrincipal.toStringAsFixed(2)} mca\n'
              'Pérdida de Carga en la Válvula: ${perdaCargaValvula.toStringAsFixed(2)} mca\n'
              'Altura del Emisor: ${alturaEmissor.toStringAsFixed(2)} m\n'
              'Presión de Entrada: ${pressaoEntrada.toStringAsFixed(2)} mca\n'
              'Pérdidas Diversas: ${perdasDiversas.toStringAsFixed(2)} mca\n\n'
              'Altura Manométrica: ${alturaManometrica.toStringAsFixed(2)} mca\n'
        ];
      default:
        return null;
    }
  }

  if (retornarMensagem == false) {
    return [
      '${perdaSucao.toStringAsFixed(2)}',
      '${(perdaRecalque ?? 0).toStringAsFixed(2)}',
      '${perdeCargaFiltro.toStringAsFixed(2)}',
      '${perdaPrincipal.toStringAsFixed(2)}',
      '${perdaCargaValvula.toStringAsFixed(2)}',
      '${alturaEmissor.toStringAsFixed(2)}',
      '${pressaoEntrada.toStringAsFixed(2)}',
      '${perdasDiversas.toStringAsFixed(2)}',
      '${alturaManometrica.toStringAsFixed(2).replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '')}'
    ];
  }
}

String? diametrorecomendadosuc(
  double? vazaoSetor,
  String varIdioma,
) {
  // Verifica se algum dos parâmetros é nulo e retorna uma mensagem de erro
  if (vazaoSetor == null) {
    return 'Por favor, preencha todos os campos obrigatórios.';
  }

  // Cálculo da tubulação calculada
  double tubulacaoCalculada =
      math.sqrt((4 * (vazaoSetor / 3600)) / (math.pi * 1.2)) * 1000;

  // Lista de diâmetros comerciais disponíveis
  List<double> tubulacoesDisponiveis = [
    25,
    32,
    35,
    50,
    75,
    100,
    125,
    150,
    200,
    250,
    300,
    350,
    400,
    500
  ];

  // Cálculo do diâmetro recomendado mais próximo
  double tubulacaoRecomendada = tubulacoesDisponiveis
      .map((t) => {'tamanho': t, 'diferenca': (t - tubulacaoCalculada).abs()})
      .reduce((a, b) => (a['diferenca'] as double) < (b['diferenca'] as double)
          ? a
          : b)['tamanho'] as double;

  // Cálculo da velocidade
  double velocidade = 4 *
      (vazaoSetor / 3600) /
      (math.pi * math.pow((tubulacaoRecomendada / 1000), 2));

  // Se a velocidade for maior que 1.5, procure um diâmetro maior
  if (velocidade > 1.5) {
    var tubulacaoMaior =
        tubulacoesDisponiveis.where((t) => t > tubulacaoRecomendada).toList();

    if (tubulacaoMaior.isNotEmpty) {
      tubulacaoRecomendada = tubulacaoMaior.reduce((a, b) => a < b ? a : b);
      velocidade = 4 *
          (vazaoSetor / 3600) /
          (math.pi * math.pow((tubulacaoRecomendada / 1000), 2));
    } else {
      return 'Não há diâmetro maior disponível.';
    }
  }

  // Formatação do resultado como string
  String resultado;
  switch (varIdioma) {
    case 'pt':
      resultado = '''
      Vazão do Setor: ${vazaoSetor.toStringAsFixed(2)} m³/h  
      Tubo recomendado: ${tubulacaoRecomendada.toStringAsFixed(2)} mm
      Velocidade: ${velocidade.toStringAsFixed(2)} m/s
      Obs! É apenas uma sugestão, caso necessário ajuste para as necessidades do projeto.
      ''';
      break;
    case 'en':
      resultado = '''
      Sector Flow Rate: ${vazaoSetor.toStringAsFixed(2)} m³/h  
      Recommended Pipe: ${tubulacaoRecomendada.toStringAsFixed(2)} mm
      Speed: ${velocidade.toStringAsFixed(2)} m/s
      Note! This is just a suggestion; adjust as needed for the project requirements.
      ''';
      break;
    case 'es':
      resultado = '''
      Caudal del Sector: ${vazaoSetor.toStringAsFixed(2)} m³/h  
      Tubo Recomendado: ${tubulacaoRecomendada.toStringAsFixed(2)} mm
      Velocidad: ${velocidade.toStringAsFixed(2)} m/s
      ¡Obs! Esto es solo una sugerencia, ajuste según sea necesario para las necesidades del proyecto.
      ''';
      break;
    default:
      resultado = '''
      Sector Flow Rate: ${vazaoSetor.toStringAsFixed(2)} m³/h  
      Recommended Pipe: ${tubulacaoRecomendada.toStringAsFixed(2)} mm
      Speed: ${velocidade.toStringAsFixed(2)} m/s
      Note! This is just a suggestion; adjust as needed for the project requirements.
      ''';
  }

  return resultado;
}

String? diametrorecomendadoprin(
  double? vazaoEmissor,
  double? numEmissor,
  String varIdioma,
) {
  // Verifica se algum dos parâmetros é nulo e retorna uma mensagem de erro
  if (vazaoEmissor == null || numEmissor == null) {
    return 'Por favor, preencha todos os campos obrigatórios.';
  }

  // Cálculo da tubulação calculada
  double vazaoSetor = vazaoEmissor * numEmissor / 1000;
  double tubulacaoCalculada =
      math.sqrt((4 * (vazaoSetor / 3600)) / (math.pi * 1.2)) * 1000;

  // Lista de diâmetros comerciais disponíveis para cálculos
  List<double> tubulacoesCalculo = [
    21.6,
    27.8,
    35.3,
    47.7,
    71.5,
    96,
    118.2,
    142,
    161.2,
    212,
    261.6,
    311.2,
    360.8,
    409.4
  ];

  // Lista de diâmetros comerciais disponíveis para exibição
  List<String> tubulacoesDisponiveis = [
    "25 mm",
    "32 mm",
    "35 mm",
    "50 mm",
    "75 mm",
    "100 mm",
    "125 mm",
    "150 mm",
    "150 mm Defofo",
    "200 mm",
    "250 mm",
    "300 mm",
    "350 mm",
    "400 mm"
  ];

  // Criar um dicionário relacionando as duas listas
  Map<double, String> relacaoTubulacoes = {
    for (int i = 0; i < tubulacoesCalculo.length; i++)
      tubulacoesCalculo[i]: tubulacoesDisponiveis[i],
  };

  // Cálculo do diâmetro recomendado mais próximo
  double tubulacaoRecomendada = relacaoTubulacoes.keys
      .map((t) => {'tamanho': t, 'diferenca': (t - tubulacaoCalculada).abs()})
      .reduce((a, b) => (a['diferenca'] as double) < (b['diferenca'] as double)
          ? a
          : b)['tamanho'] as double;

  // Recupera o tubo recomendado usando o dicionário
  String tuboRecomendado =
      relacaoTubulacoes[tubulacaoRecomendada] ?? "Tubo não encontrado";

  // Cálculo da velocidade
  double velocidade = 4 *
      (vazaoSetor / 3600) /
      (math.pi * math.pow((tubulacaoRecomendada / 1000), 2));

  // Formatação do resultado como string
  String resultado;
  switch (varIdioma) {
    case 'pt':
      resultado = '''
Vazão no Trecho: ${vazaoSetor.toStringAsFixed(2)} m³/h  
Tubo recomendado: $tuboRecomendado
Velocidade: ${velocidade.toStringAsFixed(2)} m/s \n
Obs! É apenas uma sugestão, caso necessário ajuste para as necessidades do projeto.
      ''';
      break;
    case 'en':
      resultado = '''
Flow Rate in Section: ${vazaoSetor.toStringAsFixed(2)} m³/h  
Recommended Pipe: $tuboRecomendado
Speed: ${velocidade.toStringAsFixed(2)} m/s \n
Note! This is just a suggestion, adjust as needed for project requirements.
      ''';
      break;
    case 'es':
      resultado = '''
Caudal en el Tramo: ${vazaoSetor.toStringAsFixed(2)} m³/h  
Tubo Recomendado: $tuboRecomendado
Velocidad: ${velocidade.toStringAsFixed(2)} m/s \n
¡Obs! Es solo una sugerencia, en caso necesario ajuste para las necesidades del proyecto.
      ''';
      break;
    default:
      resultado = '''
Vazão no Trecho: ${vazaoSetor.toStringAsFixed(2)} m³/h  
Tubo recomendado: $tuboRecomendado
Velocidade: ${velocidade.toStringAsFixed(2)} m/s \n
Obs! É apenas uma sugestão, caso necessário ajuste para as necessidades do projeto.
      ''';
  }

  return resultado;
}

double? vazaoSetor(
  double? laminaliquida,
  double? eficiencia,
  double? espacoaspersores,
  double? espacolaterais,
  double? area,
  double? setores,
  double? vazao,
) {
  // return vazaoSetor em double:   double laminaBruta = laminaLiquida / eficienciaIrrigacao * 100;   double tempoFuncionamentoSetor =       laminaBruta / (vazao / (espacaAspersores * espacoLaterais));   double numeroAspersoresNaArea =       (area * 10000) / (espacaAspersores * espacoLaterais);   double numeroAspersoresPorSetor = numeroAspersoresNaArea / setores;   double vazaoSetor = (numeroAspersoresPorSetor * vazao) / 1000;
  // Verifica se algum dos parâmetros é nulo e retorna uma mensagem de erro
  if (laminaliquida == null ||
      eficiencia == null ||
      espacoaspersores == null ||
      espacolaterais == null ||
      area == null ||
      vazao == null ||
      setores == null) {
    return null;
  }

  // Cálculo da lâmina bruta
  double laminaBruta = laminaliquida / eficiencia * 100;

  // Cálculo do tempo de funcionamento do setor
  double tempoFuncionamentoSetor =
      laminaBruta / (vazao / (espacoaspersores * espacolaterais));

  // Cálculo do número de aspersores na área
  double numeroAspersoresNaArea =
      (area * 10000) / (espacoaspersores * espacolaterais);

  // Cálculo do número de aspersores por setor
  double numeroAspersoresPorSetor = numeroAspersoresNaArea / setores;

  // Cálculo da vazão do setor
  double vazaoSetor = (numeroAspersoresPorSetor * vazao) / 1000;

  return double.parse(vazaoSetor.toStringAsFixed(2));
}

List<String>? perdaCargaDistr(
  double diametroPrin,
  double comprimentoPrin,
  double desnivelPrin,
  double numEmissorPrin,
  double vazaoEmissor,
  double perdaTrechoPrincipal,
  double pressaoServico,
  bool retornarMensagem,
  bool localizada,
  double espacamentoLaterais,
  double pressaoIniciotxtField,
  String varIdioma,
) {
  int numeroSaidas = (comprimentoPrin / espacamentoLaterais).round();

  // Cálculo do fator Christiansen com a nova condição e comparação com 'localizada'
  double fatorChristiansen = numeroSaidas == 0 ? 0 : (localizada ? 0.35 : 1.0);
  if (numeroSaidas != 0 && localizada) {
    fatorChristiansen +=
        1.0 / (2 * numeroSaidas) + 0.725 / (6 * math.pow(numeroSaidas, 2));
  }

  double vazaoSetor = vazaoEmissor * numEmissorPrin / 1000;

  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos.
  double perdaCargaSuc =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              fatorChristiansen *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  perdaTrechoPrincipal += perdaCargaSuc;

  // Cálculo da velocidade na principal
  double velocidadeSucao =
      4 * (vazaoSetor / 3600) / (math.pi * math.pow((diametroPrin / 1000), 2));

  // Cálculo da pressão no início do trecho
  double pressaoInicioTrecho = pressaoIniciotxtField - perdaTrechoPrincipal;

  if (retornarMensagem == false) {
    return [
      "${perdaCargaSuc.toStringAsFixed(2)}",
      "${velocidadeSucao.toStringAsFixed(2)}",
      "${pressaoIniciotxtField.toStringAsFixed(2)}",
      "${perdaTrechoPrincipal.toStringAsFixed(2)}",
      "${pressaoInicioTrecho.toStringAsFixed(2)}"
    ];
  }

  if (retornarMensagem == true) {
    String resultado = '';

    if (varIdioma == 'pt') {
      resultado =
          "Perda de Carga no Trecho: ${perdaCargaSuc.toStringAsFixed(2)} mca\n";

      if (localizada) {
        resultado +=
            "Fator Christiansen: ${fatorChristiansen.toStringAsFixed(2)}\n";
      }

      resultado += "Vazão no Trecho: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
          "Velocidade no Trecho: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
          "Pressão no Início da Linha Lateral: ${pressaoIniciotxtField.toStringAsFixed(2)} mca\n"
          "Perdas Acumuladas nos Trechos: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n\n"
          "Pressão no Fim do Trecho: ${pressaoInicioTrecho.toStringAsFixed(2)} mca";
    } else if (varIdioma == 'en') {
      resultado =
          "Head Loss in the Section: ${perdaCargaSuc.toStringAsFixed(2)} mca\n";

      if (localizada) {
        resultado +=
            "Christiansen Factor: ${fatorChristiansen.toStringAsFixed(2)}\n";
      }

      resultado +=
          "Flow in the Section: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
          "Velocity in the Section: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
          "Pressure at the Beginning of the Lateral Line: ${pressaoIniciotxtField.toStringAsFixed(2)} mca\n"
          "Accumulated Losses in the Sections: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n\n"
          "Pressure at the End of the Section: ${pressaoInicioTrecho.toStringAsFixed(2)} mca";
    } else if (varIdioma == 'es') {
      resultado =
          "Pérdida de Carga en el Tramo: ${perdaCargaSuc.toStringAsFixed(2)} mca\n";

      if (localizada) {
        resultado +=
            "Factor Christiansen: ${fatorChristiansen.toStringAsFixed(2)}\n";
      }

      resultado += "Caudal en el Tramo: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
          "Velocidad en el Tramo: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
          "Presión al Inicio de la Línea Lateral: ${pressaoIniciotxtField.toStringAsFixed(2)} mca\n"
          "Pérdidas Acumuladas en los Tramos: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n\n"
          "Presión al Final del Tramo: ${pressaoInicioTrecho.toStringAsFixed(2)} mca";
    }

    return [resultado];
  }
}

double perdaPrinManometrica(
  double diametroPrin,
  double comprimentoPrin,
  double desnivelPrin,
  double numEmissorPrin,
  double vazaoEmissor,
  double perdaTrechoPrincipal,
) {
  double vazaoSetor = vazaoEmissor * numEmissorPrin / 1000;

  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos. private double CalculatePerdaCarga(double vazaoSetor, double coeficiente, double diametro, double comprimento, double desnivel)         {             return Math.Round((((10.647 * Math.Pow((vazaoSetor / 3600.0) / coeficiente, 1.85)) / Math.Pow((diametro) / 1000.0, 4.87)) * Math.Abs(comprimento)) + desnivel, 2);         }
  double perdaCargaSuc =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  perdaTrechoPrincipal += perdaCargaSuc;

  return perdaTrechoPrincipal;
}

double alturaManometricaDouble(
  double pressaoEmissor,
  double perdeCargaFiltro,
  double perdaCargaValvula,
  double alturaEmissor,
  double perdaPrincipal,
  double perdaSucao,
  double? perdaRecalque,
) {
  // PressaoEntrada = _pressaoServico * 1.1;             double somaValores = perdaCargaFiltro + _perdaCargaValvulas + _alturaAspersor + PressaoEntrada + _perdaTrechoPrincipal + _resultadoFinal + _resultadoRecalque;             PerdasDiversas = (_perdaCargaValvulas + _alturaAspersor + _perdaTrechoPrincipal + _resultadoFinal + _resultadoRecalque + perdaCargaFiltro + PressaoEntrada) * 0.05;             AlturaManometrica = somaValores + PerdasDiversas;
  double pressaoEntrada = pressaoEmissor * 1.1;
  double somaValores = perdeCargaFiltro +
      perdaCargaValvula +
      alturaEmissor +
      pressaoEntrada +
      perdaPrincipal +
      perdaSucao +
      (perdaRecalque ?? 0);
  double perdasDiversas = (perdaCargaValvula +
          alturaEmissor +
          perdaPrincipal +
          perdaSucao +
          (perdaRecalque ?? 0) +
          perdeCargaFiltro +
          pressaoEntrada) *
      0.05;
  double alturaManometrica = somaValores + perdasDiversas;

  return alturaManometrica;
}

double testeVoltarPrincipal(
  double diametroPrin,
  double comprimentoPrin,
  double desnivelPrin,
  double numEmissorPrin,
  double vazaoEmissor,
  double somaResultadosTrechos,
) {
  double vazaoSetor = vazaoEmissor * numEmissorPrin / 1000;

  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos. private double CalculatePerdaCarga(double vazaoSetor, double coeficiente, double diametro, double comprimento, double desnivel)         {             return Math.Round((((10.647 * Math.Pow((vazaoSetor / 3600.0) / coeficiente, 1.85)) / Math.Pow((diametro) / 1000.0, 4.87)) * Math.Abs(comprimento)) + desnivel, 2);         }
  double perdaCargaPrin =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  perdaCargaPrin += somaResultadosTrechos;

  return perdaCargaPrin;
}

double somaPerdaCargaPrinDouble(double somaResultadosTrechos) {
  somaResultadosTrechos += somaResultadosTrechos; // Soma a perda de carga atual

  return somaResultadosTrechos;
}

double perdaCargaPrinDouble(
  double diametroPrin,
  double comprimentoPrin,
  double desnivelPrin,
  double numEmissorPrin,
  double vazaoEmissor,
  double somaResultadosTrechos,
) {
  double vazaoSetor = vazaoEmissor * numEmissorPrin / 1000;

  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos. private double CalculatePerdaCarga(double vazaoSetor, double coeficiente, double diametro, double comprimento, double desnivel)         {             return Math.Round((((10.647 * Math.Pow((vazaoSetor / 3600.0) / coeficiente, 1.85)) / Math.Pow((diametro) / 1000.0, 4.87)) * Math.Abs(comprimento)) + desnivel, 2);         }
  double perdaCargaPrin =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  perdaCargaPrin += somaResultadosTrechos;

  return perdaCargaPrin;
}

List<String> perdaCargaSuc(
  double coeficienteSuc,
  double diametroSuc,
  double comprimentoSuc,
  double desnivelSuc,
  double coeficienteRec,
  double diametroRec,
  double comprimentoRec,
  double desnivelRec,
  double vazaoSetor,
) {
  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos. private double CalculatePerdaCarga(double vazaoSetor, double coeficiente, double diametro, double comprimento, double desnivel)         {             return Math.Round((((10.647 * Math.Pow((vazaoSetor / 3600.0) / coeficiente, 1.85)) / Math.Pow((diametro) / 1000.0, 4.87)) * Math.Abs(comprimento)) + desnivel, 2);         }
  double perdaCargaSuc =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / coeficienteSuc, 1.85)) /
                  math.pow((diametroSuc) / 1000.0, 4.87)) *
              (comprimentoSuc.abs()) +
          desnivelSuc;
  double perdaCargaRec =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / coeficienteRec, 1.85)) /
                  math.pow((diametroRec) / 1000.0, 4.87)) *
              (comprimentoRec.abs()) +
          desnivelRec;
  // Cálculo da velocidade na sucção
  double velocidadeSucao =
      4 * (vazaoSetor / 3600) / (math.pi * math.pow((diametroSuc / 1000), 2));

  // Cálculo da velocidade no recalque
  double velocidadeRecalque =
      4 * (vazaoSetor / 3600) / (math.pi * math.pow((diametroRec / 1000), 2));

  return [
    '${perdaCargaSuc.toStringAsFixed(2)}',
    '${velocidadeSucao.toStringAsFixed(2)}',
    '${perdaCargaRec.toStringAsFixed(2)}',
    '${velocidadeRecalque.toStringAsFixed(2)}'
  ];
}

double perdaCargaSucRecDouble(
  double coeficienteSuc,
  double diametroSuc,
  double comprimentoSuc,
  double desnivelSuc,
  double vazaoSetor,
) {
  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos. private double CalculatePerdaCarga(double vazaoSetor, double coeficiente, double diametro, double comprimento, double desnivel)         {             return Math.Round((((10.647 * Math.Pow((vazaoSetor / 3600.0) / coeficiente, 1.85)) / Math.Pow((diametro) / 1000.0, 4.87)) * Math.Abs(comprimento)) + desnivel, 2);         }
  double perdaCargaSuc =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / coeficienteSuc, 1.85)) /
                  math.pow((diametroSuc) / 1000.0, 4.87)) *
              (comprimentoSuc.abs()) +
          desnivelSuc;

  return perdaCargaSuc;
}

List<String>? calcularLinhaLateral(
  double espacoAspersores,
  double vazao,
  double pressaoServico,
  double comprimentoLinhaLateral,
  double desnivel,
  double perdaTrechoDistribuicao,
  double desnivelLinhaLateral,
  bool retornarMensagem,
) {
  desnivel = 0;
  // Verificar se os valores são válidos
  if (comprimentoLinhaLateral <= 0) {
    return [
      "Erro: Por favor, preencha o comprimento da linha lateral com um valor válido."
    ];
  }

  if (desnivelLinhaLateral < 0) {
    return [
      "Erro: Por favor, preencha o desnível da linha lateral com um valor válido."
    ];
  }

  int numeroAspersores = (comprimentoLinhaLateral / espacoAspersores).floor();
  double vazaoLinhaLateral = numeroAspersores * (vazao / 1000);

  double fatorChristiansen = 0.35;
  fatorChristiansen += 1.0 / (2 * numeroAspersores) +
      0.725 / (6 * math.pow(numeroAspersores, 2));

  double variacaoMaximaPermitida = pressaoServico * 0.2;
  double variacaoMaxima =
      variacaoMaximaPermitida - desnivelLinhaLateral - perdaTrechoDistribuicao;

  if (variacaoMaxima < 0) {
    return [
      "Atenção: As perdas estão acima da variação permitida.\n\n" +
          "Variação Máxima Permitida: ${variacaoMaximaPermitida.toStringAsFixed(2)} mca\n" +
          "Desnível Linha Lateral: ${desnivelLinhaLateral.toStringAsFixed(2)} mca\n" +
          "Perda Trecho Distribuição: ${perdaTrechoDistribuicao.toStringAsFixed(2)} mca\n" +
          "Variação Máxima Calculada: ${variacaoMaxima.toStringAsFixed(2)} mca"
    ];
  }

  double diametroTuboHflmax = math.pow(
          (10.641 *
              math.pow((vazaoLinhaLateral / 3600) / 145, 1.85) *
              comprimentoLinhaLateral *
              fatorChristiansen /
              variacaoMaxima),
          0.205) *
      1000;

  // Mapeamento dos diâmetros calculados para os nomes comerciais
  Map<double, String> diametrosComerciais = {
    22: "Tubo 25 mm PN 40",
    27.6: "Tubo 32 mm PN 40",
    35.7: "Tubo 35 mm PN 40",
    48.1: "Tubo 50 mm PN 40",
    72.5: "Tubo 75 mm PN 40",
    97.6: "Tubo 100 mm PN 40",
    120: "Tubo 125 mm PN 40",
    144: "Tubo 150 mm PN 40"
  };

  // Cálculo do tubo superior e inferior
  List<double> diametrosDisponiveis = diametrosComerciais.keys.toList();
  String nomeTuboSuperior = '';
  String nomeTuboInferior = '';
  double tuboSuperior = 0;
  double tuboInferior = 0;

  for (var diametro in diametrosDisponiveis) {
    if (diametro >= diametroTuboHflmax) {
      tuboSuperior = diametro;
      nomeTuboSuperior = diametrosComerciais[diametro]!;
      int index = diametrosDisponiveis.indexOf(diametro);
      if (index > 0) {
        tuboInferior = diametrosDisponiveis[index - 1];
        nomeTuboInferior = diametrosComerciais[tuboInferior]!;
      }
      break;
    }
  }

  if (tuboInferior == 0 && diametroTuboHflmax < diametrosDisponiveis.first) {
    tuboInferior = diametrosDisponiveis.first;
    nomeTuboInferior = diametrosComerciais[tuboInferior]!;
  }

  // Cálculo dos comprimentos reais
  double comprimento2 = 0;
  double comprimento1 = 0;
  double comprimentoReal1 = 0;
  double comprimentoReal2 = 0;

  if (tuboInferior == tuboSuperior) {
    comprimentoReal1 = comprimentoLinhaLateral;
    comprimentoReal2 = 0;
  } else {
    comprimento2 = math.pow(
            (math.pow((tuboSuperior / diametroTuboHflmax), 4.85) - 1) /
                (math.pow((tuboSuperior / tuboInferior), 4.87) - 1),
            (1 / (1.85 + 1))) *
        comprimentoLinhaLateral;
    comprimento1 = comprimentoLinhaLateral - comprimento2;
    comprimentoReal1 = (comprimento1 % 6 == 0)
        ? comprimento1
        : comprimento1 + (6 - (comprimento1 % 6));
    comprimentoReal2 = comprimentoLinhaLateral - comprimentoReal1;
  }

  if (retornarMensagem == false) {
    return [
      "$numeroAspersores",
      "${vazaoLinhaLateral.toStringAsFixed(2)} m³/h",
      "${fatorChristiansen.toStringAsFixed(2)}",
      "${variacaoMaxima.toStringAsFixed(2)} mca",
      "${diametroTuboHflmax.toStringAsFixed(2)} mm",
      "${comprimento1.toStringAsFixed(2)}",
      "${comprimento2.toStringAsFixed(2)}",
      "${comprimentoReal1.toStringAsFixed(2)}",
      "${comprimentoReal2.toStringAsFixed(2)}",
      "$nomeTuboSuperior",
      "$nomeTuboInferior"
    ];
  }

  if (retornarMensagem == true) {
    // Montar a string de resultados
    return [
      "Resultados:\n"
          "Número de Aspersores: $numeroAspersores\n"
          "Vazão da Linha Lateral: ${vazaoLinhaLateral.toStringAsFixed(2)} m³/h\n"
          "Fator de Christiansen: ${fatorChristiansen.toStringAsFixed(2)}\n"
          "Variação Máxima: ${variacaoMaxima.toStringAsFixed(2)} mca\n"
          "Diâmetro do Tubo para Hflmax: ${diametroTuboHflmax.toStringAsFixed(2)} mm\n"
          "Comprimento 1: ${comprimento1.toStringAsFixed(2)}\n"
          "Comprimento 2: ${comprimento2.toStringAsFixed(2)}\n"
          "Comprimento Real 1: ${comprimentoReal1.toStringAsFixed(2)}\n"
          "Comprimento Real 2: ${comprimentoReal2.toStringAsFixed(2)}\n"
          "Tubo do Comprimento 1: $nomeTuboSuperior\n"
          "Tubo do Comprimento 2: $nomeTuboInferior"
    ];
  }
}

String perdaCargaPrin(
  double diametroPrin,
  double comprimentoPrin,
  double desnivelPrin,
  double numEmissorPrin,
  double vazaoEmissor,
  double alturaAspersor,
  double perdaCargaValvulas,
  double pressaoServico,
  double perdaTrechoPrincipal,
  int? queryQuantTrechosPrinc,
  String varIdioma,
) {
  double vazaoSetor = vazaoEmissor * numEmissorPrin / 1000;

  // Cálculo da perda de carga na sucção
  double perdaCargaSuc =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  perdaTrechoPrincipal += perdaCargaSuc;

  // Cálculo da velocidade na principal
  double velocidadeSucao =
      4 * (vazaoSetor / 3600) / (math.pi * math.pow((diametroPrin / 1000), 2));

  // Cálculo da pressão no início do trecho
  double pressaoInicioTrecho = alturaAspersor +
      perdaCargaValvulas +
      (pressaoServico * 1.1) +
      perdaTrechoPrincipal;

  // Número do trecho
  int numeracaoTrecho = (queryQuantTrechosPrinc ?? 0) + 1;

  String resultado;
  switch (varIdioma) {
    case 'pt':
      resultado = '''
Perda de Carga no Trecho ${numeracaoTrecho}: ${perdaCargaSuc.toStringAsFixed(2)} mca
Velocidade na Linha Principal: ${velocidadeSucao.toStringAsFixed(2)} m/s

Pressão no Início do Trecho:
Altura do Aspersor: ${alturaAspersor.toStringAsFixed(2)} mca
Perda de Carga na Válvula: ${perdaCargaValvulas.toStringAsFixed(2)} mca
Pressão no Início da Linha Lateral: ${(pressaoServico * 1.1).toStringAsFixed(2)} mca
Perdas Acumuladas na Principal: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca

Pressão no Início do Trecho: ${pressaoInicioTrecho.toStringAsFixed(2)} mca
      ''';
      break;
    case 'en':
      resultado = '''
Head Loss in Section ${numeracaoTrecho}: ${perdaCargaSuc.toStringAsFixed(2)} mca
Velocity in Main Line: ${velocidadeSucao.toStringAsFixed(2)} m/s

Pressure at the Start of the Section:
Sprinkler Height: ${alturaAspersor.toStringAsFixed(2)} mca
Head Loss in Valve: ${perdaCargaValvulas.toStringAsFixed(2)} mca
Pressure at the Start of the Lateral Line: ${(pressaoServico * 1.1).toStringAsFixed(2)} mca
Accumulated Losses in Main Line: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca

Pressure at the Start of the Section: ${pressaoInicioTrecho.toStringAsFixed(2)} mca
      ''';
      break;
    case 'es':
      resultado = '''
Pérdida de Carga en el Tramo ${numeracaoTrecho}: ${perdaCargaSuc.toStringAsFixed(2)} mca
Velocidad en la Línea Principal: ${velocidadeSucao.toStringAsFixed(2)} m/s

Presión al Inicio del Tramo:
Altura del Aspersor: ${alturaAspersor.toStringAsFixed(2)} mca
Pérdida de Carga en la Válvula: ${perdaCargaValvulas.toStringAsFixed(2)} mca
Presión al Inicio de la Línea Lateral: ${(pressaoServico * 1.1).toStringAsFixed(2)} mca
Pérdidas Acumuladas en la Principal: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca

Presión al Inicio del Tramo: ${pressaoInicioTrecho.toStringAsFixed(2)} mca
      ''';
      break;
    default:
      resultado = '''
Perda de Carga no Trecho ${numeracaoTrecho}: ${perdaCargaSuc.toStringAsFixed(2)} mca
Velocidade na Linha Principal: ${velocidadeSucao.toStringAsFixed(2)} m/s

Pressão no Início do Trecho:
Altura do Aspersor: ${alturaAspersor.toStringAsFixed(2)} mca
Perda de Carga na Válvula: ${perdaCargaValvulas.toStringAsFixed(2)} mca
Pressão no Início da Linha Lateral: ${(pressaoServico * 1.1).toStringAsFixed(2)} mca
Perdas Acumuladas na Principal: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca

Pressão no Início do Trecho: ${pressaoInicioTrecho.toStringAsFixed(2)} mca
      ''';
  }

  return resultado;
}

int fcSomarNumerosInteiros(
  int varNumero1,
  int varNumero2,
) {
  // add two whole numbers
  return varNumero1 + varNumero2;
}

double fcSomarNumerosDouble(
  double varNumero1,
  double varNumero2,
) {
  // add two doubles
  return varNumero1 + varNumero2;
}

double fcSomarListaValoresDouble(List<double> varValoresDouble) {
  // somar uma lista de valores double
  double soma = 0.0;
  for (double valor in varValoresDouble) {
    soma += valor;
  }
  return soma;
}

double calcularPressaoFinal(
  double alturaAspersor,
  double perdaCargaValvulas,
  double pressaoServico,
  double perdaTrechoPrincipal,
) {
  //  return alturaAspersor + perdaCargaValvulas + (pressaoServico * 1.1) + perdaTrechoPrincipal;
  return alturaAspersor +
      perdaCargaValvulas +
      (pressaoServico * 1.1) +
      perdaTrechoPrincipal;
}

List<String>? perdaCargaDistrLocalizada(
  double diametroPrin,
  double comprimentoPrin,
  double desnivelPrin,
  double numEmissorPrin,
  double vazaoEmissor,
  double perdaTrechoPrincipal,
  double pressaoServicos,
  bool retornarMensagem,
  double espacamentoLaterais,
  double numEmissorBloco,
  String varIdioma,
) {
  int numeroSaidas = (comprimentoPrin / espacamentoLaterais).round();

  double fatorChristiansen = numeroSaidas == 0 ? 0 : 0.35;
  if (numeroSaidas != 0) {
    fatorChristiansen +=
        1.0 / (2 * numeroSaidas) + 0.725 / (6 * math.pow(numeroSaidas, 2));
  }

  double vazaoSetor = (vazaoEmissor * (numEmissorBloco).round() / 1000) -
      (numEmissorPrin * (vazaoEmissor / 1000));

  // Verifica se comprimentoPrin é 0 antes de calcular perdaCargaSuc
  double perdaCargaSuc = comprimentoPrin == 0
      ? 0
      : ((10.647 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              fatorChristiansen *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  perdaTrechoPrincipal += perdaCargaSuc;

  // Cálculo da velocidade na principal
  double velocidadeSucao =
      4 * (vazaoSetor / 3600) / (math.pi * math.pow((diametroPrin / 1000), 2));

  // Cálculo da pressão no início do trecho
  double pressaoInicioTrecho = (pressaoServicos) - perdaTrechoPrincipal;

  if (retornarMensagem == false) {
    return [
      "${perdaCargaSuc.toStringAsFixed(2)}",
      "${velocidadeSucao.toStringAsFixed(2)}",
      "${(pressaoServicos).toStringAsFixed(2)}",
      "${perdaTrechoPrincipal.toStringAsFixed(2)}",
      "${pressaoInicioTrecho.toStringAsFixed(2)}",
      "${vazaoSetor.toStringAsFixed(2)}",
      "${fatorChristiansen.toStringAsFixed(2)}",
      "${numeroSaidas.toStringAsFixed(2)}"
    ];
  }

  if (retornarMensagem == true) {
    // Montar a string de resultados
    switch (varIdioma) {
      case 'pt_BR':
        return [
          "Perda de Carga na Distribuição: ${perdaCargaSuc.toStringAsFixed(2)} mca\n"
              "Velocidade na Linha Distribuição: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
              "Pressão no Início da Linha Lateral: ${(pressaoServicos).toStringAsFixed(2)} mca\n"
              "Perdas Acumuladas na Distribuição: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n"
              "Pressão no Fim do Trecho: ${pressaoInicioTrecho.toStringAsFixed(2)} mca\n\n"
              "Vazão no Trecho: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
              "Fator de Christiansen: ${fatorChristiansen.toStringAsFixed(2)}\n"
              "Número de saídas: ${numeroSaidas.toStringAsFixed(2)}"
        ];
      case 'en_US':
        return [
          "Head Loss in Distribution: ${perdaCargaSuc.toStringAsFixed(2)} mca\n"
              "Velocity in Distribution Line: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
              "Pressure at the Beginning of the Lateral Line: ${(pressaoServicos).toStringAsFixed(2)} mca\n"
              "Accumulated Head Loss in Distribution: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n"
              "Pressure at the End of the Section: ${pressaoInicioTrecho.toStringAsFixed(2)} mca\n\n"
              "Flow Rate in the Section: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
              "Christiansen Factor: ${fatorChristiansen.toStringAsFixed(2)}\n"
              "Number of Outlets: ${numeroSaidas.toStringAsFixed(2)}"
        ];
      case 'es_ES':
        return [
          "Pérdida de Carga en la Distribución: ${perdaCargaSuc.toStringAsFixed(2)} mca\n"
              "Velocidad en la Línea de Distribución: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
              "Presión al Inicio de la Línea Lateral: ${(pressaoServicos).toStringAsFixed(2)} mca\n"
              "Pérdidas Acumuladas en la Distribución: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n"
              "Presión al Final del Tramo: ${pressaoInicioTrecho.toStringAsFixed(2)} mca\n\n"
              "Caudal en el Tramo: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
              "Factor de Christiansen: ${fatorChristiansen.toStringAsFixed(2)}\n"
              "Número de Salidas: ${numeroSaidas.toStringAsFixed(2)}"
        ];
      default:
        return [
          "Perda de Carga na Distribuição: ${perdaCargaSuc.toStringAsFixed(2)} mca\n"
              "Velocidade na Linha Distribuição: ${velocidadeSucao.toStringAsFixed(2)} m/s\n"
              "Pressão no Início da Linha Lateral: ${(pressaoServicos).toStringAsFixed(2)} mca\n"
              "Perdas Acumuladas na Distribuição: ${perdaTrechoPrincipal.toStringAsFixed(2)} mca\n"
              "Pressão no Fim do Trecho: ${pressaoInicioTrecho.toStringAsFixed(2)} mca\n\n"
              "Vazão no Trecho: ${vazaoSetor.toStringAsFixed(2)} m³/h\n"
              "Fator de Christiansen: ${fatorChristiansen.toStringAsFixed(2)}\n"
              "Número de saídas: ${numeroSaidas.toStringAsFixed(2)}"
        ];
    }
  }
}

String fcConverterListaParaString(List<String> varLista) {
  // conversor lista para string
  return varLista.join(', ');
}

int fcSubtrairDoisNumerosInteiros(
  String varNumero1,
  String varNumero2,
) {
  // subtract two integers
  int numero1 = int.parse(varNumero1);
  int numero2 = int.parse(varNumero2);

  return numero1 - numero2;
}

double caConverterStringPDouble(String varString) {
  // convert string to double
  try {
    return double.parse(varString);
  } catch (e) {
    return 0.0;
  }
}

double fcRetornarMaiorNumeroListaDouble(List<double> varListaNumeros) {
  // return the largest number in a list
  if (varListaNumeros.isEmpty) {
    return 0;
  }

  double maiorNumero = varListaNumeros[0];

  for (int i = 1; i < varListaNumeros.length; i++) {
    if (varListaNumeros[i] > maiorNumero) {
      maiorNumero = varListaNumeros[i];
    }
  }

  return maiorNumero;
}

double fcMultiplicarNumeros(
  double var1,
  double var2,
) {
  // função multiplicar números
  return var1 * var2 / 1000;
}

String fcNomeMais1(int? var1) {
  // quero uma função que recebe uma variável e neste valor some 1. caso a variável for nula ou não existir retorne "Linha 1". Caso a variável existe some 1 ao valor e retorne Linha "valor somado".
  if (var1 == null || var1 is! int) {
    return "Linha 1";
  } else {
    int result = var1 + 1;
    return "Linha $result";
  }
}

double fcpressaoInicioTrecho(
  double diametroPrin,
  double comprimentoPrin,
  double alturaAspersor,
  double perdaCargaValvulas,
  double pressaoServico,
  double perdaTrechoPrincipal,
  double desnivelPrin,
  double vazaoEmissor,
  double numEmissorPrin,
) {
  // Cálculo da pressão no início do trecho
  double vazaoSetor = vazaoEmissor * numEmissorPrin / 1000;

  // use a mesma formula para calcular perda de carga na sucção e recalque, 2 retornos. private double CalculatePerdaCarga(double vazaoSetor, double coeficiente, double diametro, double comprimento, double desnivel)         {             return Math.Round((((10.647 * Math.Pow((vazaoSetor / 3600.0) / coeficiente, 1.85)) / Math.Pow((diametro) / 1000.0, 4.87)) * Math.Abs(comprimento)) + desnivel, 2);         }
  double perdaCargaPrin =
      ((10.641 * math.pow((vazaoSetor / 3600.0) / 145, 1.85)) /
                  math.pow((diametroPrin) / 1000.0, 4.87)) *
              (comprimentoPrin.abs()) +
          desnivelPrin;

  return alturaAspersor +
      perdaCargaValvulas +
      (pressaoServico * 1.1) +
      perdaTrechoPrincipal +
      perdaCargaPrin;
}

double? fcConverteDiametro(double? diametroInterno) {
  // se 47.7 for selecionado retorne 50, e assim por diante:     21.6: 25.0,     27.8: 32.0,     35.3: 35.0,     47.7: 50.0,     71.5: 75.0,     96: 100.0,     118.2: 125.0,     142: 150.0,     212: 200.0,     261.6: 250.0,     311.2: 300.0,     360.8: 350.0,     409.4: 450.0,
  if (diametroInterno == null) {
    return null;
  }

  if (diametroInterno <= 21.6) {
    return 25;
  } else if (diametroInterno <= 27.8) {
    return 32;
  } else if (diametroInterno <= 35.3) {
    return 35;
  } else if (diametroInterno <= 47.7) {
    return 50;
  } else if (diametroInterno <= 71.5) {
    return 75;
  } else if (diametroInterno <= 96) {
    return 100;
  } else if (diametroInterno <= 118.2) {
    return 125;
  } else if (diametroInterno <= 142) {
    return 150;
  } else if (diametroInterno <= 212) {
    return 200;
  } else if (diametroInterno <= 261.6) {
    return 250;
  } else if (diametroInterno <= 311.2) {
    return 300;
  } else if (diametroInterno <= 360.8) {
    return 350;
  } else if (diametroInterno <= 409.4) {
    return 400;
  } else if (diametroInterno <= 22) {
    return 25;
  } else if (diametroInterno <= 27.6) {
    return 32;
  } else if (diametroInterno <= 35.7) {
    return 35;
  } else if (diametroInterno <= 48.1) {
    return 50;
  } else if (diametroInterno <= 72.5) {
    return 75;
  } else if (diametroInterno <= 97.6) {
    return 100;
  } else if (diametroInterno <= 120) {
    return 125;
  } else if (diametroInterno <= 144) {
    return 150;
  } else {
    return 0;
  }
}

String fcConverteDoubletoString(double var1) {
  // função que converte double em string
  return var1.toString();
}

double selecionarDiametroInterno(
  double diametro,
  double pn,
  double material,
) {
  // Cria um mapa para armazenar os valores de diâmetro interno
  Map<int, double> diametrosInternos = {
    40: 0.0,
    3260: 29.00,
    2560: 22.00,
    2580: 26.00,
    3240: 29.00,
    3540: 35.70,
    5040: 48.10,
    5060: 47.70,
    5080: 46.70,
    7540: 72.50,
    7560: 71.30,
    7580: 70.50,
    10040: 97.60,
    10061: 112.60,
    10080: 94.40,
    10081: 111.80,
    12540: 120.00,
    12560: 120.50,
    12580: 0, // FALSO
    15040: 144.00,
    15061: 162.20,
    15060: 141.80,
    15081: 161.20,
    15126: 156.40,
    20040: 0, // FALSO
    20061: 212.40,
    20081: 210.40,
    25061: 262.60,
    25081: 259.80,
    25126: 252.00,
    30061: 311.20,
    30081: 309.00,
    30126: 299.80,
    35061: 360.80,
    35081: 358.20,
    35126: 347.60,
    40061: 409.40,
    40081: 406.60,
    40126: 394.60,
    3560: 0, // FALSO
    10060: 96.00,
    15080: 140.00,
    10126: 108.40,
    20126: 204.20,
    10147: 112.80,
    15147: 163.40,
    20147: 212.20,
    25147: 262.00,
    30147: 311.60,
    10182: 111.40,
    15182: 161.20,
    20182: 209.60,
    25182: 258.80,
    30182: 308.00,
  };

  // Verifica se o valor de diametro é 0
  if (diametro == 0) {
    return 0.0;
  }

  // Calcula a chave do mapa usando a fórmula
  int chave = (diametro * 100 + pn + material).round();

  // Retorna o diâmetro interno correspondente ou 0 se não encontrado
  return diametrosInternos[chave] ?? 0.0;
}

double? fatorChristiansen(
  double comprimentoPrin,
  double espacamentoLaterais,
) {
  int numeroSaidas = (comprimentoPrin / espacamentoLaterais).round();

  double fatorChristiansen = 0.35;
  fatorChristiansen +=
      1.0 / (2 * numeroSaidas) + 0.725 / (6 * math.pow(numeroSaidas, 2));
  return fatorChristiansen * comprimentoPrin;
}

double? tensaoVaporAgua(double temperatura) {
  /// Fórmula para calcular a tensão de vapor da água em mca
  /// Baseada no Manual de Irrigação: P_vapor (mca) = 0.0623 * exp((17.27 * T) / (T + 237.3))
  double tensaoVapor =
      0.0623 * math.exp((17.27 * temperatura) / (temperatura + 237.3));

  return tensaoVapor;
}

double? pressaoAtmosferica(double altitude) {
  double pressao = 10.33 - (0.00108 * altitude);

  return pressao;
}

double? fatorReducaoLocalizada(
  double? compIniDir,
  double? compIniEsq,
  double? compFinDir,
  double? compFinEsq,
) {
  if (compIniDir == null ||
      compIniEsq == null ||
      compFinDir == null ||
      compFinEsq == null) {
    return 0;
  }

  double baseInicial = compIniDir + compIniEsq;
  double baseFinal = compFinDir + compFinEsq;

  double fator;
  if (baseInicial > baseFinal) {
    fator = baseFinal / baseInicial;
  } else if (baseInicial < baseFinal) {
    fator = baseInicial / baseFinal;
  } else {
    fator = 1.0;
  }

  return fator;
}

double? calcularEmissorLoca(
  int totalEmissorBloco,
  double espacoEmissor,
  double espacoLinhaEmissor,
  double alturaVariavel,
  double? compIniDir,
  double? compIniEsq,
  double? compFinDir,
  double? compFinEsq,
  bool deslocamentoBase,
) {
  // Validar os parâmetros opcionais
  if (compIniDir == null ||
      compIniEsq == null ||
      compFinDir == null ||
      compFinEsq == null) {
    return 0;
  }

  // Calcular as bases
  double baseMaior = compFinDir + compFinEsq;
  double baseMenor = compIniDir + compIniEsq;

  // Cálculo da altura máxima
  double hmax = (2 * totalEmissorBloco * espacoEmissor * espacoLinhaEmissor) /
      (baseMenor + baseMaior);

  // Ajustar a baseMenor proporcionalmente ao deslocamento
  double baseMenorAjustada = baseMenor;
  if (deslocamentoBase) {
    double deslocamento = espacoLinhaEmissor / 2; // Metade do espaçamento
    baseMenorAjustada += (baseMaior - baseMenor) * (deslocamento / hmax);
  }

  // Calcular o número de emissores na primeira linha (P0)
  double P0 = baseMenorAjustada / espacoEmissor;

  // Calcular o número de emissores na última linha (pf)
  double pf = baseMaior / espacoEmissor;

  // --- INÍCIO DA CORREÇÃO ---

  // Calcular o número de linhas PARCIAL (para o loop) e TOTAL (para o 'r')
  int numLinhas; // N de linhas na área parcial (alturaVariavel)
  double numLinhasHmax; // N TOTAL de linhas no bloco (hmax)

  if (deslocamentoBase) {
    // Total de linhas no bloco
    numLinhasHmax = hmax / espacoLinhaEmissor;
    // N de linhas parcial (proporcional)
    numLinhas = ((alturaVariavel * numLinhasHmax) / hmax).round();
  } else {
    // Total de linhas no bloco
    numLinhasHmax = (hmax / espacoLinhaEmissor).floor() + 1;
    // N de linhas parcial
    numLinhas = (alturaVariavel / espacoLinhaEmissor).floor() + 1;
  }

  // Calcular a taxa de crescimento (r)
  double r;
  // Adicionar proteção contra divisão por zero, caso haja 1 linha ou menos
  if (numLinhasHmax <= 1) {
    r = 0.0;
  } else {
    // Cálculo de 'r' AGORA USA A VARIÁVEL CORRETA (numLinhasHmax) em ambos os casos.
    r = (pf - P0) / (numLinhasHmax - 1);
  }

  // --- FIM DA CORREÇÃO ---

  // Calcular o número total de emissores na área
  int totalEmissorArea = 0;
  for (int i = 0; i < numLinhas; i++) {
    int pontos = (P0 + r * i).round();
    totalEmissorArea += pontos;
  }

  return totalEmissorArea.toDouble();
}

double variacaoCalculada(
  double pressaoFimIniDir,
  double pressaoFimIniEsq,
  double pressaoFimFinDir,
  double pressaoFimFinEsq,
  double pressaoInicio,
  List<ViewLinhaDistribuicaoRow> pressaoFimDistr,
) {
  // Substitui valores nulos por 0
  pressaoFimIniDir ??= 0;
  pressaoFimIniEsq ??= 0;
  pressaoFimFinDir ??= 0;
  pressaoFimFinEsq ??= 0;

  // Inicializa as pressões
  double? maiorPressao;
  double? menorPressao;

  // Função auxiliar para atualizar maior e menor pressão
  void atualizarPressao(double? pressao) {
    if (pressao != null) {
      if (maiorPressao == null || pressao > maiorPressao!) {
        maiorPressao = pressao;
      }
      if (menorPressao == null || pressao < menorPressao!) {
        menorPressao = pressao;
      }
    }
  }

  // Verifica pressões iniciais
  atualizarPressao(pressaoFimIniDir);
  atualizarPressao(pressaoFimIniEsq);
  atualizarPressao(pressaoFimFinDir);
  atualizarPressao(pressaoFimFinEsq);

  // Coleta todas as pressões finais da lista pressaoFimDistr
  List<double> pressaoFimUsada = [];
  if (pressaoFimDistr != null) {
    for (var row in pressaoFimDistr) {
      double? pressao;
      try {
        // Tenta usar pressaoFimVariavel; se for nulo ou 0, usa pressaoFim
        pressao =
            (row.pressaoFimVariavel == null || row.pressaoFimVariavel == 0)
                ? row.pressaoFim
                : row.pressaoFimVariavel;
      } catch (e) {
        // Em caso de erro, usa pressaoFim como fallback
        pressao = row.pressaoFim;
      }

      if (pressao != null) {
        pressaoFimUsada.add(pressao);
        atualizarPressao(
            pressao); // Atualiza as pressões com os valores da lista pressaoFimUsada
      }
    }
  }

  // Verifica a menor pressão entre todas
  for (var pressao in pressaoFimUsada) {
    atualizarPressao(pressao);
  }

  if (menorPressao == null || pressaoInicio == null) {
    return 0; // Retorna nulo se não houver pressões válidas
  }

  // Verifica se todas as pressões são maiores que pressaoInicio
  bool todasMaiores = maiorPressao != null && maiorPressao! > pressaoInicio;

  // Calcula a variação
  double variacao;
  if (todasMaiores) {
    variacao = maiorPressao! - menorPressao!;
  } else {
    variacao = pressaoInicio - menorPressao!;
  }

  return variacao;
}

DateTime fcAdicionarMesEmData(
  DateTime varData,
  int varMeses,
) {
  // add month to a date keeping the day even if the month is different than 30 days, return the next day when the date does not exist
  var newMonth = varData.month + varMeses;
  var newYear = varData.year;

  if (newMonth > 12) {
    newYear += newMonth ~/ 12;
    newMonth = newMonth % 12;
  }

  var newDay = varData.day;
  var newDate = DateTime(newYear, newMonth, newDay);

  if (newDate.month != newMonth) {
    newDate = DateTime(newYear, newMonth + 1, 1);
  }

  return newDate;
}

dynamic converterStringJson(String texto) {
  // quero uma função para conveter string em json
  return json.decode(texto);
}

String? fcConverterStringMinusculo(String varString) {
  // convert text to lowercase
  return varString.toLowerCase();
}

String? fcRemoverCaracteresEEspacosString(String varString) {
  // remover caracteres e espaços de uma string, substituir as letras com acento por letras sem acentos e trocar ç por c
  // Remove caracteres especiais and spaces, replace accented letters, and 'ç' with 'c'
  varString =
      varString.replaceAll(RegExp(r'[^\w\s]'), ''); // Remove special characters
  varString = varString
      .replaceAll('á', 'a')
      .replaceAll('à', 'a')
      .replaceAll('ã', 'a')
      .replaceAll('â', 'a')
      .replaceAll('é', 'e')
      .replaceAll('ê', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ô', 'o')
      .replaceAll('õ', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ç', 'c'); // Replace accented letters and 'ç'
  varString = varString.replaceAll(' ', ''); // Remove spaces
  return varString;
}

int? caConverterStringPInteiro(String nomeString) {
  // função que converte string em inteiro
  try {
    return int.parse(nomeString);
  } catch (e) {
    return null; // Retorna null se a conversão falhar
  }
}
