import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/app.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/configs/app_font_style.dart';
import 'package:super_app/core/network/local_shared.dart';
import 'package:super_app/core/usecase/base_use_case.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';

import '../../features/home/domain/usecases/get_prop_list_uc.dart';
import '../../features/home/presentation/controller/home_bloc.dart';
import '../../features/profile/data/models/currency_model.dart';
import '../../generated/l10n.dart';
import '../params/params_model.dart';

class GWidgetDropCur extends StatefulWidget {
  const GWidgetDropCur({super.key, this.onChanged});
  final Function()? onChanged;

  @override
  State<GWidgetDropCur> createState() => _GWidgetDropCurState();
}

class _GWidgetDropCurState extends State<GWidgetDropCur> {
  CurrencyModel? initial;

  @override
  void initState() {
    initial = LocalShared.getCurrency();
    if (App.currencies.isEmpty) {
      if (initial != null) {
        App.currencies = [initial!];
      }
      context
          .read<ProfileBloc>()
          .add(GetCurListEvent(noParameters: NoParameters()));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return DropdownButtonFormField<CurrencyModel>(
          value: initial?.id == null ? null : initial,
          menuMaxHeight: 420,
          isExpanded: true,
          dropdownColor: Theme.of(context).scaffoldBackgroundColor,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
          ),
          decoration: InputDecoration(
            hintText: S.of(context).select_currency,
            hintStyle: AppFontStyle().getFontStyle(),
            filled: true,
            fillColor: Theme.of(context).scaffoldBackgroundColor,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 0, color: Colors.transparent),
              borderRadius: BorderRadius.circular(14),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 0, color: Colors.transparent),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          items: App.currencies
              .map((c) => DropdownMenuItem<CurrencyModel>(
                    value: c,
                    child: _CurrencyRow(currency: c),
                  ))
              .toList(),
          selectedItemBuilder: (context) => App.currencies
              .map((c) => _CurrencyRow(currency: c, compact: true))
              .toList(),
          onChanged: (value) async {
            if (value != null) {
              await LocalShared.setCurrency(value);
              context.read<HomeBloc>().add(GetPropEvent(
                  getPropParamters: GetPropParamters(
                      paramsModel: ParamsModel(isEnd: false, page: 1))));
              if (widget.onChanged != null) {
                widget.onChanged!();
              }
            }
          },
        );
      },
    );
  }
}

class _CurrencyRow extends StatelessWidget {
  final CurrencyModel currency;
  final bool compact;
  const _CurrencyRow({required this.currency, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          flex: 6,
          child: Text(
            currency.currency ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppFontStyle(
              fontWeight: FontWeight.w600,
            ).getFontStyle(),
          ),
        ),
        SizedBox(width: compact ? 8 : 12),
        Expanded(
          flex: 3,
          child: Text(currency.iso ?? '',
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppFontStyle(
                fontWeight: FontWeight.w500,
              ).getFontStyle()),
        ),
        SizedBox(width: compact ? 8 : 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(currency.symbol ?? '',
              style: AppFontStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ).getFontStyle()),
        ),
      ],
    );
  }
}
