import 'package:flutter/material.dart';
import 'package:moviepedia/presentation/views/movies/favourites_view.dart';
import 'package:moviepedia/presentation/views/movies/home_view.dart';
import 'package:moviepedia/presentation/views/movies/popular_view.dart';
import 'package:moviepedia/presentation/widgets/shared/custom_bottom_navigation_bar.dart';

class HomeScreen extends StatefulWidget {
  static const name = 'home-screen';
  final int pageIndex;

  const HomeScreen({
    super.key,
    required this.pageIndex,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  late PageController pageController;

  final viewRoutes = const <Widget>[
    HomeView(),
    PopularView(),
    FavouritesView(),
  ];

  @override
  void initState() {
    super.initState();
    pageController = PageController(
      keepPage: true,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (pageController.hasClients) {
      pageController.animateToPage(
        widget.pageIndex,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut
      );
    }

    return Scaffold(
      body: PageView(
        controller: pageController,
        // index: widget.pageIndex,
        children: viewRoutes,
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: widget.pageIndex
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}