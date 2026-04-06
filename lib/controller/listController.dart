import 'dart:ui';

import 'package:get/get.dart';
import 'package:lilac_assignment/model/movieslist_model.dart';
import 'package:lilac_assignment/service/listService.dart';

class ListController extends GetxController{

  var isLoading = false.obs;

  Movies? movies;
  var filteredMovies;

  void fetchMovies()async{
    try{
      isLoading.value = true;
      final data = await MoviesService().fetchMovies();
      movies = data;
      filteredMovies.value = movies;
    }catch(e){
      throw Exception('Failed');
    }finally{
      isLoading.value = false;
    }
  }

  void searchMovies(String query){
    if(query.isEmpty){
      filteredMovies.assignAll(movies);
    }else{
      filteredMovies.map((e)=> e.title!.toLowerCase().contains(query.toLowerCase()));
    }
  }

}