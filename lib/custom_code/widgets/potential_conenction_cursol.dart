// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:yes_gurl/auth/firebase_auth/auth_util.dart';

import 'index.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import '/custom_code/widgets/image_view.dart';
import '/index.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;

class PotentialConenctionCursol extends StatefulWidget {
  const PotentialConenctionCursol({
    super.key,
    this.width,
    this.height,
    this.advertisements,
  });

  final double? width;
  final double? height;

  final List<AdvertisementRecord>? advertisements;

  @override
  State<PotentialConenctionCursol> createState() =>
      _PotentialConenctionCursolState();
}

class _PotentialConenctionCursolState extends State<PotentialConenctionCursol> {
  late final ScrollController _scrollController;
  Timer? _timer;

  bool _movingForward = true;

  bool _isAutoScrolling = false;
  bool _isSnapping = false;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    _startAutoScroll();
  }

  @override
  void didUpdateWidget(
    covariant PotentialConenctionCursol oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    final oldAds = oldWidget.advertisements ?? [];
    final newAds = widget.advertisements ?? [];

    if (oldAds.length != newAds.length) {
      _resetCarousel();
    }
  }

  void _resetCarousel() {
    _movingForward = true;
    _currentIndex = 0;

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    _startAutoScroll();
  }

  int get _totalItems {
    final ads = widget.advertisements ?? [];
    return 1 + ads.length;
  }

  void _startAutoScroll() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => _moveCarousel(),
    );
  }

  double get _cardWidth => MediaQuery.sizeOf(context).width * 0.75;
  static const double _cardSpacing = 15.0;
  double get _itemWidth => _cardWidth + _cardSpacing;

  Future<void> _moveCarousel() async {
    if (!mounted ||
        !_scrollController.hasClients ||
        _totalItems <= 1 ||
        _isAutoScrolling ||
        _isSnapping) {
      return;
    }

    final position = _scrollController.position;
    final double currentOffset = position.pixels;
    final double maxScroll = position.maxScrollExtent;
    if (maxScroll <= 1) {
      return;
    }

    final double itemWidth = _itemWidth;
    final int maxIndex = _totalItems - 1;
    final int currentIndex =
        (currentOffset / itemWidth).round().clamp(0, maxIndex);

    if (_movingForward &&
        (currentOffset >= maxScroll - 2 || currentIndex >= maxIndex)) {
      _movingForward = false;
    } else if (!_movingForward && (currentOffset <= 2 || currentIndex <= 0)) {
      _movingForward = true;
    }

    final int nextIndex = (_movingForward ? currentIndex + 1 : currentIndex - 1)
        .clamp(0, maxIndex);
    final double targetOffset = (nextIndex * itemWidth).clamp(0.0, maxScroll);

    _isAutoScrolling = true;

    try {
      await _scrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    } finally {
      _isAutoScrolling = false;
    }
  }

  void _moveCarousel1() {
    if (!mounted || !_scrollController.hasClients || _totalItems <= 1) {
      return;
    }

    final double cardWidth = MediaQuery.sizeOf(context).width * 0.75;

    const double spacing = 15;

    final double moveAmount = cardWidth + spacing;

    final double maxScroll = _scrollController.position.maxScrollExtent;

    double currentOffset = _scrollController.offset;

    if (_movingForward) {
      if (currentOffset < maxScroll - 2) {
        double nextOffset = currentOffset + moveAmount;

        if (nextOffset > maxScroll) {
          nextOffset = maxScroll;
        }

        _scrollController.animateTo(
          nextOffset,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      } else {
        _movingForward = false;

        _scrollController.animateTo(
          (currentOffset - moveAmount).clamp(0.0, maxScroll),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    } else {
      if (currentOffset > 2) {
        double nextOffset = currentOffset - moveAmount;

        if (nextOffset < 0) {
          nextOffset = 0;
        }

        _scrollController.animateTo(
          nextOffset,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      } else {
        _movingForward = true;

        _scrollController.animateTo(
          moveAmount.clamp(0.0, maxScroll),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  Future<void> _openAdvertisement(
    AdvertisementRecord advertisement,
  ) async {
    final String link = advertisement.aditionalLink.trim();

    if (link.isEmpty) {
      return;
    }

    // ----------------------------------------------------------
    // EXTERNAL WEBSITE
    // Example:
    // https://google.com
    // ----------------------------------------------------------

    if (link.startsWith('http://') || link.startsWith('https://')) {
      final Uri? uri = Uri.tryParse(link);

      if (uri != null) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      }

      return;
    }

    try {
      context.pushNamed(link);
    } catch (e) {
      debugPrint(
        'Unable to open advertisement route: $link',
      );
    }
  }

  void _snapToNearestCard() {
    if (!mounted || !_scrollController.hasClients) {
      return;
    }

    final double cardWidth = MediaQuery.sizeOf(context).width * 0.75;

    const double spacing = 15.0;

    final double itemWidth = cardWidth + spacing;

    final double currentOffset = _scrollController.offset;

    int nearestIndex = (currentOffset / itemWidth).round();

    final int maxIndex = _totalItems - 1;

    nearestIndex = nearestIndex.clamp(
      0,
      maxIndex,
    );

    final double targetOffset = nearestIndex * itemWidth;

    final double maxScroll = _scrollController.position.maxScrollExtent;

    final double finalOffset = targetOffset.clamp(0.0, maxScroll);

    _scrollController.animateTo(
      finalOffset,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  Future<void> _snapToCard() async {
    if (!mounted ||
        !_scrollController.hasClients ||
        _isAutoScrolling ||
        _isSnapping) {
      return;
    }

    final double itemWidth = _itemWidth;
    final double offset = _scrollController.offset;
    final double maxScroll = _scrollController.position.maxScrollExtent;
    final int maxIndex = _totalItems - 1;

    int index = (offset / itemWidth).round().clamp(0, maxIndex);
    double targetOffset = (index * itemWidth).clamp(0.0, maxScroll);

    // Update direction if user manually scrolled to the start or end
    if (offset >= maxScroll - 2 || index >= maxIndex) {
      _movingForward = false;
    } else if (offset <= 2 || index <= 0) {
      _movingForward = true;
    }

    // Prevent re-triggering if already at target position (stops recursive loop)
    if ((offset - targetOffset).abs() <= 1.0) {
      _startAutoScroll();
      return;
    }

    _isSnapping = true;
    try {
      await _scrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    } catch (_) {
    } finally {
      if (mounted) {
        _isSnapping = false;
        _startAutoScroll();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_totalItems == 0) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.depth != 0) {
                    return false;
                  }

                  if (notification is ScrollStartNotification) {
                    if (notification.dragDetails != null) {
                      _timer?.cancel();
                    }
                  } else if (notification is ScrollUpdateNotification) {
                    if (_scrollController.hasClients && _totalItems > 0) {
                      final int newIndex =
                          (_scrollController.offset / _itemWidth)
                              .round()
                              .clamp(0, _totalItems - 1);
                      if (newIndex != _currentIndex && mounted) {
                        setState(() {
                          _currentIndex = newIndex;
                        });
                      }
                    }
                  } else if (notification is ScrollEndNotification) {
                    if (!_isAutoScrolling && !_isSnapping) {
                      _snapToCard();
                    } else if (!_isAutoScrolling) {
                      _startAutoScroll();
                    }
                  }

                  return false;
                },
                child: ListView.builder(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(
                    left: 0,
                    right: 0,
                  ),
                  itemCount: _totalItems,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return _buildYesGurlClubCard(context);
                    }

                    final int advertisementIndex = index - 1;
                    final ads = widget.advertisements ?? [];

                    if (advertisementIndex >= ads.length) {
                      return const SizedBox.shrink();
                    }

                    return _buildAdvertisementCard(
                      context,
                      ads[advertisementIndex],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_totalItems, (i) {
                      final bool isActive = i == _currentIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 5),
                        width: isActive ? 16.0 : 6.0,
                        height: 6.0,
                        decoration: BoxDecoration(
                          color: isActive
                              ? FlutterFlowTheme.of(context).accent4
                              : FlutterFlowTheme.of(context).secondary,
                          borderRadius: BorderRadius.circular(3.0),
                        ),
                      );
                    }),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      context.pushNamed(ProfileSettingsReportWidget.routeName);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: FlutterFlowTheme.of(context).accent4,
                          size: 15.0,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'app issue? tell us',
                          style: FlutterFlowTheme.of(context)
                              .bodySmall
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .bodySmallFamily,
                                color: FlutterFlowTheme.of(context).accent4,
                                fontSize: 12.0,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .bodySmallIsCustom,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openYesGurlClub() async {
    if (valueOrDefault<bool>(
            currentUserDocument?.isSubscriptionActive, false) ||
        revenue_cat.hasActiveSubscription) {
      context.goNamed(BabesClubWidget.routeName);
    } else {
      await actions.syncUserSubscriptionAndClubStatus();
      if (!mounted) return;
      if (valueOrDefault<bool>(
              currentUserDocument?.isSubscriptionActive, false) ||
          revenue_cat.hasActiveSubscription) {
        context.goNamed(BabesClubWidget.routeName);
      } else {
        context.pushNamed(JoinClubWidget.routeName);
      }
    }
  }

  Widget _buildYesGurlClubCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        right: 15,
        top: 5,
        bottom: 5,
      ),
      child: Container(
        width: _cardWidth,
        decoration: BoxDecoration(
          color: const Color(0xFFFCF0F2),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'yes gurl club',
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).titleMediumFamily,
                          color: FlutterFlowTheme.of(context).primaryText,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.0,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).titleMediumIsCustom,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Builder(
                    builder: (context) {
                      final monthlyPackage =
                          revenue_cat.offerings?.current?.monthly;
                      final clubPrice = monthlyPackage != null
                          ? valueOrDefault<String>(
                              revenue_cat.pricePerMonthString(monthlyPackage),
                              '£2.99',
                            )
                          : '£2.99';
                      return Text(
                        'try it for $clubPrice',
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              fontFamily:
                                  FlutterFlowTheme.of(context).bodyLargeFamily,
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .bodyLargeIsCustom,
                            ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FFButtonWidget(
              onPressed: _openYesGurlClub,
              text: 'take a look',
              options: FFButtonOptions(
                height: 40.0,
                padding:
                    const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                iconPadding:
                    const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: FlutterFlowTheme.of(context).primaryText,
                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                      fontFamily: FlutterFlowTheme.of(context).titleSmallFamily,
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      fontSize: 14.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).titleSmallIsCustom,
                    ),
                elevation: 0.0,
                borderRadius: BorderRadius.circular(40.0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStaticCard1(
    BuildContext context,
    int index,
  ) {
    switch (index) {
      // ========================================================
      // CARD 1
      // ========================================================

      case 0:
        return Padding(
          padding: const EdgeInsets.only(
            right: 15,
            top: 5,
            bottom: 5,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () async {
              context.pushNamed(
                ProfileSettingsReportWidget.routeName,
              );
            },
            child: Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondary,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsetsDirectional.fromSTEB(
                15,
                20,
                12,
                20,
              ),
              child: Center(
                child: Text(
                  'experiencing an issue? report it here and we\'ll take care of it',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).headlineSmallFamily,
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontWeight: FontWeight.w500,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).headlineSmallIsCustom,
                      ),
                ),
              ),
            ),
          ),
        );

      // ========================================================
      // CARD 2
      // ========================================================

      case 1:
        return Padding(
          padding: const EdgeInsets.only(
            right: 15,
            top: 5,
            bottom: 5,
          ),
          child: Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).tertiary,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(
              15,
              20,
              12,
              20,
            ),
            child: Center(
              child: Text(
                'you will see three new women a day',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily:
                          FlutterFlowTheme.of(context).headlineSmallFamily,
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontWeight: FontWeight.w500,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).headlineSmallIsCustom,
                    ),
              ),
            ),
          ),
        );

      // ========================================================
      // CARD 3
      // ========================================================

      case 2:
        return Padding(
          padding: const EdgeInsets.only(
            right: 15,
            top: 5,
            bottom: 5,
          ),
          child: Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondary,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(
              15,
              20,
              12,
              20,
            ),
            child: Center(
              child: Text(
                'you are most likely to get on with compatible and possible types',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily:
                          FlutterFlowTheme.of(context).headlineSmallFamily,
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontWeight: FontWeight.w500,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).headlineSmallIsCustom,
                    ),
              ),
            ),
          ),
        );

      // ========================================================
      // CARD 4
      // ========================================================

      case 3:
        return Padding(
          padding: const EdgeInsets.only(
            right: 15,
            top: 5,
            bottom: 5,
          ),
          child: Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).tertiary,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(
              15,
              20,
              12,
              20,
            ),
            child: Center(
              child: Text(
                'if you see someone you want to connect with, act today',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily:
                          FlutterFlowTheme.of(context).headlineSmallFamily,
                      color: FlutterFlowTheme.of(context).primaryText,
                      fontWeight: FontWeight.w500,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).headlineSmallIsCustom,
                    ),
              ),
            ),
          ),
        );

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildAdvertisementCard(
    BuildContext context,
    AdvertisementRecord advertisement,
  ) {
    final bool hasImage = advertisement.isImage;
    final String imagePath = advertisement.image;
    final String subheading = advertisement.subheading.trim();
    final String message = advertisement.message.trim();
    final String buttonName = advertisement.buttonName.trim();
    final bool isSponsored = advertisement.sponsored;
    final String brandName = advertisement.brandName.trim();
    final String sponsoredLabel =
        brandName.isNotEmpty ? 'sponsored · $brandName' : 'sponsored';
    final Color bgColor = advertisement.color ?? const Color(0xFFEDF4FA);
    final bool isDarkBg =
        (hasImage && imagePath.isNotEmpty) || bgColor.computeLuminance() < 0.45;
    final Color sponsoredColor = isDarkBg
        ? Colors.white.withValues(alpha: 0.85)
        : const Color(0xFF2C4A6E);
    final Color titleColor =
        isDarkBg ? Colors.white : FlutterFlowTheme.of(context).primaryText;
    final Color bodyColor = isDarkBg
        ? Colors.white.withValues(alpha: 0.9)
        : FlutterFlowTheme.of(context).secondaryText;

    return Padding(
      padding: const EdgeInsets.only(
        right: 15,
        top: 5,
        bottom: 5,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          _openAdvertisement(advertisement);
        },
        child: Container(
          width: _cardWidth,
          decoration: BoxDecoration(
            color: hasImage ? Colors.transparent : bgColor,
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              if (hasImage && imagePath.isNotEmpty) ...[
                Positioned.fill(
                  child: ImageView(
                    width: double.infinity,
                    height: double.infinity,
                    imagePath: advertisement.image,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.35),
                  ),
                ),
              ],
              Positioned.fill(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isSponsored) ...[
                              Text(
                                sponsoredLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .labelSmallFamily,
                                      color: sponsoredColor,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .labelSmallIsCustom,
                                    ),
                              ),
                              const SizedBox(height: 2),
                            ],
                            if (subheading.isNotEmpty) ...[
                              Text(
                                subheading,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .titleMediumFamily,
                                      color: titleColor,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .titleMediumIsCustom,
                                    ),
                              ),
                              const SizedBox(height: 2),
                            ],
                            if (message.isNotEmpty)
                              Text(
                                message,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .bodyMediumFamily,
                                      color: bodyColor,
                                      fontSize: 13.5,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .bodyMediumIsCustom,
                                    ),
                              ),
                          ],
                        ),
                      ),
                      if (buttonName.isNotEmpty) ...[
                        const SizedBox(width: 12),
                        FFButtonWidget(
                          onPressed: () {
                            _openAdvertisement(advertisement);
                          },
                          text: buttonName,
                          options: FFButtonOptions(
                            height: 40.0,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).primaryText,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .titleSmallFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .titleSmallIsCustom,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(40.0),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdvertisementMessage(
    BuildContext context,
    String message,
  ) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: FlutterFlowTheme.of(context).headlineSmall.override(
                fontFamily: FlutterFlowTheme.of(context).headlineSmallFamily,
                color: FlutterFlowTheme.of(context).primaryText,
                fontWeight: FontWeight.w500,
                useGoogleFonts:
                    !FlutterFlowTheme.of(context).headlineSmallIsCustom,
              ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _isAutoScrolling = false;
    _isSnapping = false;
    _scrollController.dispose();
    super.dispose();
  }
}
