abstract class PodcastState {}

class PodcastInitial extends PodcastState {}

class PodcastListLoadingState extends PodcastState {}

class PodcastListSuccessState extends PodcastState {}

class PodcastListErrorState extends PodcastState {}

class PodcastRetrieveLoadingState extends PodcastState {}

class PodcastRetrieveSuccessState extends PodcastState {}

class PodcastRetrieveErrorState extends PodcastState {}

class PodcastEpisodesLoadingState extends PodcastState {}

class PodcastEpisodesSuccessState extends PodcastState {}

class PodcastEpisodesErrorState extends PodcastState {}

class PodcastLatestEpisodeLoadingState extends PodcastState {}

class PodcastLatestEpisodeSuccessState extends PodcastState {}

class PodcastLatestEpisodeErrorState extends PodcastState {}

class PodcastEpisodePlayerLoadingState extends PodcastState {}

class PodcastEpisodePlayerSuccessState extends PodcastState {}

class PodcastEpisodePlayerErrorState extends PodcastState {}

class PodcastResumeLoadingState extends PodcastState {}

class PodcastResumeSuccessState extends PodcastState {}

class PodcastResumeErrorState extends PodcastState {}

class PostPodcastProgressLoadingState extends PodcastState {}

class PostPodcastProgressSuccessState extends PodcastState {}

class PostPodcastProgressErrorState extends PodcastState {}
