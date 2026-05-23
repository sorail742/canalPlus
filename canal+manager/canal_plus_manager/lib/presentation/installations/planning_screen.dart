import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/loading_shimmer.dart';
import '../../data/database/app_database.dart';
import '../auth/auth_provider.dart';

// ── Providers ──────────────────────────────────────────────────────────────

class InstallationWithDetails {
  final Installation installation;
  final Client client;
  final Utilisateur technicien;
  InstallationWithDetails({required this.installation, required this.client, required this.technicien});
}

final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

final installationsProvider = FutureProvider.autoDispose<List<InstallationWithDetails>>((ref) async {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.installations).join([
    innerJoin(db.ventes, db.ventes.id.equalsExp(db.installations.venteId)),
    innerJoin(db.clients, db.clients.id.equalsExp(db.ventes.clientId)),
    innerJoin(db.utilisateurs, db.utilisateurs.id.equalsExp(db.installations.technicienId)),
  ]);
  query.orderBy([OrderingTerm.asc(db.installations.datePrevue)]);
  final rows = await query.get();
  return rows.map((row) => InstallationWithDetails(
    installation: row.readTable(db.installations),
    client: row.readTable(db.clients),
    technicien: row.readTable(db.utilisateurs),
  )).toList();
});

// ── Écran Planning ──────────────────────────────────────────────────────────

class PlanningScreen extends ConsumerWidget {
  const PlanningScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDay = ref.watch(selectedDateProvider);
    final installationsAsync = ref.watch(installationsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Planning Installations')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.canalRed,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle installation'),
        onPressed: () {},
      ),
      body: installationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
        data: (installations) {
          // Jours qui ont des installations
          final eventsMap = <DateTime, List<InstallationWithDetails>>{};
          for (final inst in installations) {
            final day = DateTime(
              inst.installation.datePrevue.year,
              inst.installation.datePrevue.month,
              inst.installation.datePrevue.day,
            );
            eventsMap.putIfAbsent(day, () => []).add(inst);
          }

          // Installations du jour sélectionné
          final dayKey = DateTime(selectedDay.year, selectedDay.month, selectedDay.day);
          final dayInstallations = eventsMap[dayKey] ?? [];

          return Column(
            children: [
              // Calendrier
              TableCalendar(
                firstDay: DateTime.utc(2024, 1, 1),
                lastDay: DateTime.utc(2027, 12, 31),
                focusedDay: selectedDay,
                selectedDayPredicate: (day) => isSameDay(day, selectedDay),
                onDaySelected: (selected, _) {
                  ref.read(selectedDateProvider.notifier).state = selected;
                },
                eventLoader: (day) {
                  final key = DateTime(day.year, day.month, day.day);
                  return eventsMap[key] ?? [];
                },
                calendarStyle: const CalendarStyle(
                  selectedDecoration: BoxDecoration(color: AppColors.canalRed, shape: BoxShape.circle),
                  todayDecoration: BoxDecoration(color: AppColors.canalRedDark, shape: BoxShape.circle),
                  markerDecoration: BoxDecoration(color: AppColors.canalRed, shape: BoxShape.circle),
                ),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
              ),

              const Divider(),

              // Liste des installations du jour
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md, vertical: 8),
                child: Row(
                  children: [
                    Text(
                      DateFormat('EEEE dd MMMM', 'fr').format(selectedDay),
                      style: AppTextStyles.titleLarge,
                    ),
                    const Spacer(),
                    if (dayInstallations.isNotEmpty)
                      StatusBadge(
                        label: '${dayInstallations.length} installation(s)',
                        backgroundColor: AppColors.infoLight,
                        textColor: AppColors.info,
                      ),
                  ],
                ),
              ),

              Expanded(
                child: dayInstallations.isEmpty
                    ? Center(
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          const Icon(Icons.event_available, size: 48, color: AppColors.textTertiary),
                          const SizedBox(height: 12),
                          Text('Aucune installation ce jour', style: AppTextStyles.bodyMedium),
                        ]),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(AppDimensions.md),
                        itemCount: dayInstallations.length,
                        itemBuilder: (context, i) {
                          final d = dayInstallations[i];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppDimensions.md),
                            child: _InstallationCard(detail: d),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InstallationCard extends StatelessWidget {
  final InstallationWithDetails detail;
  const _InstallationCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    final inst = detail.installation;
    final heure = DateFormat('HH:mm').format(inst.datePrevue);

    Color statusColor;
    String statusLabel;
    switch (inst.statut) {
      case 'en_cours':  statusColor = AppColors.warning; statusLabel = 'En cours'; break;
      case 'termine':   statusColor = AppColors.success; statusLabel = 'Terminé'; break;
      case 'echec':     statusColor = AppColors.textTertiary; statusLabel = 'Éché'; break;
      default:          statusColor = AppColors.info; statusLabel = 'Planifié';
    }

    return AppCard(
      padding: const EdgeInsets.all(0),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Barre de couleur latérale
            Container(
              width: 5,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(heure, style: AppTextStyles.titleLarge.copyWith(color: AppColors.canalRed)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '${detail.client.prenom} ${detail.client.nom}',
                            style: AppTextStyles.titleLarge,
                          ),
                        ),
                        StatusBadge(
                          label: statusLabel,
                          backgroundColor: statusColor.withOpacity(0.1),
                          textColor: statusColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tech: ${detail.technicien.prenom} ${detail.technicien.nom}',
                      style: AppTextStyles.bodyMedium,
                    ),
                    if (detail.client.adresse != null)
                      Text(detail.client.adresse!, style: AppTextStyles.bodyMedium.copyWith(fontSize: 12)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
