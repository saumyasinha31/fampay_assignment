import 'package:fampay_assignment/utils/card_type_enum.dart';
import 'package:flutter/widgets.dart';
import '../../models/card_group_api_response.dart';
import 'hc1_widget.dart';
import 'hc3_widget.dart';
import 'hc5_widget.dart';
import 'hc6_widget.dart';
import 'hc9_widget.dart';

class DynamicCardTypeHandler {
  static Widget buildGroup(HcGroup group) {
    final type = CardDesignTypeX.fromString(group.designType);

    switch (type) {
      case CardDesignType.hc3:
        return HC3Widget(group: group);
      case CardDesignType.hc6:
        return HC6Widget(group: group);
      case CardDesignType.hc5:
        return HC5Widget(group: group);
      case CardDesignType.hc9:
        return HC9Widget(group: group);
      case CardDesignType.hc1:
        return HC1Widget(group: group);
      case null:
        return const SizedBox.shrink();
    }
  }
}
