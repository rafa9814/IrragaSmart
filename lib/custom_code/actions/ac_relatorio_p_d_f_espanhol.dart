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

Future<void> acRelatorioPDFEspanhol(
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
        // Título do Relatório
        pw.Center(
          child: pw.Text(
            'Ficha Técnica',
            style: pw.TextStyle(
              fontSize: 13,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ),
        pw.SizedBox(height: 20),

        // Dados do Cliente
        _buildSecaoTitulo('Datos del Cliente'),
        _buildTabelaDadosCliente(proprietario, fazenda, municipio, cultura,
            telefone, sistemaIrrigacao),
        pw.Divider(thickness: 2),

        // Manejo do Sistema
        _buildSecaoTitulo('Datos del Proyecto'),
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

        // Características do Emissor
        _buildSecaoTitulo('Características del Emisor'),
        _buildTabelaCaracteristicasEmissor(
            modeloEmissor, pressaoEmissor, vazaoEmissor),
        pw.Divider(thickness: 2),

        // Altura Manométrica
        _buildSecaoTitulo('Altura Manométrica'),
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

        // Características da Bomba
        _buildSecaoTitulo('Características de la Bomba'),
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

        // NPSH
        _buildSecaoTitulo('NPSH en el Bombeo'),
        _buildTabelaNpsh(npshDisponivel, npshRequerido, npshCondicao),
        pw.Divider(thickness: 2),

        // Sucção e Recalque
        _buildSecaoTitulo('Succión y Recalque'),
        _buildTabelaSucaoRecalque(tubulacaoSuccao, comprimentoSuccao,
            tubulacaoRecalque, comprimentoRecalque),
        pw.Divider(thickness: 2),

        // Container Geral Linha Principal
        _buildContainerGeralLinhaPrincipal(
          listViewLinhaPrincipal,
          listViewLinhaPrincipalTrecho,
        ),

        pw.Divider(thickness: 2), // Divider

        // Container Geral Setores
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
            'Página ${context.pageNumber} de ${context.pagesCount}',
            style: pw.TextStyle(fontSize: 9, color: PdfColors.grey),
          ),
        );
      },
    ),
  );

  // Imprimir ou salvar o PDF
  await Printing.layoutPdf(
    onLayout: (format) async => pdf.save(),
  );
}

