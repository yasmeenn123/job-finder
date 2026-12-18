class Job {
  final int id;
  final String title;
  final String companyName;
  final String? companyLogo;
  final String category;
  final String? jobType;
  final DateTime? publicationDate;
  final String location;
  final String? salary;
  final String description;
  final String url;

  const Job({
    required this.id,
    required this.title,
    required this.companyName,
    this.companyLogo,
    required this.category,
    this.jobType,
    this.publicationDate,
    required this.location,
    this.salary,
    required this.description,
    required this.url,
  });

  /// بتحوّل الـ Map اللي جاي من الـ API لوظيفة
  factory Job.fromJson(Map<String, dynamic> json) {
   String? textOrNull(String key) {
      final value = (json[key] as String?)?.trim();
      return (value == null || value.isEmpty) ? null : value;
    }



    return Job(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      companyName: json['company_name'] as String? ?? '',
      companyLogo: textOrNull('company_logo'),
      category: json['category'] as String? ?? '',
      jobType: textOrNull('job_type'),
      publicationDate:
      DateTime.tryParse(json['publication_date'] as String? ?? ''),
      location: json['candidate_required_location'] as String? ?? '',
      salary: textOrNull('salary'),
      description: json['description'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company_name': companyName,
      'company_logo': companyLogo,
      'category': category,
      'job_type': jobType,
      'publication_date': publicationDate?.toIso8601String(),
      'candidate_required_location': location,
      'salary': salary,
      'description': description,
      'url': url,
    };
  }

  String get typeLabel => switch (jobType) {
    'full_time' => 'Full-time',
    'part_time' => 'Part-time',
    'contract' => 'Contract',
    'freelance' => 'Freelance',
    'internship' => 'Internship',
    _ => 'Not specified',
  };

  String get locationLabel =>
      location.isEmpty ? 'Remote' : 'Remote · $location';

  String get salaryLabel => salary ?? 'Salary not specified';

  String get postedAgo {
    final date = publicationDate;
    if (date == null) return '';
    final days = DateTime.now().difference(date).inDays;
    if (days <= 0) return 'Today';
    return '${days}d ago';
  }
}
