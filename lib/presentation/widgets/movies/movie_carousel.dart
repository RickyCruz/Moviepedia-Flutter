import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:moviepedia/domain/entities/movie.dart';

class MovieCarousel extends StatelessWidget {
  final List<Movie> movies;

  const MovieCarousel({
    super.key,
    required this.movies
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      width: double.infinity,
      child: Swiper(
        viewportFraction: 0.8,
        scale: 0.86,
        autoplay: true,
        itemCount: movies.length,
        itemBuilder: (context, index) => _Slider(movie: movies[index]),
      ),
    );
  }
}

class _Slider extends StatelessWidget {
  final Movie movie;

  const _Slider({required this.movie});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}