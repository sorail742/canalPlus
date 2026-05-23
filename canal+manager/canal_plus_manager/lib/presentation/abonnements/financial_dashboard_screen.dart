import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../data/repositories/vente_repository.dart';
import '../../core/providers/database_provider.dart';
import '../auth/auth_provider.dart';
import 'providers/abonnements_provider.dart';

class FinancialDashboardScreen extends ConsumerWidget {
  const FinancialDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final currentMonth = DateTime(now.year, now.month);
    final statsAsync = ref.watch(financialStatsProvider(currentMonth));
    final user = ref.watch(authProvider).user;
    final userName = user != null ? '${user.prenom}' : 'Utilisateur';

    return Scaffold(
      backgroundColor: AppColors.surface,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final repo = VenteRepository(ref.read(databaseProvider));
          await repo.generateMockData();
          ref.invalidate(financialStatsProvider);
          ref.invalidate(abonnementsListProvider);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Données générées')));
        },
        child: const Icon(Icons.refresh),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Custom Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Bienvenue $userName !', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.canalBlack)),
                Row(
                  children: [
                    Container(
                      width: 250,
                      height: 40,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade300)),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'Rechercher...',
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
                      child: const Icon(Icons.notifications_none, color: AppColors.canalBlack),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 32),
            Text('Aperçu', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            statsAsync.when(
              data: (stats) {
                return Row(
                  children: [
                    Expanded(child: _StatCard(title: 'Total MRR', value: '${NumberFormat("#,###").format(stats.mrr)}', icon: Icons.attach_money, color: Colors.green, bgColor: Colors.green.shade50)),
                    const SizedBox(width: 16),
                    Expanded(child: _StatCard(title: 'Abonnements', value: stats.abonnementsActifs.toString(), icon: Icons.subscriptions, color: Colors.blue, bgColor: Colors.blue.shade50)),
                    const SizedBox(width: 16),
                    Expanded(child: _StatCard(title: 'Impayés', value: stats.impayes.toString(), icon: Icons.warning_amber_rounded, color: Colors.orange, bgColor: Colors.orange.shade50)),
                    const SizedBox(width: 16),
                    Expanded(child: _StatCard(title: 'Résiliations', value: stats.resiliationsCeMois.toString(), icon: Icons.cancel, color: AppColors.canalRed, bgColor: AppColors.canalRed.withAlpha(25), isHighlighted: true)),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator(color: AppColors.canalRed)),
              error: (e, s) => Center(child: Text('Erreur: $e')),
            ),
            const SizedBox(height: 32),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: AppCard(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total Clients', style: AppTextStyles.bodyLarge),
                              const Icon(Icons.more_vert, color: Colors.grey),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(12)),
                                child: const Icon(Icons.people, color: Colors.blue, size: 32),
                              ),
                              const SizedBox(width: 16),
                              statsAsync.maybeWhen(
                                data: (stats) => Text('${stats.abonnementsActifs}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                                orElse: () => const Text('...', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: AppCard(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Répartition par Formule', style: AppTextStyles.bodyLarge),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 120,
                            child: Row(
                              children: [
                                Expanded(
                                  child: PieChart(
                                    PieChartData(
                                      sectionsSpace: 2,
                                      centerSpaceRadius: 30,
                                      sections: [
                                        PieChartSectionData(color: Colors.blueGrey.shade400, value: 68, title: '68%', radius: 40, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                        PieChartSectionData(color: Colors.blueGrey.shade200, value: 32, title: '32%', radius: 40, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildLegendItem('Access', Colors.blueGrey.shade400),
                                    const SizedBox(height: 8),
                                    _buildLegendItem('Evasion', Colors.blueGrey.shade200),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: AppCard(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Top Vendeurs', style: AppTextStyles.bodyLarge),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 120,
                            child: BarChart(
                              BarChartData(
                                alignment: BarChartAlignment.spaceAround,
                                maxY: 100,
                                barTouchData: BarTouchData(enabled: false),
                                titlesData: FlTitlesData(
                                  show: true,
                                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 60,
                                      getTitlesWidget: (value, meta) {
                                        const names = ['Ali', 'Moussa', 'Fatou'];
                                        if (value.toInt() >= 0 && value.toInt() < names.length) {
                                          return Text(names[value.toInt()], style: const TextStyle(fontSize: 10));
                                        }
                                        return const Text('');
                                      },
                                    ),
                                  ),
                                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                ),
                                gridData: const FlGridData(show: false),
                                borderData: FlBorderData(show: false),
                                barGroups: [
                                  BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 85, color: Colors.blueGrey, width: 12, borderRadius: BorderRadius.circular(4))]),
                                  BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 65, color: Colors.blueGrey, width: 12, borderRadius: BorderRadius.circular(4))]),
                                  BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 45, color: Colors.blueGrey, width: 12, borderRadius: BorderRadius.circular(4))]),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            AppCard(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Évolution des Revenus', style: AppTextStyles.titleLarge),
                        Text('6 derniers mois', style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 250,
                      child: LineChart(
                        LineChartData(
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            horizontalInterval: 50000,
                            getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey.shade300, strokeWidth: 1, dashArray: [5, 5]),
                          ),
                          titlesData: FlTitlesData(
                            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                interval: 1,
                                getTitlesWidget: (value, meta) {
                                  const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'];
                                  if (value.toInt() >= 1 && value.toInt() <= 6) {
                                    return Padding(padding: const EdgeInsets.only(top: 8), child: Text(months[value.toInt() - 1]));
                                  }
                                  return const Text('');
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 40,
                                interval: 50000,
                                getTitlesWidget: (value, meta) {
                                  return Text('${(value / 1000).toInt()}k', style: TextStyle(color: Colors.grey.shade600, fontSize: 12));
                                }
                              ),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: const [
                                FlSpot(1, 100000),
                                FlSpot(2, 120000),
                                FlSpot(3, 110000),
                                FlSpot(4, 180000),
                                FlSpot(5, 160000),
                                FlSpot(6, 250000),
                              ],
                              isCurved: true,
                              color: Colors.green,
                              barWidth: 3,
                              isStrokeCapRound: true,
                              dotData: const FlDotData(show: false),
                              belowBarData: BarAreaData(
                                show: true,
                                color: Colors.green.withAlpha(30),
                              ),
                            ),
                            LineChartBarData(
                              spots: const [
                                FlSpot(1, 80000),
                                FlSpot(2, 90000),
                                FlSpot(3, 150000),
                                FlSpot(4, 130000),
                                FlSpot(5, 200000),
                                FlSpot(6, 190000),
                              ],
                              isCurved: true,
                              color: AppColors.canalRed,
                              barWidth: 3,
                              isStrokeCapRound: true,
                              dotData: const FlDotData(show: false),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(width: 16, height: 16, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final bool isHighlighted;

  const _StatCard({
    required this.title, 
    required this.value, 
    required this.icon, 
    required this.color,
    required this.bgColor,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isHighlighted ? bgColor : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isHighlighted ? color : Colors.grey.shade200, width: isHighlighted ? 2 : 1),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isHighlighted ? Colors.white : bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.canalBlack)),
                const SizedBox(height: 4),
                Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
