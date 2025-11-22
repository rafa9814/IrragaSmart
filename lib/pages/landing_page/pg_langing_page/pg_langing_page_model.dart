import '/flutter_flow/flutter_flow_util.dart';
import '/pages/landing_page/landing_page/landing_page_widget.dart';
import 'pg_langing_page_widget.dart' show PgLangingPageWidget;
import 'package:flutter/material.dart';

class PgLangingPageModel extends FlutterFlowModel<PgLangingPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for LandingPage component.
  late LandingPageModel landingPageModel;

  @override
  void initState(BuildContext context) {
    landingPageModel = createModel(context, () => LandingPageModel());
  }

  @override
  void dispose() {
    landingPageModel.dispose();
  }
}
