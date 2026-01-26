import 'package:flutter/material.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LayanApp());
}

final navKey = GlobalKey<NavigatorState>();