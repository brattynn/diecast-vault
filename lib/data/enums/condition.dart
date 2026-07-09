/// Physical condition of a vehicle, independent of carded/loose status.
/// Carded/loose is tracked separately via [ItemFormat].
enum Condition { mint, nearMint, good, fair, poor, damaged }

extension ConditionLabel on Condition {
  String get label => switch (this) {
        Condition.mint => 'Mint',
        Condition.nearMint => 'Near Mint',
        Condition.good => 'Good',
        Condition.fair => 'Fair',
        Condition.poor => 'Poor',
        Condition.damaged => 'Damaged',
      };
}
