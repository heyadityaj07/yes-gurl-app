import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:math';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'babes_club_chat_screen_model.dart';
export 'babes_club_chat_screen_model.dart';

class BabesClubChatScreenWidget extends StatefulWidget {
  const BabesClubChatScreenWidget({super.key});

  static String routeName = 'babesClubChatScreen';
  static String routePath = '/babesClubChatScreen';

  @override
  State<BabesClubChatScreenWidget> createState() =>
      _BabesClubChatScreenWidgetState();
}

class _BabesClubChatScreenWidgetState extends State<BabesClubChatScreenWidget>
    with TickerProviderStateMixin {
  late BabesClubChatScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BabesClubChatScreenModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'babesClubChatScreen'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('BABES_CLUB_CHAT_SCREEN_babesClubChatScre');
      logFirebaseEvent('babesClubChatScreen_custom_action');
      unawaited(
        () async {
          await actions.logScreenView(
            getCurrentRoute(context) == '/'
                ? (loggedIn == true ? '/splashScreen' : '/login')
                : getCurrentRoute(context),
          );
        }(),
      );
      logFirebaseEvent('babesClubChatScreen_update_app_state');
      FFAppState().isBabesChatOpen = true;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {
      logFirebaseEvent('BABES_CLUB_CHAT_SCREEN_babesClubChatScre');
      logFirebaseEvent('babesClubChatScreen_update_app_state');
      FFAppState().isBabesChatOpen = false;
    }();

    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: SafeArea(
          top: true,
          child: AuthUserStreamWidget(
            builder: (context) => Container(
              width: double.infinity,
              height: double.infinity,
              child: custom_widgets.BabesClubChatWidget(
                width: double.infinity,
                height: double.infinity,
                isMember: valueOrDefault<bool>(
                    currentUserDocument?.isSubscriptionActive, false),
                onBack: () async {
                  logFirebaseEvent('BABES_CLUB_CHAT_SCREEN_Container_hrhl8k2');
                  logFirebaseEvent('BabesClubChatWidget_navigate_to');

                  context.goNamed(BabesClubWidget.routeName);
                },
              ),
            ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation']!),
          ),
        ),
      ),
    );
  }
}
