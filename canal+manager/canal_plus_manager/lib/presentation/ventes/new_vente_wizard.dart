import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_card.dart';
import '../../data/database/app_database.dart';
import '../../data/repositories/vente_repository.dart';
import '../auth/auth_provider.dart';
import 'ventes_providers.dart';

// État du wizard
class WizardState {
  // Étape
  final int currentStep;

  // Étape 1 – Client
  final int? existingClientId;
  final String? nom;
  final String? prenom;
  final String? telephone;
  final String? adresse;
  final String? cniPath;
  final String? domicilePath;

  // Étape 2 – Formule
  final int? formuleId;
  final String? formuleNom;

  // Étape 3 – Décodeur
  final int? decodeurId;
  final String? decodeurNumeroSerie;

  const WizardState({
    this.currentStep = 0,
    this.existingClientId,
    this.nom,
    this.prenom,
    this.telephone,
    this.adresse,
    this.cniPath,
    this.domicilePath,
    this.formuleId,
    this.formuleNom,
    this.decodeurId,
    this.decodeurNumeroSerie,
  });

  WizardState copyWith({
    int? currentStep,
    int? existingClientId,
    String? nom,
    String? prenom,
    String? telephone,
    String? adresse,
    String? cniPath,
    String? domicilePath,
    int? formuleId,
    String? formuleNom,
    int? decodeurId,
    String? decodeurNumeroSerie,
  }) {
    return WizardState(
      currentStep: currentStep ?? this.currentStep,
      existingClientId: existingClientId ?? this.existingClientId,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      telephone: telephone ?? this.telephone,
      adresse: adresse ?? this.adresse,
      cniPath: cniPath ?? this.cniPath,
      domicilePath: domicilePath ?? this.domicilePath,
      formuleId: formuleId ?? this.formuleId,
      formuleNom: formuleNom ?? this.formuleNom,
      decodeurId: decodeurId ?? this.decodeurId,
      decodeurNumeroSerie: decodeurNumeroSerie ?? this.decodeurNumeroSerie,
    );
  }
}

class WizardNotifier extends StateNotifier<WizardState> {
  WizardNotifier() : super(const WizardState());

  void goToStep(int step) => state = state.copyWith(currentStep: step);
  void nextStep() => state = state.copyWith(currentStep: state.currentStep + 1);
  void prevStep() => state = state.copyWith(currentStep: state.currentStep - 1);

  void setClientData({String? nom, String? prenom, String? telephone, String? adresse, String? cniPath, String? domicilePath}) {
    state = state.copyWith(nom: nom, prenom: prenom, telephone: telephone, adresse: adresse, cniPath: cniPath, domicilePath: domicilePath);
  }

  void setFormule(int id, String nom) => state = state.copyWith(formuleId: id, formuleNom: nom);
  void setDecodeur(int? id, String? serie) => state = state.copyWith(decodeurId: id, decodeurNumeroSerie: serie);
}

final wizardProvider = StateNotifierProvider.autoDispose<WizardNotifier, WizardState>((ref) => WizardNotifier());

final formulesActiveProvider = FutureProvider<List<Formule>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.formules)..where((t) => t.actif.isValue(true))).get();
});

final decodeursEnStockProvider = FutureProvider<List<Decodeur>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.decodeurs)..where((t) => t.statut.equals('stock'))).get();
});

// ===========================
// Écran Principal du Wizard
// ===========================

class NewVenteWizard extends ConsumerWidget {
  const NewVenteWizard({super.key});

