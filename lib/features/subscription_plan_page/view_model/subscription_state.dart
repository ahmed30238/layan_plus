// Base States
class SubscriptionState {}

class SubscriptionInitial extends SubscriptionState {}

// Current Subscription States
class CurrentSubscriptionLoadingState extends SubscriptionState {}

class CurrentSubscriptionSuccessState extends SubscriptionState {}

class CurrentSubscriptionErrorState extends SubscriptionState {}

// Subscription Plans List States
class SubscriptionPlansListLoadingState extends SubscriptionState {}

class SubscriptionPlansListSuccessState extends SubscriptionState {}

class SubscriptionPlansListErrorState extends SubscriptionState {}

// Subscription Plan Retrieve States
class SubscriptionPlanRetrieveLoadingState extends SubscriptionState {}

class SubscriptionPlanRetrieveSuccessState extends SubscriptionState {}

class SubscriptionPlanRetrieveErrorState extends SubscriptionState {}

class PaymentUploadLoadingState extends SubscriptionState {}

class PaymentUploadSuccessState extends SubscriptionState {}

class PaymentUploadErrorState extends SubscriptionState {}
