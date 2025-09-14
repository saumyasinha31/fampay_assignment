import 'package:fampay_assignment/models/card_group_api_response.dart';
import 'package:fampay_assignment/utils/color_parser.dart';
import 'package:fampay_assignment/utils/formatted_tittle_renderer.dart';
import 'package:fampay_assignment/utils/card_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HC5Widget extends StatelessWidget {
  final HcGroup group;
  const HC5Widget({required this.group});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Set<int>>(
      future: CardStorageService.getDismissedCards(),
      builder: (context, snapshot) {
        final dismissedCards = snapshot.data ?? <int>{};
        final visibleCards = group.cards.where((card) => !dismissedCards.contains(card.id)).toList();
        
        if (visibleCards.isEmpty) {
          return const SizedBox.shrink();
        }

        if (group.isScrollable && visibleCards.length > 1) {
          return SizedBox(
            width: group.isFullWidth ? double.infinity : null,// Slightly taller to accommodate margins
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: visibleCards.length,
              itemBuilder: (context, index) {
                return Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: _buildImageCard(visibleCards[index]),
                );
              },
            ),
          );
        } else {
          return Column(
            children: visibleCards.map((card) => _buildImageCard(card)).toList(),
          );
        }
      },
    );
  }

  Widget _buildImageCard(CardData card) {
    return GestureDetector(
      onTap: () {
        if (card.url != null) {
          launchUrl(Uri.parse(card.url!));
        }
      },
      child: AspectRatio(
        aspectRatio: card.bgImage?.aspectRatio ?? 2.406015,
        child: Container(
          height: group.height?.toDouble() ?? 200,
          width: double.infinity,
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: card.bgImage != null
                ? DecorationImage(
                    image: NetworkImage(card.bgImage!.imageUrl),
                    // fit: BoxFit.cover,
                  )
                : null,
            color: card.bgColor != null 
                ? parseColor(card.bgColor)
                : Colors.transparent.withOpacity(0.01),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: card.bgGradient != null
                  ? LinearGradient(
                      colors: card.bgGradient!.colors
                          .map((e) => parseColor(e) ?? Colors.transparent)
                          .toList(),
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (card.formattedTitle != null || card.title != null)
                  buildFormattedText(
                    card.formattedTitle,
                    fallbackText: card.title,
                  ),
                if (card.formattedDescription != null || card.description != null)
                  const SizedBox(height: 8),
                if (card.formattedDescription != null || card.description != null)
                  buildFormattedText(
                    card.formattedDescription,
                    fallbackText: card.description,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}