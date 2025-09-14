import 'package:fampay_assignment/models/card_group_api_response.dart';
import 'package:fampay_assignment/utils/color_parser.dart';
import 'package:fampay_assignment/utils/formatted_tittle_renderer.dart';
import 'package:fampay_assignment/utils/card_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class HC3Widget extends StatefulWidget {
  final HcGroup group;

  const HC3Widget({required this.group});

  @override
  State<HC3Widget> createState() => _HC3WidgetState();
}

class _HC3WidgetState extends State<HC3Widget> with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  bool _isSlid = false;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0.25, 0),
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  void _handleLongPress() {
    setState(() {
      _isSlid = !_isSlid;
      if (_isSlid) {
        _slideController.forward();
      } else {
        _slideController.reverse();
      }
    });
  }

  void _dismissCard(int cardId) async {
    await CardStorageService.dismissCard(cardId);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Card dismissed')));
    }
  }

  void _remindCardLater(int cardId) async {
    await CardStorageService.remindCardLater(cardId);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Card reminded for later')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: CardStorageService.shouldShowCard(widget.group.cards.first.id),
      builder: (context, snapshot) {
        if (snapshot.data == false) {
          return const SizedBox.shrink(); // Don't show dismissed cards
        }

        if (widget.group.isScrollable && widget.group.cards.length > 1) {
          return _buildScrollableCards();
        } else {
          return _buildSingleCard(widget.group.cards.first);
        }
      },
    );
  }

  Widget _buildScrollableCards() {
    double cardHeight = 200;
    if (widget.group.cards.isNotEmpty &&
        widget.group.cards.first.bgImage != null &&
        widget.group.cards.first.bgImage!.aspectRatio != null) {
      final screenWidth = MediaQuery.of(context).size.width;
      final cardWidth = screenWidth * 0.8;
      cardHeight = cardWidth / widget.group.cards.first.bgImage!.aspectRatio!;
    }

    return SizedBox(
      height: cardHeight + 16,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.group.cards.length,
        itemBuilder: (context, index) {
          return Container(
            width: MediaQuery.of(context).size.width * 0.8,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: _buildSingleCard(widget.group.cards[index]),
          );
        },
      ),
    );
  }

  Widget _buildSingleCard(CardData card) {
    double cardHeight = 200;
    if (card.bgImage != null && card.bgImage!.aspectRatio != null) {
      final screenWidth = MediaQuery.of(context).size.width;
      final availableWidth = screenWidth - 24; // Account for margins
      cardHeight = availableWidth / card.bgImage!.aspectRatio!;
    }

    return Stack(
      children: [
        if (_isSlid)
          Positioned(
            left: 16,
            top: 12,
            bottom: 12,
            child: Container(
              width: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(2, 0),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      _remindCardLater(card.id);
                      _handleLongPress();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F6F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            'assets/svg/remind.svg',
                            width: 20,
                            height: 20,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Remind\nlater',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      _dismissCard(card.id);
                      _handleLongPress();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F6F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            'assets/svg/dismiss.svg',
                            width: 20,
                            height: 20,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Dismiss\nnow',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        SlideTransition(
          position: _slideAnimation,
          child: GestureDetector(
            onLongPress: _handleLongPress,
            onTap: () {
              if (card.url != null) {
                launchUrl(Uri.parse(card.url!));
              }
            },
            child: Container(
              width: double.infinity,
              height: cardHeight,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              // Increased padding
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image:
                    card.bgImage != null
                        ? DecorationImage(
                          image: NetworkImage(card.bgImage!.imageUrl),
                          fit: BoxFit.cover,
                        )
                        : null,
                color:
                    card.bgColor != null
                        ? parseColor(card.bgColor)
                        : Colors.grey[300],
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient:
                      card.bgGradient != null
                          ? LinearGradient(
                            colors:
                                card.bgGradient!.colors
                                    .map(
                                      (e) =>
                                          parseColor(e) ?? Colors.transparent,
                                    )
                                    .toList(),
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                          : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(height: 160),
                    Expanded(
                      child: buildFormattedText(
                        card.formattedTitle,
                        fallbackText: card.title,
                      ),
                    ),
                    if (card.cta != null && card.cta!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: ElevatedButton(
                          onPressed: () {
                            if (card.cta![0].url != null) {
                              launchUrl(Uri.parse(card.cta![0].url!));
                            } else if (card.url != null) {
                              launchUrl(Uri.parse(card.url!));
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                parseColor(card.cta![0].bgColor) ??
                                Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            card.cta![0].text,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
