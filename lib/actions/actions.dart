import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

Future atualizarInicializacao(BuildContext context) async {
  List<TblProfissionalRow>? resultQueryProfissiional2;

  if ((FFAppState().varIDProfissionalLogado == null) ||
      (FFAppState().varIDProfissionalLogado <= 0)) {
    resultQueryProfissiional2 = await TblProfissionalTable().queryRows(
      queryFn: (q) => q.eqOrNull(
        'user_id',
        currentUserUid,
      ),
    );
    FFAppState().varIDProfissionalLogado =
        resultQueryProfissiional2.firstOrNull!.id;
  }
}
