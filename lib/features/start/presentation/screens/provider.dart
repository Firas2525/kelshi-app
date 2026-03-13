import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_app/configs/app_colors.dart';
import 'package:super_app/core/general_widgets/g_widget_app_bar.dart';
import 'package:super_app/core/general_widgets/g_widget_drop_down.dart';
import 'package:super_app/core/general_widgets/g_widget_button.dart';
import 'package:super_app/core/general_widgets/g_widget_txt_field.dart';
import 'package:super_app/core/utils/enums.dart';
import 'package:super_app/features/start/data/models/app_category_model.dart';
import 'package:super_app/features/start/domain/usecases/add_provider_uc.dart';
import 'package:super_app/features/start/presentation/controller/start_bloc.dart';
import 'package:super_app/generated/l10n.dart';

import '../../../../app.dart';
import '../../data/models/start_model.dart';

class ProviderScr extends StatefulWidget {
  const ProviderScr({super.key, required this.categories});

  final List<CategoryItem> categories;

  @override
  State<ProviderScr> createState() => _ProviderScrState();
}

class _ProviderScrState extends State<ProviderScr> {
  @override
  Widget build(BuildContext context) {
    TextEditingController phoneNumber = TextEditingController();
    TextEditingController companyName = TextEditingController();
    TextEditingController email = TextEditingController();

    return GWidgetAppBar(
      onBack: () => Navigator.of(context).pop(),
      title: S.of(context).providerInformation,
      widget: ProviderListView(
        phoneNumber: phoneNumber, 
        companyName: companyName,
        email: email,
        categories: widget.categories,
      ),
    );
  }
}

class ProviderListView extends StatefulWidget {
  const ProviderListView({
    super.key,
    required this.companyName,
    required this.phoneNumber,
    required this.email,
    required this.categories,
  });

  final TextEditingController companyName;
  final TextEditingController phoneNumber;
  final TextEditingController email;
  final List<CategoryItem> categories;

  @override
  State<ProviderListView> createState() => _ProviderListViewState();
}

class _ProviderListViewState extends State<ProviderListView> {
  TextEditingController fullName = TextEditingController();
  TextEditingController address = TextEditingController();

  int? selectedCategoryId;
  int? selectedCityId;

  @override
  void initState() {
    context.read<StartBloc>().add(GetCitiesRequested());
    context.read<StartBloc>().add(GetCategoriesEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLight = ThemeControllerProvider.of(context).isLight;

    return BlocConsumer<StartBloc, StartState>(
      listener: (context, state) {
        if (state.providerRequestState == RequestState.loaded) {
          Navigator.of(context).pop();
          App.snackBar(body:S.of(context).request_added_successfully , isSucess: true);
        }
      },
      builder: (context, state) {
        if (state.citiesRequestState == RequestState.loading) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        return ListView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          children: [
            SizedBox(height: 10),
            _buildLabel(S.of(context).service_type , isLight),
            SizedBox(height: 10),
            _buildDropDown(
              items: state.categories.map((e) => e.name).toList(),
              onChanged: (value) {
                final cat = state.categories.firstWhere((e) => e.name == value);
                selectedCategoryId = cat.id;
              },
              hint: S.of(context).service_type,
            ),

            SizedBox(height: 20),
            _buildLabel(S.of(context).City, isLight),
            SizedBox(height: 10),
            _buildDropDown(
              items: state.cities.map((e) => e.name ?? "").toList(),
              onChanged: (value) {
                final city = state.cities.firstWhere((e) => e.name == value);
                selectedCityId = city.id;
              },
              hint: S.of(context).City,
            ),

            SizedBox(height: 20),
            _buildLabel(S.of(context).fullName, isLight),
            _buildField(fullName, S.of(context).fullName),

            SizedBox(height: 20),
            _buildLabel(S.of(context).phoneNumber, isLight),
            _buildField(widget.phoneNumber, S.of(context).phoneNumber),

            SizedBox(height: 20),
            _buildLabel(S.of(context).company_name, isLight),
            _buildField(widget.companyName, S.of(context).company_name),

            SizedBox(height: 20),
            _buildLabel(S.of(context).Email, isLight),
            _buildField(widget.email, S.of(context).Email),

            SizedBox(height: 20),
            _buildLabel(S.of(context).Address, isLight),
            _buildField(address, S.of(context).Address),

            const SizedBox(height: 30),

            // -------------------------
            //    زر الإضافة + التحقق
            // -------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GWidgetButton(
                backgroundColor: AppColors.primary,
                text: S.of(context).Add,
                onPressed: () {
                  // التحقق من الحقول الفارغة
                  if (fullName.text.trim().isEmpty ||
                      widget.phoneNumber.text.trim().isEmpty ||
                      widget.companyName.text.trim().isEmpty ||
                      widget.email.text.trim().isEmpty ||
                      address.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(S.of(context).please_fill_all_fields
                         ,
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  // التحقق من اختيار المدينة والتصنيف
                  if (selectedCategoryId == null || selectedCityId == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(S.of(context).please_choose_city_category
                ,
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                    return;
                  }

                  // إرسال البيانات
                  context.read<StartBloc>().add(
                        AddProviderEvent(
                          addProviderParameters: AddProviderParameters(
                            name: fullName.text,
                            companyName: widget.companyName.text,
                            email: widget.email.text,
                            phone: widget.phoneNumber.text,
                            cityId: selectedCityId.toString(),
                            categoryId: selectedCategoryId.toString(),
                            address: address.text,
                          ),
                        ),
                      );
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        );
      },
    );
  }

  Widget _buildLabel(String text, bool isLight) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Text(
        text,
        style: GoogleFonts.roboto(
          color: isLight ? Colors.black : Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: GWidgetTxtField(
        hintTxt: hint,
        controller: controller,
      ),
    );
  }

  Widget _buildDropDown({
    required List<String> items,
    required Function(String?) onChanged,
    required String hint,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: GWidgetDropDown(
        items: items,
        onChanged: onChanged,
        hint: hint,
      ),
    );
  }
}
