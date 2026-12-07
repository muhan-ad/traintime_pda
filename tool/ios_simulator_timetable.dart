// SPDX-License-Identifier: MPL-2.0
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:watermeter/generated/translations.g.dart';
import 'package:watermeter/page/classtable/classtable.dart';
import 'package:watermeter/page/classtable/data/preview_classtable_source.dart';
import 'package:watermeter/page/classtable/model/style_config/style_config_preference_functions.dart';
import 'package:watermeter/repository/network_client.dart' as network;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  network.supportPath = await Directory.systemTemp.createTemp('xdyou-preview-');
  final settings = <StyleConfigPreferenceKey, Object>{};
  StyleConfigPreferenceFunctions.install(
    getBool: (key) => settings[key] as bool? ?? false,
    getDouble: (key) => settings[key] as double? ?? 0,
    setBool: (key, value) async => settings[key] = value,
    setDouble: (key, value) async => settings[key] = value,
    contains: settings.containsKey,
  );
  await LocaleSettings.setLocale(AppLocale.zh);
  runApp(
    TranslationProvider(
      child: MaterialApp(
        locale: AppLocale.zh.flutterLocale,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: AppLocaleUtils.supportedLocales,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        home: ClasstableWindow(source: PreviewClasstableDataSource()),
      ),
    ),
  );
}
