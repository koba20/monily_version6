import 'package:rovvo/src/domain/utilities/typedefs.dart';

/// Generic paginated response DTO.
class PaginatedDto<T> {
  PaginatedDto({this.items = const [], this.currentPage, this.totalPages, this.totalItems, this.hasNextPage = false});

  factory PaginatedDto.fromJson(JSON json, T Function(dynamic) itemMapper) {
    final items = json['items'] as List<dynamic>? ?? [];
    final currentPage = json['currentPage'] as num?;
    final totalPages = json['totalPages'] as num?;
    final totalItems = json['totalItems'] as num?;

    return PaginatedDto(
      items: List<T>.from(items.map(itemMapper)),
      currentPage: currentPage?.toInt(),
      totalPages: totalPages?.toInt(),
      totalItems: totalItems?.toInt(),
      hasNextPage: currentPage != null && totalPages != null && currentPage < totalPages,
    );
  }

  List<T> items;
  int? currentPage;
  int? totalPages;
  int? totalItems;
  bool hasNextPage;

  PaginatedDto<T> copyWith({List<T>? items, int? currentPage, int? totalPages, int? totalItems, bool? hasNextPage}) {
    return PaginatedDto<T>(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      hasNextPage: hasNextPage ?? this.hasNextPage,
    );
  }
}
