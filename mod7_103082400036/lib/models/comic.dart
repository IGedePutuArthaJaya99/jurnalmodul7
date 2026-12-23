class Comic {
  final String title;
  final String description;
  final String category;

  const Comic({
    required this.title,
    required this.description,
    required this.category,
  });
}

const List<String> comicCategories = ['Manga', 'Action', 'Fantasy'];