import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'lang/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// App name
  ///
  /// In en, this message translates to:
  /// **'Layan+'**
  String get appTitle;

  /// The conventional newborn programmer greeting
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// Welcome message on splash
  ///
  /// In en, this message translates to:
  /// **'Welcome to Layan+'**
  String get welcomeToLayan;

  /// Subtitle on splash
  ///
  /// In en, this message translates to:
  /// **'Premium Lifestyle Reimagined'**
  String get premiumLifestyle;

  /// Login button
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Login button text
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// Sign in button
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// Sign up button
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Forgot password link
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// Forgot password screen title
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// Instruction text
  ///
  /// In en, this message translates to:
  /// **'Enter your email to reset your password.'**
  String get enterEmailInstruction;

  /// Send button
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// Back to login link
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// Home tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Stories tab
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get stories;

  /// Profile tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Profile screen title
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// Settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Edit button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Confirm button
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Continue button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// Done button
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Next button
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Previous button
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// Skip button
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// Start button
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// Play again button
  ///
  /// In en, this message translates to:
  /// **'Play Again'**
  String get playAgain;

  /// Play button
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// Exit button
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// Logout button
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Retry button
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Try again button
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// Search
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Search hint text
  ///
  /// In en, this message translates to:
  /// **'Search for stories, worlds, or badges...'**
  String get searchHint;

  /// No results message
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// Loading text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Error
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// Unexpected error message
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get unexpectedError;

  /// Network error
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection.'**
  String get networkError;

  /// Server error
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later.'**
  String get serverError;

  /// No internet message
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternet;

  /// Success message
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// Completed status
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// In progress status
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// Points label
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// Experience points label
  ///
  /// In en, this message translates to:
  /// **'Experience Points'**
  String get experiencePoints;

  /// Stories count label
  ///
  /// In en, this message translates to:
  /// **'Stories Read'**
  String get storiesRead;

  /// Badges label
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badges;

  /// View All
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// Points with count
  ///
  /// In en, this message translates to:
  /// **'{count} pts'**
  String pointsKey(int count);

  /// Welcome message with user name
  ///
  /// In en, this message translates to:
  /// **'Welcome {name}!'**
  String welcomeUser(String name);

  /// Hello message with user name
  ///
  /// In en, this message translates to:
  /// **'Hello {name}!'**
  String helloUser(String name);

  /// Adventure selection title
  ///
  /// In en, this message translates to:
  /// **'Choose Your Adventure'**
  String get chooseYourAdventure;

  /// Adventures title
  ///
  /// In en, this message translates to:
  /// **'Adventures'**
  String get adventures;

  /// Trivia title
  ///
  /// In en, this message translates to:
  /// **'Trivia'**
  String get trivia;

  /// Quiz title
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// Family play mode
  ///
  /// In en, this message translates to:
  /// **'Family Play'**
  String get playFamily;

  /// Solo play mode
  ///
  /// In en, this message translates to:
  /// **'Solo Play'**
  String get playSolo;

  /// Challenge title
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get challenge;

  /// Challenge arena title
  ///
  /// In en, this message translates to:
  /// **'Challenge Arena'**
  String get challengeArena;

  /// Leaderboard
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboard;

  /// Friends
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// All
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Subscriptions title
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptions;

  /// Subscription plans title
  ///
  /// In en, this message translates to:
  /// **'Subscription Plans'**
  String get subscriptionPlans;

  /// Checkout title
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// Subscribe now button
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribeNow;

  /// Monthly period
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// Yearly period
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearly;

  /// Per month suffix
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get perMonth;

  /// Per year suffix
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get perYear;

  /// Save percentage
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String savePercent(int percent);

  /// Popular badge
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get mostPopular;

  /// Free label
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// Order summary title
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// Plan name label
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get planName;

  /// Period label
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// Price label
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// Features title
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// Payment method title
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// Credit card option
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get creditCard;

  /// Apple Pay option
  ///
  /// In en, this message translates to:
  /// **'Apple Pay'**
  String get applePay;

  /// Bank transfer option
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get bankTransfer;

  /// Total label
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Processing payment message
  ///
  /// In en, this message translates to:
  /// **'Processing payment...'**
  String get processingPayment;

  /// Terms agreement text
  ///
  /// In en, this message translates to:
  /// **'By subscribing you agree to our Terms of Service and Privacy Policy'**
  String get termsAgreement;

  /// Restore purchases link
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// Contact us link
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// Parent dashboard title
  ///
  /// In en, this message translates to:
  /// **'Parent Dashboard'**
  String get parentDashboard;

  /// Overview title
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// Overview subtitle
  ///
  /// In en, this message translates to:
  /// **'Here\'s what\'s happening with your kids\' learning.'**
  String get whatsHappening;

  /// Add child profile button
  ///
  /// In en, this message translates to:
  /// **'Add Child Profile'**
  String get addChildProfile;

  /// Total reading time label
  ///
  /// In en, this message translates to:
  /// **'Total Reading Time'**
  String get totalReadingTime;

  /// Minutes label
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// Hours label
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// From last week label
  ///
  /// In en, this message translates to:
  /// **'From last week'**
  String get fromLastWeek;

  /// Reading streak title
  ///
  /// In en, this message translates to:
  /// **'Reading Streak'**
  String get readingStreak;

  /// Days label
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// Best label
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get best;

  /// Stories completed label
  ///
  /// In en, this message translates to:
  /// **'Stories Completed'**
  String get storiesCompleted;

  /// Children label
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get children;

  /// Family management title
  ///
  /// In en, this message translates to:
  /// **'Family Management'**
  String get familyManagement;

  /// Manage rewards title
  ///
  /// In en, this message translates to:
  /// **'Manage Rewards & Badges'**
  String get manageRewards;

  /// Set goals instruction
  ///
  /// In en, this message translates to:
  /// **'Set激励 goals for each child to encourage them.'**
  String get setGoals;

  /// Current progress title
  ///
  /// In en, this message translates to:
  /// **'Current Progress'**
  String get currentProgress;

  /// Add child button
  ///
  /// In en, this message translates to:
  /// **'Add Another Child'**
  String get addAnotherChild;

  /// Awards title
  ///
  /// In en, this message translates to:
  /// **'Awards'**
  String get awards;

  /// Manage children title
  ///
  /// In en, this message translates to:
  /// **'Manage Children'**
  String get manageChildren;

  /// PIN entry instruction
  ///
  /// In en, this message translates to:
  /// **'Enter your animal PIN'**
  String get pinEntry;

  /// Forgot PIN link
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN?'**
  String get forgotPin;

  /// Chapter label
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// Chapters title
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// Read to me button
  ///
  /// In en, this message translates to:
  /// **'Read to Me'**
  String get readToMe;

  /// Start reading button
  ///
  /// In en, this message translates to:
  /// **'Start Reading'**
  String get startReading;

  /// Continue reading button
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// Story details title
  ///
  /// In en, this message translates to:
  /// **'Story Details'**
  String get storyDetails;

  /// About story title
  ///
  /// In en, this message translates to:
  /// **'About the Story'**
  String get aboutStory;

  /// Audio book label
  ///
  /// In en, this message translates to:
  /// **'Audio Book'**
  String get audioBook;

  /// Reading level label
  ///
  /// In en, this message translates to:
  /// **'Reading Level'**
  String get readingLevel;

  /// Duration label
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// Age range label
  ///
  /// In en, this message translates to:
  /// **'Age Range'**
  String get ageRange;

  /// Wheel of luck title
  ///
  /// In en, this message translates to:
  /// **'Wheel of Luck'**
  String get wheelOfLuck;

  /// Your question label
  ///
  /// In en, this message translates to:
  /// **'Your question is:'**
  String get yourQuestion;

  /// Who answered question
  ///
  /// In en, this message translates to:
  /// **'Who answered?'**
  String get whoAnswered;

  /// Next question button
  ///
  /// In en, this message translates to:
  /// **'Next Question'**
  String get nextQuestion;

  /// Game over message
  ///
  /// In en, this message translates to:
  /// **'Game Over!'**
  String get gameOver;

  /// Winner announcement
  ///
  /// In en, this message translates to:
  /// **'Winner: {name}'**
  String winner(String name);

  /// Round label
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get round;

  /// Current player label
  ///
  /// In en, this message translates to:
  /// **'Current Player'**
  String get currentPlayer;

  /// Spinning message
  ///
  /// In en, this message translates to:
  /// **'Spinning...'**
  String get spinning;

  /// Spin wheel button
  ///
  /// In en, this message translates to:
  /// **'Spin the Wheel!'**
  String get spinWheel;

  /// Question card title
  ///
  /// In en, this message translates to:
  /// **'Question Card'**
  String get questionCard;

  /// Correct answer label
  ///
  /// In en, this message translates to:
  /// **'Correct Answer'**
  String get correctAnswer;

  /// Wrong answer label
  ///
  /// In en, this message translates to:
  /// **'Wrong Answer'**
  String get wrongAnswer;

  /// Score label
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// Final score title
  ///
  /// In en, this message translates to:
  /// **'Final Score'**
  String get finalScore;

  /// Your score label
  ///
  /// In en, this message translates to:
  /// **'Your Score'**
  String get yourScore;

  /// Correct answers label
  ///
  /// In en, this message translates to:
  /// **'Correct Answers'**
  String get correctAnswers;

  /// Wrong answers label
  ///
  /// In en, this message translates to:
  /// **'Wrong Answers'**
  String get wrongAnswers;

  /// Percentage label
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get percentage;

  /// Restart quiz button
  ///
  /// In en, this message translates to:
  /// **'Restart Quiz'**
  String get restartQuiz;

  /// Badges Collection
  ///
  /// In en, this message translates to:
  /// **'Badges Collection'**
  String get badgesCollection;

  /// Explorer badge
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get explorer;

  /// Storyworm badge
  ///
  /// In en, this message translates to:
  /// **'Storyworm'**
  String get storyworm;

  /// Onboarding title 1
  ///
  /// In en, this message translates to:
  /// **'Discover magical stories'**
  String get onBoardingTitle1;

  /// Onboarding description 1
  ///
  /// In en, this message translates to:
  /// **'Explore hundreds of interactive stories about prophets, Islamic history, and Arabic language.'**
  String get onBoardingDesc1;

  /// Onboarding title 2
  ///
  /// In en, this message translates to:
  /// **'Learn with fun'**
  String get onBoardingTitle2;

  /// Onboarding description 2
  ///
  /// In en, this message translates to:
  /// **'Interactive quizzes, word games, and challenges to make learning enjoyable.'**
  String get onBoardingDesc2;

  /// Onboarding title 3
  ///
  /// In en, this message translates to:
  /// **'Parental controls'**
  String get onBoardingTitle3;

  /// Onboarding description 3
  ///
  /// In en, this message translates to:
  /// **'Advanced parental controls to monitor progress and ensure safe content.'**
  String get onBoardingDesc3;

  /// Get started button
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No stories message
  ///
  /// In en, this message translates to:
  /// **'No stories available currently'**
  String get noStoriesAvailable;

  /// Error loading stories
  ///
  /// In en, this message translates to:
  /// **'Error loading stories'**
  String get errorLoadingStories;

  /// Adventure completed badge
  ///
  /// In en, this message translates to:
  /// **'Adventure Completed'**
  String get adventureCompleted;

  /// Select adventure title
  ///
  /// In en, this message translates to:
  /// **'Select Your Adventure'**
  String get selectAdventure;

  /// Error loading questions message
  ///
  /// In en, this message translates to:
  /// **'Error loading questions'**
  String get errorLoadingQuestions;

  /// Copied message
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No audio file message
  ///
  /// In en, this message translates to:
  /// **'No audio file for this story'**
  String get noAudioFile;

  /// Fill all fields message
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields'**
  String get fillAllFields;

  /// Password mismatch message
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// Changes saved message
  ///
  /// In en, this message translates to:
  /// **'Changes saved successfully'**
  String get changesSaved;

  /// Discount label
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// Tax label
  ///
  /// In en, this message translates to:
  /// **'Tax (15%)'**
  String get tax;

  /// Account name label
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get accountName;

  /// IBAN label
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get iban;

  /// Bank label
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// Discount code label
  ///
  /// In en, this message translates to:
  /// **'Discount Code'**
  String get discountCode;

  /// Discount code hint
  ///
  /// In en, this message translates to:
  /// **'Enter discount code'**
  String get enterDiscountCode;

  /// Premium pack name
  ///
  /// In en, this message translates to:
  /// **'Premium Pack'**
  String get premiumPack;

  /// Annual subscription text
  ///
  /// In en, this message translates to:
  /// **'Annual subscription'**
  String get annualSubscription;

  /// Annual period
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get annual;

  /// Stories read this month label
  ///
  /// In en, this message translates to:
  /// **'Stories read this month'**
  String get storiesReadThisMonth;

  /// Daily audio plays label
  ///
  /// In en, this message translates to:
  /// **'Daily audio plays'**
  String get dailyAudioPlays;

  /// Children added label
  ///
  /// In en, this message translates to:
  /// **'Children added'**
  String get childrenAdded;

  /// Stories per month limit
  ///
  /// In en, this message translates to:
  /// **'story / month'**
  String get storiesPerMonth;

  /// Audio plays per day limit
  ///
  /// In en, this message translates to:
  /// **'audio play / day'**
  String get audioPlaysPerDay;

  /// Children count limit
  ///
  /// In en, this message translates to:
  /// **'children'**
  String get childrenCount;

  /// Current password label
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// New password label
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// Confirm password field label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Home tab label
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// Awards tab label
  ///
  /// In en, this message translates to:
  /// **'Awards'**
  String get awardsTab;

  /// Reports tab label
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTab;

  /// Settings tab label
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTab;

  /// New stories notification
  ///
  /// In en, this message translates to:
  /// **'New Stories'**
  String get newStories;

  /// New stories notification subtitle
  ///
  /// In en, this message translates to:
  /// **'Alert when new stories are added to the library.'**
  String get newStoriesSubtitle;

  /// Child achievements notification
  ///
  /// In en, this message translates to:
  /// **'Child Achievements'**
  String get childAchievements;

  /// Child achievements notification subtitle
  ///
  /// In en, this message translates to:
  /// **'Immediate alert when your child completes a story.'**
  String get childAchievementsSubtitle;

  /// App updates notification title
  ///
  /// In en, this message translates to:
  /// **'App Updates'**
  String get appUpdates;

  /// App updates notification subtitle
  ///
  /// In en, this message translates to:
  /// **'News about new features and improvements.'**
  String get appUpdatesSubtitle;

  /// Correct questions label
  ///
  /// In en, this message translates to:
  /// **'Correct Questions'**
  String get correctQuestions;

  /// Result label
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// Bedtime alerts title
  ///
  /// In en, this message translates to:
  /// **'Bedtime Alerts'**
  String get bedtimeAlerts;

  /// Bedtime alerts subtitle
  ///
  /// In en, this message translates to:
  /// **'For a bedtime story'**
  String get bedtimeAlertsSubtitle;

  /// Quality time title
  ///
  /// In en, this message translates to:
  /// **'Quality Time'**
  String get qualityTime;

  /// Quality time subtitle
  ///
  /// In en, this message translates to:
  /// **'Shared family challenges'**
  String get qualityTimeSubtitle;

  /// Points plural abbreviation
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get pointsPlural;

  /// Family play subtitle
  ///
  /// In en, this message translates to:
  /// **'Who will win more points?'**
  String get whoWillWin;

  /// Solo play subtitle
  ///
  /// In en, this message translates to:
  /// **'Challenge yourself and earn points'**
  String get challengeYourself;

  /// Card number label
  ///
  /// In en, this message translates to:
  /// **'Card Number'**
  String get cardNumber;

  /// Expiry date label
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get expiryDate;

  /// CVV label
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cvv;

  /// Name on card label
  ///
  /// In en, this message translates to:
  /// **'Name on Card'**
  String get nameOnCard;

  /// Card subtitle
  ///
  /// In en, this message translates to:
  /// **'Visa, Mastercard, Mada'**
  String get cardSubtitle;

  /// Apple pay subtitle
  ///
  /// In en, this message translates to:
  /// **'Secure payment via Apple'**
  String get applePaySubtitle;

  /// Bank transfer subtitle
  ///
  /// In en, this message translates to:
  /// **'Alinma, Al Rajhi, Riyad'**
  String get bankTransferSubtitle;

  /// Default user name
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// Write name hint
  ///
  /// In en, this message translates to:
  /// **'Write the name'**
  String get writeName;

  /// Optional label
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// Your adventure label
  ///
  /// In en, this message translates to:
  /// **'Your adventure'**
  String get yourAdventure;

  /// Prophet competition game
  ///
  /// In en, this message translates to:
  /// **'Prophet Competition'**
  String get prophetCompetition;

  /// Word match game
  ///
  /// In en, this message translates to:
  /// **'Word Match'**
  String get wordMatch;

  /// History memory game
  ///
  /// In en, this message translates to:
  /// **'History Memory'**
  String get historyMemory;

  /// Got it button
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// Bullet character
  ///
  /// In en, this message translates to:
  /// **'•'**
  String get bullet;

  /// Copyright text
  ///
  /// In en, this message translates to:
  /// **'© 2026 LAYAN+ | All rights reserved'**
  String get copyright;

  /// Back button
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Welcome back message
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Enter your credentials to continue\nand access the dashboard.'**
  String get welcomeBack;

  /// Email or phone field hint
  ///
  /// In en, this message translates to:
  /// **'Email or phone number'**
  String get emailOrPhone;

  /// Required field validation
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get thisFieldRequired;

  /// Password too short validation
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordTooShort;

  /// Total amount label
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// Bank transfer details title
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer Details'**
  String get bankTransferDetails;

  /// Scan QR code instruction
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code through your bank\'s app to complete the transfer quickly'**
  String get scanQrCode;

  /// New badge
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newStory;

  /// Trending badge
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get trending;

  /// Current user label
  ///
  /// In en, this message translates to:
  /// **'Current User'**
  String get currentUser;

  /// Point singular
  ///
  /// In en, this message translates to:
  /// **'point'**
  String get point;

  /// Activate button
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// More than just app title
  ///
  /// In en, this message translates to:
  /// **'More Than Just An App'**
  String get moreThanJustApp;

  /// Educational companion
  ///
  /// In en, this message translates to:
  /// **'Your Child\'s Educational Companion'**
  String get educationalCompanion;

  /// Hero section subtitle
  ///
  /// In en, this message translates to:
  /// **'Islamic stories, Arabic learning, and fun quizzes for the whole family'**
  String get heroSubtitle;

  /// Default story title
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get story;

  /// Please check internet message
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again.'**
  String get pleaseCheckInternet;

  /// Story ended message
  ///
  /// In en, this message translates to:
  /// **'Story ended!'**
  String get storyEnded;

  /// Swipe instruction
  ///
  /// In en, this message translates to:
  /// **'Swipe to flip page'**
  String get swipeToFlip;

  /// Read aloud label
  ///
  /// In en, this message translates to:
  /// **'Read to Me'**
  String get readAloud;

  /// Quiz question about Prophet
  ///
  /// In en, this message translates to:
  /// **'Why did the Prophet go to Hira Cave?'**
  String get whyDidProphetGoToCave;

  /// Option for sleeping
  ///
  /// In en, this message translates to:
  /// **'For sleeping and rest'**
  String get forSleepingAndResting;

  /// Option for contemplation
  ///
  /// In en, this message translates to:
  /// **'For contemplation and prayer'**
  String get forContemplationAndPrayer;

  /// Option for hiding from rain
  ///
  /// In en, this message translates to:
  /// **'To hide from the rain'**
  String get toHideFromRain;

  /// Connection restored message
  ///
  /// In en, this message translates to:
  /// **'Connection restored'**
  String get connectionRestored;

  /// Dismiss button
  ///
  /// In en, this message translates to:
  /// **'DISMISS'**
  String get dismiss;

  /// Check email message
  ///
  /// In en, this message translates to:
  /// **'Please check your email'**
  String get checkEmailMessage;

  /// Login with Google button
  ///
  /// In en, this message translates to:
  /// **'Login with Google'**
  String get loginWithGoogle;

  /// Reports title
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// Track children progress
  ///
  /// In en, this message translates to:
  /// **'Track your children\'s progress'**
  String get trackChildrenProgress;

  /// No reports yet
  ///
  /// In en, this message translates to:
  /// **'No reports available yet'**
  String get noReportsYet;

  /// Update profile
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get updateProfile;

  /// Account picture
  ///
  /// In en, this message translates to:
  /// **'Account Picture'**
  String get accountPicture;

  /// Supports JPG PNG
  ///
  /// In en, this message translates to:
  /// **'Supports JPG, PNG up to 5MB'**
  String get supportsJpgPng;

  /// First name field label
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// Last name field label
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// Save changes button
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// Add new child
  ///
  /// In en, this message translates to:
  /// **'Add New Child'**
  String get addNewChild;

  /// Age
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// Name
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Set reward goal
  ///
  /// In en, this message translates to:
  /// **'Set Reward Goal'**
  String get setRewardGoal;

  /// Goal points
  ///
  /// In en, this message translates to:
  /// **'Goal Points'**
  String get goalPoints;

  /// Reward name example
  ///
  /// In en, this message translates to:
  /// **'Reward name (e.g., bicycle)'**
  String get rewardNameExample;

  /// Child PIN
  ///
  /// In en, this message translates to:
  /// **'Child PIN (choose 3 animals)'**
  String get childPin;

  /// No PIN selected
  ///
  /// In en, this message translates to:
  /// **'No PIN selected yet'**
  String get noPinSelected;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// Age years
  ///
  /// In en, this message translates to:
  /// **'{age} years'**
  String ageYears(String age);

  /// Add button
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addButton;

  /// Unexpected error occurred
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get unexpectedErrorOccurred;

  /// Sign up screen title
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signupTitle;

  /// Sign up screen subtitle
  ///
  /// In en, this message translates to:
  /// **'Join us and start your journey'**
  String get signupSubtitle;

  /// Sign up button text
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signupButton;

  /// Already have account link
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get alreadyHaveAccount;

  /// Sign up link for login screen
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign Up'**
  String get dontHaveAccountSignUp;

  /// Username field label
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// Password mismatch validation
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordNotMatch;

  /// Invalid email validation
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get invalidEmail;

  /// Required field validation
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// Sign up success message
  ///
  /// In en, this message translates to:
  /// **'Account created successfully!'**
  String get signupSuccessMessage;

  /// Username field hint
  ///
  /// In en, this message translates to:
  /// **'Enter your username'**
  String get usernameHint;

  /// Scan QR code title
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQRCode;

  /// Scan QR code description
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code through your bank\'s app to complete the transfer quickly'**
  String get scanQRCodeDescription;

  /// Upload receipt title
  ///
  /// In en, this message translates to:
  /// **'Upload Receipt'**
  String get uploadReceipt;

  /// Receipt selected message
  ///
  /// In en, this message translates to:
  /// **'Receipt selected'**
  String get receiptSelected;

  /// Tap to change receipt message
  ///
  /// In en, this message translates to:
  /// **'Tap to change receipt'**
  String get tapToChangeReceipt;

  /// Tap to upload receipt message
  ///
  /// In en, this message translates to:
  /// **'Tap to upload receipt image'**
  String get tapToUploadReceipt;

  /// Supported formats message
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG supported'**
  String get supportedFormats;

  /// Payment success message
  ///
  /// In en, this message translates to:
  /// **'Payment submitted successfully!'**
  String get paymentSuccess;

  /// Payment error message
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Please try again.'**
  String get paymentError;

  /// Submit receipt button
  ///
  /// In en, this message translates to:
  /// **'Submit Receipt'**
  String get submitReceipt;

  /// Please upload receipt message
  ///
  /// In en, this message translates to:
  /// **'Please upload receipt'**
  String get pleaseUploadReceipt;

  /// Amount
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// Payment Details
  ///
  /// In en, this message translates to:
  /// **'Payment Details'**
  String get paymentDetails;

  /// Account
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// Failed to pick image message
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image'**
  String get failedToPickImage;

  /// Password changed success message
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccessfully;

  /// Invalid login data message
  ///
  /// In en, this message translates to:
  /// **'Invalid login data'**
  String get invalidLoginData;

  /// Invalid credentials message
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get invalidCredentials;

  /// Unexpected API error message
  ///
  /// In en, this message translates to:
  /// **'An unexpected API error occurred'**
  String get unexpectedApiError;

  /// Invalid response message
  ///
  /// In en, this message translates to:
  /// **'Invalid response'**
  String get invalidResponse;

  /// Check email for verification message
  ///
  /// In en, this message translates to:
  /// **'Please check your email for verification'**
  String get checkEmailForVerification;

  /// Changes saved message
  ///
  /// In en, this message translates to:
  /// **'Changes saved successfully'**
  String get changesSavedSuccessfully;

  /// General notifications title
  ///
  /// In en, this message translates to:
  /// **'General Notifications'**
  String get generalNotifications;

  /// App updates notification
  ///
  /// In en, this message translates to:
  /// **'App Updates'**
  String get appUpdatesNotification;

  /// Family play mode
  ///
  /// In en, this message translates to:
  /// **'Family Play'**
  String get familyPlay;

  /// Family play subtitle
  ///
  /// In en, this message translates to:
  /// **'Who will win more points?'**
  String get whoWillWinPoints;

  /// Solo play mode
  ///
  /// In en, this message translates to:
  /// **'Solo Play'**
  String get soloPlay;

  /// Solo play subtitle
  ///
  /// In en, this message translates to:
  /// **'Challenge yourself and earn points'**
  String get challengeYourselfPoints;

  /// Premium pack annual title
  ///
  /// In en, this message translates to:
  /// **'Premium Pack (Annual)'**
  String get premiumPackAnnual;

  /// Annual subscription label
  ///
  /// In en, this message translates to:
  /// **'Annual subscription'**
  String get annualSubscriptionLabel;

  /// Wheel of luck game
  ///
  /// In en, this message translates to:
  /// **'Wheel of Luck'**
  String get wheelOfLuckGame;

  /// March reading report title
  ///
  /// In en, this message translates to:
  /// **'March Reading Report'**
  String get marchReadingReport;

  /// Zaid's progress title
  ///
  /// In en, this message translates to:
  /// **'Zaid\'s Progress'**
  String get zaidProgress;

  /// Correct questions result
  ///
  /// In en, this message translates to:
  /// **'Correct Questions'**
  String get correctQuestionsResult;

  /// Number of questions
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String questionsCount(Object count);

  /// Questions suffix
  ///
  /// In en, this message translates to:
  /// **'questions'**
  String get questions;

  /// Options type
  ///
  /// In en, this message translates to:
  /// **'options'**
  String get options;

  /// Matching type
  ///
  /// In en, this message translates to:
  /// **'matching'**
  String get matching;

  /// Cards type
  ///
  /// In en, this message translates to:
  /// **'cards'**
  String get cards;

  /// Luck type
  ///
  /// In en, this message translates to:
  /// **'luck'**
  String get luck;

  /// 3 questions text
  ///
  /// In en, this message translates to:
  /// **'3 questions'**
  String get threeQuestions;

  /// 4 questions text
  ///
  /// In en, this message translates to:
  /// **'4 questions'**
  String get fourQuestions;

  /// Display name field label
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get displayNameLabel;

  /// Display name field hint
  ///
  /// In en, this message translates to:
  /// **'Child\'s visible name'**
  String get displayNameHint;

  /// Birth date field label
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDateLabel;

  /// Birth date field hint
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get birthDateHint;

  /// Gender field label
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get genderLabel;

  /// Male gender option
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// Female gender option
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No animals available message
  ///
  /// In en, this message translates to:
  /// **'No animals available'**
  String get noAnimalsAvailable;

  /// Validation message for empty name
  ///
  /// In en, this message translates to:
  /// **'Please enter name'**
  String get validationEnterName;

  /// Validation message for missing birth date
  ///
  /// In en, this message translates to:
  /// **'Please select birth date'**
  String get validationSelectBirthDate;

  /// Validation message for incomplete animal selection
  ///
  /// In en, this message translates to:
  /// **'Please select 3 animals'**
  String get validationSelect3Animals;

  /// Success message after adding child
  ///
  /// In en, this message translates to:
  /// **'Child added successfully'**
  String get childAddedSuccess;

  /// Bedtime story alert title
  ///
  /// In en, this message translates to:
  /// **'Bedtime Story'**
  String get bedtimeStoryAlert;

  /// Family quality time alert title
  ///
  /// In en, this message translates to:
  /// **'Family Quality Time'**
  String get familyQualityTime;

  /// Prophet competition challenge title
  ///
  /// In en, this message translates to:
  /// **'Prophet Competition'**
  String get prophetCompetitionTitle;

  /// Word match challenge title
  ///
  /// In en, this message translates to:
  /// **'Word Match'**
  String get wordMatchTitle;

  /// History memory challenge title
  ///
  /// In en, this message translates to:
  /// **'History Memory'**
  String get historyMemoryTitle;

  /// Wheel of luck challenge title
  ///
  /// In en, this message translates to:
  /// **'Wheel of Luck'**
  String get wheelOfLuckTitle;

  /// Current password field label
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordLabel;

  /// New password field label
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// Confirm password field label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordLabel;

  /// Plan name in checkout
  ///
  /// In en, this message translates to:
  /// **'Premium Pack'**
  String get planNameCheckout;

  /// Stories per month limit
  ///
  /// In en, this message translates to:
  /// **'{count} story / month'**
  String storiesPerMonthLimit(Object count);

  /// Audio plays per day limit
  ///
  /// In en, this message translates to:
  /// **'{count} audio play / day'**
  String audioPlaysPerDayLimit(Object count);

  /// Children count limit
  ///
  /// In en, this message translates to:
  /// **'{count} children'**
  String childrenCountLimit(Object count);

  /// Monthly subscription label
  ///
  /// In en, this message translates to:
  /// **'Monthly subscription'**
  String get monthlySubscriptionLabel;

  /// Correct questions label in quiz result
  ///
  /// In en, this message translates to:
  /// **'Correct Questions'**
  String get quizCorrectQuestions;

  /// Quiz result title
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get quizResultTitle;

  /// Quiz selection screen description
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge about prophets with multiple-choice questions.'**
  String get quizSelectionDescription;

  /// Change password screen title
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTitle;

  /// Change password screen description
  ///
  /// In en, this message translates to:
  /// **'Update your password to keep your account secure.'**
  String get changePasswordDescription;

  /// Update password button text
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePasswordButton;

  /// Current plan title
  ///
  /// In en, this message translates to:
  /// **'Current Plan'**
  String get currentPlan;

  /// Yearly plan
  ///
  /// In en, this message translates to:
  /// **'per year'**
  String get yearlyPlan;

  /// Monthly plan
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get monthlyPlan;

  /// Subscription status when subscribed to family plan
  ///
  /// In en, this message translates to:
  /// **'You are subscribed to the family plan.'**
  String get subscribedToFamilyPlan;

  /// Message when there is no active subscription
  ///
  /// In en, this message translates to:
  /// **'No active subscription currently.'**
  String get noActiveSubscription;

  /// Active status label
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeStatus;

  /// Inactive status label
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactiveStatus;

  /// Current usage section title
  ///
  /// In en, this message translates to:
  /// **'Current Usage'**
  String get currentUsage;

  /// Danger zone section title
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// Warning message about cancelling subscription
  ///
  /// In en, this message translates to:
  /// **'Cancelling subscription will result in loss of access to all premium features at the end of the current period.'**
  String get cancelSubscriptionWarning;

  /// Cancel subscription button text
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get cancelSubscription;

  /// Success message after deleting child
  ///
  /// In en, this message translates to:
  /// **'Child deleted successfully'**
  String get childDeletedSuccessfully;

  /// Message when there are no children
  ///
  /// In en, this message translates to:
  /// **'No children'**
  String get noChildren;

  /// Error message when trying to delete default profile
  ///
  /// In en, this message translates to:
  /// **'Cannot delete the default profile for the main account.'**
  String get cannotDeleteDefaultProfile;

  /// Delete child title
  ///
  /// In en, this message translates to:
  /// **'Delete Child'**
  String get deleteChild;

  /// Delete child confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {childName}?'**
  String confirmDeleteChild(String childName);

  /// Bilingual label
  ///
  /// In en, this message translates to:
  /// **'Bilingual'**
  String get bilingual;

  /// Paid label
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// Change Profile
  ///
  /// In en, this message translates to:
  /// **'Change Profile'**
  String get changeProfile;

  /// Search Friends
  ///
  /// In en, this message translates to:
  /// **'Search Friends'**
  String get searchFriends;

  /// Me
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get me;

  /// Change Language
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// Level
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// Badge
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get badge;

  /// Family Quality Time Ambassador title
  ///
  /// In en, this message translates to:
  /// **'Family Quality Time Ambassador'**
  String get familyQualityTimeAmbassador;

  /// Encouraging text for family gatherings
  ///
  /// In en, this message translates to:
  /// **'Make Your Gathering'**
  String get makeYourGathering;

  /// Promotional text for enhancing phone experience
  ///
  /// In en, this message translates to:
  /// **'Beautiful Around Phone'**
  String get beautifulAroundPhone;

  /// Subtitle in the main header
  ///
  /// In en, this message translates to:
  /// **'We turn screen time into quality time...'**
  String get headerSubtitle;

  /// Start Family Journey button
  ///
  /// In en, this message translates to:
  /// **'Start Family Journey'**
  String get startFamilyJourney;

  /// Guest Tour button
  ///
  /// In en, this message translates to:
  /// **'Guest Tour'**
  String get guestTour;

  /// Explorer level with placeholder
  ///
  /// In en, this message translates to:
  /// **'Explorer {level}'**
  String explorerLevel(String level);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
