// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> acRelatorioPDFIngles(
    String? proprietario,
    String? fazenda,
    String? municipio,
    String? cultura,
    String? telefone,
    String? sistemaIrrigacao,
    int? eficienciaIrrigacao,
    double? laminaLiquida,
    double? laminaBruta,
    int? turnoRega,
    int? numeroSetores,
    double? areaIrrigada,
    double? funcionamentoSetor,
    double? irrigacaoDia,
    double? aspersoresSetor,
    double? aspersoresArea,
    double? espacamentoAspersores,
    double? espacamentoLaterais,
    String? modeloEmissor,
    double? pressaoEmissor,
    double? vazaoEmissor,
    String? marcaBomba,
    String? modeloBomba,
    int? numeroEstagio,
    double? diametroRotor,
    double? rotacao,
    double? pressaoPrevista,
    double? folgaPressao,
    double? potenciaBomba,
    double? potenciaMotor,
    double? potenciaComercial,
    double? rendimento,
    double? vazaoSetor,
    double? alturaManometrica,
    double? perdaCargaSuccao,
    double? perdaCargaRecalque,
    double? perdaCargaFiltro,
    double? perdaCargaPrincipal,
    double? perdaCargaValvulas,
    double? alturaEmissor,
    double? pressaoEntradaLaterais,
    double? perdasDiversas,
    double? espacoPlanta,
    double? espacoLinhasPlanta,
    double? fatorCobertura,
    double? capacidadeCampo,
    double? pontoMurcha,
    double? profundidadeEfetiva,
    double? fAgua,
    double? densidadeSolo,
    double? capacidadeRealAgua,
    double? evapoReferencia,
    double? coeficienteCultura,
    double? evapoCultura,
    double? calcLaminaLiquida,
    int? tipoBombeamento,
    String? marcaBombaSerie2,
    String? marcaBombaparalelo1,
    String? marcaBombaparalelo2,
    String? modeloBombaSerie2,
    String? modeloBombaparalelo1,
    String? modeloBombaparalelo2,
    int? numeroEstagioserie2,
    int? numeroEstagioparalelo1,
    int? numeroEstagioparalelo2,
    double? diametroRotorserie2,
    double? diametroRotorparalelo1,
    double? diametroRotorparalelo2,
    double? rotacaoserie2,
    double? rotacaoparalelo1,
    double? rotacaoparalelo2,
    double? pressaoPrevistaserie2,
    double? pressaoPrevistaparalelo1,
    double? pressaoPrevistaparalelo2,
    double? folgaPressaoserie2,
    double? folgaPressaoparalelo1,
    double? folgaPressaoparalelo2,
    double? potenciaBombaserie2,
    double? potenciaBombaparalelo1,
    double? potenciaBombaparalelo2,
    double? potenciaMotorserie2,
    double? potenciaMotorparalelo1,
    double? potenciaMotorparalelo2,
    double? potenciaComercialserie2,
    double? potenciaComercialparalelo1,
    double? potenciaComercialparalelo2,
    double? rendimentoserie2,
    double? rendimentoparalelo1,
    double? rendimentoparalelo2,
    double? vazaprevistaserie2,
    double? vazaprevistaparalelo1,
    double? vazaprevistaparalelo2,
    String? tubulacaoSuccao,
    double? comprimentoSuccao,
    String? tubulacaoRecalque,
    double? comprimentoRecalque,
    List<TblLinhaPrincipalRow>? listViewLinhaPrincipal,
    List<ViewListaTblLinhaPrincipalTrechosRow>? listViewLinhaPrincipalTrecho,
    List<TblSetoresRow>? listViewTblSetores,
    List<TblBlocosRow>? listViewTblBlocos,
    List<TblLinhaDistribuicaoRow>? listViewTblLinhaDistribuicao,
    List<ViewListaBlocosRow>? listViewListaBloco,
    int? countSerie,
    int? countParalelo,
    double? npshDisponivel,
    double? npshRequerido,
    String? npshCondicao) async {
  final pw.Document pdf = pw.Document();

  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.all(20),
      build: (context) => [
        // Report Title
        pw.Center(
          child: pw.Text(
            'Technical Sheet',
            style: pw.TextStyle(
              fontSize: 13,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ),
        pw.SizedBox(height: 20),

        // Client Data
        _buildSecaoTitulo('Client Data'),
        _buildTabelaDadosCliente(proprietario, fazenda, municipio, cultura,
            telefone, sistemaIrrigacao),
        pw.Divider(thickness: 2),

        // System Management
        _buildSecaoTitulo('Project Data'),
        _buildTabelaManejoSistema(
            laminaLiquida,
            eficienciaIrrigacao,
            laminaBruta,
            turnoRega,
            areaIrrigada,
            numeroSetores,
            funcionamentoSetor,
            irrigacaoDia,
            aspersoresSetor,
            aspersoresArea,
            espacamentoAspersores,
            espacamentoLaterais,
            espacoPlanta,
            espacoLinhasPlanta,
            fatorCobertura,
            capacidadeCampo,
            pontoMurcha,
            profundidadeEfetiva,
            fAgua,
            densidadeSolo,
            capacidadeRealAgua,
            evapoReferencia,
            coeficienteCultura,
            evapoCultura,
            calcLaminaLiquida),
        pw.Divider(thickness: 2),

        // Emitter Characteristics
        _buildSecaoTitulo('Emitter Characteristics'),
        _buildTabelaCaracteristicasEmissor(
            modeloEmissor, pressaoEmissor, vazaoEmissor),
        pw.Divider(thickness: 2),

        // Manometric Height
        _buildSecaoTitulo('Manometric Height'),
        _buildTabelaAlturaManometrica(
            alturaManometrica,
            perdaCargaSuccao,
            perdaCargaRecalque,
            perdaCargaFiltro,
            perdaCargaPrincipal,
            perdaCargaValvulas,
            alturaEmissor,
            pressaoEntradaLaterais,
            perdasDiversas),
        pw.Divider(thickness: 2),

        // Pump Characteristics
        _buildSecaoTitulo('Pump Characteristics'),
        _buildTabelaCaracteristicasBomba(
            marcaBomba,
            modeloBomba,
            numeroEstagio,
            diametroRotor,
            rotacao,
            pressaoPrevista,
            folgaPressao,
            potenciaBomba,
            potenciaMotor,
            potenciaComercial,
            rendimento,
            vazaoSetor,
            tipoBombeamento,
            marcaBombaSerie2,
            modeloBombaSerie2,
            numeroEstagioserie2,
            diametroRotorserie2,
            rotacaoserie2,
            pressaoPrevistaserie2,
            folgaPressaoserie2,
            potenciaBombaserie2,
            potenciaMotorserie2,
            potenciaComercialserie2,
            rendimentoserie2,
            vazaprevistaserie2,
            marcaBombaparalelo1,
            modeloBombaparalelo1,
            numeroEstagioparalelo1,
            diametroRotorparalelo1,
            rotacaoparalelo1,
            pressaoPrevistaparalelo1,
            folgaPressaoparalelo1,
            potenciaBombaparalelo1,
            potenciaMotorparalelo1,
            potenciaComercialparalelo1,
            rendimentoparalelo1,
            vazaprevistaparalelo1,
            marcaBombaparalelo2,
            modeloBombaparalelo2,
            numeroEstagioparalelo2,
            diametroRotorparalelo2,
            rotacaoparalelo2,
            pressaoPrevistaparalelo2,
            folgaPressaoparalelo2,
            potenciaBombaparalelo2,
            potenciaMotorparalelo2,
            potenciaComercialparalelo2,
            rendimentoparalelo2,
            vazaprevistaparalelo2,
            countSerie,
            countParalelo),
        pw.Divider(thickness: 2),

        // NPSH in Pumping
        _buildSecaoTitulo('NPSH in Pumping'),
        _buildTabelaNpsh(npshDisponivel, npshRequerido, npshCondicao),
        pw.Divider(thickness: 2),

        // Suction and Discharge
        _buildSecaoTitulo('Suction and Discharge'),
        _buildTabelaSucaoRecalque(tubulacaoSuccao, comprimentoSuccao,
            tubulacaoRecalque, comprimentoRecalque),
        pw.Divider(thickness: 2),

        // Main Line General Container
        _buildContainerGeralLinhaPrincipal(
          listViewLinhaPrincipal,
          listViewLinhaPrincipalTrecho,
        ),

        pw.Divider(thickness: 2), // Divider

        // General Container for Sectors
        _buildContainerGeralSetores(
          listViewTblSetores,
          listViewTblBlocos,
          listViewTblLinhaDistribuicao,
          listViewListaBloco,
        ),
      ],
      footer: (context) {
        return pw.Container(
          alignment: pw.Alignment.centerRight,
          margin: const pw.EdgeInsets.only(top: 10),
          child: pw.Text(
            'Page ${context.pageNumber} of ${context.pagesCount}',
            style: pw.TextStyle(fontSize: 9, color: PdfColors.grey),
          ),
        );
      },
    ),
  );

  // Print or save the PDF
  await Printing.layoutPdf(
    onLayout: (format) async => pdf.save(),
  );
}

