import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'activitycard_model.dart';
export 'activitycard_model.dart';

class ActivitycardWidget extends StatefulWidget {
  const ActivitycardWidget({
    super.key,
    required this.interst,
  });

  final String? interst;

  @override
  State<ActivitycardWidget> createState() => _ActivitycardWidgetState();
}

class _ActivitycardWidgetState extends State<ActivitycardWidget> {
  late ActivitycardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActivitycardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget!.interst != null && widget!.interst != '',
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget!.interst == 'arts & crafts')
                FaIcon(
                  FaIconData(const IconData(/* palette */ 0xf53f,
                      fontFamily: 'FontAwesomeSolid',
                      fontPackage: 'font_awesome_flutter')),
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'brunch')
                Icon(
                  Icons.brunch_dining,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'coffee')
                Icon(
                  Icons.coffee_sharp,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'deep chat')
                Icon(
                  Icons.comment,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'culture')
                Icon(
                  Icons.museum,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'day parties')
                Icon(
                  Icons.wb_sunny,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'dinner')
                Icon(
                  Icons.dinner_dining,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'drinks')
                Icon(
                  Icons.wine_bar,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'films')
                Icon(
                  Icons.local_movies,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'fitness classes')
                Icon(
                  Icons.sports_gymnastics,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'games')
                Icon(
                  Icons.gamepad,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'live music')
                Icon(
                  Icons.music_note,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'meet up with kids')
                Icon(
                  Icons.child_friendly,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'meet up with pets')
                Icon(
                  Icons.pets,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'outdoor activities')
                Icon(
                  Icons.directions_run,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'nights out')
                Icon(
                  Icons.mode_night,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'reading')
                Icon(
                  Icons.menu_book,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'shopping')
                FaIcon(
                  FaIconData(const IconData(/* shoppingBag */ 0xf290,
                      fontFamily: 'FontAwesomeSolid',
                      fontPackage: 'font_awesome_flutter')),
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'skating')
                Icon(
                  Icons.roller_skating,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'travelling')
                Icon(
                  Icons.airplanemode_active,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'walking')
                Icon(
                  Icons.directions_walk,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'workouts')
                FaIcon(
                  FaIconData(const IconData(/* weightHanging */ 0xf5cd,
                      fontFamily: 'FontAwesomeSolid',
                      fontPackage: 'font_awesome_flutter')),
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'wellness')
                Icon(
                  Icons.spa,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
              if (widget!.interst == 'voluntary work')
                Icon(
                  Icons.volunteer_activism,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 44.0,
                ),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
            child: Text(
              widget!.interst!,
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).bodyLarge.override(
                    fontFamily: FlutterFlowTheme.of(context).bodyLargeFamily,
                    fontSize: 14.0,
                    letterSpacing: 0.0,
                    useGoogleFonts:
                        !FlutterFlowTheme.of(context).bodyLargeIsCustom,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
