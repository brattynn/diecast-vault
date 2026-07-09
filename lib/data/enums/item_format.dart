enum ItemFormat { carded, loose }

extension ItemFormatLabel on ItemFormat {
  String get label => switch (this) {
        ItemFormat.carded => 'Carded',
        ItemFormat.loose => 'Loose',
      };
}
