enum PricingConfidence { low, medium, high }

extension PricingConfidenceLabel on PricingConfidence {
  String get label => switch (this) {
        PricingConfidence.low => 'Low Confidence',
        PricingConfidence.medium => 'Medium Confidence',
        PricingConfidence.high => 'High Confidence',
      };
}
