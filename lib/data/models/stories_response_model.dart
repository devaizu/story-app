import 'story_model.dart';

class StoriesResponseModel {
  final bool status;
  final String message;
  final List<StoryModel> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  const StoriesResponseModel({
    required this.status,
    required this.message,
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory StoriesResponseModel.fromJson(Map<String, dynamic> json) {
    try {
      // Handle direct array response (not paginated)
      if (json['data'] is List) {
        final items = json['data'] as List<dynamic>;
        return StoriesResponseModel(
          status: json['status'] as bool? ?? true,
          message: json['message'] as String? ?? 'Success',
          data: items
              .map((e) => StoryModel.fromJson(e as Map<String, dynamic>))
              .toList(),
          currentPage: 1,
          lastPage: 1,
          perPage: items.length,
          total: items.length,
        );
      }

      // Paginated response - check format
      final paginatedData = json['data'] as Map<String, dynamic>?;
      if (paginatedData == null) {
        throw Exception('Invalid response format: data field is missing');
      }

      // Check if using "stories" key with "pagination" key (Laravel custom format)
      if (paginatedData.containsKey('stories') && paginatedData.containsKey('pagination')) {
        final items = paginatedData['stories'] as List<dynamic>? ?? [];
        final pagination = paginatedData['pagination'] as Map<String, dynamic>? ?? {};

        return StoriesResponseModel(
          status: json['status'] as bool? ?? true,
          message: json['message'] as String? ?? 'Success',
          data: items
              .map((e) => StoryModel.fromJson(e as Map<String, dynamic>))
              .toList(),
          currentPage: _parseInt(pagination['current_page']) ?? 1,
          lastPage: _parseInt(pagination['last_page']) ?? 1,
          perPage: _parseInt(pagination['per_page']) ?? 10,
          total: _parseInt(pagination['total']) ?? 0,
        );
      }

      // Default Laravel pagination format (data.data)
      final items = paginatedData['data'] as List<dynamic>? ?? [];

      return StoriesResponseModel(
        status: json['status'] as bool? ?? true,
        message: json['message'] as String? ?? 'Success',
        data: items
            .map((e) => StoryModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        currentPage: _parseInt(paginatedData['current_page']) ?? 1,
        lastPage: _parseInt(paginatedData['last_page']) ?? 1,
        perPage: _parseInt(paginatedData['per_page']) ?? 10,
        total: _parseInt(paginatedData['total']) ?? 0,
      );
    } catch (e, stackTrace) {
      print('Error parsing StoriesResponseModel: $e');
      print('JSON: $json');
      print('StackTrace: $stackTrace');
      rethrow;
    }
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  bool get hasMore => currentPage < lastPage;
  bool get isEmpty => data.isEmpty;
}
