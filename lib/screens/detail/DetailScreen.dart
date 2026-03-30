import 'dart:ui';

import 'package:dio_practice/api/api_services/movie_service/movie_service_api.dart';
import 'package:dio_practice/api/model/request/movie/movie_detail_request.dart';
import 'package:dio_practice/api/model/response/movie/movie_detail_response.dart';
import 'package:dio_practice/res/app_colors.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final int movieId;

  const DetailScreen({super.key, required this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final movie_service = MovieService();

  MovieDetailResponse? movie;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchMovie();
  }

  Future<void> _fetchMovie() async {
    final response = await movie_service.getMovieDetail(
      MovieDetailRequest(movieId: widget.movieId),
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
      if (response.isSuccess) {
        movie = response.data;
      } else {
        error = response.message;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (error != null) {
      return Scaffold(body: Center(child: Text(error!)));
    }
    final m = movie!;
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background (backdrop with gradient)
          Positioned.fill(
            child: Image.network(m.backdropUrl ?? '', fit: BoxFit.cover,
            height: 552),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.9),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Top App Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        const Spacer(),
                        Text(
                          m.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.favorite_border),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Poster (Centered, large)
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        m.posterUrl!,
                        height: 320,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Metadata Row: Year • Runtime • Genres
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 45),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.date_range , ),
                        Text(
                          m.releaseDate.split('-').first,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const Text(
                          "  •  ",
                          style: TextStyle(color: Colors.white54),
                        ),
                        Icon(Icons.timelapse,size: 16),
                        Text(
                          m.runtimeFormatted,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const Text(
                          "  •  ",
                          style: TextStyle(color: Colors.white54),
                        ),
                        Icon(Icons.local_movies,size: 16),
                        Text(
                          m.genres.join(", "),
                          style: const TextStyle(color: Colors.white70),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 28),
                      const SizedBox(width: 6),
                      Text(
                        m.voteAverage.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // PLAY BUTTON (Very Important)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow, size: 32),
                      label: const Text("Play", style: TextStyle(fontSize: 20)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Download + Share Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.download),
                            label: const Text("Download"),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.share),
                            label: const Text("Share"),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Storyline
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Story Line",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          m.overview ,
                          style: const TextStyle(
                            color: Colors.white70,
                            height: 1.5,
                          ),
                        ),
                        TextButton(onPressed: () {}, child: const Text("More")),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Cast & Crew (You can add later)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Cast & Crew",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
