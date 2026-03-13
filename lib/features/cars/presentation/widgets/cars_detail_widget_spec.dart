import 'package:flutter/material.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';

import '../../../../configs/app_colors.dart';
import '../../../../generated/l10n.dart';

class _SpecItem {
  final IconData icon;
  final String label;
  final String value;
  const _SpecItem(this.icon, this.label, this.value);
}

class CarSpecsGrid extends StatelessWidget {
  const CarSpecsGrid({
    super.key,
    required this.carModel,
  });
  final CarModel carModel;

  @override
  Widget build(BuildContext context) {
    final specs = <_SpecItem>[
      _SpecItem(
          Icons.speed, S.of(context).mileage, carModel.mileage.toString()),
      _SpecItem(Icons.precision_manufacturing, S.of(context).body_types,
          carModel.bodyType ?? ''),
      _SpecItem(Icons.settings, S.of(context).transmission,
          carModel.transmission ?? ''),
      _SpecItem(Icons.local_gas_station, S.of(context).fuel_types,
          carModel.fuelType ?? ''),
      _SpecItem(Icons.color_lens, S.of(context).colors, carModel.color ?? ''),
    ];
    return LayoutBuilder(
      builder: (ctx, c) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(S.of(context).specifications,
                style: AppFontStyle(fontSize: 16, fontWeight: FontWeight.bold)
                    .getFontStyle()),
            SizedBox(height: 10),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: const EdgeInsets.all(12),

              // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              //   crossAxisCount: 2,
              //   crossAxisSpacing: 12,
              //   mainAxisSpacing: 12,
              //   childAspectRatio: 1.9, // squat like the reference
              // ),
              itemCount: specs.length,
              itemBuilder: (_, i) {
                _SpecItem it = specs[i];
                return _SpecTile(
                  icon: it.icon,
                  label: it.label,
                  value: it.value,
                  primary: const Color(0xFF2E76FF),
                );
              },
            )
          ],
        );
      },
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.primary,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    bool isLight = ThemeControllerProvider.of(context).isLight;

    Color color = isLight ? Colors.white : Colors.white12;
    final border = Border.all(
      color: color.withValues(alpha: 0.25),
      width: 1,
    );

    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        border: border,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: primary.withValues(alpha: 0.35)),
            ),
            child: Icon(icon, size: 20, color: primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$label:',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppFontStyle(
                      fontWeight: FontWeight.w600,
                    ).getFontStyle()),
                const SizedBox(width: 10),
                Text(value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppFontStyle(
                      fontWeight: FontWeight.w800,
                    ).getFontStyle()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
