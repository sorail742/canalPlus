import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/status_badge.dart';
import '../../data/repositories/abonnement_repository.dart';
import 'providers/abonnements_provider.dart';

class AbonnementDetailScreen extends ConsumerWidget {
  final int abonnementId;

  const AbonnementDetailScreen({super.key, required this.abonnementId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAbo = ref.watch(abonnementDetailProvider(abonnementId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails Abonnement'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/abonnements'),
        ),
      ),
      body: asyncAbo.when(
        data: (details) {
          if (details == null) {
            return const Center(child: Text('Abonnement introuvable'));
          }
          return _buildContent(context, ref, details);
        },
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.canalRed)),
        error: (e, s) => Center(child: Text('Erreur: $e')),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, AbonnementWithDetails details) {
    final abo = details.abonnement;
    final client = details.client;
    final formule = details.formule;

    StatusBadgeType badgeType;
    if (abo.statut == 'actif') badgeType = StatusBadgeType.success;
    else if (abo.statut == 'suspendu') badgeType = StatusBadgeType.warning;
    else if (abo.statut == 'resilie') badgeType = StatusBadgeType.error;
    else badgeType = StatusBadgeType.info;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header / Infos Principales
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Client', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                      Text('${client.prenom} ${client.nom}', style: AppTextStyles.titleMedium),
                      const SizedBox(height: 16),
                      Text('Formule', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                      Text(formule.nom, style: AppTextStyles.titleMedium),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Montant Mensuel', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                      Text('${abo.montantMensuel} GNF', style: AppTextStyles.titleMedium),
                      const SizedBox(height: 16),
                      Text('Prochain Paiement', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                      Text(abo.dateFin != null ? DateFormat('dd/MM/yyyy').format(abo.dateFin!) : 'N/A', style: AppTextStyles.titleMedium),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Statut', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
                    const SizedBox(height: 4),
                    StatusBadge(label: abo.statut.toUpperCase(), type: badgeType),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Calendrier de Paiements
          Text('Historique des paiements', style: AppTextStyles.titleLarge),
          const SizedBox(height: 16),
          AppCard(
            child: details.paiements.isEmpty 
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: Text('Aucun paiement enregistré.')),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: details.paiements.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final paiement = details.paiements[index];
                    return ListTile(
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      title: Text('${paiement.montant} GNF - ${paiement.mode.toUpperCase()}'),
                      subtitle: Text('Réf: ${paiement.reference ?? "N/A"}'),
                      trailing: Text(DateFormat('dd/MM/yyyy HH:mm').format(paiement.datePaiement)),
                    );
                  },
                ),
          ),
          const SizedBox(height: 32),

          // Actions
          if (abo.statut == 'actif') ...[
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Enregistrer un paiement',
                    icon: Icons.payment,
                    onPressed: () {
                      _showPaiementModal(context, abo.id, abo.montantMensuel);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AppButton(
                    label: 'Changer Formule',
                    variant: AppButtonVariant.secondary,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Suspendre',
                    variant: AppButtonVariant.ghost,
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AppButton(
                    label: 'Résilier',
                    variant: AppButtonVariant.danger,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ] else if (abo.statut == 'suspendu') ...[
             AppButton(
              label: 'Réactiver l\'abonnement',
              onPressed: () {},
              isFullWidth: true,
            ),
          ] else if (abo.statut == 'resilie') ...[
             AppButton(
              label: 'Télécharger le courrier de résiliation',
              icon: Icons.picture_as_pdf,
              onPressed: () {},
              isFullWidth: true,
            ),
          ],
        ],
      ),
    );
  }

  void _showPaiementModal(BuildContext context, int abonnementId, double montantAttendu) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return _PaiementModalContent(abonnementId: abonnementId, montantAttendu: montantAttendu);
      },
    );
  }
}

class _PaiementModalContent extends ConsumerStatefulWidget {
  final int abonnementId;
  final double montantAttendu;

  const _PaiementModalContent({required this.abonnementId, required this.montantAttendu});

  @override
  ConsumerState<_PaiementModalContent> createState() => _PaiementModalContentState();
}

class _PaiementModalContentState extends ConsumerState<_PaiementModalContent> {
  late TextEditingController _montantController;
  final _referenceController = TextEditingController();
  String _mode = 'cash';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _montantController = TextEditingController(text: widget.montantAttendu.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24, right: 24, top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Enregistrer un paiement', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          TextField(
            controller: _montantController,
            decoration: const InputDecoration(labelText: 'Montant (GNF)', border: OutlineInputBorder()),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _mode,
            decoration: const InputDecoration(labelText: 'Mode de règlement', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: 'cash', child: Text('Cash')),
              DropdownMenuItem(value: 'mobile_money', child: Text('Mobile Money')),
              DropdownMenuItem(value: 'virement', child: Text('Virement')),
            ],
            onChanged: (val) {
              if (val != null) setState(() => _mode = val);
            },
          ),
          const SizedBox(height: 16),
          if (_mode == 'mobile_money' || _mode == 'virement') ...[
            TextField(
              controller: _referenceController,
              decoration: const InputDecoration(labelText: 'Référence de transaction', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
          ],
          AppButton(
            label: 'Valider le paiement',
            isLoading: _isLoading,
            isFullWidth: true,
            onPressed: () async {
              setState(() => _isLoading = true);
              try {
                final repo = ref.read(abonnementRepositoryProvider);
                await repo.enregistrerPaiement(
                  CreatePaiementDto(
                    abonnementId: widget.abonnementId,
                    montant: double.tryParse(_montantController.text) ?? widget.montantAttendu,
                    datePaiement: DateTime.now(),
                    mode: _mode,
                    reference: _referenceController.text.isNotEmpty ? _referenceController.text : null,
                    agentId: 1, // Defaulting to 1 for now, ideally fetch from auth state
                  )
                );
                if (context.mounted) {
                  Navigator.pop(context);
                  ref.invalidate(abonnementDetailProvider(widget.abonnementId));
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Paiement enregistré', style: TextStyle(color: Colors.white)), backgroundColor: Colors.green));
                }
              } catch (e) {
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur: $e')));
              } finally {
                if (mounted) setState(() => _isLoading = false);
              }
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
