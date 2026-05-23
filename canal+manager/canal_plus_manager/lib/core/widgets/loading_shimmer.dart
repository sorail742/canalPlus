import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_dimensions.dart';

enum ShimmerVariant { card, list, kpi }

class LoadingShimmer extends StatelessWidget {
  final ShimmerVariant variant;

  const LoadingShimmer({super.key, this.variant = ShimmerVariant.card});

  @override
  Widget build(BuildContext context) {
    final baseColor = const Color(0xFFF3F4F6);
    final highlightColor = const Color(0xFFFAFAFA);

    Widget shimmerContent;

    switch (variant) {
      case ShimmerVariant.card:
        shimmerContent = Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
        );
        break;
      case ShimmerVariant.list:
        shimmerContent = ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (_, __) => Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppDimensions.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 16,
                        color: Colors.white,
                      ),
                      const SizedBox(height: AppDimensions.sm),
                      Container(
                        width: 150,
                        height: 14,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
        break;
      case ShimmerVariant.kpi:
        shimmerContent = Container(
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
        );
        break;
    }

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: shimmerContent,
    );
  }
}
