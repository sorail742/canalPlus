import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/loading_shimmer.dart';
import '../../core/widgets/confirmation_dialog.dart';
import 'ventes_providers.dart';

class VenteDetailScreen extends ConsumerWidget {
  final int venteId;
  const VenteDetailScreen({super.key, required this.venteId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final venteAsync = ref.watch(venteDetailProvider(venteId));

    return Scaffold(
      body: venteAsync.when(
        loading: () => const Center(child: LoadingShimmer()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
        data: (detail) {
          if (detail == null) {
            return const Center(child: Text('Vente introuvable'));
          }
          final vente = detail.vente;
          final client = detail.client;
          final formule = detail.formule;
          final decodeur = detail.decodeur;

          return CustomScrollView(
            slivers: [
              // AppBar avec gradient
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: AppColors.canalRed,
                iconTheme: const IconThemeData(color: Colors.white),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(gradient: AppColors.gradientRed),
                    padding: const EdgeInsets.all(AppDimensions.lg),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Vente #$venteId',
                            style: AppTextStyles.headlineLarge.copyWith(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 8),
                        Text(
                          '${client.prenom} ${client.nom}',
                          style: AppTextStyles.displayMedium.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _buildWhiteBadge(vente.statut),
                            const SizedBox(width: 12),
                            Text(
                              DateFormat('dd/MM/yyyy').format(vente.dateVente),
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.all(AppDimensions.md),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Section Client
                    _SectionCard(
                      icon: Icons.person_outline,
                      title: 'Client',
                      children: [
                        _InfoRow(label: 'Nom complet', value: '${client.prenom} ${client.nom}'),
                        _InfoRow(label: 'Téléphone', value: client.telephone),
                        if (client.adresse != null) _InfoRow(label: 'Adresse', value: client.adresse!),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.md),

                    // Section Formule
                    _SectionCard(
                      icon: Icons.tv_outlined,
                      title: 'Formule',
                      children: [
                        _InfoRow(label: 'Nom', value: formule.nom),
                        _InfoRow(
                          label: 'Prix mensuel',
                          value: NumberFormat.currency(locale: 'fr', symbol: 'GNF ', decimalDigits: 0)
                              .format(formule.prixMensuel),
                        ),
                        if (formule.description != null) _InfoRow(label: 'Description', value: formule.description!),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.md),

                    // Section Décodeur
                    if (decodeur != null) ...[
                      _SectionCard(
                        icon: Icons.router_outlined,
                        title: 'Décodeur',
                        children: [
                          _InfoRow(label: 'Modèle', value: decodeur.modele),
                          _InfoRow(label: 'N° Série', value: decodeur.numeroSerie),
                          _InfoRow(label: 'Statut', value: decodeur.statut),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.md),
                    ],

                    // Timeline des événements
                    _SectionCard(
                      icon: Icons.history,
                      title: 'Historique',
                      children: [
                        _TimelineItem(
                          icon: Icons.add_circle,
                          color: AppColors.info,
                          label: 'Vente créée',
                          date: vente.dateVente,
                        ),
                        if (vente.dateValidation != null)
                          _TimelineItem(
                            icon: Icons.check_circle,
                            color: AppColors.success,
                            label: 'Vente validée',
                            date: vente.dateValidation!,
                            isLast: vente.statut != 'annulee',
                          ),
                        if (vente.statut == 'annulee')
                          _TimelineItem(
                            icon: Icons.cancel,
                            color: AppColors.error,
                            label: 'Vente annulée${vente.motifAnnulation != null ? ' — ${vente.motifAnnulation}' : ''}',
                            date: vente.dateVente,
                            isLast: true,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.xl),

                    // Boutons d'action
                    if (vente.statut == 'en_attente') ...[
                      Row(
                        children: [
                          Expanded(
                            child: AppButton(
                              label: 'Annuler',
                              variant: ButtonVariant.danger,
                              onPressed: () => _showAnnulationDialog(context, ref, venteId),
                            ),
                          ),
                          const SizedBox(width: AppDimensions.md),
                          Expanded(
                            child: AppButton(
                              label: 'Valider',
                              variant: ButtonVariant.primary,
                              onPressed: () => _confirmerValidation(context, ref, venteId),
                            ),
                          ),
                        ],
                      ),
                    ] else if (vente.statut == 'validee') ...[
                      AppButton(
                        label: 'Générer le bon de commande PDF',
                        icon: Icons.picture_as_pdf_outlined,
                        onPressed: () {
                          // Navigation vers la génération PDF
                        },
                      ),
                    ],
                    const SizedBox(height: AppDimensions.xl),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildWhiteBadge(String statut) {
    String label;
    switch (statut) {
      case 'validee': label = '✓ Validée'; break;
      case 'annulee': label = '✗ Annulée'; break;
      default: label = '⏳ En attente';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white30),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }

  void _confirmerValidation(BuildContext context, WidgetRef ref, int id) {
    showDialog(
      context: context,
      builder: (_) => ConfirmationDialog(
        title: 'Valider la vente',
        message: 'Confirmer la validation de cette vente ? Le statut passera à "Validée" et le décodeur sera marqué vendu.',
        type: DialogType.info,
        confirmLabel: 'Valider',
        onConfirm: () async {
          await ref.read(ventesActionControllerProvider).valider(id);
        },
      ),
    );
  }

  void _showAnnulationDialog(BuildContext context, WidgetRef ref, int id) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Annuler la vente'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Veuillez saisir le motif d\'annulation :'),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Motif'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () async {
              if (controller.text.isNotEmpty) {
                Navigator.pop(context);
                await ref.read(ventesActionControllerProvider).annuler(id, controller.text);
              }
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }
}

// === Widgets Helper ===

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;
  const _SectionCard({required this.icon, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: AppColors.canalRed, size: 20),
            const SizedBox(width: 8),
            Text(title, style: AppTextStyles.titleLarge.copyWith(color: AppColors.canalRed)),
          ]),
          const Divider(height: 24, color: AppColors.divider),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: AppTextStyles.bodyMedium)),
          Expanded(child: Text(value, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final DateTime date;
  final bool isLast;
  const _TimelineItem({required this.icon, required this.color, required this.label, required this.date, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(children: [
          Icon(icon, color: color, size: 22),
          if (!isLast) Container(width: 2, height: 32, color: AppColors.border),
        ]),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w500)),
              Text(DateFormat('dd/MM/yyyy à HH:mm').format(date), style: AppTextStyles.bodyMedium),
            ]),
          ),
        ),
      ],
    );
  }
}
