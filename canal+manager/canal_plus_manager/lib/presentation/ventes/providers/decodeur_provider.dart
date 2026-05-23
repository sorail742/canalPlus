import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/database_provider.dart';
import '../../../data/repositories/decodeur_repository.dart';
import '../../../domain/models/decodeur.dart' as domain;


// Repository provider injecting the AppDatabase
final decodeurRepositoryProvider = Provider<DecodeurRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return DecodeurRepository(db);
});

// Stream of all decoders – uses Drift's watchAll()
final decodeurProvider = StreamProvider.autoDispose<List<domain.Decodeur>>((ref) {
  final repository = ref.watch(decodeurRepositoryProvider);
  return repository.watchAll();
});

// Helper to fetch a decoder by its id
final decodeurByIdProvider = FutureProvider.autoDispose.family<domain.Decodeur?, int>((ref, id) async {
  final repository = ref.watch(decodeurRepositoryProvider);
  final list = await repository.getAllDecodeurs();
  return list.firstWhereOrNull((d) => d.id == id);
});

// Holds the id of the decoder selected in the wizard
final selectedDecodeurIdProvider = StateProvider.autoDispose<int?>((ref) => null);

// Derived provider that returns the selected Decodeur object (or null)
final selectedDecodeurProvider = Provider.autoDispose<domain.Decodeur?>((ref) {
  final selectedId = ref.watch(selectedDecodeurIdProvider);
  if (selectedId == null) return null;
  final list = ref.watch(decodeurProvider).maybeWhen(data: (list) => list, orElse: () => []);
  return list.firstWhereOrNull((d) => d.id == selectedId);
});

// Provider that builds the items for a DropdownButtonFormField
final decodeurDropdownItemsProvider = Provider.autoDispose<List<DropdownMenuItem<int>>>((ref) {
  final decodeurs = ref.watch(decodeurProvider).maybeWhen(data: (list) => list, orElse: () => []);
  return decodeurs
      .map((d) => DropdownMenuItem<int>(
            value: d.id,
            child: Text('${d.modele} – ${d.numeroSerie}'),
          ))
      .toList();
});

// Utility to manually refresh the list (useful for tests or pull‑to‑refresh UI)
final refreshDecodeursProvider = Provider.autoDispose((ref) => () async {
  ref.refresh(decodeurProvider);
});
