part of 'home_cubit.dart';

class HomeState extends Equatable {
  final int selectedPage;
  final PageController pageController;
  final List<Widget> pagesInHome;
  const HomeState({
   required this.pageController,
   required this.pagesInHome,
    this.selectedPage = 0,
  });
  HomeState copyWith({
    int? selectedPage,
  }) => 
  HomeState(
    pageController: pageController,
    pagesInHome: pagesInHome,
    selectedPage: selectedPage ?? this.selectedPage,
  );
  @override
 List<Object?> get props => [selectedPage ,pageController ,pagesInHome];
}

