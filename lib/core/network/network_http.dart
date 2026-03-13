import 'package:http/http.dart' as http;
import 'package:super_app/app.dart';

final genHeaders = {
  'Accept': 'application/json',
  'lang': App.lang.id.toString(),
};

class NetworkHttp {
  final Map<String, String>? headers;
  final Map<String, String>? map;
  final Map<String, String>? params;
  final String? image;
  final List<Map<String, dynamic>>? images;
  final String api;
  final bool isAuth;

  NetworkHttp({
    this.headers,
    required this.api,
    this.map,
    this.image,
    this.images,
    this.params,
    this.isAuth = false,
  });

  Map<String, String> get _baseHeaders {
    final h = {
      'Accept': 'application/json',
      'lang': App.lang.id.toString(), // يجيب اللغة الحالية كل مرة
    };

    if (isAuth) {
      h['Authorization'] =
          'Bearer ${App.userModel.token ?? App.userModelContainer.token}';
    }
    if (headers != null) {
      h.addAll(headers!);
    }
    return h;
  }

  Future<String> getData() async {

    final url = Uri.parse(api).replace(queryParameters: params);
    final res = await http.get(url, headers: _baseHeaders);
    if (res.statusCode == 200) return res.body;
    throw res.body;
  }

  Future<String> postData() async {
    final url = Uri.parse(api).replace(queryParameters: params);
    final res = await http.post(url, headers: _baseHeaders);

    if (res.statusCode == 200 || res.statusCode == 201) return res.body;
    throw res.body;
  }

  Future<String> postMultiData() async {
    final url = Uri.parse(api).replace(queryParameters: params);

    final req = http.MultipartRequest('POST', url);
    req.headers.addAll(_baseHeaders);

    if (map != null) {
      req.fields.addAll(map!);
    }
    if (image != null) {
      req.files.add(await http.MultipartFile.fromPath('image', image!));
    }

    if (images != null) {
      for (int i = 0; i < images!.length; i++) {
        req.files.add(await http.MultipartFile.fromPath(
            images![i]['key']!, images![i]['url']!.path));
      }
    }

    final stream = await req.send();
    final res = await http.Response.fromStream(stream);
    if (res.statusCode == 200 ||  res.statusCode == 201) return res.body;
    throw res.body;
  }
}