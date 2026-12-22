import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/date_keys.dart';
import '../../data/repositories/repositories_provider.dart';
import '../../domain/models/enums.dart';

class TodayFilterState {
  const TodayFilterState({
    required this.selectedDateKey,
    this.searchQuery = '',
    this.selectedCategoryId,
    this.viewModeOverride,
    this.groupByOverride,
  });

  final String selectedDateKey;
  final String searchQuery;
  final String? selectedCategoryId;
  final ViewMode? viewModeOverride;
  final HabitGroupBy? groupByOverride;

  TodayFilterState copyWith({
    String? selectedDateKey,
    String? searchQuery,
    String? selectedCategoryId,
    bool clearCategory = false,
    ViewMode? viewModeOverride,
    HabitGroupBy? groupByOverride,
  }) {
    return TodayFilterState(
      selectedDateKey: selectedDateKey ?? this.selectedDateKey,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategoryId:
          clearCategory ? null : (selectedCategoryId ?? this.selectedCategoryId),
      viewModeOverride: viewModeOverride ?? this.viewModeOverride,
      groupByOverride: groupByOverride ?? this.groupByOverride,
    );
  }
}

class TodayFilterNotifier extends Notifier<TodayFilterState> {
  @override
  TodayFilterState build() {
    final settings = ref.watch(appSettingsProvider).asData?.value;
    final rollover = settings?.dayRolloverHour ?? 4;
    return TodayFilterState(
      selectedDateKey: DateKeys.todayKey(DateTime.now(), rollover),
    );
  }

  void selectDate(String dateKey) =>
      state = state.copyWith(selectedDateKey: dateKey);

  void setSearch(String query) => state = state.copyWith(searchQuery: query);

  void selectCategory(String? categoryId) {
    if (categoryId == null || categoryId == state.selectedCategoryId) {
      state = state.copyWith(clearCategory: true);
    } else {
      state = state.copyWith(selectedCategoryId: categoryId);
    }
  }

  void toggleViewMode(ViewMode current) {
    state = state.copyWith(
      viewModeOverride:
          current == ViewMode.list ? ViewMode.grid : ViewMode.list,
    );
  }

  void setGroupBy(HabitGroupBy groupBy) {
    state = state.copyWith(groupByOverride: groupBy);
  }
}

final todayFilterProvider =
    NotifierProvider<TodayFilterNotifier, TodayFilterState>(
  TodayFilterNotifier.new,
);