// Helper functions to create PDF sections

pw.Widget _buildSecaoTitulo(String titulo) {
  return pw.Center(
    child: pw.Text(
      titulo,
      style: pw.TextStyle(
        fontSize: 11,
        fontWeight: pw.FontWeight.bold,
      ),
    ),
  );
}

pw.Widget _buildTabelaDadosCliente(
    String? proprietario,
    String? fazenda,
    String? municipio,
    String? cultura,
    String? telefone,
    String? sistemaIrrigacao) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: [
      pw.TableRow(
        children: [
          _buildCelulaTabela('Owner:', proprietario ?? ''),
          _buildCelulaTabela('City:', municipio ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Farm:', fazenda ?? ''),
          _buildCelulaTabela('Phone:', telefone?.toString() ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Crop:', cultura ?? ''),
          _buildCelulaTabela('Irrigation System:', sistemaIrrigacao ?? ''),
        ],
      ),
    ],
  );
}

pw.Widget _buildTabelaManejoSistema(
    double? laminaLiquida,
    int? eficienciaIrrigacao,
    double? laminaBruta,
    int? turnoRega,
    double? areaIrrigada,
    int? numeroSetores,
    double? funcionamentoSetor,
    double? irrigacaoDia,
    double? aspersoresSetor,
    double? aspersoresArea,
    double? espacamentoAspersores,
    double? espacamentoLaterais,
    double? espacoPlanta,
    double? espacoLinhasPlanta,
    double? fatorCobertura,
    double? capacidadeCampo,
    double? pontoMurcha,
    double? profundidadeEfetiva,
    double? fAgua,
    double? densidadeSolo,
    double? capacidadeRealAgua,
    double? evapoReferencia,
    double? coeficienteCultura,
    double? evapoCultura,
    double? calcLaminaLiquida) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: [
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Spacing between plants:', '${espacoPlanta?.toString() ?? ''} m'),
          _buildCelulaTabela('Spacing between plant rows:',
              '${espacoLinhasPlanta?.toString() ?? ''} m'),
          _buildCelulaTabela(
              'Coverage Factor:', fatorCobertura?.toString() ?? ''),
        ],
      ),
      if (calcLaminaLiquida != null) ...[
        pw.TableRow(
          children: [
            _buildCelulaTabela(
                'Field Capacity:', '${capacidadeCampo?.toString() ?? ''} %'),
            _buildCelulaTabela(
                'Wilting Point:', '${pontoMurcha?.toString() ?? ''} %'),
            _buildCelulaTabela('Effective Depth:',
                '${profundidadeEfetiva?.toString() ?? ''} cm'),
          ],
        ),
        pw.TableRow(
          children: [
            _buildCelulaTabela(
                'Water Availability Factor:', fAgua?.toString() ?? ''),
            _buildCelulaTabela(
                'Soil Density:', '${densidadeSolo?.toString() ?? ''} g/cm³'),
            _buildCelulaTabela(
                'RCA:', '${capacidadeRealAgua?.toString() ?? ''} mm'),
          ],
        ),
        pw.TableRow(
          children: [
            _buildCelulaTabela(
                'ET0:', '${evapoReferencia?.toString() ?? ''} mm'),
            _buildCelulaTabela('Kc:', coeficienteCultura?.toString() ?? ''),
            _buildCelulaTabela('ETC:', '${evapoCultura?.toString() ?? ''} mm'),
          ],
        ),
      ],
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Net Irrigation Depth:', '${laminaLiquida?.toString() ?? ''} mm'),
          _buildCelulaTabela(
              'Irrigation Efficiency:', '${eficienciaIrrigacao ?? ''} %'),
          _buildCelulaTabela(
              'Gross Irrigation Depth:', '${laminaBruta?.toString() ?? ''} mm'),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Irrigation Cycle:', '${turnoRega?.toString() ?? ''} days'),
          _buildCelulaTabela(
              'Irrigated Area:', '${areaIrrigada?.toString() ?? ''} ha'),
          _buildCelulaTabela(
              'Number of Sectors:', numeroSetores?.toString() ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Sector Operation Time:',
              '${funcionamentoSetor?.toString() ?? ''} h'),
          _buildCelulaTabela(
              'Daily Irrigation Time:', '${irrigacaoDia?.toString() ?? ''} h'),
          _buildCelulaTabela(
              'Emitters per Sector:', aspersoresSetor?.toString() ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Emitters in Area:', aspersoresArea?.toString() ?? ''),
          _buildCelulaTabela('Spacing between Emitters:',
              '${espacamentoAspersores?.toString() ?? ''} m'),
          _buildCelulaTabela('Spacing between Lines:',
              '${espacamentoLaterais?.toString() ?? ''} m'),
        ],
      ),
    ],
  );
}

