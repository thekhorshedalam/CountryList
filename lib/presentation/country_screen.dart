import 'package:countrylist/bloc/country_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/country_bloc.dart';
import '../bloc/country_state.dart';

class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key});

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CountryBloc>().add(FetchCountry());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Countries",
          style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF6A11CB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          /// 🔍 Search Box
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: TextField(
                onChanged: (value) {
                  context.read<CountryBloc>().add(SearchCountry(value));
                },
                decoration: const InputDecoration(
                  hintText: "Search country...",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),

          /// 📋 List
          Expanded(
            child: BlocBuilder< CountryBloc , CountryState>(
              builder: (context, state) {
                if (state is CountryLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is CountryError) {
                  return Center(
                    child: Text(state.message, style: const TextStyle(color: Colors.red)),
                  );
                }

                if (state is CountryLoaded) {
                  if (state.countries.isEmpty) {
                    return const Center(child: Text("No countries found"));
                  }

                  return RefreshIndicator(
                    onRefresh:  () async => context.read<CountryBloc>().add(FetchCountry()),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: state.countries.length,
                      itemBuilder: (context, index) {
                        final country = state.countries[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Material(
                            elevation: 3,
                            borderRadius: BorderRadius.circular(16),
                            child: ListTile(
                              onTap: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(builder: (_) => CountryDetailsScreen(country: country)),
                                // );
                              },
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(country.flags.png, height: 30, width: 40, fit: BoxFit.cover),
                              ),
                              title: Text(country.name.common, style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(country.name.official, style: TextStyle(color: Colors.grey.shade600)),
                              trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
