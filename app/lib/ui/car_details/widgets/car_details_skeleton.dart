import 'package:app/ui/core/widgets/skeleton.dart';
import 'package:material_ui/material_ui.dart';

/// Gallery + title, price and spec tiles while the car loads.
class CarDetailsSkeleton extends StatelessWidget {
  const CarDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.4;
    return Stack(
      children: [
        Skeleton(
          child: ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              SkeletonBox(height: height, radius: 0),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    const SkeletonBox(width: 240, height: 24),
                    const SkeletonBox(width: 140, height: 32),
                    const SkeletonBox(width: 160),
                    const SizedBox(height: 12),
                    for (var i = 0; i < 3; i++)
                      const Row(
                        spacing: 8,
                        children: [
                          Expanded(child: SkeletonBox(height: 56, radius: 12)),
                          Expanded(child: SkeletonBox(height: 56, radius: 12)),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Back stays usable while loading.
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: BackButton(onPressed: () => Navigator.maybePop(context)),
          ),
        ),
      ],
    );
  }
}
