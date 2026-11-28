import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/bottom_nav_child_widget.dart';
import '/components/sell_top_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'sell_page_model.dart';
export 'sell_page_model.dart';

class SellPageWidget extends StatefulWidget {
  const SellPageWidget({
    super.key,
    this.listingRef,
  });

  final DocumentReference? listingRef;

  static String routeName = 'sellPage';
  static String routePath = '/sellPage';

  @override
  State<SellPageWidget> createState() => _SellPageWidgetState();
}

class _SellPageWidgetState extends State<SellPageWidget> {
  late SellPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SellPageModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'sellPage'});
    _model.partNameTextController ??= TextEditingController();
    _model.partNameFocusNode ??= FocusNode();

    _model.descriptionTextController ??= TextEditingController();
    _model.descriptionFocusNode ??= FocusNode();

    _model.priceTextController ??= TextEditingController();
    _model.priceFocusNode ??= FocusNode();

    _model.yearTextController ??= TextEditingController();
    _model.yearFocusNode ??= FocusNode();

    _model.makeTextController ??= TextEditingController();
    _model.makeFocusNode ??= FocusNode();

    _model.modelTextController ??= TextEditingController();
    _model.modelFocusNode ??= FocusNode();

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
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: (FFMainAxisAlignment.spaceBetween).flutterValue,
            children: [
              wrapWithModel(
                model: _model.sellTopModel,
                updateCallback: () => safeSetState(() {}),
                child: SellTopWidget(),
              ),
              SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment:
                      (FFMainAxisAlignment.spaceBetween).flutterValue,
                  children: [
                    Container(
                      width: 200.0,
                      child: Container(
                        width: 200.0,
                        child: TextFormField(
                          controller: _model.partNameTextController,
                          focusNode: _model.partNameFocusNode,
                          autofocus: false,
                          enabled: true,
                          obscureText: false,
                          decoration: InputDecoration(
                            isDense: true,
                            labelStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            hintText: 'Enter Part Name',
                            hintStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0x00000000),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0x00000000),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            filled: true,
                            fillColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          cursorColor: FlutterFlowTheme.of(context).primaryText,
                          enableInteractiveSelection: true,
                          validator: _model.partNameTextControllerValidator
                              .asValidator(context),
                        ),
                      ),
                    ),
                    Container(
                      width: 200.0,
                      child: TextFormField(
                        controller: _model.descriptionTextController,
                        focusNode: _model.descriptionFocusNode,
                        autofocus: false,
                        enabled: true,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          hintText: 'Enter Part Description',
                          hintStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          filled: true,
                          fillColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        maxLines: null,
                        cursorColor: FlutterFlowTheme.of(context).primaryText,
                        enableInteractiveSelection: true,
                        validator: _model.descriptionTextControllerValidator
                            .asValidator(context),
                      ),
                    ),
                    Container(
                      width: 200.0,
                      child: TextFormField(
                        controller: _model.priceTextController,
                        focusNode: _model.priceFocusNode,
                        autofocus: false,
                        enabled: true,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          hintText: 'Enter Price',
                          hintStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          filled: true,
                          fillColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        cursorColor: FlutterFlowTheme.of(context).primaryText,
                        enableInteractiveSelection: true,
                        validator: _model.priceTextControllerValidator
                            .asValidator(context),
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 34.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 1.0,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Container(
                              width: 200.0,
                              child: Container(
                                width: 200.0,
                                child: TextFormField(
                                  controller: _model.yearTextController,
                                  focusNode: _model.yearFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.yearTextController',
                                    Duration(milliseconds: 2000),
                                    () async {
                                      logFirebaseEvent(
                                          'SELL_PAGE_PAGE_Year_ON_TEXTFIELD_CHANGE');
                                      logFirebaseEvent(
                                          'Year_update_page_state');
                                      _model.selectedYear =
                                          _model.yearTextController.text;
                                      safeSetState(() {});
                                    },
                                  ),
                                  autofocus: false,
                                  enabled: true,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    hintText: 'Enter Year',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    filled: true,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  enableInteractiveSelection: true,
                                  validator: _model.yearTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 34.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 1.0,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Container(
                              width: 200.0,
                              decoration: BoxDecoration(),
                              child: Container(
                                width: 200.0,
                                child: TextFormField(
                                  controller: _model.makeTextController,
                                  focusNode: _model.makeFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.makeTextController',
                                    Duration(milliseconds: 2000),
                                    () async {
                                      logFirebaseEvent(
                                          'SELL_PAGE_PAGE_Make_ON_TEXTFIELD_CHANGE');
                                      logFirebaseEvent(
                                          'Make_update_page_state');
                                      _model.selectedMake =
                                          _model.makeTextController.text;
                                      safeSetState(() {});
                                    },
                                  ),
                                  autofocus: false,
                                  enabled: true,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    hintText: 'Enter Make',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    filled: true,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  enableInteractiveSelection: true,
                                  validator: _model.makeTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 34.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 1.0,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Container(
                              width: 200.0,
                              child: Container(
                                width: 200.0,
                                child: TextFormField(
                                  controller: _model.modelTextController,
                                  focusNode: _model.modelFocusNode,
                                  onChanged: (_) => EasyDebounce.debounce(
                                    '_model.modelTextController',
                                    Duration(milliseconds: 2000),
                                    () async {
                                      logFirebaseEvent(
                                          'SELL_PAGE_PAGE_Model_ON_TEXTFIELD_CHANGE');
                                      logFirebaseEvent(
                                          'Model_update_page_state');
                                      _model.selectedModel =
                                          _model.modelTextController.text;
                                      safeSetState(() {});
                                    },
                                  ),
                                  autofocus: false,
                                  enabled: true,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    hintText: 'Enter Model',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    filled: true,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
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
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  enableInteractiveSelection: true,
                                  validator: _model.modelTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 34.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 1.0,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Container(
                              width: 200.0,
                              child: FlutterFlowChoiceChips(
                                options: [
                                  ChipData('All'),
                                  ChipData('New'),
                                  ChipData('Used'),
                                  ChipData('Refurbished')
                                ],
                                onChanged: (val) async {
                                  safeSetState(() =>
                                      _model.conditionValue = val?.firstOrNull);
                                  logFirebaseEvent(
                                      'SELL_Condition_ON_FORM_WIDGET_SELECTED');
                                  logFirebaseEvent(
                                      'Condition_update_page_state');
                                  _model.selectedCategory =
                                      _model.categoryValue!;
                                  safeSetState(() {});
                                },
                                selectedChipStyle: ChipStyle(
                                  backgroundColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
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
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor:
                                      FlutterFlowTheme.of(context).secondary,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                unselectedChipStyle: ChipStyle(
                                  backgroundColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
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
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor:
                                      FlutterFlowTheme.of(context).secondary,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                chipSpacing: 8.0,
                                rowSpacing: 8.0,
                                multiselect: false,
                                initialized: _model.conditionValue != null,
                                alignment: WrapAlignment.start,
                                controller: _model.conditionValueController ??=
                                    FormFieldController<List<String>>(
                                  ['All'],
                                ),
                                wrapped: true,
                              ),
                            ),
                          ),
                          FlutterFlowDropDown<String>(
                            controller: _model.categoryValueController ??=
                                FormFieldController<String>(
                              _model.categoryValue ??= 'All Categories',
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
                              safeSetState(() => _model.categoryValue = val);
                              logFirebaseEvent(
                                  'SELL_Category_ON_FORM_WIDGET_SELECTED');
                              logFirebaseEvent('Category_update_page_state');
                              _model.selectedCategory = _model.categoryValue!;
                              safeSetState(() {});
                              if (_model.selectedCategory == 'Engine') {
                                logFirebaseEvent('Category_update_page_state');
                                _model.subcategoryOptions = <String>[
                                  'Pistons',
                                  'Alternators',
                                  'Starters',
                                  'Belts',
                                  'Gaskets'
                                ].toList().cast<String>();
                                _model.selectedCategory = '\" \"';
                                safeSetState(() {});
                              } else {
                                if (_model.selectedCategory ==
                                    'Body & Exterior') {
                                  logFirebaseEvent(
                                      'Category_update_page_state');
                                  _model.subcategoryOptions = <String>[
                                    'Bumpers',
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
                                  if (_model.selectedCategory == 'Interior') {
                                    logFirebaseEvent(
                                        'Category_update_page_state');
                                    _model.subcategoryOptions = <String>[
                                      'Seats',
                                      'Seat Covers',
                                      'Seat Belts',
                                      'Dashboards',
                                      'Dashboard Trim',
                                      'Center Consoles',
                                      'Door Panels',
                                      'Interior Door Handles',
                                      'Carpets & Floor Mats ',
                                      'Headliners',
                                      'Steering Wheels ',
                                      'Shift Knobs ',
                                      'Interior Mirrors ',
                                      'Sun Visors ',
                                      'Interior Lighting ',
                                      'Window Switches ',
                                      'Audio & Speakers ',
                                      'Interior Storage & Accessories '
                                    ].toList().cast<String>();
                                    safeSetState(() {});
                                  } else {
                                    if (_model.selectedCategory ==
                                        'Transmission & Drivetrain') {
                                      logFirebaseEvent(
                                          'Category_update_page_state');
                                      _model.subcategoryOptions = <String>[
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
                                      if (_model.selectedCategory ==
                                          'Suspension & Steering') {
                                        logFirebaseEvent(
                                            'Category_update_page_state');
                                        _model.subcategoryOptions = <String>[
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
                                          'Sway Bars ',
                                          'Sway Bar Links ',
                                          'Wheel Hubs ',
                                          'Wheel Bearings',
                                          'Steering Columns',
                                          'Steering Knuckles',
                                          'Suspension Bushings',
                                          'Lift Kits',
                                          'Lowering Kits',
                                          'Complete Suspension Kits'
                                        ].toList().cast<String>();
                                        safeSetState(() {});
                                      } else {
                                        if (_model.selectedCategory ==
                                            'Brakes') {
                                          logFirebaseEvent(
                                              'Category_update_page_state');
                                          _model.subcategoryOptions = <String>[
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
                                          ].toList().cast<String>();
                                          safeSetState(() {});
                                        } else {
                                          if (_model.selectedCategory ==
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
                                            ].toList().cast<String>();
                                            safeSetState(() {});
                                          } else {
                                            if (_model.selectedCategory ==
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
                                              ].toList().cast<String>();
                                              safeSetState(() {});
                                            } else {
                                              if (_model.selectedCategory ==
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
                                                ].toList().cast<String>();
                                                safeSetState(() {});
                                              } else {
                                                if (_model.selectedCategory ==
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
                                                  ].toList().cast<String>();
                                                  safeSetState(() {});
                                                } else {
                                                  if (_model.selectedCategory ==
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
                                                    ].toList().cast<String>();
                                                    safeSetState(() {});
                                                  } else {
                                                    if (_model
                                                            .selectedCategory ==
                                                        'Maintenance & Fluids') {
                                                      logFirebaseEvent(
                                                          'Category_update_page_state');
                                                      _model.subcategoryOptions =
                                                          <String>[]
                                                              .toList()
                                                              .cast<String>();
                                                      safeSetState(() {});
                                                    } else {
                                                      if (_model
                                                              .selectedCategory ==
                                                          'All Categories') {
                                                        logFirebaseEvent(
                                                            'Category_update_page_state');
                                                        _model.selectedSubcategory =
                                                            '\" \"';
                                                        safeSetState(() {});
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
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            hintText: 'Select Category...',
                            icon: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            fillColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            elevation: 2.0,
                            borderColor: Colors.transparent,
                            borderWidth: 0.0,
                            borderRadius: 8.0,
                            margin: EdgeInsetsDirectional.fromSTEB(
                                12.0, 0.0, 12.0, 0.0),
                            hidesUnderline: true,
                            isOverButton: false,
                            isSearchable: false,
                            isMultiSelect: false,
                          ),
                          FlutterFlowDropDown<String>(
                            controller: _model.subCategoryValueController ??=
                                FormFieldController<String>(null),
                            options: _model.subcategoryOptions,
                            onChanged: (val) async {
                              safeSetState(() => _model.subCategoryValue = val);
                              logFirebaseEvent(
                                  'SELL_SubCategory_ON_FORM_WIDGET_SELECTED');
                              logFirebaseEvent('SubCategory_update_page_state');
                              _model.selectedSubcategory =
                                  _model.subCategoryValue!;
                              safeSetState(() {});
                            },
                            width: 200.0,
                            height: 40.0,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            hintText: 'Select Subcategory...',
                            icon: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            fillColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            elevation: 2.0,
                            borderColor: Colors.transparent,
                            borderWidth: 0.0,
                            borderRadius: 8.0,
                            margin: EdgeInsetsDirectional.fromSTEB(
                                12.0, 0.0, 12.0, 0.0),
                            hidesUnderline: true,
                            isOverButton: false,
                            isSearchable: false,
                            isMultiSelect: false,
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'SELL_PAGE_PAGE_UPLOAD_IMAGE_BTN_ON_TAP');
                        logFirebaseEvent('Button_upload_media_to_firebase');
                        final selectedMedia = await selectMedia(
                          mediaSource: MediaSource.photoGallery,
                          multiImage: true,
                        );
                        if (selectedMedia != null &&
                            selectedMedia.every((m) =>
                                validateFileFormat(m.storagePath, context))) {
                          safeSetState(() =>
                              _model.isDataUploading_uploadedPartImages = true);
                          var selectedUploadedFiles = <FFUploadedFile>[];

                          var downloadUrls = <String>[];
                          try {
                            selectedUploadedFiles = selectedMedia
                                .map((m) => FFUploadedFile(
                                      name: m.storagePath.split('/').last,
                                      bytes: m.bytes,
                                      height: m.dimensions?.height,
                                      width: m.dimensions?.width,
                                      blurHash: m.blurHash,
                                      originalFilename: m.originalFilename,
                                    ))
                                .toList();

                            downloadUrls = (await Future.wait(
                              selectedMedia.map(
                                (m) async =>
                                    await uploadData(m.storagePath, m.bytes),
                              ),
                            ))
                                .where((u) => u != null)
                                .map((u) => u!)
                                .toList();
                          } finally {
                            _model.isDataUploading_uploadedPartImages = false;
                          }
                          if (selectedUploadedFiles.length ==
                                  selectedMedia.length &&
                              downloadUrls.length == selectedMedia.length) {
                            safeSetState(() {
                              _model.uploadedLocalFiles_uploadedPartImages =
                                  selectedUploadedFiles;
                              _model.uploadedFileUrls_uploadedPartImages =
                                  downloadUrls;
                            });
                          } else {
                            safeSetState(() {});
                            return;
                          }
                        }

                        logFirebaseEvent('Button_update_page_state');
                        _model.partImageUrls = _model
                            .uploadedFileUrls_uploadedPartImages
                            .toList()
                            .cast<String>();
                        safeSetState(() {});
                      },
                      text: 'Upload Image',
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    Builder(
                      builder: (context) {
                        final imageUrl = _model.partImages.toList();

                        return GridView.builder(
                          padding: EdgeInsets.zero,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8.0,
                            mainAxisSpacing: 8.0,
                            childAspectRatio: 1.0,
                          ),
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: imageUrl.length,
                          itemBuilder: (context, imageUrlIndex) {
                            final imageUrlItem = imageUrl[imageUrlIndex];
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                imageUrlItem,
                                width: 200.0,
                                height: 200.0,
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        );
                      },
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent('SELL_PAGE_PAGE_PostPart_ON_TAP');
                        if ((/* NOT RECOMMENDED */ _model.partNameTextController.text == 'true') &&
                            (/* NOT RECOMMENDED */ _model.descriptionTextController
                                    .text ==
                                'true') &&
                            (/* NOT RECOMMENDED */ _model
                                    .priceTextController.text ==
                                'true') &&
                            (_model.conditionValue != null &&
                                _model.conditionValue != '') &&
                            (_model.uploadedFileUrls_uploadedPartImages
                                .isNotEmpty) &&
                            (_model.categoryValue != null &&
                                _model.categoryValue != '')) {
                          if (widget.listingRef != null) {
                            logFirebaseEvent('PostPart_backend_call');

                            await widget.listingRef!.update({
                              ...createPartListingsRecordData(
                                partName: _model.partNameTextController.text,
                                partDescription:
                                    _model.descriptionTextController.text,
                                price: double.tryParse(
                                    _model.priceTextController.text),
                                year: int.tryParse(
                                    _model.yearTextController.text),
                                make: _model.makeTextController.text,
                                model: _model.modelTextController.text,
                                category: _model.categoryValue,
                                subcategory: _model.subCategoryValue,
                                sellerId: currentUserUid,
                                createdAt: getCurrentTimestamp,
                                condition: _model.selectedCondition,
                                status: 'Active',
                              ),
                              ...mapToFirestore(
                                {
                                  'imageUrls': _model.partImages,
                                },
                              ),
                            });
                          } else {
                            logFirebaseEvent('PostPart_backend_call');

                            await PartListingsRecord.collection.doc().set({
                              ...createPartListingsRecordData(
                                partName: _model.partNameTextController.text,
                                partDescription:
                                    _model.descriptionTextController.text,
                                price: double.tryParse(
                                    _model.priceTextController.text),
                                year: int.tryParse(
                                    _model.yearTextController.text),
                                make: _model.makeTextController.text,
                                model: _model.modelTextController.text,
                                category: _model.categoryValue,
                                subcategory: _model.subCategoryValue,
                                sellerId: currentUserUid,
                                createdAt: getCurrentTimestamp,
                                condition: _model.conditionValue,
                                status: 'Active',
                              ),
                              ...mapToFirestore(
                                {
                                  'imageUrls': _model.partImages,
                                },
                              ),
                            });
                          }

                          logFirebaseEvent('PostPart_backend_call');

                          await PartListingsRecord.collection.doc().set({
                            ...createPartListingsRecordData(
                              partName: _model.partNameTextController.text,
                              partDescription:
                                  _model.descriptionTextController.text,
                              price: double.tryParse(
                                  _model.priceTextController.text),
                              year:
                                  int.tryParse(_model.yearTextController.text),
                              make: _model.makeTextController.text,
                              model: _model.modelTextController.text,
                              category: _model.categoryValue,
                              subcategory: _model.subCategoryValue,
                              sellerId: currentUserUid,
                              createdAt: getCurrentTimestamp,
                              condition: _model.conditionValue,
                              status: 'Active',
                            ),
                            ...mapToFirestore(
                              {
                                'imageUrls': _model.partImageUrls,
                              },
                            ),
                          });
                          logFirebaseEvent('PostPart_show_snack_bar');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Your part listing was successfully posted!',
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).secondary,
                            ),
                          );
                        } else {
                          logFirebaseEvent('PostPart_show_snack_bar');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Please complete all required fields and upload at least one picture before posting your part',
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).secondary,
                            ),
                          );
                        }
                      },
                      text: 'Post Part',
                      options: FFButtonOptions(
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).primary,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ],
                ),
              ),
              wrapWithModel(
                model: _model.bottomNavChildModel,
                updateCallback: () => safeSetState(() {}),
                child: BottomNavChildWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
