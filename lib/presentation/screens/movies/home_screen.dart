import 'package:flutter/material.dart';
import 'package:moviepedia/presentation/views/movies/favourites_view.dart';
import 'package:moviepedia/presentation/views/movies/home_view.dart';
import 'package:moviepedia/presentation/widgets/shared/custom_bottom_navigation_bar.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: FavouritesView(),
      bottomNavigationBar: CustomBottomNavigationBar(),
    );
  }
}