pw.Widget _buildTabelaCaracteristicasEmissor(
    String? modeloEmissor, double? pressaoEmissor, double? vazaoEmissor) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: [
      pw.TableRow(
        children: [
          _buildCelulaTabela('Model / Nozzle:', modeloEmissor ?? ''),
          _buildCelulaTabela(
              'Pressure:', '${pressaoEmissor?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'Flow Rate:', '${vazaoEmissor?.toString() ?? ''} L/h'),
        ],
      ),
    ],
  );
}

pw.Widget _buildTabelaAlturaManometrica(
    double? alturaManometrica,
    double? perdaCargaSuccao,
    double? perdaCargaRecalque,
    double? perdaCargaFiltro,
    double? perdaCargaPrincipal,
    double? perdaCargaValvulas,
    double? alturaEmissor,
    double? pressaoEntradaLaterais,
    double? perdasDiversas) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: [
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Suction Loss:', '${perdaCargaSuccao?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'Discharge Loss:', '${perdaCargaRecalque?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'Filter Loss:', '${perdaCargaFiltro?.toString() ?? ''} mca'),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Main Line Loss:',
              '${perdaCargaPrincipal?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'Valve Loss:', '${perdaCargaValvulas?.toString() ?? ''} mca'),
          _buildCelulaTabela('Entry Pressure:',
              '${pressaoEntradaLaterais?.toString() ?? ''} mca'),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Emitter Height:', '${alturaEmissor?.toString() ?? ''} m'),
          _buildCelulaTabela(
              'Various Losses:', '${perdasDiversas?.toString() ?? ''} mca'),
          _buildCelulaTabela('Manometric Height:',
              '${alturaManometrica?.toString() ?? ''} mca'),
        ],
      ),
    ],
  );
}