// Funções auxiliares para criar as seções do PDF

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
          _buildCelulaTabela('Propietario:', proprietario ?? ''),
          _buildCelulaTabela('Municipio:', municipio ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Fazenda:', fazenda ?? ''),
          _buildCelulaTabela('Teléfono:', telefone?.toString() ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Cultura:', cultura ?? ''),
          _buildCelulaTabela('Sistema de Riego:', sistemaIrrigacao ?? ''),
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
              'Espacio entre Plantas:', '${espacoPlanta?.toString() ?? ''} m'),
          _buildCelulaTabela('Espacio Líneas de Plantas:',
              '${espacoLinhasPlanta?.toString() ?? ''} m'),
          _buildCelulaTabela(
              'Factor de Cobertura:', fatorCobertura?.toString() ?? ''),
        ],
      ),
      if (calcLaminaLiquida != null) ...[
        pw.TableRow(
          children: [
            _buildCelulaTabela('Capacidad de Campo:',
                '${capacidadeCampo?.toString() ?? ''} %'),
            _buildCelulaTabela(
                'Punto de Marchitez:', '${pontoMurcha?.toString() ?? ''} %'),
            _buildCelulaTabela('Profundidad Efectiva:',
                '${profundidadeEfetiva?.toString() ?? ''} cm'),
          ],
        ),
        pw.TableRow(
          children: [
            _buildCelulaTabela(
                'Factor de Disponibilidad de Agua:', fAgua?.toString() ?? ''),
            _buildCelulaTabela('Densidad del Suelo:',
                '${densidadeSolo?.toString() ?? ''} g/cm³'),
            _buildCelulaTabela(
                'CRA:', '${capacidadeRealAgua?.toString() ?? ''} mm'),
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
              'Lámina Líquida:', '${laminaLiquida?.toString() ?? ''} mm'),
          _buildCelulaTabela(
              'Eficiencia de Riego:', '${eficienciaIrrigacao ?? ''} %'),
          _buildCelulaTabela(
              'Lámina Bruta:', '${laminaBruta?.toString() ?? ''} mm'),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Turno de Riego:', '${turnoRega?.toString() ?? ''} días'),
          _buildCelulaTabela(
              'Área Irrigada:', '${areaIrrigada?.toString() ?? ''} ha'),
          _buildCelulaTabela(
              'Número de Sectores:', numeroSetores?.toString() ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Tiempo Func. del Sector:',
              '${funcionamentoSetor?.toString() ?? ''} h'),
          _buildCelulaTabela(
              'Tiempo Riego por Día:', '${irrigacaoDia?.toString() ?? ''} h'),
          _buildCelulaTabela(
              'Emisores por Sector:', aspersoresSetor?.toString() ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Emisores en el Área:', aspersoresArea?.toString() ?? ''),
          _buildCelulaTabela('Espacio entre Emisores:',
              '${espacamentoAspersores?.toString() ?? ''} m'),
          _buildCelulaTabela('Espacio entre Líneas:',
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
          _buildCelulaTabela('Modelo / Boquilla:', modeloEmissor ?? ''),
          _buildCelulaTabela(
              'Presión:', '${pressaoEmissor?.toString() ?? ''} mca'),
          _buildCelulaTabela('Flujo:', '${vazaoEmissor?.toString() ?? ''} L/h'),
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
          _buildCelulaTabela('Pérdida en la Succión:',
              '${perdaCargaSuccao?.toString() ?? ''} mca'),
          _buildCelulaTabela('Pérdida en el Recalque:',
              '${perdaCargaRecalque?.toString() ?? ''} mca'),
          _buildCelulaTabela('Pérdida en el Filtro:',
              '${perdaCargaFiltro?.toString() ?? ''} mca'),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela('Pérdida en la Principal:',
              '${perdaCargaPrincipal?.toString() ?? ''} mca'),
          _buildCelulaTabela('Pérdida en las Válvulas:',
              '${perdaCargaValvulas?.toString() ?? ''} mca'),
          _buildCelulaTabela('Presión de Entrada:',
              '${pressaoEntradaLaterais?.toString() ?? ''} mca'),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Altura del Emisor:', '${alturaEmissor?.toString() ?? ''} m'),
          _buildCelulaTabela(
              'Pérdidas Diversas:', '${perdasDiversas?.toString() ?? ''} mca'),
          _buildCelulaTabela('Altura Manométrica:',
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
      titulo = 'Bomba Simple';
      break;
    case 2:
      titulo = 'Bombas en Serie: $countSerie';
      break;
    case 3:
      titulo = 'Bombas en Paralelo: $countParalelo';
      break;
    case 23:
      titulo =
          'Bombas en Serie: $countSerie / Bombas en Paralelo: $countParalelo';
      break;
    case 234:
      titulo = 'Bombeo en Serie / Paralelo';
      break;

    case 24:
      titulo = 'Bombas en Serie';
      break;

    case 34:
      titulo = 'Bombas en Paralelo';
      break;
    default:
      titulo = 'Tipo de Bombeo Desconocido';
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
        _buildCelulaTabela('Marca:', marcaBomba ?? ''),
        _buildCelulaTabela('Modelo:', modeloBomba ?? ''),
        _buildCelulaTabela(
            'Número de Etapas:', numeroEstagio?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Diámetro del Rotor:', '${diametroRotor?.toString() ?? ''} mm'),
        _buildCelulaTabela('Rotación:', '${rotacao?.toString() ?? ''} rpm'),
        _buildCelulaTabela('Rendimiento:', '${rendimento?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Presión Prevista:', '${pressaoPrevista?.toString() ?? ''} mca'),
        _buildCelulaTabela(
            'Holgura de Presión:', '${folgaPressao?.toString() ?? ''} mca'),
        _buildCelulaTabela(
            'Caudal de la Bomba:', '${vazaoSetor?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela(
            'Potencia en la Bomba:', '${potenciaBomba?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Potencia en el Motor:', '${potenciaMotor?.toString() ?? ''} cv'),
        _buildCelulaTabela(
            'Potencia Comercial:', '${potenciaComercial?.toString() ?? ''} cv'),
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
        _buildCelulaTabela('Marca:', marcaBombaSerie2 ?? ''),
        _buildCelulaTabela('Modelo:', modeloBombaSerie2 ?? ''),
        _buildCelulaTabela(
            'Número de Etapas:', numeroEstagioserie2?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Diámetro del Rotor:',
            '${diametroRotorserie2?.toString() ?? ''} mm'),
        _buildCelulaTabela(
            'Rotación:', '${rotacaoserie2?.toString() ?? ''} rpm'),
        _buildCelulaTabela(
            'Rendimiento:', '${rendimentoserie2?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Presión Prevista:',
            '${pressaoPrevistaserie2?.toString() ?? ''} mca'),
        _buildCelulaTabela('Holgura de Presión:',
            '${folgaPressaoserie2?.toString() ?? ''} mca'),
        _buildCelulaTabela('Caudal de la Bomba:',
            '${vazaprevistaserie2?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Potencia en la Bomba:',
            '${potenciaBombaserie2?.toString() ?? ''} cv'),
        _buildCelulaTabela('Potencia en el Motor:',
            '${potenciaMotorserie2?.toString() ?? ''} cv'),
        _buildCelulaTabela('Potencia Comercial:',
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
              'Bombeo en Serie / Paralelo',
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
        _buildCelulaTabela('Marca:', marcaBombaparalelo1 ?? ''),
        _buildCelulaTabela('Modelo:', modeloBombaparalelo1 ?? ''),
        _buildCelulaTabela(
            'Número de Etapas:', numeroEstagioparalelo1?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Diámetro del Rotor:',
            '${diametroRotorparalelo1?.toString() ?? ''} mm'),
        _buildCelulaTabela(
            'Rotación:', '${rotacaoparalelo1?.toString() ?? ''} rpm'),
        _buildCelulaTabela(
            'Rendimiento:', '${rendimentoparalelo1?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Presión Prevista:',
            '${pressaoPrevistaparalelo1?.toString() ?? ''} mca'),
        _buildCelulaTabela('Holgura de Presión:',
            '${folgaPressaoparalelo1?.toString() ?? ''} mca'),
        _buildCelulaTabela('Caudal de la Bomba:',
            '${vazaprevistaparalelo1?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Potencia en la Bomba:',
            '${potenciaBombaparalelo1?.toString() ?? ''} cv'),
        _buildCelulaTabela('Potencia en el Motor:',
            '${potenciaMotorparalelo1?.toString() ?? ''} cv'),
        _buildCelulaTabela('Potencia Comercial:',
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
        _buildCelulaTabela('Marca:', marcaBombaparalelo2 ?? ''),
        _buildCelulaTabela('Modelo:', modeloBombaparalelo2 ?? ''),
        _buildCelulaTabela(
            'Número de Etapas:', numeroEstagioparalelo2?.toString() ?? ''),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Diámetro del Rotor:',
            '${diametroRotorparalelo2?.toString() ?? ''} mm'),
        _buildCelulaTabela(
            'Rotación:', '${rotacaoparalelo2?.toString() ?? ''} rpm'),
        _buildCelulaTabela(
            'Rendimiento:', '${rendimentoparalelo2?.toString() ?? ''} %'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Presión Prevista:',
            '${pressaoPrevistaparalelo2?.toString() ?? ''} mca'),
        _buildCelulaTabela('Holgura de Presión:',
            '${folgaPressaoparalelo2?.toString() ?? ''} mca'),
        _buildCelulaTabela('Caudal de la Bomba:',
            '${vazaprevistaparalelo2?.toString() ?? ''} m³/h'),
      ],
    ));
    rows.add(pw.TableRow(
      children: [
        _buildCelulaTabela('Potencia en la Bomba:',
            '${potenciaBombaparalelo2?.toString() ?? ''} cv'),
        _buildCelulaTabela('Potencia en el Motor:',
            '${potenciaMotorparalelo2?.toString() ?? ''} cv'),
        _buildCelulaTabela('Potencia Comercial:',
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
              'NPSH Disponible:', '${npshDisponivel?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'NPSH Requerido:', '${npshRequerido?.toString() ?? ''} mca'),
          _buildCelulaTabela(
              'Condición de Funcionamiento:', '${npshCondicao ?? ''}'),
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
          _buildCelulaTabela('Tubulación de Succión:', tubulacaoSuccao ?? ''),
          _buildCelulaTabela('Longitud de Succión:',
              comprimentoSuccao?.toStringAsFixed(2) ?? ''),
        ],
      ),
      pw.TableRow(
        children: [
          _buildCelulaTabela(
              'Tubulación de Recalque:', tubulacaoRecalque ?? ''),
          _buildCelulaTabela('Longitud de Recalque:',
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
      pw.Text('Líneas Principales',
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
      // Nombre del Trecho
      pw.Text(nomeTrecho ?? '',
          style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 5),
      // Tabla de valores
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        children: [
          pw.TableRow(
            children: [
              _buildCelulaTabela('Línea', ''),
              _buildCelulaTabela('Diámetro (mm)', ''),
              _buildCelulaTabela('Longitud (m)', ''),
              _buildCelulaTabela('Pérdida de Carga (mca)', ''),
              _buildCelulaTabela('Caudal (m³/h)', ''),
              _buildCelulaTabela('Presión Inicial (mca)', ''),
            ],
          ),
          // Preencher com os dados dos trechos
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
      pw.Text('Sectores',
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
      // Nombre del Sector
      pw.Text(
        '${nomeSetor ?? ''} | ${listViewTblBlocos?.isNotEmpty == true ? listViewTblBlocos!.first.nome ?? '' : ''}',
        style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 10),
      // Tabla de Línea de Distribución
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        children: [
          pw.TableRow(
            children: [
              _buildCelulaTabela('Tramos.', ''),
              _buildCelulaTabela('Diámetro (mm)', ''),
              _buildCelulaTabela('Longitud (m)', ''),
              _buildCelulaTabela('Pérdida de Carga (mca)', ''),
              _buildCelulaTabela('Caudal (m³/h)', ''),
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
                _buildCelulaTabela('Pres. Entrada (mca)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.pressaoFim != null))
                _buildCelulaTabela('Pres. Fim (mca)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco
                      .any((bloco) => bloco.variacaoBloco != null))
                _buildCelulaTabela('Var. Bloco (mca)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.comprimento1 != null))
                _buildCelulaTabela('Long.1 (m)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.comprimento2 != null))
                _buildCelulaTabela('Long.2 (m)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.tubo1 != null))
                _buildCelulaTabela('Diám.1 (mm)', ''),
              if (listViewListaBloco != null &&
                  listViewListaBloco.any((bloco) => bloco.tubo2 != null))
                _buildCelulaTabela('Diám.2 (mm)', ''),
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
        pw.SizedBox(width: 5), // Espaço de 5 unidades entre os textos
        pw.Text(
          valor,
          style: pw.TextStyle(fontSize: 10),
        ),
      ],
    ),
  );
}
