import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/condition.dart';
import '../data/repositories/conditions_repo.dart';

final conditionsRepositoryProvider = Provider<ConditionsRepository>((ref) {
  return ConditionsRepository();
});

final conditionsProvider = FutureProvider<List<EmergencyCondition>>((ref) async {
  final repo = ref.watch(conditionsRepositoryProvider);
  return repo.loadConditions();
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final categoryFilterProvider = StateProvider<String>((ref) => 'all');

final filteredConditionsProvider = Provider<AsyncValue<List<EmergencyCondition>>>((ref) {
  final conditionsAsync = ref.watch(conditionsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final category = ref.watch(categoryFilterProvider);

  return conditionsAsync.when(
    data: (conditions) {
      var filtered = conditions;

      // Category filter
      if (category != 'all') {
        filtered = filtered.where((c) => c.category == category).toList();
      }

      // Fuzzy/text search
      if (query.isNotEmpty) {
        filtered = filtered.where((c) {
          final nameLower = c.name.toLowerCase();
          final keywordsLower = c.keywords.map((k) => k.toLowerCase()).join(' ');
          return nameLower.contains(query) || keywordsLower.contains(query);
        }).toList();
      }

      return AsyncValue.data(filtered);
    },
    loading: () => const AsyncValue.loading(),
    error: (err, stack) => AsyncValue.error(err, stack),
  );
});