  static const _stepTitles = ['Client', 'Formule', 'Décodeur', 'Récapitulatif'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(wizardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouvelle Vente'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // Stepper indicator
          _WizardStepper(currentStep: state.currentStep, stepTitles: _stepTitles),
          const Divider(height: 1),

          // Contenu de l'étape
          Expanded(
            child: _buildStepContent(state.currentStep, ref, context),
          ),

          // Navigation bas
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Row(
                children: [
                  if (state.currentStep > 0)
                    Expanded(
                      child: AppButton(
                        label: 'Retour',
                        variant: ButtonVariant.secondary,
                        onPressed: () => ref.read(wizardProvider.notifier).prevStep(),
                      ),
                    ),
                  if (state.currentStep > 0) const SizedBox(width: AppDimensions.md),
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: state.currentStep < 3 ? 'Suivant →' : 'Créer la vente ✓',
                      onPressed: () => _handleNext(context, ref, state),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent(int step, WidgetRef ref, BuildContext context) {
    switch (step) {
      case 0: return _Step1Client(ref: ref);
      case 1: return _Step2Formule(ref: ref);
      case 2: return _Step3Decodeur(ref: ref);
      case 3: return _Step4Recap(ref: ref);
      default: return const SizedBox();
    }
  }

  void _handleNext(BuildContext context, WidgetRef ref, WizardState state) async {
    if (state.currentStep < 3) {
      ref.read(wizardProvider.notifier).nextStep();
    } else {
      // Créer la vente
      try {
        final repo = ref.read(venteRepositoryProvider);
        final venteId = await repo.create(CreateVenteDto(
          nom: state.nom,
          prenom: state.prenom,
          telephone: state.telephone,
          adresse: state.adresse,
          cniPath: state.cniPath,
          domicilePath: state.domicilePath,
          existingClientId: state.existingClientId,
          formuleId: state.formuleId!,
          decodeurId: state.decodeurId,
          agentId: 1, // Récupérer depuis le provider d'authentification
        ));
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✓ Vente créée avec succès !'),
              backgroundColor: AppColors.success,
            ),
          );
          context.go('/ventes/$venteId');
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erreur: $e'), backgroundColor: AppColors.error),
          );
        }
      }
    }
  }
}

// ===========================
// Étape 1 — Client
// ===========================

class _Step1Client extends ConsumerStatefulWidget {
  final WidgetRef ref;
  const _Step1Client({required this.ref});

  @override
  ConsumerState<_Step1Client> createState() => _Step1ClientState();
}

class _Step1ClientState extends ConsumerState<_Step1Client> {
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  final _adresseCtrl = TextEditingController();
  String? _cniPath;
  String? _domicilePath;

  Future<void> _pickImage(bool isCni) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        if (isCni) _cniPath = file.path;
        else _domicilePath = file.path;
      });
      ref.read(wizardProvider.notifier).setClientData(
        nom: _nomCtrl.text, prenom: _prenomCtrl.text,
        telephone: _telCtrl.text, adresse: _adresseCtrl.text,
        cniPath: isCni ? file.path : _cniPath,
        domicilePath: isCni ? _domicilePath : file.path,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Informations du client', style: AppTextStyles.headlineMedium),
          const SizedBox(height: AppDimensions.lg),
          AppTextField(controller: _nomCtrl, label: 'Nom *', prefixIcon: Icons.person_outline, validator: (v) => v!.isEmpty ? 'Requis' : null),
          const SizedBox(height: AppDimensions.md),
          AppTextField(controller: _prenomCtrl, label: 'Prénom *', prefixIcon: Icons.person_outline),
          const SizedBox(height: AppDimensions.md),
          AppTextField(controller: _telCtrl, label: 'Téléphone *', prefixIcon: Icons.phone_outlined, keyboardType: TextInputType.phone),
          const SizedBox(height: AppDimensions.md),
          AppTextField(controller: _adresseCtrl, label: 'Adresse', prefixIcon: Icons.location_on_outlined, maxLines: 2),
          const SizedBox(height: AppDimensions.lg),

          Text('Documents *', style: AppTextStyles.titleLarge),
          const SizedBox(height: AppDimensions.md),
          Row(children: [
            Expanded(child: _DocPicker(label: 'Carte CNI', path: _cniPath, onTap: () => _pickImage(true))),
            const SizedBox(width: AppDimensions.md),
            Expanded(child: _DocPicker(label: 'Justif. Domicile', path: _domicilePath, onTap: () => _pickImage(false))),
          ]),
        ],
      ),
    );
  }
}

