import 'package:fampay_assignment/models/card_group_api_response.dart';
import 'package:fampay_assignment/utils/color_parser.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Widget buildFormattedText(Formatted? formatted, {String? fallbackText}) {
  if (formatted == null || formatted.text.isEmpty) {
    return Text(
      fallbackText ?? "",
      style: const TextStyle(fontSize: 14, color: Colors.black),
    );
  }

  for (int i = 0; i < formatted.entities.length; i++) {
    final entity = formatted.entities[i];
  }

  final text = formatted.text;
  final spans = <InlineSpan>[];

  if (text.contains('{}')) {
    int entityIndex = 0;
    int currentIndex = 0;

    while (currentIndex < text.length) {
      final placeholderIndex = text.indexOf('{}', currentIndex);

      if (placeholderIndex == -1) {
        if (currentIndex < text.length) {
          final remainingText = text.substring(currentIndex);
          if (remainingText.isNotEmpty) {
            spans.add(TextSpan(
              text: remainingText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ));
          }
        }
        break;
      }

      if (placeholderIndex > currentIndex) {
        final beforeText = text.substring(currentIndex, placeholderIndex);
        spans.add(TextSpan(
          text: beforeText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w700,
          ),
        ));
        spans.add(const TextSpan(text: '\n\n'));
      }

      if (entityIndex < formatted.entities.length) {
        final entity = formatted.entities[entityIndex];

        if (entity.text != null && entity.text!.isNotEmpty) {
          final textSpan = TextSpan(
            text: entity.text,
            style: TextStyle(
              color: parseColor(entity.color) ?? Colors.black,
              fontSize: entity.fontSize?.toDouble() ?? 14,
              fontFamily: entity.fontFamily,
              decoration: entity.fontStyle == "underline"
                  ? TextDecoration.underline
                  : TextDecoration.none,
              fontStyle: entity.fontStyle == "italic"
                  ? FontStyle.italic
                  : FontStyle.normal,
              fontWeight: entity.fontFamily?.toLowerCase().contains("bold") == true
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
            recognizer: entity.url != null && entity.url!.isNotEmpty
                ? (TapGestureRecognizer()
              ..onTap = () async {
                try {
                  final uri = Uri.parse(entity.url!);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri);
                  }
                } catch (e) {
                  debugPrint('Error launching URL: $e');
                }
              })
                : null,
          );
          spans.add(textSpan);
        } else {
          debugPrint("Entity text is null or empty: ${entity.text}");
        }
        entityIndex++;
      }
      currentIndex = placeholderIndex + 2; // move past the {}
    }
  } else {
    // if No placeholders are found: check if we have entities to display
    if (formatted.entities.isNotEmpty) {
      if (text.trim().isNotEmpty) {
        spans.add(TextSpan(
          text: text,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.normal,
          ),
        ));
      }

      // add all entities
      for (final entity in formatted.entities) {
        if (entity.text != null && entity.text!.isNotEmpty && entity.text != 'null') {
          final textSpan = TextSpan(
            text: entity.text,
            style: TextStyle(
              color: parseColor(entity.color) ?? Colors.black,
              fontSize: entity.fontSize?.toDouble() ?? 14,
              fontFamily: entity.fontFamily,
              decoration: entity.fontStyle == "underline"
                  ? TextDecoration.underline
                  : TextDecoration.none,
              fontStyle: entity.fontStyle == "italic"
                  ? FontStyle.italic
                  : FontStyle.normal,
              fontWeight: entity.fontFamily?.toLowerCase().contains("bold") == true
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
            recognizer: entity.url != null && entity.url!.isNotEmpty && entity.url != 'null'
                ? (TapGestureRecognizer()
              ..onTap = () async {
                try {
                  final uri = Uri.parse(entity.url!);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri);
                  }
                } catch (e) {
                  debugPrint('Error launching URL: $e');
                }
              })
                : null,
          );
          spans.add(textSpan);
        }
      }
    } else {
      // No entities and no placeholders - just display the text
      spans.add(TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.normal,
        ),
      ));
    }
  }

  // if no spans were added, fall back to the fallback text
  if (spans.isEmpty) {
    return Text(
      fallbackText ?? "",
      style: const TextStyle(fontSize: 14, color: Colors.black),
    );
  }

  return RichText(
    textAlign: formatted.align == "center"
        ? TextAlign.center
        : formatted.align == "right"
        ? TextAlign.right
        : TextAlign.left,
    text: TextSpan(children: spans),
  );
}
