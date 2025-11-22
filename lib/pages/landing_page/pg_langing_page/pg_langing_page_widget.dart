import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/landing_page/landing_page/landing_page_widget.dart';
import 'package:flutter/material.dart';
import 'pg_langing_page_model.dart';
export 'pg_langing_page_model.dart';

class PgLangingPageWidget extends StatefulWidget {
  const PgLangingPageWidget({super.key});

  static String routeName = 'pgLangingPage';
  static String routePath = '/pgLangingPage';

  @override
  State<PgLangingPageWidget> createState() => _PgLangingPageWidgetState();
}

class _PgLangingPageWidgetState extends State<PgLangingPageWidget> {
  late PgLangingPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PgLangingPageModel());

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
        body: SafeArea(
          top: true,
          child: Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: wrapWithModel(
              model: _model.landingPageModel,
              updateCallback: () => safeSetState(() {}),
              child: LandingPageWidget(),
            ),
          ),
        ),
      ),
    );
  }
}
