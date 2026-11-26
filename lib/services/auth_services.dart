import 'package:dio/dio.dart';
import 'package:library_app/models/auth_model.dart';

class AuthServices {
  static Dio dio = Dio();

  static Future<AuthModel> SignUp({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      if (response.statusCode == 200) {
        return AuthModel.fromJson(response.data);
      } else {
        throw Exception("Field with Fetching Data");
      }
    } on DioException catch (DioExceptionError) {
      throw Exception("Feild with fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }

  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {"email": email, "password": password},
      );

      if (response.statusCode == 200) {
        return AuthModel.fromJson(response.data);
      } else {
        throw Exception("Field with Fetching Data");
      }
    } on DioException catch (DioExceptionError) {
      throw Exception("Feild with fetching data");
    } catch (AnotherError) {
      throw Exception(AnotherError.toString());
    }
  }
}