pw.Widget _buildTabelaCaracteristicasBomba(
    String? marcaBomba,
    String? modeloBomba,
    int? numeroEstagio,
    double? diametroRotor,
    double? rotacao,
    double? pressaoPrevista,
    double? folgaPressao,
    double? potenciaBomba,
    double? potenciaMotor,
    double? potenciaComercial,
    double? rendimento,
    double? vazaoSetor,
    int? tipoBombeamento,
    String? marcaBombaSerie2,
    String? modeloBombaSerie2,
    int? numeroEstagioserie2,
    double? diametroRotorserie2,
    double? rotacaoserie2,
    double? pressaoPrevistaserie2,
    double? folgaPressaoserie2,
    double? potenciaBombaserie2,
    double? potenciaMotorserie2,
    double? potenciaComercialserie2,
    double? rendimentoserie2,
    double? vazaprevistaserie2,
    String? marcaBombaparalelo1,
    String? modeloBombaparalelo1,
    int? numeroEstagioparalelo1,
    double? diametroRotorparalelo1,
    double? rotacaoparalelo1,
    double? pressaoPrevistaparalelo1,
    double? folgaPressaoparalelo1,
    double? potenciaBombaparalelo1,
    double? potenciaMotorparalelo1,
    double? potenciaComercialparalelo1,
    double? rendimentoparalelo1,
    double? vazaprevistaparalelo1,
    String? marcaBombaparalelo2,
    String? modeloBombaparalelo2,
    int? numeroEstagioparalelo2,
    double? diametroRotorparalelo2,
    double? rotacaoparalelo2,
    double? pressaoPrevistaparalelo2,
    double? folgaPressaoparalelo2,
    double? potenciaBombaparalelo2,
    double? potenciaMotorparalelo2,
    double? potenciaComercialparalelo2,
    double? rendimentoparalelo2,
    double? vazaprevistaparalelo2,
    int? countSerie,
    int? countParalelo) {
  List<pw.TableRow> rows = []; // Declaração da lista rows

  String titulo;
  switch (tipoBombeamento) {
    case 1:
      titulo = 'Single Pump';
      break;
    case 2:
      titulo = 'Pumps in Series: $countSerie';
      break;
    case 3:
      titulo = 'Pumps in Parallel: $countParalelo';
      break;
    case 23:
      titulo =
          'Pumps in Series: $countSerie / Pumps in Parallel: $countParalelo';
      break;
    case 234:
      titulo = 'Series / Parallel Pumping';
      break;

    case 24:
      titulo = 'Pumps in Series';
      break;

    case 34:
      titulo = 'Pumps in Parallel';
      break;
    default:
      titulo = 'Unknown Pumping Type';
  }

  // Adiciona o título da tabela centralizado na página
  rows.add(pw.TableRow(
    children: [
      pw.Container(
        alignment: pw.Alignment.center, // Centraliza horizontalmente
        child: pw.Text(
          titulo,
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
          textAlign: pw.TextAlign.center,
        ),
      ),
    ],
  ));

  // Adiciona uma linha vazia para separação (opcional)
  rows.add(pw.TableRow(
    children: [
      pw.Container(height: 10), // Linha vazia para separação
    ],
  ));

  // Parâmetros comuns para todos os tipos de bombeamento
  if ([1, 2, 3, 23, 24, 234].contains(tipoBombeamento)) {
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Brand:', marcaBomba ?? ''),
        _buildCelulaTabela('Model:', modeloBomba ?? ''),
        _buildCelulaTabela(
            'Number of Stages:', numeroEstagio?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Rotor Diameter:', '${diametroRotor?.toString() ?? ''} mm'),
        _buildCelulaTabela('Rotation:', '${rotacao?.toString() ?? ''} rpm'),
        _buildCelulaTabela('Efficiency:', '${rendimento?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Predicted Pressure:', '${pressaoPrevista?.toString() ?? ''} mca'),
        _buildCelulaTabela(
            'Pressure Margin:', '${folgaPressao?.toString() ?? ''} mca'),
        _buildCelulaTabela(
            'Pump Flow Rate:', '${vazaoSetor?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Pump Power:', '${potenciaBomba?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Motor Power:', '${potenciaMotor?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Commercial Power:', '${potenciaComercial?.toString() ?? ''} cv'),
      ],
    ));
    // Linha de separação
    rows.add(pw.TableRow(
      children: [
        pw.Container(height: 10), // Linha vazia para separação
      ],
    ));
  }

  // Parâmetros para tipo_bombeamento == 2
  if ([234, 24].contains(tipoBombeamento)) {
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Brand:', marcaBombaSerie2 ?? ''),
        _buildCelulaTabela('Model:', modeloBombaSerie2 ?? ''),
        _buildCelulaTabela(
            'Number of Stages:', numeroEstagioserie2?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Rotor Diameter:', '${diametroRotorserie2?.toString() ?? ''} mm'),
        _buildCelulaTabela(
            'Rotation:', '${rotacaoserie2?.toString() ?? ''} rpm'),
        _buildCelulaTabela(
            'Efficiency:', '${rendimentoserie2?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Predicted Pressure:',
            '${pressaoPrevistaserie2?.toString() ?? ''} mca'),
        _buildCelulaTabela(
            'Pressure Margin:', '${folgaPressaoserie2?.toString() ?? ''} mca'),
        _buildCelulaTabela(
            'Pump Flow Rate:', '${vazaprevistaserie2?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Pump Power:', '${potenciaBombaserie2?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Motor Power:', '${potenciaMotorserie2?.toString() ?? ''} cv'),
        _buildCelulaTabela('Commercial Power:',
            '${potenciaComercialserie2?.toString() ?? ''} cv'),
      ],
    ));
    // Linha de separação
    rows.add(pw.TableRow(
      children: [
        pw.Container(height: 10), // Linha vazia para separação
      ],
    ));
  }

  // Adiciona as características do segundo conjunto de bombas
  if ([234, 34].contains(tipoBombeamento)) {
    // Adiciona o título para Bombeamento em Série / Paralelo se tipo_bombeamento for 23
    if (tipoBombeamento == 234) {
      // Adiciona o título centralizado na página
      rows.add(pw.TableRow(
        children: [
          pw.Container(
            alignment: pw.Alignment.center, // Centraliza horizontalmente
            child: pw.Text(
              'Series / Parallel Pumping',
              style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
              textAlign: pw.TextAlign.center,
            ),
          ),
        ],
      ));

      // Linha de separação após o título
      rows.add(pw.TableRow(
        children: [
          pw.Container(height: 10), // Linha vazia para separação
        ],
      ));
    }

    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Brand:', marcaBombaparalelo1 ?? ''),
        _buildCelulaTabela('Model:', modeloBombaparalelo1 ?? ''),
        _buildCelulaTabela(
            'Number of Stages:', numeroEstagioparalelo1?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Rotor Diameter:',
            '${diametroRotorparalelo1?.toString() ?? ''} mm'),
        _buildCelulaTabela(
            'Rotation:', '${rotacaoparalelo1?.toString() ?? ''} rpm'),
        _buildCelulaTabela(
            'Efficiency:', '${rendimentoparalelo1?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Predicted Pressure:',
            '${pressaoPrevistaparalelo1?.toString() ?? ''} mca'),
        _buildCelulaTabela('Pressure Margin:',
            '${folgaPressaoparalelo1?.toString() ?? ''} mca'),
        _buildCelulaTabela('Pump Flow Rate:',
            '${vazaprevistaparalelo1?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Pump Power:', '${potenciaBombaparalelo1?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Motor Power:', '${potenciaMotorparalelo1?.toString() ?? ''} cv'),
        _buildCelulaTabela('Commercial Power:',
            '${potenciaComercialparalelo1?.toString() ?? ''} cv'),
      ],
    ));
    // Linha de separação
    rows.add(pw.TableRow(
      children: [
        pw.Container(height: 10), // Linha vazia para separação
      ],
    ));

    // Adiciona as características do segundo conjunto de bombas
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Brand:', marcaBombaparalelo2 ?? ''),
        _buildCelulaTabela('Model:', modeloBombaparalelo2 ?? ''),
        _buildCelulaTabela(
            'Number of Stages:', numeroEstagioparalelo2?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Rotor Diameter:',
            '${diametroRotorparalelo2?.toString() ?? ''} mm'),
        _buildCelulaTabela(
            'Rotation:', '${rotacaoparalelo2?.toString() ?? ''} rpm'),
        _buildCelulaTabela(
            'Efficiency:', '${rendimentoparalelo2?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Predicted Pressure:',
            '${pressaoPrevistaparalelo2?.toString() ?? ''} mca'),
        _buildCelulaTabela('Pressure Margin:',
            '${folgaPressaoparalelo2?.toString() ?? ''} mca'),
        _buildCelulaTabela('Pump Flow Rate:',
            '${vazaprevistaparalelo2?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Pump Power:', '${potenciaBombaparalelo2?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Motor Power:', '${potenciaMotorparalelo2?.toString() ?? ''} cv'),
        _buildCelulaTabela('Commercial Power:',
            '${potenciaComercialparalelo2?.toString() ?? ''} cv'),
      ],
    ));
    // Linha de separação
    rows.add(pw.TableRow(
      children: [
        pw.Container(height: 10), // Linha vazia para separação
      ],
    ));
  }

  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: rows,
  );
}

