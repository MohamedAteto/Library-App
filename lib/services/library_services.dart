import 'package:dio/dio.dart';
import 'package:library_app/models/library_model.dart';

class LibraryServices {
  static Dio dio = Dio();

  static Future<LibraryListModel> getBooks() async {
    try {
      final Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );

      return LibraryListModel.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception("Field With Fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }

  static Future<LibraryListModel> getBookByName() async {
    try {
      final Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname={title}",
      );

      return LibraryListModel.fromJson(response.data);
    } on DioException catch (DioExceptionError) {
      throw Exception("Field With Fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }
}
