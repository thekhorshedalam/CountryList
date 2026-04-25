

import 'package:countrylist/bloc/country_event.dart';
import 'package:countrylist/bloc/country_state.dart';
import 'package:countrylist/data/model/country_model.dart';
import 'package:countrylist/data/repository/country_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepository _countryRepository;

  List<CountryModel> allCountries = [];

  CountryBloc(this._countryRepository) : super(CountryInitial()) {

    /// 🔥 Fetch Data
    on<FetchCountry>((event, emit) async {
      emit(CountryLoading());

      try {
        final data = await _countryRepository.fetchCountry();
        allCountries = data; // 🔥 save for search
        emit(CountryLoaded(data));
      } catch (e) {
        emit(CountryError(e.toString()));
      }
    });

    /// 🔍 Search
    on<SearchCountry>((event, emit) {
      final filtered = allCountries
          .where((c) => c.name.common
          .toLowerCase()
          .contains(event.query.toLowerCase()))
          .toList();

      emit(CountryLoaded(filtered));
    });
  }
}