pw.Widget _buildTabelaNpsh(
    double? npshDisponivel, double? npshRequerido, String? npshCondicao) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: [
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Available NPSH:', '${npshDisponivel?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'Required NPSH:', '${npshRequerido?.toString() ?? ''} mca'),
          _buildCelulaTabela('Operating Condition:', '${npshCondicao ?? ''}'),
        ],
      ),
    ],
  );
}

pw.Widget _buildTabelaSucaoRecalque(
  String? tubulacaoSuccao,
  double? comprimentoSuccao,
  String? tubulacaoRecalque,
  double? comprimentoRecalque,
) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300),
    children: [
      pw.TableRow(
        children: [
          _buildCelulaTabela('Suction Pipe:', tubulacaoSuccao ?? ''),
          _buildCelulaTabela(
              'Suction Length:', comprimentoSuccao?.toStringAsFixed(2) ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Discharge Pipe:', tubulacaoRecalque ?? ''),
          _buildCelulaTabela('Discharge Length:',
              comprimentoRecalque?.toStringAsFixed(2) ?? ''),
        ],
      ),
    ],
  );
}

pw.Widget _buildContainerGeralLinhaPrincipal(
  List<TblLinhaPrincipalRow>? listViewLinhaPrincipal,
  List<ViewListaTblLinhaPrincipalTrechosRow>? listViewLinhaPrincipalTrecho,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text('Main Lines',
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 10),
      pw.ListView.builder(
        itemCount: listViewLinhaPrincipal?.length ?? 0,
        itemBuilder: (context, index) {
          final linhaPrincipal = listViewLinhaPrincipal![index];
          return _buildColumnTrechos(
            linhaPrincipal.nome,
            listViewLinhaPrincipalTrecho,
          );
        },
      ),
    ],
  );
}

