import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1200;
    final isTablet = width >= 600 && width < 1200;

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ligne 1: KPIs
            if (isDesktop || isTablet)
              Row(
                children: [
                  Expanded(child: _KpiCard(title: 'VENTES', value: '42', subtitle: 'Ce mois', delta: '+18%', isPositive: true, icon: Icons.shopping_cart)),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(child: _KpiCard(title: 'ABONNEMENTS', value: '387', subtitle: 'Actifs', delta: '+5%', isPositive: true, icon: Icons.subscriptions)),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(child: _KpiCard(title: 'TICKETS', value: '12', subtitle: 'Ouverts', delta: '-3 vs hier', isPositive: true, icon: Icons.support_agent)),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(child: _KpiCard(title: 'MRR', value: '4.8M', subtitle: 'Ce mois (GNF)', delta: '+12%', isPositive: true, icon: Icons.payments)),
                ],
              )
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 200, child: _KpiCard(title: 'VENTES', value: '42', subtitle: 'Ce mois', delta: '+18%', isPositive: true, icon: Icons.shopping_cart)),
                    const SizedBox(width: AppDimensions.md),
                    SizedBox(width: 200, child: _KpiCard(title: 'ABONNEMENTS', value: '387', subtitle: 'Actifs', delta: '+5%', isPositive: true, icon: Icons.subscriptions)),
                    const SizedBox(width: AppDimensions.md),
                    SizedBox(width: 200, child: _KpiCard(title: 'TICKETS', value: '12', subtitle: 'Ouverts', delta: '-3', isPositive: true, icon: Icons.support_agent)),
                    const SizedBox(width: AppDimensions.md),
                    SizedBox(width: 200, child: _KpiCard(title: 'MRR', value: '4.8M', subtitle: 'Ce mois', delta: '+12%', isPositive: true, icon: Icons.payments)),
                  ],
                ),
              ),

            const SizedBox(height: AppDimensions.xl),

            // Ligne 2: Graphique + Activité Récente
            if (isDesktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 65, child: _MainChart()),
                  const SizedBox(width: AppDimensions.lg),
                  Expanded(flex: 35, child: _RecentActivity()),
                ],
              )
            else ...[
              _MainChart(),
              const SizedBox(height: AppDimensions.xl),
              _RecentActivity(),
            ],

            const SizedBox(height: AppDimensions.xl),

            // Ligne 3: Alertes
            _AlertsSection(),

            const SizedBox(height: AppDimensions.xl),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final String delta;
  final bool isPositive;
  final IconData icon;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.delta,
    required this.isPositive,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.canalRed.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: AppColors.canalRed, size: 18),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.sm),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              fontFamily: 'JetBrains Mono', // Ou une autre police monospace si dispo
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(subtitle, style: AppTextStyles.bodyMedium.copyWith(fontSize: 12)),
              const Spacer(),
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                color: isPositive ? AppColors.success : AppColors.error,
                size: 12,
              ),
              const SizedBox(width: 4),
              Text(
                delta,
                style: TextStyle(
                  color: isPositive ? AppColors.success : AppColors.error,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MainChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ventes & Abonnements — 12 derniers mois', style: AppTextStyles.titleLarge),
          const SizedBox(height: AppDimensions.lg),
          SizedBox(
            height: 300,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) => FlLine(color: AppColors.divider, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin', 'Juil', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc'];
                        if (value.toInt() >= 0 && value.toInt() < months.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(months[value.toInt()], style: const TextStyle(fontSize: 12)),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 10), FlSpot(1, 15), FlSpot(2, 28), FlSpot(3, 20),
                      FlSpot(4, 35), FlSpot(5, 42), FlSpot(6, 40), FlSpot(7, 55),
                    ],
                    isCurved: true,
                    color: AppColors.canalRed,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.canalRed.withOpacity(0.1),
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
}

class _RecentActivity extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Activité récente', style: AppTextStyles.titleLarge),
              TextButton(onPressed: () {}, child: const Text('Voir +')),
            ],
          ),
          const Divider(),
          _ActivityItem(icon: Icons.shopping_cart, color: AppColors.info, text: 'Jean B. a créé la vente #V-1045', time: 'il y a 5m'),
          _ActivityItem(icon: Icons.subscriptions, color: AppColors.success, text: 'Abonnement #A-234 payé', time: 'il y a 12m'),
          _ActivityItem(icon: Icons.handyman, color: AppColors.warning, text: 'Installation #I-89 planifiée', time: 'il y a 1h'),
          _ActivityItem(icon: Icons.support_agent, color: AppColors.error, text: 'Ticket #T-042 escaladé', time: 'il y a 2h'),
          _ActivityItem(icon: Icons.build, color: AppColors.success, text: 'Réparation #R-012 restituée', time: 'il y a 3h'),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final String time;

  const _ActivityItem({required this.icon, required this.color, required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppTextStyles.bodyMedium)),
          Text(time, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary, fontSize: 12)),
        ],
      ),
    );
  }
}

class _AlertsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.lg),
      decoration: BoxDecoration(
        color: AppColors.warningLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.warning.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle),
                child: const Icon(Icons.warning_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Text('Attention requise', style: AppTextStyles.titleLarge.copyWith(color: AppColors.warning)),
            ],
          ),
          const SizedBox(height: AppDimensions.md),
          const _AlertItem(text: '3 tickets nécessitent une escalade (> 48h)'),
          const _AlertItem(text: '12 abonnements seront suspendus demain'),
          const _AlertItem(text: 'Stock critique : 4 décodeurs HD restants'),
        ],
      ),
    );
  }
}

class _AlertItem extends StatelessWidget {
  final String text;
  const _AlertItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 6, color: AppColors.warning),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w500))),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Voir'),
          ),
        ],
      ),
    );
  }
}
