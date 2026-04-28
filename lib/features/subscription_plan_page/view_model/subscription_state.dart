class SubscriptionState {}

class SubscriptionInitial extends SubscriptionState {}

class CurrentSubscriptionLoadingState extends SubscriptionState {}

class CurrentSubscriptionSuccessState extends SubscriptionState {}

class CurrentSubscriptionErrorState extends SubscriptionState {}

class SubscriptionPlansListLoadingState extends SubscriptionState {}

class SubscriptionPlansListSuccessState extends SubscriptionState {}

class SubscriptionPlansListErrorState extends SubscriptionState {}

class SubscriptionPlanRetrieveLoadingState extends SubscriptionState {}

class SubscriptionPlanRetrieveSuccessState extends SubscriptionState {}

class SubscriptionPlanRetrieveErrorState extends SubscriptionState {}

class PaymentUploadLoadingState extends SubscriptionState {}

class PaymentUploadSuccessState extends SubscriptionState {}

class PaymentUploadErrorState extends SubscriptionState {}
