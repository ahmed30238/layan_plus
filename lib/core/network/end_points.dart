class EndPoints {
  EndPoints._();

  static const parentLogin = "users/auth/login/";
  static const parentSignUp = "users/auth/signup/";
  static const refreshToken = "users/auth/refresh/";
  static const switchToChild = "users/auth/switch-to-child/";
  static const profileSettings = "/users/profile/settings/";
  static const getStoriesList = "app/content/stories/";
  static const getStoriesDemo = "app/content/stories/demo/";
  static const getStoriesFeatured = "app/content/stories/featured/";
  static const getStoriesFree = "app/content/stories/free/";
  static const getStoriesPaid = "app/content/stories/trending/";

  static String getStoriesRetrieve({required int storyId}) =>
      "app/content/stories/$storyId";

  static String getStoriesDemoById({required int storyDemoId}) =>
      "app/content/stories/demo/$storyDemoId";

  static const getAdventureList = "app/content/adventures/";

  static String getAdventureRetrieve({required int adventureId}) =>
      "app/content/adventures/$adventureId";

  static String getAdventureStories({required int adventureId}) =>
      "app/content/adventures/$adventureId/stories/";
}
