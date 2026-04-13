import 'package:flutter/material.dart';
import 'package:news_app/core/di/injection.dart';
import 'package:news_app/core/features/home/presentation/view_model/cubit/home_cubit.dart';
import 'package:news_app/core/features/home/presentation/view_model/cubit/home_state.dart';
import 'package:news_app/core/constants/colors.dart';
import 'package:news_app/core/features/home/presentation/widgets/image_item_widget.dart';
import 'package:news_app/core/features/home/presentation/screens/details_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeCubit cubit;
  //List<Articles> articles = [];
  String error = '';
  @override
  void initState() {
    cubit = getIt<HomeCubit>();
    cubit.intent(GetNews(1));
    //cubit.getNews(); MVVM
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackBackground,
      appBar: AppBar(
        title: Text(
          'News App',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: whiteText,
          ),
        ),
        centerTitle: true,
        backgroundColor: blueBackground,
        toolbarHeight: 70,
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        bloc: cubit,
        builder: (context, state) {
          //loading
          if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
            //success
          }
          //success
          if (state is SuccsessState) {
            return ListView.builder(
              itemCount: state.listOfNews.length, // total 20 containers
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ImageItemWidget(
                    image: state.listOfNews[index].urlToImage == ''
                        ? dummyImage
                        : state.listOfNews[index].urlToImage, //?? dummyImage,
                    title: state.listOfNews[index].title,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(
                            image: state.listOfNews[index].urlToImage,
                            title: state.listOfNews[index].title,
                            content: state.listOfNews[index].description,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }

          //error
          if (state is ErrorState) {
            return Text(
              cubit.errorText,
              style: TextStyle(color: redText, fontSize: 30),
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}

String dummyImage = "https://pbs.twimg.com/media/E1X0UFwXEAMTJh4.jpg";
/**isLoading
          ? Center(child: const CircularProgressIndicator())
          : error.isNotEmpty
          ? Text(
              error,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: redText,
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: */



  // void getNewsData() async {
  //   setState(() {
  //     isLoading = true;
  //   });

  //   final result = await GetNewsWebServices.everything();

  //   switch (result) {
  //     case SuccsessAPI<NewsModel>():
  //       articles = result.data?.articles ?? [];
  //       error = '';
  //       break;

  //     case ErrorAPI<NewsModel>():
  //       error = result.messageError ?? '';
  //       articles = [];
  //       break;
  //   }
  //   log("Articles length: ${articles.length}");
  //   log("Error: $error");

  //   setState(() {
  //     isLoading = false;
  //   });
  // }