import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../data/database/app_database.dart';
import '../../../data/repositories/utilisateur_repository.dart';
import 'providers/utilisateurs_provider.dart';

class AddEquipeScreen extends ConsumerStatefulWidget {
  const AddEquipeScreen({super.key});

  @override
  ConsumerState<AddEquipeScreen> createState() => _AddEquipeScreenState();
}

class _AddEquipeScreenState extends ConsumerState<AddEquipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  String _selectedRole = 'agent';
  bool _isLoading = false;

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await ref.read(utilisateurRepositoryProvider).insertUtilisateur(
            _nomController.text.trim(),
            _prenomController.text.trim(),
            _loginController.text.trim(), // username
            _passwordController.text,
            _selectedRole,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Utilisateur ajouté avec succès !')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text('Erreur: Cet identifiant existe peut-être déjà ($e)')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvel Utilisateur')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withAlpha(10),
                  blurRadius: 10,
                  offset: const Offset(0, 4)),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Informations de l\'utilisateur',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                AppTextField(
                  controller: _prenomController,
                  label: 'Prénom*',
                  prefixIcon: Icons.person,
                  validator: (value) =>
                      value == null || value.trim().isEmpty ? 'Requis' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _nomController,
                  label: 'Nom*',
                  prefixIcon: Icons.person_outline,
                  validator: (value) =>
                      value == null || value.trim().isEmpty ? 'Requis' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _loginController,
                  label: 'Identifiant de connexion*',
                  prefixIcon: Icons.account_circle,
                  validator: (value) => value!.isEmpty ? 'Requis' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _passwordController,
                  label: 'Mot de passe*',
                  prefixIcon: Icons.lock,
                  obscureText: true,
                  validator: (value) =>
                      value!.length < 6 ? 'Minimum 6 caractères' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: const InputDecoration(
                    labelText: 'Rôle',
                    prefixIcon: Icon(Icons.shield),
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                        value: 'admin', child: Text('Administrateur')),
                    DropdownMenuItem(
                        value: 'responsable', child: Text('Responsable')),
                    DropdownMenuItem(
                        value: 'agent', child: Text('Agent de Vente')),
                    DropdownMenuItem(
                        value: 'technicien', child: Text('Technicien')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedRole = value);
                    }
                  },
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => context.pop(),
                      child: const Text('Annuler',
                          style: TextStyle(color: Colors.grey)),
                    ),
                    const SizedBox(width: 16),
                    AppButton(
                      label: 'Enregistrer',
                      isLoading: _isLoading,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
