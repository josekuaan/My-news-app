import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/features/news/data/bloc/news_cubit.dart';
import 'package:newsapp/features/news/data/models/news.dart';
import 'package:newsapp/utils/convert_time.dart';
import 'package:url_launcher/url_launcher.dart';

class ViewNewsScreen extends StatefulWidget {
  const ViewNewsScreen({super.key});

  @override
  State<ViewNewsScreen> createState() => _ViewNewsScreenState();
}

class _ViewNewsScreenState extends State<ViewNewsScreen> {
  late NewsCubit newsCubit;

  Future<void> _launchUrl(String url) async {
    try {
      if (url.isNotEmpty) {
        final Uri _url = Uri.parse(url);
        if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
          throw Exception('Could not launch $_url');
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void initState() {
    newsCubit = NewsCubit();
    newsCubit.getNews();

    super.initState();
  }
  Future refreshPage() async {
    newsCubit.getNews();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "News Flash",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: "SourceSanPro",
            color: Colors.white,
            // fontSize: 16,
          ),
        ),
        backgroundColor: Color(0xff001A6E),
      ),
      body: RefreshIndicator(
        onRefresh: refreshPage,
        child: BlocConsumer<NewsCubit, NewsState>(
          bloc: newsCubit,
          builder: (context, state) {
            if (state is NewsLoading) {
              return const Center(child: CircularProgressIndicator(),);
            } else if (state is NewsLoaded) {
              if(state.newsResponse.news!.isEmpty){
                return Center(
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xffFFF3ED),
                    child: Image.asset(
                      "assets/images/noteEmpty.svg",
                      height: 20,
                      color: Colors.black,
                      width: 20,
                    ),
                  ),
                );
              }
              return ListView.builder(
                  itemCount: state.newsResponse.news!.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemBuilder: (context, i) {
                    List<News> news = state.newsResponse.news!;

                    return CustomeListTile(news, i, context);
                  });
            } else if (state is NewsError) {
              return Center(
                child: Text(state.error),
              );
            }
            return Container();
          },
          listener: (BuildContext context, state) {},
        ),
      ),
    );
  }

  Widget CustomeListTile(List<News> news, int i, BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            news[i].image != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.network(news[i].image!,
                        width: 90, // Set the width of the image
                        height: 100, // Set the height of the image
                        fit: BoxFit.cover),
                  )
                : Container(),
            SizedBox(width: 10),
            InkWell(
              onTap: () => _launchUrl(news[i].url!),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width:MediaQuery.of(context).size.width/1.6,
                    child: Text(
                      news[i].headline!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: "SourceSanPro",
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    "Source: ${news[i].source!}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily: "Roboto",
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "${ConvertsTime(news[i].time!)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily: "Roboto",
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            InkWell(
                onTap: () => buildShowBookMark(context),
                child: const Icon(Icons.more_vert_outlined)),
          ],
        ),
        SizedBox(height: 10),
      ],
    );
  }

  Future<dynamic> buildShowBookMark(BuildContext context) {
    return showModalBottomSheet(
        isDismissible: true,
        context: context,
        backgroundColor: Colors.white,
        constraints: const BoxConstraints(maxWidth: double.infinity),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(13), topRight: Radius.circular(13))),
        builder: (context) => Container(
              height: MediaQuery.of(context).size.height * 0.1,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: const Row(
                      children: [
                        Icon(Icons.bookmark_border_outlined),
                        Text(
                          " Save",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontFamily: "Roboto",
                            color: Colors.black,
                            fontSize: 16,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ));
  }
}
