import 'dart:convert';

import 'package:http/http.dart' as http;

class BeautyQuote {
  final String quote;
  final String author;

  const BeautyQuote({
    required this.quote,
    required this.author,
  });

  factory BeautyQuote.fromJson(Map<String, dynamic> json) {
    return BeautyQuote(
      quote: json['quote'] ?? '',
      author: json['author'] ?? 'Unknown',
    );
  }
}

// Service untuk mengambil inspirasi kecantikan dari REST API.
class BeautyApiService {
  static const String _url = 'https://dummyjson.com/quotes/random';

  Future<BeautyQuote> fetchQuote() async {
    final response =
        await http.get(Uri.parse(_url)).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return BeautyQuote.fromJson(data);
    } else {
      throw Exception('Gagal mengambil data dari REST API');
    }
  }
}
