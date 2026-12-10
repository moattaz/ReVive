import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class EvidenceGallery extends StatelessWidget {
  const EvidenceGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _Tile(asset: AppAssets.restAnchor, label: 'Rest Anchor', icon: Icons.bedtime_outlined)),
        SizedBox(width: 8),
        Expanded(child: _Tile(asset: AppAssets.studyBuffer, label: 'Study Buffer', icon: Icons.groups_outlined)),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  final String asset, label;
  final IconData icon;
  const _Tile({required this.asset, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Container(
        decoration: BoxDecoration(
          color: c.pill,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2)],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(asset, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox()),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xCC0F1743), Color(0x000F1743), Color(0x000F1743)],
                  stops: [0, 0.5, 1],
                ),
              ),
            ),
            Positioned(
              left: 10,
              bottom: 10,
              child: Row(
                children: [
                  Icon(icon, size: 12, color: Colors.white),
                  const SizedBox(width: 4),
                  Text(label, style: AppText.body(11, Colors.white, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}