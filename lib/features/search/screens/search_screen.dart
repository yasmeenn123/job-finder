import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/search_cubit.dart';
import '../cubit/search_state.dart';
import '../widgets/recent_searches.dart';
import '../widgets/search_field.dart';
import '../widgets/search_results.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchCubit>().search(value);
    });
    setState(() {}); // لزرار X
  }

  void _submit(String value) {
    _debounce?.cancel();
    context.read<SearchCubit>().submit(value);
  }

  void _useRecent(String q) {
    _controller.text = q;
    _submit(q);
  }

  void _clearText() {
    _debounce?.cancel();
    _controller.clear();
    context.read<SearchCubit>().clearQuery();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Search',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          SearchField(
            controller: _controller,
            onChanged: _onChanged,
            onSubmitted: _submit,
            onClear: _clearText,
          ),
          const SizedBox(height: 20),
          BlocBuilder<SearchCubit, SearchState>(
            builder: (context, state) {
              if (state is SearchInitial) {
                return RecentSearches(
                  items: state.recent,
                  onSelect: _useRecent,
                );
              }

              if (state is SearchLoading) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (state is SearchError) {
                return Center(
                  child: TextButton(
                    onPressed: () =>
                        context.read<SearchCubit>().search(_controller.text),
                    child: const Text('Something went wrong. Try again'),
                  ),
                );
              }

              if (state is SearchSuccess) {
                return SearchResults(jobs: state.jobs);
              }

              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}