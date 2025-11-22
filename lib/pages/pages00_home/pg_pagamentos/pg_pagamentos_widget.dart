import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/pages00_home/cp_pagamentos/cp_pagamentos_widget.dart';
import 'package:flutter/material.dart';
import 'pg_pagamentos_model.dart';
export 'pg_pagamentos_model.dart';

class PgPagamentosWidget extends StatefulWidget {
  const PgPagamentosWidget({super.key});

  static String routeName = 'pg_pagamentos';
  static String routePath = '/pgPagamentos';

  @override
  State<PgPagamentosWidget> createState() => _PgPagamentosWidgetState();
}

class _PgPagamentosWidgetState extends State<PgPagamentosWidget> {
  late PgPagamentosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PgPagamentosModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Flexible(
              child: wrapWithModel(
                model: _model.cpPagamentosModel,
                updateCallback: () => safeSetState(() {}),
                child: CpPagamentosWidget(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
