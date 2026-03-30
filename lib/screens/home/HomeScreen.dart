  import 'package:dio_practice/api/api_services/movie_service/movie_service_api.dart';
  import 'package:dio_practice/api/model/request/movie/movie_list_request.dart';
  import 'package:dio_practice/core/storage/secure_storage.dart';
  import 'package:flutter/material.dart';

  import '../../api/model/response/movie/movie_item.dart';
  import '../../core/routes/routes_name.dart';
  import '../../widget/movie_card.dart';
import '../detail/DetailScreen.dart';

  class HomeScreen extends StatefulWidget {
    const HomeScreen({super.key});
    @override
    State<HomeScreen> createState() => _HomeScreenState();
  }

  class _HomeScreenState extends State<HomeScreen>
      with SingleTickerProviderStateMixin {

    final _movieService = MovieService();

    final _storage = SecureStorage();
    late final TabController _tabController;

    // ── Popular state ────────────────────────────
    final List<MovieItem> _popularMovies = [];
    int _popularPage = 1;
    bool _popularLoading = false;
    bool _popularHasMore = true;
    String? _popularError;

    // ── Trending state ───────────────────────────
    final List<MovieItem> _trendingMovies = [];
    int _trendingPage = 1;
    bool _trendingLoading = false;
    bool _trendingHasMore = true;
    String? _trendingError;

    // ── Scroll controllers for pagination ────────
    final _popularScroll = ScrollController();
    final _trendingScroll = ScrollController();

    @override
    void initState() {
      super.initState();
      _tabController = TabController(length: 2, vsync: this);

      // Load first page of each on start
      _fetchPopular();
      _fetchTrending();

      // Listen for scroll to trigger pagination
      _popularScroll.addListener(_onPopularScroll);
      _trendingScroll.addListener(_onTrendingScroll);
    }

    @override
    void dispose() {
      _tabController.dispose();
      _popularScroll.dispose();
      _trendingScroll.dispose();
      super.dispose();
    }

    // ── Scroll listeners ─────────────────────────
    void _onPopularScroll() {
      // Fire when user reaches 90% of the list or more
      if (_popularScroll.position.pixels >=
          _popularScroll.position.maxScrollExtent * 0.9) {
        _fetchPopular();
      }
    }

    void _onTrendingScroll() {
      if (_trendingScroll.position.pixels >=
          _trendingScroll.position.maxScrollExtent * 0.9) {
        _fetchTrending();
      }
    }

    // ── Fetch methods ────────────────────────────
    Future<void> _fetchPopular() async {
      // Guard: skip if already loading or no more pages
      if (_popularLoading || !_popularHasMore) return;
      setState(() => _popularLoading = true);

      final response = await _movieService.getPopularMovies(
        MovieListRequest(page: _popularPage),
      );

      if (!mounted) return;

      setState(() {
        _popularLoading = false;
        if (response.isSuccess) {
          _popularMovies.addAll(response.data!.results);
          _popularHasMore = !response.data!.hasReachedMax;
          _popularPage++;
          _popularError = null;
        } else {
          _popularError = response.message;
        }
      });
    }

    Future<void> _fetchTrending() async {
      if (_trendingLoading || !_trendingHasMore) return;
      setState(() => _trendingLoading = true);

      final response = await _movieService.getTrendingMovies(
        MovieListRequest(page: _trendingPage),
      );

      if (!mounted) return;
      setState(() {
        _trendingLoading = false;
        if (response.isSuccess) {
          _trendingMovies.addAll(response.data!.results);
          _trendingHasMore = !response.data!.hasReachedMax;
          _trendingPage++;
          _trendingError = null;
        } else {
          _trendingError = response.message;
        }
      });
    }

    // ── Logout ───────────────────────────────────
    Future<void> _logout() async {
      await _storage.clearToken();
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, RoutesName.login);
    }

    // ── Build ─────────────────────────────────────
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Movies'),
          actions: [
            // Search icon
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => Navigator.pushNamed(context, RoutesName.search),
            ),
            // Logout icon
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _logout,
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Popular'),
              Tab(text: 'Trending'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildMovieList(
              movies: _popularMovies,
              isLoading: _popularLoading,
              error: _popularError,
              scrollController: _popularScroll,
              hasMore: _popularHasMore,
            ),
            _buildMovieList(
              movies: _trendingMovies,
              isLoading: _trendingLoading,
              error: _trendingError,
              scrollController: _trendingScroll,
              hasMore: _trendingHasMore,
            ),
          ],
        ),
      );
    }

    // ── Reusable list builder ─────────────────────
    Widget _buildMovieList({
      required List<MovieItem> movies,
      required bool isLoading,
      required bool hasMore,
      String? error,
      required ScrollController scrollController,
    }) {
      // First load — show centered spinner
      if (movies.isEmpty && isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      // First load error
      if (movies.isEmpty && error != null) {
        return Center(
          child: Text(error, style: const TextStyle(color: Colors.red)),
        );
      }

      return ListView.builder(
        controller: scrollController,
        // +1 for loading spinner at bottom
        itemCount: movies.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          // Last item — show spinner while loading next page
          if (index == movies.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return MovieCard(
            movie: movies[index],
            onTap: () =>Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(movieId: movies[index].id),
              ),
            ),
          );
        },
      );
    }
  }
