class ApiEndPoint {

  ApiEndPoint._();

  //common
  static const String mimeJson = 'application/json';
  static const String mimeFormData = 'multip  art/form-data';
  static const String mimeURLEncoded = 'application/x-www-form-urlencoded';
  static const dynamic defaultRequestForCallBack = {"screen": "mobile"};

  //dummyJson
  static const String dummyBaseUrl = 'https://dummyjson.com';

  static const String login  = '/auth/login';
  static const String logout = '/auth/logout';
  static const String me     = '/auth/me';

  //TMDB
  static const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
  static const String tmdbApiKey  = 'ed8483dbc8b2ecf6efa7b2288401b1b9';

  // image base — append size + path
  // e.g. imageBase + 'w500' + '/abc.jpg'
  static const String imageBase = 'https://image.tmdb.org/t/p/';
  static const String posterSize = 'w500';
  static const String backdropSize = 'w1280';
  static const String profileSize = 'w185';

  static const String popular = '/movie/popular';
  static const String trending = '/trending/movie/day';
  static const String search = '/search/movie';

  // usage: '${movie}/550'
  static const String movie = '/movie';

  // usage: '${movie}/550${credits}'
  static const String credits = '/credits';
  static const String similar = '/similar';
}