class _DocPicker extends StatelessWidget {
  final String label;
  final String? path;
  final VoidCallback onTap;
  const _DocPicker({required this.label, this.path, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: AppColors.border.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: path != null ? AppColors.success : AppColors.border),
        ),
        child: path != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: Stack(fit: StackFit.expand, children: [
                  Image.file(File(path!), fit: BoxFit.cover),
                  Positioned(bottom: 0, left: 0, right: 0,
                    child: Container(color: Colors.black54,
                      padding: const EdgeInsets.all(4),
                      child: Text('Modifier', style: const TextStyle(color: Colors.white, fontSize: 11), textAlign: TextAlign.center),
                    ),
                  ),
                ]),
              )
            : Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.upload_file_outlined, size: 32, color: AppColors.textTertiary),
                const SizedBox(height: 8),
                Text(label, style: AppTextStyles.bodyMedium, textAlign: TextAlign.center),
              ]),
      ),
    );
  }
}

// ===========================
// Étape 2 — Formule
// ===========================

class _Step2Formule extends ConsumerWidget {
  final WidgetRef ref;
  const _Step2Formule({required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formulesAsync = ref.watch(formulesActiveProvider);
    final state = ref.watch(wizardProvider);

    return formulesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Erreur: $e')),
      data: (formules) => ListView.builder(
        padding: const EdgeInsets.all(AppDimensions.md),
        itemCount: formules.length,
        itemBuilder: (context, index) {
          final f = formules[index];
          final isSelected = state.formuleId == f.id;
          return Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.md),
            child: AppCard(
              borderColor: isSelected ? AppColors.canalRed : null,
              onTap: () => ref.read(wizardProvider.notifier).setFormule(f.id, f.nom),
              child: Row(children: [
                Radio<int>(value: f.id, groupValue: state.formuleId,
                    activeColor: AppColors.canalRed,
                    onChanged: (_) => ref.read(wizardProvider.notifier).setFormule(f.id, f.nom)),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(f.nom, style: AppTextStyles.titleLarge),
                    if (f.description != null) Text(f.description!, style: AppTextStyles.bodyMedium),
                    Text('${NumberFormat('#,###').format(f.prixMensuel)} GNF/mois',
                        style: AppTextStyles.titleLarge.copyWith(color: AppColors.canalRed)),
                  ]),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

// ===========================
// Étape 3 — Décodeur
// ===========================

class _Step3Decodeur extends ConsumerWidget {
  final WidgetRef ref;
  const _Step3Decodeur({required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decodsAsync = ref.watch(decodeursEnStockProvider);
    final state = ref.watch(wizardProvider);

    return decodsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Erreur: $e')),
      data: (decodeurs) {
        if (decodeurs.isEmpty) {
          return Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.warning_amber_rounded, size: 64, color: AppColors.warning),
              const SizedBox(height: 16),
              Text('Aucun décodeur en stock', style: AppTextStyles.headlineMedium),
              const SizedBox(height: 8),
              Text('Vous pouvez continuer sans décodeur', style: AppTextStyles.bodyMedium),
              const SizedBox(height: 24),
              AppButton(
                label: 'Continuer sans décodeur',
                variant: ButtonVariant.secondary,
                isFullWidth: false,
                onPressed: () => ref.read(wizardProvider.notifier).setDecodeur(null, null),
              ),
            ]),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(AppDimensions.md),
          itemCount: decodeurs.length,
          itemBuilder: (context, index) {
            final d = decodeurs[index];
            final isSelected = state.decodeurId == d.id;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.md),
              child: AppCard(
                borderColor: isSelected ? AppColors.canalRed : null,
                onTap: () => ref.read(wizardProvider.notifier).setDecodeur(d.id, d.numeroSerie),
                child: Row(children: [
                  Radio<int>(value: d.id, groupValue: state.decodeurId,
                      activeColor: AppColors.canalRed,
                      onChanged: (_) => ref.read(wizardProvider.notifier).setDecodeur(d.id, d.numeroSerie)),
                  const Icon(Icons.router, color: AppColors.textSecondary, size: 32),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(d.modele, style: AppTextStyles.titleLarge),
                    Text('N° ${d.numeroSerie}', style: AppTextStyles.bodyMedium),
                  ])),
                ]),
              ),
            );
          },
        );
      },
    );
  }
}

