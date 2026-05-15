import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/dtos/utility/paginated.dto.dart';
import 'package:rovvo/src/presentation/utility/flushbar/show_flushbar.helper.dart';

/// State for pagination data fetching.
enum PaginationDataState { uninitialized, initialFetching, fetchingMore, fetched, error, empty }

extension PaginationDataStateExtension on PaginationDataState {
  bool get isInitialFetching => this == PaginationDataState.initialFetching;
  bool get isFetchingMore => this == PaginationDataState.fetchingMore;
  bool get isFetched => this == PaginationDataState.fetched;
  bool get isError => this == PaginationDataState.error;
  bool get isEmpty => this == PaginationDataState.empty;
  bool get isUninitialized => this == PaginationDataState.uninitialized;
  bool get isLoading => isInitialFetching || isFetchingMore;
}

/// Mixin that adds pagination functionality to GetxController.
mixin PaginationMixin<T> on GetxController {
  /// List of items.
  final items = <T>[].obs;

  /// Paginated data response.
  final paginatedData = PaginatedDto<T>().obs;

  /// Current pagination state.
  final paginationState = PaginationDataState.uninitialized.obs;

  /// Current page number.
  int get currentPage => paginatedData.value.currentPage ?? 0;

  /// Total pages.
  int get totalPages => paginatedData.value.totalPages ?? 1;

  /// Whether there are more pages to fetch.
  bool get hasMorePages => paginatedData.value.hasNextPage;

  /// Whether items list is empty.
  bool get hasNoItems => items.isEmpty && paginationState.value.isFetched;

  // ==================== Override these methods ====================

  /// Return a unique key for the item (used for deduplication).
  Object? itemKeyFn(T item);

  /// Fetch paginated data from API.
  Future<PaginatedDto<T>> fetchFunction(int page);

  /// Optional: Sort items after fetching.
  int sortItemsFn(T a, T b) => 0;

  // ==================== Public methods ====================

  /// Fetch paginated data.
  Future<void> fetchPaginatedData({bool isInitialFetching = true, bool reset = false}) async {
    if (reset) resetPagination();

    if (paginationState.value.isLoading) return;

    paginationState.value = isInitialFetching ? PaginationDataState.initialFetching : PaginationDataState.fetchingMore;

    try {
      final response = await fetchFunction(currentPage + 1);
      paginatedData.value = response;

      updateItems(response.items, replaceData: isInitialFetching);

      paginationState.value = items.isEmpty ? PaginationDataState.empty : PaginationDataState.fetched;
    } on CustomException catch (e) {
      showFlushBar(message: e.message);
      paginationState.value = PaginationDataState.error;
    }
  }

  /// Refresh data (reset and fetch first page).
  Future<void> refreshData() async {
    await fetchPaginatedData(reset: true);
  }

  /// Load more data (fetch next page).
  Future<void> loadMore() async {
    if (!hasMorePages || paginationState.value.isLoading) return;
    await fetchPaginatedData(isInitialFetching: false);
  }

  /// Reset pagination state.
  void resetPagination() {
    items.clear();
    paginatedData.value = PaginatedDto<T>();
    paginationState.value = PaginationDataState.uninitialized;
  }

  /// Update items list with deduplication.
  void updateItems(List<T> newItems, {bool replaceData = false}) {
    if (replaceData) {
      items.value = newItems;
    } else {
      // Deduplicate based on itemKeyFn
      final existingKeys = items.map(itemKeyFn).toSet();
      final uniqueNewItems = newItems.where((item) => !existingKeys.contains(itemKeyFn(item))).toList();
      items.addAll(uniqueNewItems);
    }

    // Sort items
    items.sort(sortItemsFn);
  }
}
