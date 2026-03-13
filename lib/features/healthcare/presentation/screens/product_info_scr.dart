import 'package:flutter/material.dart';
import '../../../../app.dart';
import '../../../../configs/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/product_model.dart';
import '../widgets/pharmacies_widgets/product_details_widget.dart';
import '../widgets/pharmacies_widgets/quantity_and_add_widget.dart';

Color borderPharColor = Color(0xff979797);
Color cardColor = Color(0xff181A20);

class ProductInfoScr extends StatefulWidget {
  const ProductInfoScr({super.key, required this.product});

  final Product product;

  @override
  State<ProductInfoScr> createState() => _ProductInfoScrState();
}

class _ProductInfoScrState extends State<ProductInfoScr> {
  int quantity = 1;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;
    return Scaffold(
      body: ListView(
        children: [
          ProductDetailsWidget(product: widget.product),
          SizedBox(
            height: 10,
          ),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                S.of(context).Description,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isLight ? Colors.black : Colors.white),
                overflow: TextOverflow.ellipsis,
              )),
          SizedBox(
            height: 10,
          ),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                widget.product.description
                    .toString()
                    .replaceAll('&nbsp', ' ')
                    .replaceAll('\n', ' ')
                    .replaceAll(';', ''),
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: isLight
                        ? Colors.black.withOpacity(0.6)
                        : Colors.white.withOpacity(0.6)),
              )),
          SizedBox(
            height: 10,
          ),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(
                color: borderPharColor.withOpacity(0.5),
              )),
          widget.product.requiresPrescription
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          S.of(context).Notes,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: isLight ? Colors.black : Colors.white),
                          overflow: TextOverflow.ellipsis,
                        )),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          S.of(context).productRequiresPrescription,
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: isLight
                                  ? Colors.black.withOpacity(0.6)
                                  : Colors.white.withOpacity(0.6)),
                        )),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Divider(
                          color: borderPharColor.withOpacity(0.5),
                        )),
                  ],
                )
              : Container(),
          SizedBox(
            height: 10,
          ),
          /*  Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    QuantityAndAddWidget(
                      product: widget.product,
                      quantity: quantity,
                      functionAdd: () {
                        setState(() {
                          quantity++;
                        });
                      },
                      functionMinis: () {
                        if (quantity > 1) {
                          setState(() {
                            quantity--;
                          });
                        }
                      },
                    )
                  ],
                )*/
        ],
      ),
    );
  }
}
