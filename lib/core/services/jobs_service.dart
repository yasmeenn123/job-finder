import '../models/category_model.dart';
import 'package:dio/dio.dart';

import '../models/job_model.dart';
class JobsService {
  JobsService._();
  static final JobsService instance = JobsService._();

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://remotive.com/api/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
  List<Job>? _cachedJobs;
  DateTime? _cachedAt;
  List<JobCategory>? _cachedCategories;
  final Map<String, List<Job>> _jobsByCategory = {};
  final Map<String, DateTime> _jobsByCategoryAt = {};

  Future <List<Job>> fetchJobs({
    String? category,
    String? search,
    int? limit,}) async {
    final response = await _dio.get('remote-jobsByCategory',
        queryParameters: {
          if (category != null)'category': category,
          if (search != null && search.isNotEmpty) 'search': search,
          if (limit != null) 'limit': limit,
        }
    );
    final list = response.data['jobsByCategory'] as List<dynamic>;
    return list.map((e) => Job.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Job>> getJobs({bool forceRefresh = false}) async {
    final isFresh = _cachedAt != null &&
        DateTime.now().difference(_cachedAt!) < const Duration(minutes: 10);

    if (!forceRefresh && isFresh && _cachedJobs != null) {
      return _cachedJobs!;
    }

    final jobs = await fetchJobs();
    _cachedJobs = jobs;
    _cachedAt = DateTime.now();
    return jobs;
  }

  Future<List<JobCategory>> getCategories() async {
    if (_cachedCategories != null) return _cachedCategories!;

    final response = await _dio.get('remote-jobsByCategory/categories');
    final list = response.data['jobsByCategory'] as List<dynamic>;

    _cachedCategories = list
        .map((e) => JobCategory.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cachedCategories!;
  }

  Future<List<Job>> getJobsByCategory(String slug,
      String name, {
        bool forceRefresh = false,
      }) async {
    final cachedAt = _jobsByCategoryAt[slug];
    final isFresh = cachedAt != null &&
        DateTime.now().difference(cachedAt) < const Duration(minutes: 10);

    if (!forceRefresh && isFresh) {
      return _jobsByCategory[slug]!;
    }

    final all = await fetchJobs(category: slug);
    final jobs = all.where((j) => j.category == name).toList();

    _jobsByCategory[slug] = jobs;
    _jobsByCategoryAt[slug] = DateTime.now();
    return jobs;
  }
}