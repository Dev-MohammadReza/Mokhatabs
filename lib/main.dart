import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:mokhatabs/home/home.dart';
import 'package:mokhatabs/modal/contact_model.dart';
import 'package:mokhatabs/repo/repository.dart';
import 'package:mokhatabs/source/hive_mokhatab._datasource.dart';

const String contactBoxName = 'contactbox';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ContactModelAdapter());
  await Hive.openBox<ContactModel>(contactBoxName);

  runApp(
    ChangeNotifierProvider<Repository<ContactModel>>(
      create: (context) =>
          Repository(HiveMokhatabDatasource(Hive.box(contactBoxName))),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      supportedLocales: const [
        Locale('en'),

      ],
      title: 'مخاطبین',
      theme: ThemeData(
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),
      home: const HomeScreen(),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}