import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/datasources/local_datasource.dart';
import 'data/repositories/card_repository_impl.dart';
import 'presentation/bloc/card_bloc.dart';
import 'presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localDataSource = LocalDataSource();
  await localDataSource.init();
  final repo = CardRepositoryImpl(localDataSource);

  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final CardRepositoryImpl repo;

  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => CardBloc(repo))],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'VisiScan - Card Scanner',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: HomePage(),
      ),
    );
  }
}
