import '/backend/api_requests/api_calls.dart';
import '/components/bottom_nav_child_widget.dart';
import '/components/buy_sell_widget.dart';
import '/components/hometop_widget.dart';
import '/components/searchbar_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/permissions_util.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

/// where the user can go to buy and sell car parts
class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'homePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'homePage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('HOME_PAGE_PAGE_homePage_ON_INIT_STATE');
      logFirebaseEvent('homePage_google_analytics_event');
      logFirebaseEvent('home_reached');
    });

    _model.yearTextController ??= TextEditingController();
    _model.yearFocusNode ??= FocusNode();

    _model.makeTextController ??= TextEditingController();
    _model.makeFocusNode ??= FocusNode();

    _model.modelTextController ??= TextEditingController();
    _model.modelFocusNode ??= FocusNode();

    _model.manualLocationTextController ??=
        TextEditingController(text: _model.manualLocation);
    _model.manualLocationFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.spaceBetween).flutterValue,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                wrapWithModel(
                  model: _model.topBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: HometopWidget(
                    leadingIcon: Icon(
                      Icons.arrow_back_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    leadingIconPresent: true,
                    trailingIcon: Icon(
                      Icons.tune_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    trailingIconPresent: true,
                    subtitle: '',
                    subtitlePresent: false,
                    title: 'Parts Marketplace',
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Container(
                          child: SingleChildScrollView(
                            primary: false,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Find the right fit',
                                      style: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                            lineHeight: 1.3,
                                          ),
                                    ),
                                    wrapWithModel(
                                      model: _model.buySellModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: BuySellWidget(
                                        isSell: false,
                                      ),
                                    ),
                                    wrapWithModel(
                                      model: _model.textFieldModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: SearchbarWidget(
                                        label: '',
                                        labelPresent: false,
                                        helper: '',
                                        helperPresent: false,
                                        leadingIcon: Icon(
                                          Icons.search_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                        leadingIconPresent: true,
                                        trailingIconPresent: false,
                                        hint: 'Search by part name or #',
                                        value: '',
                                        onChange: '',
                                        variant: 'filled',
                                        error: false,
                                        onSubmit: (searchterm) async {
                                          logFirebaseEvent(
                                              'HOME_PAGE_PAGE_TextField_CALLBACK');
                                          logFirebaseEvent(
                                              'TextField_update_page_state');
                                          _model.searchQuery = searchterm;
                                          safeSetState(() {});
                                        },
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 34.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: 200.0,
                                              child: Container(
                                                width: 200.0,
                                                child: TextFormField(
                                                  controller:
                                                      _model.yearTextController,
                                                  focusNode:
                                                      _model.yearFocusNode,
                                                  onChanged: (_) =>
                                                      EasyDebounce.debounce(
                                                    '_model.yearTextController',
                                                    Duration(
                                                        milliseconds: 2000),
                                                    () async {
                                                      logFirebaseEvent(
                                                          'HOME_PAGE_PAGE_Year_ON_TEXTFIELD_CHANGE');
                                                      logFirebaseEvent(
                                                          'Year_update_page_state');
                                                      _model.selectedYear =
                                                          int.tryParse(_model
                                                              .yearTextController
                                                              .text);
                                                      safeSetState(() {});
                                                    },
                                                  ),
                                                  autofocus: false,
                                                  enabled: true,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText: 'Enter Year',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor: FlutterFlowTheme
                                                            .of(context)
                                                        .secondaryBackground,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  cursorColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  enableInteractiveSelection:
                                                      true,
                                                  validator: _model
                                                      .yearTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            height: 34.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: 200.0,
                                              decoration: BoxDecoration(),
                                              child: Container(
                                                width: 200.0,
                                                child: TextFormField(
                                                  controller:
                                                      _model.makeTextController,
                                                  focusNode:
                                                      _model.makeFocusNode,
                                                  onChanged: (_) =>
                                                      EasyDebounce.debounce(
                                                    '_model.makeTextController',
                                                    Duration(
                                                        milliseconds: 2000),
                                                    () async {
                                                      logFirebaseEvent(
                                                          'HOME_PAGE_PAGE_Make_ON_TEXTFIELD_CHANGE');
                                                      logFirebaseEvent(
                                                          'Make_update_page_state');
                                                      _model.selectedMake =
                                                          _model
                                                              .makeTextController
                                                              .text;
                                                      safeSetState(() {});
                                                    },
                                                  ),
                                                  autofocus: false,
                                                  enabled: true,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText: 'Enter Make',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor: FlutterFlowTheme
                                                            .of(context)
                                                        .secondaryBackground,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  cursorColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  enableInteractiveSelection:
                                                      true,
                                                  validator: _model
                                                      .makeTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            height: 34.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: 200.0,
                                              child: Container(
                                                width: 200.0,
                                                child: TextFormField(
                                                  controller: _model
                                                      .modelTextController,
                                                  focusNode:
                                                      _model.modelFocusNode,
                                                  onChanged: (_) =>
                                                      EasyDebounce.debounce(
                                                    '_model.modelTextController',
                                                    Duration(
                                                        milliseconds: 2000),
                                                    () async {
                                                      logFirebaseEvent(
                                                          'HOME_PAGE_PAGE_Model_ON_TEXTFIELD_CHANGE');
                                                      logFirebaseEvent(
                                                          'Model_update_page_state');
                                                      _model.selectedModel =
                                                          _model
                                                              .modelTextController
                                                              .text;
                                                      safeSetState(() {});
                                                    },
                                                  ),
                                                  autofocus: false,
                                                  enabled: true,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    hintText: 'Enter Model',
                                                    hintStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            Color(0x00000000),
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                        width: 1.0,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    filled: true,
                                                    fillColor: FlutterFlowTheme
                                                            .of(context)
                                                        .secondaryBackground,
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  cursorColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  enableInteractiveSelection:
                                                      true,
                                                  validator: _model
                                                      .modelTextControllerValidator
                                                      .asValidator(context),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            height: 34.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: 200.0,
                                              child: FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('All'),
                                                  ChipData('New'),
                                                  ChipData('Used')
                                                ],
                                                onChanged: (val) async {
                                                  safeSetState(() =>
                                                      _model.conditionValue =
                                                          val?.firstOrNull);
                                                  logFirebaseEvent(
                                                      'HOME_Condition_ON_FORM_WIDGET_SELECTED');
                                                  logFirebaseEvent(
                                                      'Condition_update_page_state');
                                                  _model.selectedCategory =
                                                      _model.categoryValue!;
                                                  safeSetState(() {});
                                                },
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                  iconSize: 16.0,
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                  iconSize: 16.0,
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 8.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized:
                                                    _model.conditionValue !=
                                                        null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .conditionValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  ['All'],
                                                ),
                                                wrapped: true,
                                              ),
                                            ),
                                          ),
                                          FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .categoryValueController ??=
                                                FormFieldController<String>(
                                              _model.categoryValue ??=
                                                  'All Categories',
                                            ),
                                            options: [
                                              'All Categories',
                                              'Body & Exterior',
                                              'Interior',
                                              'Engine',
                                              'Transmission & Drivetrain',
                                              'Suspension & Steering',
                                              'Brakes',
                                              'Exhaust',
                                              'Cooling System',
                                              'Electrical',
                                              'Lighting',
                                              'Wheels & Tires',
                                              'Maintenance & Fluids'
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() =>
                                                  _model.categoryValue = val);
                                              logFirebaseEvent(
                                                  'HOME_Category_ON_FORM_WIDGET_SELECTED');
                                              logFirebaseEvent(
                                                  'Category_update_page_state');
                                              _model.selectedCategory =
                                                  _model.categoryValue!;
                                              safeSetState(() {});
                                              if (_model.selectedCategory ==
                                                  'Engine') {
                                                logFirebaseEvent(
                                                    'Category_update_page_state');
                                                _model.subcategoryOptions =
                                                    <String>[
                                                  'Pistons',
                                                  'Alternators',
                                                  'Starters',
                                                  'Belts',
                                                  'Gaskets'
                                                ].toList().cast<String>();
                                                _model.selectedSubcategory =
                                                    '\" \"';
                                                safeSetState(() {});
                                              } else {
                                                if (_model.selectedCategory ==
                                                    'Body & Exterior') {
                                                  logFirebaseEvent(
                                                      'Category_update_page_state');
                                                  _model.subcategoryOptions =
                                                      <String>[
                                                    'Bumpers ',
                                                    'Doors',
                                                    'Fenders',
                                                    'Hoods',
                                                    'Trunks & Tailgates',
                                                    'Side Mirrors',
                                                    'Grilles',
                                                    'Door Handles',
                                                    'Side Skirts',
                                                    'Spoilers & Wings ',
                                                    'Body Panels',
                                                    'Window Glass ',
                                                    'Weatherstripping',
                                                    'Emblems & Badges',
                                                    'Exterior Trim'
                                                  ].toList().cast<String>();
                                                  safeSetState(() {});
                                                } else {
                                                  if (_model.selectedCategory ==
                                                      'Interior') {
                                                    logFirebaseEvent(
                                                        'Category_update_page_state');
                                                    _model.subcategoryOptions =
                                                        <String>[
                                                      'Seats',
                                                      'Seat Covers',
                                                      'Seat Belts',
                                                      'Dashboards',
                                                      'Dashboard Trim',
                                                      'Center Consoles',
                                                      'Door Panels',
                                                      'Interior Door Handles',
                                                      'Carpets & Floor Mats',
                                                      'Headliners',
                                                      'Steering Wheels',
                                                      'Shift Knobs',
                                                      'Interior Mirrors',
                                                      'Sun Visors',
                                                      'Interior Lighting',
                                                      'Window Switches',
                                                      'Audio & Speakers',
                                                      'Interior Storage & Accessories'
                                                    ].toList().cast<String>();
                                                    safeSetState(() {});
                                                  } else {
                                                    if (_model
                                                            .selectedCategory ==
                                                        'Transmission & Drivetrain') {
                                                      logFirebaseEvent(
                                                          'Category_update_page_state');
                                                      _model.subcategoryOptions =
                                                          <String>[
                                                        'Automatic Transmissions',
                                                        'Manual Transmissions',
                                                        'Transmission Control Modules',
                                                        'Torque Converters',
                                                        'Clutches',
                                                        'Clutch Kits',
                                                        'Flywheels',
                                                        'Driveshafts',
                                                        'Axles',
                                                        'CV Axles',
                                                        'CV Joints',
                                                        'Differentials',
                                                        'Transfer Cases',
                                                        'Drive Shafts & U-Joints',
                                                        'Transmission Mounts',
                                                        'Shift Linkage',
                                                        'Transmission Filters',
                                                        'Transmission Pans',
                                                        'Gear Sets',
                                                        'Differential Gears'
                                                      ].toList().cast<String>();
                                                      safeSetState(() {});
                                                    } else {
                                                      if (_model
                                                              .selectedCategory ==
                                                          'Suspension & Steering') {
                                                        logFirebaseEvent(
                                                            'Category_update_page_state');
                                                        _model.subcategoryOptions =
                                                            <String>[
                                                          'Shocks',
                                                          'Struts',
                                                          'Coil Springs',
                                                          'Leaf Springs',
                                                          'Control Arms',
                                                          'Ball Joints',
                                                          'Tie Rods',
                                                          'Steering Racks',
                                                          'Power Steering Pumps',
                                                          'Power Steering Hoses',
                                                          'Sway Bars',
                                                          'Sway Bar Links',
                                                          'Wheel Hubs',
                                                          'Wheel Bearings',
                                                          'Steering Columns',
                                                          'Steering Knuckles',
                                                          'Suspension Bushings',
                                                          'Lift Kits',
                                                          'Lowering Kits',
                                                          'Complete Suspension Kits'
                                                        ]
                                                                .toList()
                                                                .cast<String>();
                                                        safeSetState(() {});
                                                      } else {
                                                        if (_model
                                                                .selectedCategory ==
                                                            'Brakes') {
                                                          logFirebaseEvent(
                                                              'Category_update_page_state');
                                                          _model.subcategoryOptions =
                                                              <String>[
                                                            'Brake Pads',
                                                            'Rotors',
                                                            'Calipers',
                                                            'Caliper Brackets',
                                                            'Master Cylinders',
                                                            'Brake Boosters',
                                                            'Brake Lines',
                                                            'Brake Hoses',
                                                            'ABS Modules',
                                                            'ABS Sensors',
                                                            'Wheel Cylinders',
                                                            'Brake Drums',
                                                            'Parking Brake Components',
                                                            'Brake Hardware Kits',
                                                            'Brake Fluid Reservoirs',
                                                            'Brake Pedals',
                                                            'Brake Proportioning Valves',
                                                            'Brake Shoes'
                                                          ].toList().cast<
                                                                  String>();
                                                          safeSetState(() {});
                                                        } else {
                                                          if (_model
                                                                  .selectedCategory ==
                                                              'Exhaust') {
                                                            logFirebaseEvent(
                                                                'Category_update_page_state');
                                                            _model.subcategoryOptions =
                                                                <String>[
                                                              'Exhaust Manifolds',
                                                              'Exhaust Headers',
                                                              'Catalytic Converters',
                                                              'Mufflers',
                                                              'Resonators',
                                                              'Exhaust Pipes',
                                                              'Downpipes',
                                                              'Exhaust Tips',
                                                              'Oxygen Sensors',
                                                              'Hangers',
                                                              'Clamps',
                                                              'Gaskets',
                                                              'Flex Pipes',
                                                              'EGR Valves',
                                                              'Diesel Particulate Filters (DPF)'
                                                            ].toList().cast<
                                                                    String>();
                                                            safeSetState(() {});
                                                          } else {
                                                            if (_model
                                                                    .selectedCategory ==
                                                                'Cooling System') {
                                                              logFirebaseEvent(
                                                                  'Category_update_page_state');
                                                              _model.subcategoryOptions =
                                                                  <String>[
                                                                'Radiators',
                                                                'Radiator Fans',
                                                                'Water Pumps',
                                                                'Thermostats',
                                                                'Thermostat Housings',
                                                                'Coolant Reservoirs',
                                                                'Radiator Hoses',
                                                                'Heater Hoses',
                                                                'Coolant Pipes',
                                                                'Cooling Fans',
                                                                'Fan Clutches',
                                                                'Radiator Caps',
                                                                'Coolant Temperature Sensors',
                                                                'Heater Cores',
                                                                'Oil Coolers',
                                                                'Intercoolers',
                                                                'Expansion Tanks',
                                                                'Cooling System Kits'
                                                              ].toList().cast<
                                                                      String>();
                                                              safeSetState(
                                                                  () {});
                                                            } else {
                                                              if (_model
                                                                      .selectedCategory ==
                                                                  'Electrical') {
                                                                logFirebaseEvent(
                                                                    'Category_update_page_state');
                                                                _model.subcategoryOptions =
                                                                    <String>[
                                                                  'Alternators',
                                                                  'Starter Motors',
                                                                  'Batteries',
                                                                  'Battery Cables',
                                                                  'Ignition Coils',
                                                                  'Spark Plugs',
                                                                  'Spark Plug Wires',
                                                                  'Fuses',
                                                                  'Fuse Boxes',
                                                                  'Relays',
                                                                  'Wiring Harnesses',
                                                                  'Engine Control Modules (ECM)',
                                                                  'Powertrain Control Modules (PCM)',
                                                                  'Sensors',
                                                                  'Voltage Regulators',
                                                                  'Ignition Switches',
                                                                  'Crankshaft Position Sensors',
                                                                  'Camshaft Position Sensors',
                                                                  'Oxygen Sensors'
                                                                ].toList().cast<
                                                                        String>();
                                                                safeSetState(
                                                                    () {});
                                                              } else {
                                                                if (_model
                                                                        .selectedCategory ==
                                                                    'Lighting') {
                                                                  logFirebaseEvent(
                                                                      'Category_update_page_state');
                                                                  _model.subcategoryOptions =
                                                                      <String>[
                                                                    'Headlights',
                                                                    'Headlight Assemblies',
                                                                    'Tail Lights',
                                                                    'Brake Lights',
                                                                    'Turn Signal Lights',
                                                                    'Fog Lights',
                                                                    'Daytime Running Lights',
                                                                    'LED Light Bars',
                                                                    'Interior Lights',
                                                                    'Dome Lights',
                                                                    'Dashboard Lights',
                                                                    'License Plate Lights',
                                                                    'Side Marker Lights',
                                                                    'Third Brake Lights',
                                                                    'Headlight Bulbs',
                                                                    'Tail Light Bulbs',
                                                                    'Light Switches',
                                                                    'Headlight Control Modules'
                                                                  ].toList().cast<
                                                                          String>();
                                                                  safeSetState(
                                                                      () {});
                                                                } else {
                                                                  if (_model
                                                                          .selectedCategory ==
                                                                      'Wheels & Tires') {
                                                                    logFirebaseEvent(
                                                                        'Category_update_page_state');
                                                                    _model.subcategoryOptions =
                                                                        <String>[
                                                                      'Wheels',
                                                                      'Rims',
                                                                      'Steel Wheels',
                                                                      'Alloy Wheels',
                                                                      'Tires',
                                                                      'All-Season Tires',
                                                                      'Summer Tires',
                                                                      'Winter Tires',
                                                                      'Performance Tires',
                                                                      'Spare Tires',
                                                                      'Wheel Covers',
                                                                      'Center Caps',
                                                                      'Lug Nuts',
                                                                      'Lug Bolts',
                                                                      'Wheel Spacers',
                                                                      'Wheel Adapters',
                                                                      'Tire Pressure Monitoring Sensors (TPMS)',
                                                                      'Tire Valves',
                                                                      'Tire Repair Kits',
                                                                      'Wheel Bearings'
                                                                    ].toList().cast<
                                                                            String>();
                                                                    safeSetState(
                                                                        () {});
                                                                  } else {
                                                                    if (_model
                                                                            .selectedCategory ==
                                                                        'Maintenance & Fluids') {
                                                                      logFirebaseEvent(
                                                                          'Category_update_page_state');
                                                                      _model.subcategoryOptions =
                                                                          <String>[
                                                                        'Engine Oil',
                                                                        'Oil Filters',
                                                                        'Air Filters',
                                                                        'Cabin Air Filters',
                                                                        'Fuel Filters',
                                                                        'Transmission Fluid',
                                                                        'Brake Fluid',
                                                                        'Coolant / Antifreeze',
                                                                        'Power Steering Fluid',
                                                                        'Differential Fluid',
                                                                        'Windshield Washer Fluid',
                                                                        'Spark Plugs',
                                                                        'Serpentine Belts',
                                                                        'Timing Belts',
                                                                        'Timing Chains',
                                                                        'Wiper Blades',
                                                                        'Oil Drain Plugs',
                                                                        'Oil Pans',
                                                                        'Maintenance Kits',
                                                                        'Fuel Additives'
                                                                      ].toList().cast<
                                                                              String>();
                                                                      safeSetState(
                                                                          () {});
                                                                    } else {
                                                                      if (_model
                                                                              .selectedCategory ==
                                                                          'All Categories') {
                                                                        logFirebaseEvent(
                                                                            'Category_update_page_state');
                                                                        _model.selectedSubcategory =
                                                                            '\" \"';
                                                                        safeSetState(
                                                                            () {});
                                                                      }
                                                                    }
                                                                  }
                                                                }
                                                              }
                                                            }
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            },
                                            width: 200.0,
                                            height: 40.0,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Select Category...',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            elevation: 2.0,
                                            borderColor: Colors.transparent,
                                            borderWidth: 0.0,
                                            borderRadius: 8.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                          ),
                                          FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .subCategoryValueController ??=
                                                FormFieldController<String>(
                                                    null),
                                            options: _model.subcategoryOptions,
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                  .subCategoryValue = val);
                                              logFirebaseEvent(
                                                  'HOME_SubCategory_ON_FORM_WIDGET_SELECTED');
                                              logFirebaseEvent(
                                                  'SubCategory_update_page_state');
                                              _model.selectedSubcategory =
                                                  _model.subCategoryValue!;
                                              safeSetState(() {});
                                            },
                                            width: 200.0,
                                            height: 40.0,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Select Subcategory...',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            elevation: 2.0,
                                            borderColor: Colors.transparent,
                                            borderWidth: 0.0,
                                            borderRadius: 8.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                          ),
                                          Container(
                                            height: 34.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 1.0,
                                              ),
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Container(
                                              width: 200.0,
                                              child: FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData('All'),
                                                  ChipData(
                                                      'Garage_Link Sellers'),
                                                  ChipData('Retail Sellers')
                                                ],
                                                onChanged: (val) async {
                                                  safeSetState(() =>
                                                      _model.sellerValue =
                                                          val?.firstOrNull);
                                                  logFirebaseEvent(
                                                      'HOME_Seller_ON_FORM_WIDGET_SELECTED');
                                                  logFirebaseEvent(
                                                      'Seller_update_page_state');
                                                  _model.selectedSeller =
                                                      _model.sellerValue!;
                                                  safeSetState(() {});
                                                },
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                  iconSize: 16.0,
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryBackground,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondary,
                                                  iconSize: 16.0,
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                chipSpacing: 8.0,
                                                rowSpacing: 8.0,
                                                multiselect: false,
                                                initialized:
                                                    _model.sellerValue != null,
                                                alignment: WrapAlignment.start,
                                                controller: _model
                                                        .sellerValueController ??=
                                                    FormFieldController<
                                                        List<String>>(
                                                  ['All'],
                                                ),
                                                wrapped: true,
                                              ),
                                            ),
                                          ),
                                          FlutterFlowDropDown<int>(
                                            controller: _model
                                                    .searchRadiusValueController ??=
                                                FormFieldController<int>(
                                              _model.searchRadiusValue ??= 25,
                                            ),
                                            options: List<int>.from(
                                                [10, 25, 50, 75, 100]),
                                            optionLabels: [
                                              '10 Miles',
                                              '25 Miles',
                                              '50 Miles',
                                              '75 Miles',
                                              '100 Miles'
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                  .searchRadiusValue = val);
                                              logFirebaseEvent(
                                                  'HOME_SearchRadius_ON_FORM_WIDGET_SELECTE');
                                              logFirebaseEvent(
                                                  'SearchRadius_update_page_state');
                                              _model.selectedRadius = _model
                                                  .searchRadiusValue
                                                  ?.toString();
                                              safeSetState(() {});
                                            },
                                            width: 200.0,
                                            height: 40.0,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Search Radius',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                            elevation: 2.0,
                                            borderColor: Colors.transparent,
                                            borderWidth: 0.0,
                                            borderRadius: 8.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                    ),
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, -1.0),
                                      child: Container(
                                        width: 200.0,
                                        child: TextFormField(
                                          controller: _model
                                              .manualLocationTextController,
                                          focusNode:
                                              _model.manualLocationFocusNode,
                                          onChanged: (_) =>
                                              EasyDebounce.debounce(
                                            '_model.manualLocationTextController',
                                            Duration(milliseconds: 2000),
                                            () async {
                                              logFirebaseEvent(
                                                  'HOME_manualLocation_ON_TEXTFIELD_CHANGE');
                                              logFirebaseEvent(
                                                  'manualLocation_update_page_state');
                                              _model.manualLocation = _model
                                                  .manualLocationTextController
                                                  .text;
                                              safeSetState(() {});
                                            },
                                          ),
                                          autofocus: false,
                                          enabled: true,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            labelStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            hintText:
                                                'Enter city, state or ZIP code',
                                            hintStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            filled: true,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryBackground,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .manualLocationTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        logFirebaseEvent(
                                            'HOME_PAGE_PAGE_searchbutton_ON_TAP');
                                        currentUserLocationValue =
                                            await getCurrentUserLocation(
                                                defaultLocation:
                                                    LatLng(0.0, 0.0));
                                        logFirebaseEvent(
                                            'searchbutton_request_permissions');
                                        await requestPermission(
                                            locationPermission);
                                        if (await getPermissionStatus(
                                            locationPermission)) {
                                          logFirebaseEvent(
                                              'searchbutton_update_page_state');
                                          _model.currentUserLocation =
                                              currentUserLocationValue;
                                          safeSetState(() {});
                                          logFirebaseEvent(
                                              'searchbutton_backend_call');
                                          _model.apiResultkfz =
                                              await SearchAutomotivePartsCall
                                                  .call(
                                            part: _model.searchQuery,
                                            year:
                                                _model.selectedYear?.toString(),
                                            make: _model.selectedMake,
                                            model: _model.selectedModel,
                                            category: _model.selectedCategory,
                                            subcategory:
                                                _model.selectedSubcategory,
                                            condition: _model.selectedCondition,
                                            location: _model.selectedLocation,
                                            radiusMiles: int.parse(_model
                                                .searchRadiusValue!
                                                .toString()),
                                          );

                                          if ((_model.apiResultkfz?.succeeded ??
                                              true)) {
                                            logFirebaseEvent(
                                                'searchbutton_update_page_state');
                                            _model.searchResults = (_model
                                                    .apiResultkfz?.jsonBody ??
                                                '');
                                            safeSetState(() {});
                                          } else {
                                            logFirebaseEvent(
                                                'searchbutton_update_page_state');
                                            _model.searchResults = (_model
                                                    .apiResultkfz?.jsonBody ??
                                                '');
                                            safeSetState(() {});
                                            logFirebaseEvent(
                                                'searchbutton_show_snack_bar');
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Please sign in before searching for parts',
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 4000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
                                              ),
                                            );
                                          }
                                        } else {
                                          logFirebaseEvent(
                                              'searchbutton_show_snack_bar');
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Location permission denied. Searching using your entered location.',
                                                style: TextStyle(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 4000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                            ),
                                          );
                                          logFirebaseEvent(
                                              'searchbutton_backend_call');
                                          _model.apiResultg1k =
                                              await SearchAutomotivePartsCall
                                                  .call(
                                            location: _model.manualLocation,
                                            radiusMiles: int.parse(_model
                                                .searchRadiusValue!
                                                .toString()),
                                            part: _model.searchQuery,
                                            year:
                                                _model.selectedYear?.toString(),
                                            make: _model.selectedMake,
                                            model: _model.selectedModel,
                                            category: _model.selectedCategory,
                                            subcategory:
                                                _model.selectedSubcategory,
                                            condition: _model.selectedCondition,
                                          );

                                          if ((_model.apiResultg1k?.succeeded ??
                                              true)) {
                                            logFirebaseEvent(
                                                'searchbutton_update_page_state');
                                            _model.manualLocation =
                                                _model.manualLocation;
                                            safeSetState(() {});
                                          } else {
                                            logFirebaseEvent(
                                                'searchbutton_show_snack_bar');
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'We couldn\'t find results for that location. Please check your city, state, or ZIP code and try again.',
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                  ),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 4000),
                                                backgroundColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondary,
                                              ),
                                            );
                                          }
                                        }

                                        safeSetState(() {});
                                      },
                                      text: 'Search\n',
                                      options: FFButtonOptions(
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      valueOrDefault<String>(
                                        _model.searchResults?.toString(),
                                        '\" \"',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
                              ].divide(SizedBox(height: 24.0)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            wrapWithModel(
              model: _model.bottomNavChildModel,
              updateCallback: () => safeSetState(() {}),
              child: BottomNavChildWidget(),
            ),
          ],
        ),
      ),
    );
  }
}
