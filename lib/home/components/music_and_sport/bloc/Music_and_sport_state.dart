part of 'Music_and_sport_cubit.dart';

class MusicAndSportState extends Equatable {
  const MusicAndSportState({
    this.listNews = const[],  // Changed from listnews to listNews
    this.loadingTypes = LoadingTypes.loading,
    this.errorMassage = '',
  });
  
  final List<NewsModel> listNews;  // Changed from listnews to listNews
  final LoadingTypes loadingTypes;
  final String errorMassage;
  
 MusicAndSportState copyWith({
    List<NewsModel>? listNews,
    LoadingTypes? loadingTypes,
    String? errorMassage,
  }) => MusicAndSportState(
    errorMassage: errorMassage ?? this.errorMassage,
    loadingTypes: loadingTypes ?? this.loadingTypes,
    listNews: listNews ?? this.listNews,  // Make sure this matches
  );

  @override
  List<Object> get props => [listNews, loadingTypes, errorMassage];  // Updated here too
}