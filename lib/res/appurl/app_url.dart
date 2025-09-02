
class AppUrl{

  static const String _baseUrl="https://api.themoviedb.org/3";

  static const String _apiKey="4ac3097c0e0f7401628df1c864f1e779";

  static const String _bearerToken="eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0YWMzMDk3YzBlMGY3NDAxNjI4ZGYxYzg2NGYxZTc3OSIsIm5iZiI6MTc1Mzg1NjcwOC43MzgsInN1YiI6IjY4ODliYWM0ZmVhODViYzRjOTU4MTFlNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.bK2Dgw1T9oKjz07Zar1ZCPnXHlvJEeHk6We68tdI9Zs";

  // ya aik variable ha jo string ha
  static const Map<String, String> headers = {
    'Authorization': 'Bearer $_bearerToken',
    'Accept': 'application/json',
  };

  // ya method ha jo value la kr us ka mutabik string return kry ga
  static String trendingMovies = '$_baseUrl/trending/movie/day';
  static String topRatedMovies = '$_baseUrl/movie/top_rated';
  static String upComingMovies = '$_baseUrl/movie/upcoming';
  static String nowPlayingMovies = '$_baseUrl/movie/now_playing';
  static String searchMovies(String query) => '$_baseUrl/search/movie?query=$query';
  static String categoryMovies(int genreId) => '$_baseUrl/discover/movie?with_genres=$genreId';
  static String movieVideos(int movieId) => '$_baseUrl/movie/$movieId/videos';

  static String posterBaseUrl = 'https://image.tmdb.org/t/p/w780';
  static String posterDeatilBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static String subPosterBaseUrl = 'https://image.tmdb.org/t/p/w185';

}