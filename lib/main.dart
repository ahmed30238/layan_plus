import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:layan_plus/core/utils/token_util.dart';
import 'package:requests_inspector/requests_inspector.dart';

import 'app.dart';
import 'core/utils/cach_helper.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(
    serverClientId:
        '927233810783-iitg2rrsne0mi9j16dbiuica8f5dm3kb.apps.googleusercontent.com',
  );
  await CacheHelper.init();
  await TokenUtil.loadTokenToMemory();
  log("this is access token ${TokenUtil.getTokenFromMemory()}");
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(
    const RequestsInspector(
      enabled: kDebugMode,
      hideInspectorBanner: true,
      showInspectorOn: ShowInspectorOn.LongPress,
      child: LayanApp(),
    ),
  );
}

final navKey = GlobalKey<NavigatorState>();
