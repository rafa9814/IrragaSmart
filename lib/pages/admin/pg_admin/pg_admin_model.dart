import '/flutter_flow/flutter_flow_util.dart';
import '/pages/admin/cp_admin_clientes/cp_admin_clientes_widget.dart';
import '/pages/admin/cp_admin_historico_pag/cp_admin_historico_pag_widget.dart';
import '/pages/admin/cp_admin_planos_e_formaspag/cp_admin_planos_e_formaspag_widget.dart';
import '/pages/admin/cp_admin_usuarios/cp_admin_usuarios_widget.dart';
import 'pg_admin_widget.dart' show PgAdminWidget;
import 'package:flutter/material.dart';

class PgAdminModel extends FlutterFlowModel<PgAdminWidget> {
  ///  Local state fields for this page.

  String varTelaSelecionada = 'CLIENTES';

  ///  State fields for stateful widgets in this page.

  // Model for cp_admin_clientes component.
  late CpAdminClientesModel cpAdminClientesModel;
  // Model for cp_admin_planos_e_formaspag component.
  late CpAdminPlanosEFormaspagModel cpAdminPlanosEFormaspagModel;
  // Model for cp_admin_historico_pag component.
  late CpAdminHistoricoPagModel cpAdminHistoricoPagModel;
  // Model for cp_admin_usuarios component.
  late CpAdminUsuariosModel cpAdminUsuariosModel;

  @override
  void initState(BuildContext context) {
    cpAdminClientesModel = createModel(context, () => CpAdminClientesModel());
    cpAdminPlanosEFormaspagModel =
        createModel(context, () => CpAdminPlanosEFormaspagModel());
    cpAdminHistoricoPagModel =
        createModel(context, () => CpAdminHistoricoPagModel());
    cpAdminUsuariosModel = createModel(context, () => CpAdminUsuariosModel());
  }

  @override
  void dispose() {
    cpAdminClientesModel.dispose();
    cpAdminPlanosEFormaspagModel.dispose();
    cpAdminHistoricoPagModel.dispose();
    cpAdminUsuariosModel.dispose();
  }
}
