abstract class StoriesState {}

class StoriesInitial extends StoriesState {}

// Stories List
class StoriesListLoadingState extends StoriesState {}
class StoriesListSuccessState extends StoriesState {}
class StoriesListErrorState extends StoriesState {}

// Stories Demo
class StoriesDemoLoadingState extends StoriesState {}
class StoriesDemoSuccessState extends StoriesState {}
class StoriesDemoErrorState extends StoriesState {}

// Stories Demo By Id
class StoriesDemoByIdLoadingState extends StoriesState {}
class StoriesDemoByIdSuccessState extends StoriesState {}
class StoriesDemoByIdErrorState extends StoriesState {}

// Stories Featured
class StoriesFeaturedLoadingState extends StoriesState {}
class StoriesFeaturedSuccessState extends StoriesState {}
class StoriesFeaturedErrorState extends StoriesState {}

// Stories Free
class StoriesFreeLoadingState extends StoriesState {}
class StoriesFreeSuccessState extends StoriesState {}
class StoriesFreeErrorState extends StoriesState {}

// Stories Paid
class StoriesPaidLoadingState extends StoriesState {}
class StoriesPaidSuccessState extends StoriesState {}
class StoriesPaidErrorState extends StoriesState {}

// Stories Retrieve
class StoriesRetrieveLoadingState extends StoriesState {}
class StoriesRetrieveSuccessState extends StoriesState {}
class StoriesRetrieveErrorState extends StoriesState {}