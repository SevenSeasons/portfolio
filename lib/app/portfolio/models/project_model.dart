class ProjectModel {
  final String title;
  final String language;
  final String author;
  final String imageAsset;

  ProjectModel({
    required this.title,
    required this.language,
    required this.author,
    required this.imageAsset,
  });

  // Optional: Add fromJson if you plan to fetch from API later
  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      title: json['title'] as String,
      language: json['language'] as String,
      author: json['author'] as String,
      imageAsset: json['imageAsset'] as String,
    );
  }

  // Optional: Add toJson for serialization
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'language': language,
      'author': author,
      'imageAsset': imageAsset,
    };
  }

  // Optional: Add copyWith for immutability patterns
  ProjectModel copyWith({
    String? title,
    String? language,
    String? author,
    String? imageAsset,
  }) {
    return ProjectModel(
      title: title ?? this.title,
      language: language ?? this.language,
      author: author ?? this.author,
      imageAsset: imageAsset ?? this.imageAsset,
    );
  }
}
