import 'dart:async';

import 'package:flutter/material.dart';

import '../../jobs/models/job_model.dart';
import '../../jobs/services/jobs_service.dart';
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

  final List<String> _recent = [];
  Future<List<Job>>? _resultsFuture;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () => _search(value));
    setState(() {});
  }

  void _search(String value) {
    final q = value.trim();
    setState(() {
      _query = q;
      _resultsFuture = q.isEmpty ? null : _fetchMatching(q);
    });
  }

  Future<List<Job>> _fetchMatching(String q) async {
    final jobs = await JobsService.instance.fetchJobs(search: q, limit: 100);

    final words = q.toLowerCase().split(' ').where((w) => w.isNotEmpty);

    return jobs.where((job) {
      final text = '${job.title} ${job.companyName}'.toLowerCase();
      return words.every((w) => text.contains(w));
    }).toList();
  }
  void _submit(String value) {
    _debounce?.cancel();
    final q = value.trim();
    if (q.isEmpty) return;
    _recent.removeWhere((e) => e.toLowerCase() == q.toLowerCase());
    _recent.insert(0, q);
    if (_recent.length > 5) _recent.removeLast();
    _search(q);
  }

  void _useRecent(String q) {
    _controller.text = q;
    _controller.selection = TextSelection.collapsed(offset: q.length);
    _submit(q);
  }

  void _clearText() {
    _debounce?.cancel();
    _controller.clear();
    _search('');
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
          if (_query.isEmpty)
            RecentSearches(items: _recent, onSelect: _useRecent)
          else
            SearchResults(
              future: _resultsFuture,
              onRetry: () => _search(_query),
            ),
        ],
      ),
    );
  }
}