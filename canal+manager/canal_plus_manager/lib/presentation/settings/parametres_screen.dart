import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';

class ParametresScreen extends ConsumerWidget {
  const ParametresScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Paramètres'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Agence'),
              Tab(text: 'Utilisateurs'),
              Tab(text: 'Journal Audit'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _AgencySettingsTab(),
            _UsersTab(),
            _AuditLogTab(),
          ],
        ),
      ),
    );
  }
}

class _AgencySettingsTab extends StatelessWidget {
  const _AgencySettingsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppDimensions.md),
      children: [
        _buildSectionHeader('Informations Agence'),
        const TextField(
          decoration: InputDecoration(labelText: 'Nom de l\'agence', border: OutlineInputBorder()),
        ),
        const SizedBox(height: AppDimensions.md),
        const TextField(
          decoration: InputDecoration(labelText: 'Adresse', border: OutlineInputBorder()),
        ),
        const SizedBox(height: AppDimensions.md),
        const TextField(
          decoration: InputDecoration(labelText: 'Téléphone', border: OutlineInputBorder()),
        ),
        const SizedBox(height: AppDimensions.xl),

        _buildSectionHeader('Catalogue Formules'),
        ListTile(
          title: const Text('ACCESS'),
          subtitle: const Text('50 000 GNF/mois'),
          trailing: Switch(value: true, onChanged: (v) {}),
        ),
        ListTile(
          title: const Text('EVASION'),
          subtitle: const Text('100 000 GNF/mois'),
          trailing: Switch(value: true, onChanged: (v) {}),
        ),
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text('Ajouter une formule'),
        ),
        const SizedBox(height: AppDimensions.xl),

        _buildSectionHeader('Sauvegarde & Sécurité'),
        ListTile(
          leading: const Icon(Icons.lock_clock),
          title: const Text('Délai de verrouillage automatique'),
          subtitle: const Text('10 minutes'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.download),
          title: const Text('Exporter la base de données'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.password),
          title: const Text('Changer mon mot de passe'),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.md),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.canalRed,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _UsersTab extends StatelessWidget {
  const _UsersTab();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppDimensions.md),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.person_add),
                label: const Text('Nouvel utilisateur'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.canalRed,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
            children: [
              _buildUserCard('Diallo', 'Mamadou', 'admin', true),
              _buildUserCard('Barry', 'Aissatou', 'responsable', true),
              _buildUserCard('Sow', 'Oumar', 'technicien', false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUserCard(String nom, String prenom, String role, bool actif) {
    Color badgeColor;
    String badgeText;

    switch (role) {
      case 'admin':
        badgeColor = AppColors.error;
        badgeText = 'ADMIN';
        break;
      case 'responsable':
        badgeColor = AppColors.info;
        badgeText = 'RESPONSABLE';
        break;
      case 'technicien':
        badgeColor = AppColors.success;
        badgeText = 'TECHNICIEN';
        break;
      default:
        badgeColor = AppColors.textTertiary;
        badgeText = 'AGENT';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.md),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: badgeColor.withOpacity(0.2),
          child: Text(
            nom[0] + prenom[0],
            style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text('$prenom $nom'),
        subtitle: Text(
          actif ? 'Actif' : 'Inactif',
          style: TextStyle(color: actif ? AppColors.success : AppColors.error),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: badgeColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            badgeText,
            style: TextStyle(color: badgeColor, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class _AuditLogTab extends StatelessWidget {
  const _AuditLogTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.history, size: 64, color: AppColors.textTertiary),
          const SizedBox(height: 16),
          const Text('Journal d\'audit'),
          const SizedBox(height: 8),
          Text(
            'Bientôt disponible',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }
}
