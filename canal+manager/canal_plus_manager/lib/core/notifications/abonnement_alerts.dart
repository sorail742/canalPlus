import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/abonnements/providers/abonnements_provider.dart';

class AbonnementAlert {
  final int abonnementId;
  final String clientName;
  final String message;
  final bool isUrgent;
  final DateTime date;

  AbonnementAlert({
    required this.abonnementId,
    required this.clientName,
    required this.message,
    required this.isUrgent,
    required this.date,
  });
}

final alertsProvider = Provider<List<AbonnementAlert>>((ref) {
  // We depend on the abonnementsListProvider to calculate alerts
  final asyncAbo = ref.watch(abonnementsListProvider);
  
  final List<AbonnementAlert> alerts = [];
  
  if (asyncAbo.hasValue && asyncAbo.value != null) {
    final now = DateTime.now();
    for (var details in asyncAbo.value!) {
      final abo = details.abonnement;
      final client = details.client;
      
      if (abo.statut == 'actif' && abo.dateFin != null) {
        final daysLeft = abo.dateFin!.difference(now).inDays;
        
        if (daysLeft < 0) {
          alerts.add(AbonnementAlert(
            abonnementId: abo.id,
            clientName: '${client.prenom} ${client.nom}',
            message: 'Paiement en retard de ${-daysLeft} jour(s)',
            isUrgent: true,
            date: abo.dateFin!,
          ));
        } else if (daysLeft == 0) {
           alerts.add(AbonnementAlert(
            abonnementId: abo.id,
            clientName: '${client.prenom} ${client.nom}',
            message: 'Paiement dû aujourd\'hui',
            isUrgent: true,
            date: abo.dateFin!,
          ));
        } else if (daysLeft <= 7) {
          alerts.add(AbonnementAlert(
            abonnementId: abo.id,
            clientName: '${client.prenom} ${client.nom}',
            message: 'Paiement dû dans $daysLeft jour(s)',
            isUrgent: false,
            date: abo.dateFin!,
          ));
        }
      }
    }
  }
  
  // Sort by urgency, then date
  alerts.sort((a, b) {
    if (a.isUrgent && !b.isUrgent) return -1;
    if (!a.isUrgent && b.isUrgent) return 1;
    return a.date.compareTo(b.date);
  });
  
  return alerts;
});
