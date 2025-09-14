import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/card_group_api_response.dart';
import '../../utils/color_parser.dart';
import '../../utils/formatted_tittle_renderer.dart';
import '../../utils/card_storage_service.dart';

class HC1Widget extends StatelessWidget {
  final HcGroup group;

  const HC1Widget({required this.group});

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

        if (group.isScrollable) {
          return SizedBox(
            height: (group.height ?? 120).toDouble(),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: visibleCards.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: _buildSmallCard(visibleCards[index]),
                );
              },
            ),
          );
        } else {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: visibleCards
                .map((card) => Expanded(
              child: _buildSmallCard(card),
            ))
                .toList(),
          );
        }
      },
    );
  }

  Widget _buildSmallCard(CardData card) {
    return GestureDetector(
      onTap: () {
        if (card.url != null) {
          launchUrl(Uri.parse(card.url!));
        }
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: card.bgColor != null
              ? parseColor(card.bgColor)
              : Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              if (card.icon != null)
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(card.icon!.imageUrl),
                )
              else if (card.bgImage != null)
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(card.bgImage!.imageUrl),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: buildFormattedText(
                        card.formattedTitle,
                        fallbackText: card.title,
                      ),
                    ),
                    if (card.formattedDescription != null || card.description != null)
                      const SizedBox(height: 4),
                    if (card.formattedDescription != null || card.description != null)
                      Flexible(
                        child: buildFormattedText(
                          card.formattedDescription,
                          fallbackText: card.description,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}