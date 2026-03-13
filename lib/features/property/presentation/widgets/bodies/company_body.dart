import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_app/features/property/presentation/widgets/property_card/prop_widget_list_view.dart';
import '../../../../../core/general_widgets/g_widget_search_txt_field.dart';
import '../../../../../core/params/params_model.dart';
import '../../../../filters/presentation/screens/filters_screen.dart';
import '../../../../home/data/models/prop_model/prop_model.dart';
import '../../../../home/domain/usecases/get_prop_list_uc.dart';
import '../../../data/models/prop_detail_model/agent.dart';
import '../../../data/models/prop_detail_model/company.dart';
import '../../../domain/usecases/get_agent_list_uc.dart';
import '../../controller/prop_bloc.dart';
import '../company_widgets/company_widget_agent_grid.dart';
import '../company_widgets/company_widget_detail.dart';
import '../company_widgets/company_widget_title.dart';

class CompanyBody extends StatefulWidget {
  const CompanyBody(
      {super.key,
      required this.company,
      required this.propList,
      required this.isLoading,
      required this.agentList});
  final Company company;
  final List<Agent> agentList;
  final bool isLoading;
  final List<PropModel> propList;

  @override
  State<CompanyBody> createState() => _CompanyBodyState();
}

class _CompanyBodyState extends State<CompanyBody> {
  String search = '';
  int naviIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  void initState() {
    context.read<PropBloc>().add(GetPropListAgentEvent(
        getPropParamters: GetPropParamters(
            businessID: widget.company.id.toString(),
            paramsModel: context.read<PropBloc>().state.propParamsModel)));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: _scaffoldKey,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        drawer: SafeArea(
          child: Drawer(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
            child: FiltersScreen(
              onSave: (paramters) {
                context.read<PropBloc>().add(GetPropListAgentEvent(
                    getPropParamters:
                        paramters.withBusiness(widget.company.id.toString())));
              },
              onReset: () {
                context.read<PropBloc>().add(GetPropListAgentEvent(
                    getPropParamters: GetPropParamters(
                        businessID: widget.company.id.toString(),
                        paramsModel: ParamsModel(isEnd: false, page: 1))));
              },
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              CompanyWidgetTitle(),
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: CompanyWidgetDetail(
                          onNavi: (index) {
                            setState(() {
                              naviIndex = index;
                            });
                            if (index == 1) {
                              if (widget.agentList.isEmpty) {
                                context.read<PropBloc>().add(GetAgentListEvent(
                                    getAgentListParameters:
                                        GetAgentListParameters(
                                            businessID: widget.company.id!)));
                              }
                            }
                          },
                          company: widget.company,
                          naviIndex: naviIndex),
                    ),
                    Padding(
                        padding: EdgeInsets.only(
                            left: 20, right: 20, bottom: 20, top: 10),
                        child: GWidgetSearchTxtField(
                            showFilters: naviIndex == 0,
                            onChanged: (value) {
                              setState(() {
                                search = value;
                              });
                            },
                            openDrawer: () {
                              _scaffoldKey.currentState?.openDrawer();
                            })),
                    if (naviIndex == 0)
                      PropWidgetListView(
                        propList: widget.propList,
                        isScroll: false,
                        isEnd: false,
                        onEnd: () => null,
                        isLoading: widget.isLoading,
                        search: search.isEmpty ? null : search,
                      ),
                    // GWidgetPropGrid(
                    //     search: search.isEmpty ? null : search,
                    //     propList: widget.propList,
                    //     isLoading: widget.isLoading),
                    if (naviIndex == 1)
                      CompanyWidgetAgentGrid(
                          search: search.isEmpty ? null : search,
                          agents: widget.agentList,
                          isLoading: widget.isLoading)
                  ],
                ),
              ))
            ],
          ),
        ));
  }
}
