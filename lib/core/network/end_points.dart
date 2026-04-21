class EndPoints {
  EndPoints._();

  static const parentLogin = "users/auth/login/";
  static const childLogin = "users/auth/login/child/";
  static const createChild = "app/users/children/";
  static const parentSignUp = "users/auth/signup/";
  static const refreshToken = "users/auth/refresh/";
  static const switchToChild = "users/auth/switch-to-child/";
  static const profileSettings = "users/profile/settings/";
  static const getProfile = "users/profile/";
  static const changePassword = "users/profile/change-password/";
  static const updateProfileSettings = "users/profile/settings/";
  static const subscriptionStatus = "users/subscription/status/";
  static const subscriptionUsage = "users/subscription/usage/";
  static const trackStoryRead = "users/subscription/track-story-read/";
  static const trackAudioPlay = "users/subscription/track-audio-play/";
  static const getStoriesList = "app/content/stories/";
  static const getStoriesDemo = "app/content/stories/demo/";
  static const getStoriesFeatured = "app/content/stories/featured/";
  static const getStoriesFree = "app/content/stories/free/";
  static const getStoriesPaid = "app/content/stories/trending/";
  static const getPodcastList = "app/content/podcasts/";
  static const getPublicProfileSettings = "app/users/profile/settings/";
  static const getPublicProfile = "app/users/profile/";
  static const getPublicSubscriptionStatus = "app/users/subscription/status/";
  static const getPublicSubscriptionUsage = "app/users/subscription/usage/";
  static const getPublicSubscriptionCurrent = "app/users/subscription/current/";
  static const getChildrenAvailableAnimals =
      "app/users/children/available_animal_codes/";
  static const getChildrenList = "app/users/children/";

  static String deleteChildren({required int childrenId}) =>
      "app/users/children/$childrenId/";
  static const signInWithGoogle = "users/auth/google/";
  static const paymentUpload = "app/users/payment/upload/";
  static const childDashBoard = "app/users/child/dashboard/";
  static const trackPublicStoryRead =
      "app/users/subscription/track-story-read/";
  static const trackPublicAudioPlay =
      "app/users/subscription/track-audio-play/";

  static String getPodcastEpisodes({required String podcastId}) =>
      "app/content/podcasts/$podcastId/episodes/";

  static String getPodcastEpisodePlayer({
    required String podcastId,
    required String episodeId,
  }) => "app/content/podcasts/$podcastId/episodes/$episodeId/player/";

  static String getPodcastRetrieve({required String podcastId}) =>
      "app/content/podcasts/$podcastId/";

  static String getPodcastResume({required String podcastId}) =>
      "app/content/podcasts/$podcastId/resume/";

  static String postPodcastProgress({required String episodeId}) =>
      "app/content/podcast-progress/episode/$episodeId/update/";
  static const getPodcastLatestEpisode =
      "app/content/podcasts/latest-episodes/";

  static String getStoriesRetrieve({required String storyId}) =>
      "app/content/stories/$storyId/";

  static String getStoriesDemoById({required int storyDemoId}) =>
      "app/content/stories/demo/$storyDemoId";

  static const getAdventureList = "app/content/adventures/";
  static const getSubscriptionsPlansList = "app/subscriptions/plans/";

  static String getSubscriptionsPlansRetrieve({required int planId}) =>
      "app/subscriptions/plans/$planId/";
  static const getCurrentSubscription = "app/subscriptions/current/";

  static String getAdventureRetrieve({required int adventureId}) =>
      "app/content/adventures/$adventureId/";

  static String getAdventureStories({required int adventureId}) =>
      "app/content/adventures/$adventureId/stories/";
}
