import 'package:flutter/material.dart';
import 'package:super_app/core/general_widgets/g_widget_divider.dart';
import 'package:super_app/features/order/widgets/cart_widgets/cart_widget_empty.dart';
import '../../../core/general_widgets/g_widget_app_bar.dart';
import '../../../generated/l10n.dart';
import '../widgets/cart_widgets/cart_widget_info.dart';
import '../widgets/cart_widgets/cart_widget_product.dart';
import '../widgets/cart_widgets/cart_widget_summary.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  static const route = '/CartScreen';

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isSummary = false;
  bool isEmpty = false;
  bool isOrderDetail = false;

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      if (args.containsKey('is_summary')) {
        isSummary = args['is_summary'];
      }
      if (args.containsKey('is_empty')) {
        isEmpty = args['is_empty'];
      }
      if (args.containsKey('is_order_detail')) {
        isOrderDetail = args['is_order_detail'];
      }
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return GWidgetAppBar(
      title: isOrderDetail
          ? S.of(context).OrderDetails
          : isSummary
              ? S.of(context).SummaryOrder
              : S.of(context).YourCart,
      onBack: isOrderDetail
          ? () => Navigator.pop(context)
          : isSummary
              ? () => setState(() {
                    isSummary = false;
                  })
              : null,
      widget: isEmpty
          ? CartWidgetEmpty()
          : Container(
              padding: EdgeInsets.all(20),
              child: ListView(
                children: [
                  ListView(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: List.generate(
                        4,
                        (index) => CartWidgetProduct(
                              isSummary: isSummary,
                            )),
                  ),
                  GWidgetDivider(),
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 200),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      final offsetAnimation = Tween<Offset>(
                        begin: isSummary ? Offset(1, 0) : Offset(-1, 0),
                        end: Offset.zero,
                      ).animate(animation);
                      return SlideTransition(
                          position: offsetAnimation, child: child);
                    },
                    child: isSummary
                        ? CartWidgetSummary(
                            key: ValueKey("summary"),
                            isOrderDetail: isOrderDetail,
                          )
                        : CartWidgetInfo(
                            key: ValueKey("info"),
                            onNext: () {
                              setState(() {
                                isSummary = true;
                              });
                            },
                          ),
                  )
                ],
              ),
            ),
    );
  }
}

class CartScreenArguments {
  final bool isSummary;
  final bool isEmpty;
  final bool isOrderDetail;
  CartScreenArguments(
      {this.isSummary = false,
      this.isEmpty = false,
      this.isOrderDetail = false});

  Map<String, dynamic> toArgu() => {
        'is_summary': isSummary,
        'is_empty': isEmpty,
        'is_order_detail': isOrderDetail,
      };
}
