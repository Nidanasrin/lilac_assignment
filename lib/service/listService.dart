import 'dart:convert';
import 'package:lilac_assignment/model/movieslist_model.dart';
import 'package:http/http.dart' as http;
class MoviesService{

  Future<Movies?>fetchMovies()async {
    final response = await http.get(
        Uri.parse('https://omdbapi.com/?apikey=eed6294&s=avengers&page=1'));
    try {
      if (response.statusCode == 200) {
        final Map<String,dynamic> json = jsonDecode(response.body);
        return Movies.fromJson(json);
      }
    }catch(e){
      throw Exception();
    }
  }
}