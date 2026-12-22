import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/nav_item_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'bottom_nav_child_model.dart';
export 'bottom_nav_child_model.dart';

class BottomNavChildWidget extends StatefulWidget {
  const BottomNavChildWidget({super.key});

  @override
  State<BottomNavChildWidget> createState() => _BottomNavChildWidgetState();
}

class _BottomNavChildWidgetState extends State<BottomNavChildWidget> {
  late BottomNavChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BottomNavChildModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: double.infinity,
          height: 100.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.spaceEvenly).flutterValue,
            children: [
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('BOTTOM_NAV_CHILD_COMP_NavItem_ON_TAP');
                  logFirebaseEvent('NavItem_navigate_to');

                  context.pushNamed(HomePageWidget.routeName);
                },
                child: wrapWithModel(
                  model: _model.navItemModel1,
                  updateCallback: () => safeSetState(() {}),
                  child: NavItemWidget(
                    label: 'Home',
                    icon: Icon(
                      Icons.home_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    target: 'home',
                    selected: false,
                  ),
                ),
              ),
              StreamBuilder<List<ConversationsRecord>>(
                stream: queryConversationsRecord(
                  queryBuilder: (conversationsRecord) => conversationsRecord
                      .where(
                        'participants',
                        arrayContains: currentUserReference,
                      )
                      .orderBy('lastMessageTime', descending: true),
                ),
                builder: (context, snapshot) {
                  // Customize what your widget looks like when it's loading.
                  if (!snapshot.hasData) {
                    return Center(
                      child: SizedBox(
                        width: 50.0,
                        height: 50.0,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            FlutterFlowTheme.of(context).primary,
                          ),
                        ),
                      ),
                    );
                  }
                  List<ConversationsRecord> navItemConversationsRecordList =
                      snapshot.data!;

                  return InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent('BOTTOM_NAV_CHILD_COMP_NavItem_ON_TAP');
                      logFirebaseEvent('NavItem_custom_action');
                      await actions.openGarageMessages(
                        context,
                        '',
                      );
                    },
                    child: wrapWithModel(
                      model: _model.navItemModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: NavItemWidget(
                        label: 'Message',
                        icon: Icon(
                          Icons.send_sharp,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                        target: 'Message',
                        selected: false,
                      ),
                    ),
                  );
                },
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('BOTTOM_NAV_CHILD_COMP_NavItem_ON_TAP');
                  logFirebaseEvent('NavItem_navigate_to');

                  context.pushNamed(ManageListingsWidget.routeName);
                },
                child: wrapWithModel(
                  model: _model.navItemModel3,
                  updateCallback: () => safeSetState(() {}),
                  child: NavItemWidget(
                    label: 'Manage',
                    icon: Icon(
                      Icons.car_crash_sharp,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    target: 'profile',
                    selected: true,
                  ),
                ),
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('BOTTOM_NAV_CHILD_COMP_NavItem_ON_TAP');
                  logFirebaseEvent('NavItem_navigate_to');

                  context.pushNamed(EditProfileWidget.routeName);
                },
                child: wrapWithModel(
                  model: _model.navItemModel4,
                  updateCallback: () => safeSetState(() {}),
                  child: NavItemWidget(
                    label: 'Profile',
                    icon: Icon(
                      Icons.person_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    target: 'profile',
                    selected: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
