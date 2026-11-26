import 'dart:core';

class LibraryModel {
  final int id;
  final String imageUrl;
  final num price;
  final String title;
  final String author;
  final String description;
  final num rate;

  LibraryModel({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });
}

class LibraryListModel {
  final List<LibraryModel> listOfBooks;

  LibraryListModel({required this.listOfBooks});

  factory LibraryListModel.fromJson(List<dynamic> json) {
    final temp = json
        .map<LibraryModel>(
          (item) => LibraryModel(
            id: item['id'],
            imageUrl: item['imageUrl'],
            price: item['price'],
            title: item['title'],
            author: item['author'],
            description: item['description'],
            rate: item['rate'],
          ),
        )
        .toList();

    return LibraryListModel(listOfBooks: temp);
  }
}