// ===========================
// Étape 4 — Récapitulatif
// ===========================

class _Step4Recap extends ConsumerWidget {
  final WidgetRef ref;
  const _Step4Recap({required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(wizardProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.md),
      child: Column(
        children: [
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Récapitulatif', style: AppTextStyles.headlineMedium),
              const Divider(height: 24),
              _RecapRow(icon: Icons.person, label: 'Client',
                  value: '${state.prenom ?? ''} ${state.nom ?? ''}'.trim()),
              _RecapRow(icon: Icons.phone, label: 'Téléphone', value: state.telephone ?? '—'),
              if (state.adresse != null)
                _RecapRow(icon: Icons.location_on, label: 'Adresse', value: state.adresse!),
              _RecapRow(icon: Icons.tv, label: 'Formule', value: state.formuleNom ?? '—'),
              _RecapRow(icon: Icons.router, label: 'Décodeur',
                  value: state.decodeurNumeroSerie ?? 'Sans décodeur'),
              _RecapRow(icon: Icons.camera_alt, label: 'CNI',
                  value: state.cniPath != null ? '✓ Document joint' : '✗ Manquant',
                  valueColor: state.cniPath != null ? AppColors.success : AppColors.error),
              _RecapRow(icon: Icons.home, label: 'Justif. Domicile',
                  value: state.domicilePath != null ? '✓ Document joint' : '✗ Manquant',
                  valueColor: state.domicilePath != null ? AppColors.success : AppColors.error),
            ]),
          ),
          if (state.cniPath == null || state.domicilePath == null)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.warningLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(children: [
                  const Icon(Icons.warning_amber, color: AppColors.warning),
                  const SizedBox(width: 8),
                  Expanded(child: Text(
                    'Documents manquants. Retournez à l\'étape 1 pour les ajouter.',
                    style: TextStyle(color: AppColors.warning, fontWeight: FontWeight.w500),
                  )),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}

class _RecapRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  const _RecapRow({required this.icon, required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Icon(icon, size: 18, color: AppColors.canalRed),
        const SizedBox(width: 8),
        SizedBox(width: 130, child: Text(label, style: AppTextStyles.bodyMedium)),
        Expanded(child: Text(value,
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w500,
              color: valueColor,
            ))),
      ]),
    );
  }
}

// ===========================
// Widget Stepper
// ===========================

class _WizardStepper extends StatelessWidget {
  final int currentStep;
  final List<String> stepTitles;
  const _WizardStepper({required this.currentStep, required this.stepTitles});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceCard,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md, vertical: AppDimensions.sm),
      child: Row(
        children: List.generate(stepTitles.length, (i) {
          final isActive = i == currentStep;
          final isDone = i < currentStep;
          return Expanded(
            child: Row(children: [
              Column(mainAxisSize: MainAxisSize.min, children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (isActive || isDone) ? AppColors.canalRed : AppColors.border,
                  ),
                  child: Center(child: isDone
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : Text('${i + 1}',
                          style: TextStyle(
                            color: isActive ? Colors.white : AppColors.textTertiary,
                            fontWeight: FontWeight.bold, fontSize: 13))),
                ),
                const SizedBox(height: 4),
                Text(stepTitles[i],
                    style: TextStyle(
                      fontSize: 11, fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                      color: isActive ? AppColors.canalRed : AppColors.textTertiary,
                    )),
              ]),
              if (i < stepTitles.length - 1)
                Expanded(child: Divider(
                  color: isDone ? AppColors.canalRed : AppColors.border,
                  thickness: 2, height: 0,
                  endIndent: 0, indent: 0,
                )),
            ]),
          );
        }),
      ),
    );
  }
}
