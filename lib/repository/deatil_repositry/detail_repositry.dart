



import '../../data/network/dio_network_api_services.dart';
import '../../res/appurl/app_url.dart';

class DetailRepository{

    final _apiServices=NetworkApiServices();


    Future<String?> getTrailerKey(int movieId) async
    {
      final response = await _apiServices.getApi(AppUrl.movieVideos(movieId));
      final results = response['results'];

    if (results != null && results.length > 0)
    {
      final video = results.firstWhere((v) => v['site'] == 'YouTube' && v['type'] == 'Trailer', orElse: () => null);
      return video != null ? video['key'] : null;
    }
    return null;


  }












}