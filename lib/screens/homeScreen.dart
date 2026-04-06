import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lilac_assignment/controller/listController.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  var selectedIndex;

  late PagingController pageController;
  final controller = Get.put(ListController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.withOpacity(0.6),
      body: Obx((){
        if(controller.isLoading.value){
          return Center(
            child: CircularProgressIndicator(),
          );
        }if(controller.filteredMovies.isEmpty){
          return Center(child: Text('No Data Found '),);
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(onChanged: (value){
                controller.searchMovies(value);
              },decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                  prefixIcon: Icon(Icons.search,color: Colors.grey,),hintText: 'Search Movie',hintStyle: TextStyle(color: Colors.grey)),),

              SizedBox(height: 40,),
              CircleAvatar(
                backgroundColor: Colors.grey.withOpacity(0.5),
                child: Icon(Icons.play_arrow,color: Colors.grey.shade800,),

              ),
              SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                container('Drama'),
                  container('12+'),
                  container('Drama')
                ],
              ),
              SizedBox(height: 20,),
              // PagingListener(
              //     controller: pageController, builder: (context,state,nextPage){
              //       return PagedGridView(
              //           state: state,
              //           fetchNextPage: fetchNextPage,
              //           builderDelegate: builderDelegate,
              //           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 10));
              //
              // })
            ],
          ),

        );
      }),bottomNavigationBar: BottomNavigationBar(
      backgroundColor: Colors.black.withOpacity(0.2),
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Colors.red,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined),label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search),label: 'Find'),
          BottomNavigationBarItem(icon: Icon(Icons.save),label: 'Saved'),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile')

    ]),
    );
  }
}
Widget container(String title){
  return Container(
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: Colors.grey.withOpacity(0.3)),
    child: Text(title,style: TextStyle(color: Colors.white),),
  );
}
