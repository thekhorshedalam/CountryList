import 'package:countrylist/bloc/country_bloc.dart';
import 'package:countrylist/data/repository/country_repository.dart';
import 'package:countrylist/presentation/country_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiBlocProvider(providers: [
        BlocProvider(create: (_)=>CountryBloc(CountryRepository()))
      ], child: CountryScreen()),
    );
  }
}

