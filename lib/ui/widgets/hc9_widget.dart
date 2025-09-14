import 'package:fampay_assignment/models/card_group_api_response.dart';
import 'package:fampay_assignment/utils/color_parser.dart';
import 'package:fampay_assignment/utils/card_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HC9Widget extends StatelessWidget {
  final HcGroup group;
  const HC9Widget({required this.group});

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

        return Container(
          height: (group.height ?? 180).toDouble(),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: visibleCards.length,
            itemBuilder: (context, index) {
              final card = visibleCards[index];
              return GestureDetector(
                onTap: () {
                  if (card.url != null) {
                    launchUrl(Uri.parse(card.url!));
                  }
                },
                child: Container(
                  width: card.bgImage != null 
                      ? (group.height ?? 180).toDouble() * card.bgImage!.aspectRatio
                      : 140,
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: card.bgGradient != null
                        ? LinearGradient(
                            colors: card.bgGradient!.colors
                                .map((e) => parseColor(e) ?? Colors.transparent)
                                .toList(),
                            begin:Alignment.bottomRight,
                            end: Alignment.topLeft,
                          )
                        : null,
                    color: card.bgColor != null 
                        ? parseColor(card.bgColor) 
                        : null,
                    borderRadius: BorderRadius.circular(12),
                    image: card.bgImage != null
                        ? DecorationImage(
                            image: NetworkImage(card.bgImage!.imageUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
