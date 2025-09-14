
import 'package:fampay_assignment/models/card_group_api_response.dart';
import 'package:fampay_assignment/utils/color_parser.dart';
import 'package:fampay_assignment/utils/formatted_tittle_renderer.dart';
import 'package:fampay_assignment/utils/card_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HC6Widget extends StatelessWidget {
  final HcGroup group;
  const HC6Widget({required this.group});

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

        return Column(
          children: visibleCards.map((card) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: card.bgColor != null 
                    ? parseColor(card.bgColor) 
                    : Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: ListTile(
                leading: card.icon != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(4), // small rounded corners
                  child: Image.network(
                    card.icon!.imageUrl,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                )
                    : card.bgImage != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(
                    card.bgImage!.imageUrl,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                )
                    : const Icon(Icons.account_box_rounded, size: 32),

                title: buildFormattedText(
                  card.formattedTitle,
                  fallbackText: card.title,
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  if (card.url != null) {
                    launchUrl(Uri.parse(card.url!));
                  }
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
