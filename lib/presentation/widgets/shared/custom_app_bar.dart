import 'package:flutter/material.dart';
import 'package:moviepedia/presentation/delegates/search_movie_delegate.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_outlined, color: colors.primary),
              const SizedBox(width: 5),
              Text('Moviepedia', style: Theme.of(context).textTheme.titleMedium),

              const Spacer(),

              IconButton(
                onPressed: () {
                  showSearch(context: context, delegate: SearchMovieDelegate());
                },
                icon: const Icon(Icons.search)
              ),
            ],
          ),
        ),
      ),
    );
  }
}