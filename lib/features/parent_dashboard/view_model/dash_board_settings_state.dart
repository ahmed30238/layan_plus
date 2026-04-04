abstract class DashBoardSettingsState {}

class DashBoardSettingsInitial extends DashBoardSettingsState {}

class ChangeCurrentIndexState extends DashBoardSettingsState {}

// Profile Settings
class ProfileSettingsLoadingState extends DashBoardSettingsState {}
class ProfileSettingsSuccessState extends DashBoardSettingsState {}
class ProfileSettingsErrorState extends DashBoardSettingsState {}

// Get Profile
class GetProfileLoadingState extends DashBoardSettingsState {}
class GetProfileSuccessState extends DashBoardSettingsState {}
class GetProfileErrorState extends DashBoardSettingsState {}

// Update Profile Settings
class UpdateProfileSettingsLoadingState extends DashBoardSettingsState {}
class UpdateProfileSettingsSuccessState extends DashBoardSettingsState {}
class UpdateProfileSettingsErrorState extends DashBoardSettingsState {}

// Change Password
class ChangePasswordLoadingState extends DashBoardSettingsState {}
class ChangePasswordSuccessState extends DashBoardSettingsState {}
class ChangePasswordErrorState extends DashBoardSettingsState {}

// Subscription Status
class GetSubscriptionStatusLoadingState extends DashBoardSettingsState {}
class GetSubscriptionStatusSuccessState extends DashBoardSettingsState {}
class GetSubscriptionStatusErrorState extends DashBoardSettingsState {}

// Subscription Usage
class GetSubscriptionUsageLoadingState extends DashBoardSettingsState {}
class GetSubscriptionUsageSuccessState extends DashBoardSettingsState {}
class GetSubscriptionUsageErrorState extends DashBoardSettingsState {}

// Track Audio Play
class TrackAudioPlayLoadingState extends DashBoardSettingsState {}
class TrackAudioPlaySuccessState extends DashBoardSettingsState {}
class TrackAudioPlayErrorState extends DashBoardSettingsState {}

// Track Story Read
class TrackStoryReadLoadingState extends DashBoardSettingsState {}
class TrackStoryReadSuccessState extends DashBoardSettingsState {}
class TrackStoryReadErrorState extends DashBoardSettingsState {}