pw.Widget _buildColumnTrechos(
  String? nomeTrecho,
  List<ViewListaTblLinhaPrincipalTrechosRow>? listViewLinhaPrincipalTrecho,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      // Trecho Name
      pw.Text(nomeTrecho ?? '',
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 5),
      // Table of values
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        children: [
          pw.TableRow(
            children: [
              _buildCelulaTabela('Line', ''),
              _buildCelulaTabela('Diameter (mm)', ''),
              _buildCelulaTabela('Length (m)', ''),
              _buildCelulaTabela('Head Loss (mca)', ''),
              _buildCelulaTabela('Flow Rate (m³/h)', ''),
              _buildCelulaTabela('Initial Pressure (mca)', ''),
            ],
          ),
          // Fill with section data
          for (var trecho in listViewLinhaPrincipalTrecho!)
            pw.TableRow(
              children: [
                _buildCelulaTabela(trecho.nome ?? '', ''),
                _buildCelulaTabela(trecho.nomeTubo ?? '', ''),
                _buildCelulaTabela(
                    trecho.comprimento?.toStringAsFixed(2) ?? '', ''),
                _buildCelulaTabela(
                    trecho.perdaCarga?.toStringAsFixed(2) ?? '', ''),
                _buildCelulaTabela(trecho.vazao?.toStringAsFixed(2) ?? '', ''),
                _buildCelulaTabela(
                    trecho.pressaoInicio?.toStringAsFixed(2) ?? '', ''),
              ],
            ),
        ],
      ),
      pw.SizedBox(height: 10),
    ],
  );
}

