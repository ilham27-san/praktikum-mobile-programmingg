class Film {
  final String title;
  final String description;
  final String director;
  final String releaseDate;
  final String image;

  Film({
    required this.title,
    required this.description,
    required this.director,
    required this.releaseDate,
    required this.image,
  });

  factory Film.fromJson(Map<String, dynamic> json) {
    return Film(
      title: json['title'],
      description: json['description'],
      director: json['director'],
      releaseDate: json['release_date'],
      image: json['image'],
    );
  }
}
