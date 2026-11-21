enum Category {
  food('Սնունդ', '🍔'),
  transport('Տրանսպորտ', '🚌'),
  entertainment('Զվարճանք', '🎮'),
  other('Այլ', '📦');

  final String title;
  final String emoji;

  const Category(this.title, this.emoji);
}
