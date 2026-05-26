

import 'package:classwork_5/models/author_model.dart';
import 'package:classwork_5/models/book_model.dart';
import 'package:classwork_5/state/book_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bookProvider = NotifierProvider<BookViewmodel, BookState>((){
  return BookViewmodel();
});

class BookViewmodel extends Notifier<BookState>{
  final List<AuthorModel> author =[
    AuthorModel( auhtorName: 'Ben White', authorName: ''),
    AuthorModel(auhtorName: 'Declan Rice', authorName: ''),
    AuthorModel(auhtorName: 'Jude Bellingham', authorName: ''),
    AuthorModel(auhtorName: 'Pedri', authorName: ''),
  ];

  @override
  BookState build(){
    return BookState.initial();
  }

  Future<void> addBook(BookModel book) async{
    state = state.copyWith(isLoading: true);

    await Future.delayed(const Duration(seconds: 1));

    final updatedBooks = [...state.books, book];

    state = state.copyWith(isLoading: false, books: updatedBooks);
  }

  void removeBook(int index){
    final updatedBooks = List<BookModel>.from(state.books)..remove(index);

    state = state.copyWith(books: updatedBooks);
  }

  void clearBooks(){
    state = state.copyWith(books: []);
  }
}