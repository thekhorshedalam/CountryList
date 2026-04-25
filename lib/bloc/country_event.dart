 import 'package:equatable/equatable.dart';

abstract class CountryEvent extends Equatable{
}

 class FetchCountry extends CountryEvent {
  @override
  List<Object?> get props => [];
}
 class SearchCountry extends CountryEvent {
   final String query;

   SearchCountry(this.query);

  @override

  List<Object?> get props => [];
 }