

 import 'package:countrylist/data/model/country_model.dart';
import 'package:equatable/equatable.dart';

abstract class  CountryState extends  Equatable {}

 class CountryInitial extends CountryState{
  @override
  List<Object?> get props => [];
}

class CountryLoading extends CountryState {
  @override
  List<Object?> get props => [];
}

class CountryLoaded extends CountryState {
  List<Object> get props => [countries] ;

  late final List<CountryModel> countries;
  CountryLoaded(this.countries);
}

class CountryError extends CountryState {
  List<Object> get props => [message] ;

  final String message;
  CountryError(this.message);
}