pw.Widget _buildContainerGeralSetores(
  List<TblSetoresRow>? listViewTblSetores,
  List<TblBlocosRow>? listViewTblBlocos,
  List<TblLinhaDistribuicaoRow>? listViewTblLinhaDistribuicao,
  List<ViewListaBlocosRow>? listViewListaBloco,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text('Sectors',
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 10),
      pw.ListView.builder(
        itemCount: listViewTblSetores?.length ?? 0,
        itemBuilder: (context, index) {
          final setor = listViewTblSetores![index];
          return _buildColumnBlocos(
            setor.nome,
            listViewTblBlocos,
            listViewTblLinhaDistribuicao,
            listViewListaBloco,
          );
        },
      ),
    ],
  );
}

pw.Widget _buildColumnBlocos(
  String? nomeSetor,
  List<TblBlocosRow>? listViewTblBlocos,
  List<TblLinhaDistribuicaoRow>? listViewTblLinhaDistribuicao,
  List<ViewListaBlocosRow>? listViewListaBloco,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      // Sector Name
      pw.Text(
        '${nomeSetor ?? ''} | ${listViewTblBlocos?.isNotEmpty == true ? listViewTblBlocos!.first.nome ?? '' : ''}',
        style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 10),
      // Distribution Line Table
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        children: [
          pw.TableRow(
            children: [
              _buildCelulaTabela('Sections.', ''),
              _buildCelulaTabela('Diameter (mm)', ''),
              _buildCelulaTabela('Length (m)', ''),
              _buildCelulaTabela('Head Loss (mca)', ''),
              _buildCelulaTabela('Flow Rate (m³/h)', ''),
            ],
          ),
          for (var linha in listViewTblLinhaDistribuicao!)
            pw.TableRow(
              children: [
                _buildCelulaTabela(linha.nome ?? '', ''),
                _buildCelulaTabela(
                    linha.diametroTubo?.toStringAsFixed(2) ?? '', ''),
                _buildCelulaTabela(
                    linha.comprimento?.toStringAsFixed(2) ?? '', ''),
                _buildCelulaTabela(
                    linha.perdaCarga?.toStringAsFixed(2) ?? '', ''),
                _buildCelulaTabela(linha.vazao?.toStringAsFixed(2) ?? '', ''),
              ],
            ),
        ],
      ),
      pw.SizedBox(height: 10),
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        children: [
          pw.TableRow(
            children: [
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.nome != null))
                _buildCelulaTabela('Lateral', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco
                      .any((bloco) => bloco.pressaoEntrada != null))
                _buildCelulaTabela('Entry Pressure (mca)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.pressaoFim != null))
                _buildCelulaTabela('End Pressure (mca)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco
                      .any((bloco) => bloco.variacaoBloco != null))
                _buildCelulaTabela('Block Variation (mca)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.comprimento1 != null))
                _buildCelulaTabela('Length 1 (m)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.comprimento2 != null))
                _buildCelulaTabela('Length 2 (m)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.tubo1 != null))
                _buildCelulaTabela('Diameter 1 (mm)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.tubo2 != null))
                _buildCelulaTabela('Diameter 2 (mm)', ''),
            ],
          ),
          if (listViewListaBloco != null)
            for (var listaBloco in listViewListaBloco)
              pw.TableRow(
                children: [
                  if (listaBloco.nome != null)
                    _buildCelulaTabela(listaBloco.nome!, ''),
                  if (listaBloco.pressaoEntrada != null)
                    _buildCelulaTabela(
                        listaBloco.pressaoEntrada!.toStringAsFixed(2), ''),
                  if (listaBloco.pressaoFim != null)
                    _buildCelulaTabela(
                        listaBloco.pressaoFim!.toStringAsFixed(2), ''),
                  if (listaBloco.variacaoBloco != null)
                    _buildCelulaTabela(
                        listaBloco.variacaoBloco!.toStringAsFixed(2), ''),
                  if (listaBloco.comprimento1 != null)
                    _buildCelulaTabela(
                        listaBloco.comprimento1!.toStringAsFixed(2), ''),
                  if (listaBloco.comprimento2 != null)
                    _buildCelulaTabela(
                        listaBloco.comprimento2!.toStringAsFixed(2), ''),
                  if (listaBloco.tubo1 != null)
                    _buildCelulaTabela('${listaBloco.tubo1}', ''),
                  if (listaBloco.tubo2 != null)
                    _buildCelulaTabela('${listaBloco.tubo2}', ''),
                ],
              ),
        ],
      ),
      pw.SizedBox(height: 10),
    ],
  );
}

pw.Widget _buildCelulaTabela(String titulo, String valor) {
  return pw.Container(
    padding: pw.EdgeInsets.all(5),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          titulo,
          style: pw.TextStyle(fontSize: 10),
        ),
        pw.SizedBox(width: 5), // Space of 5 units between texts
        pw.Text(
          valor,
          style: pw.TextStyle(fontSize: 10),
        ),
      ],
    ),
  );
}
