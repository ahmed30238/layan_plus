abstract class AdventuresState {}

class AdventuresInitial extends AdventuresState {}

// Adventures List
class AdventuresListLoadingState extends AdventuresState {}
class AdventuresListSuccessState extends AdventuresState {}
class AdventuresListErrorState extends AdventuresState {}

// Adventure Retrieve
class AdventureRetrieveLoadingState extends AdventuresState {}
class AdventureRetrieveSuccessState extends AdventuresState {}
class AdventureRetrieveErrorState extends AdventuresState {}

// Adventure Stories
class AdventureStoriesLoadingState extends AdventuresState {}
class AdventureStoriesSuccessState extends AdventuresState {}
class AdventureStoriesErrorState extends AdventuresState {}