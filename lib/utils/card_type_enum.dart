enum CardDesignType { hc1, hc3, hc5, hc6, hc9 }

extension CardDesignTypeX on CardDesignType {
  static CardDesignType? fromString(String value) {
    switch (value.toUpperCase()) {
      case "HC1":
        return CardDesignType.hc1;
      case "HC3":
        return CardDesignType.hc3;
      case "HC5":
        return CardDesignType.hc5;
      case "HC6":
        return CardDesignType.hc6;
      case "HC9":
        return CardDesignType.hc9;
      default:
        return null;
    }
  }
}
