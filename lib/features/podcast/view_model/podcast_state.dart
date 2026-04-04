abstract class PodcastState {}

class PodcastInitial extends PodcastState {}

// Podcast List
class PodcastListLoadingState extends PodcastState {}
class PodcastListSuccessState extends PodcastState {}
class PodcastListErrorState extends PodcastState {}

// Podcast Retrieve
class PodcastRetrieveLoadingState extends PodcastState {}
class PodcastRetrieveSuccessState extends PodcastState {}
class PodcastRetrieveErrorState extends PodcastState {}

// Podcast Episodes
class PodcastEpisodesLoadingState extends PodcastState {}
class PodcastEpisodesSuccessState extends PodcastState {}
class PodcastEpisodesErrorState extends PodcastState {}

// Podcast Latest Episode
class PodcastLatestEpisodeLoadingState extends PodcastState {}
class PodcastLatestEpisodeSuccessState extends PodcastState {}
class PodcastLatestEpisodeErrorState extends PodcastState {}

// Podcast Episode Player
class PodcastEpisodePlayerLoadingState extends PodcastState {}
class PodcastEpisodePlayerSuccessState extends PodcastState {}
class PodcastEpisodePlayerErrorState extends PodcastState {}

// Podcast Resume
class PodcastResumeLoadingState extends PodcastState {}
class PodcastResumeSuccessState extends PodcastState {}
class PodcastResumeErrorState extends PodcastState {}

// Post Podcast Progress
class PostPodcastProgressLoadingState extends PodcastState {}
class PostPodcastProgressSuccessState extends PodcastState {}
class PostPodcastProgressErrorState extends PodcastState {}