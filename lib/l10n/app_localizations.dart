import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_th.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('th'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Flutter Portfolio'**
  String get appTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'About & settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsSystemLanguage.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsSystemLanguage;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Coursework projects combined into one offline Android app. Network features use built-in sample data.'**
  String get aboutBody;

  /// No description provided for @aboutSources.
  ///
  /// In en, this message translates to:
  /// **'Original projects'**
  String get aboutSources;

  /// No description provided for @categoryTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get categoryTools;

  /// No description provided for @categoryGames.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get categoryGames;

  /// No description provided for @categoryLocalData.
  ///
  /// In en, this message translates to:
  /// **'On-device database'**
  String get categoryLocalData;

  /// No description provided for @categoryMockApi.
  ///
  /// In en, this message translates to:
  /// **'Mock API'**
  String get categoryMockApi;

  /// No description provided for @categoryMaps.
  ///
  /// In en, this message translates to:
  /// **'Maps'**
  String get categoryMaps;

  /// No description provided for @categoryMedia.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get categoryMedia;

  /// No description provided for @categoryBasics.
  ///
  /// In en, this message translates to:
  /// **'Flutter Basics'**
  String get categoryBasics;

  /// No description provided for @commonMockData.
  ///
  /// In en, this message translates to:
  /// **'Sample data — nothing leaves this device'**
  String get commonMockData;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @bmrTitle.
  ///
  /// In en, this message translates to:
  /// **'BMR & TDEE Calculator'**
  String get bmrTitle;

  /// No description provided for @bmrSummary.
  ///
  /// In en, this message translates to:
  /// **'Daily energy needs from the Harris-Benedict formula'**
  String get bmrSummary;

  /// No description provided for @bmrGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get bmrGender;

  /// No description provided for @bmrMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get bmrMale;

  /// No description provided for @bmrFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get bmrFemale;

  /// No description provided for @bmrAge.
  ///
  /// In en, this message translates to:
  /// **'Enter age (years)'**
  String get bmrAge;

  /// No description provided for @bmrWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter weight (kg)'**
  String get bmrWeight;

  /// No description provided for @bmrHeight.
  ///
  /// In en, this message translates to:
  /// **'Enter height (cm)'**
  String get bmrHeight;

  /// No description provided for @bmrActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity Level'**
  String get bmrActivity;

  /// No description provided for @bmrActivityNone.
  ///
  /// In en, this message translates to:
  /// **'No Exercise'**
  String get bmrActivityNone;

  /// No description provided for @bmrActivityLight.
  ///
  /// In en, this message translates to:
  /// **'Light Exercise (1-3 days/week)'**
  String get bmrActivityLight;

  /// No description provided for @bmrActivityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate Exercise (4-5 days/week)'**
  String get bmrActivityModerate;

  /// No description provided for @bmrActivityHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy Exercise (6-7 days/week)'**
  String get bmrActivityHeavy;

  /// No description provided for @bmrActivityAthlete.
  ///
  /// In en, this message translates to:
  /// **'Athlete (2 times/day)'**
  String get bmrActivityAthlete;

  /// No description provided for @bmrCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get bmrCalculate;

  /// No description provided for @bmrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields correctly. Age 1–120, weight 1–500 kg, height 30–300 cm.'**
  String get bmrInvalid;

  /// No description provided for @bmrResultBmr.
  ///
  /// In en, this message translates to:
  /// **'BMR: {value} cal'**
  String bmrResultBmr(String value);

  /// No description provided for @bmrResultTdee.
  ///
  /// In en, this message translates to:
  /// **'TDEE: {value} cal'**
  String bmrResultTdee(String value);

  /// No description provided for @spamTitle.
  ///
  /// In en, this message translates to:
  /// **'Spam Detector'**
  String get spamTitle;

  /// No description provided for @spamSummary.
  ///
  /// In en, this message translates to:
  /// **'Highlights spam and phishing wording in a message'**
  String get spamSummary;

  /// No description provided for @spamMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a message'**
  String get spamMessage;

  /// No description provided for @spamEnglishOnly.
  ///
  /// In en, this message translates to:
  /// **'Only English wording is checked. Spam in other languages is not detected.'**
  String get spamEnglishOnly;

  /// No description provided for @spamCheck.
  ///
  /// In en, this message translates to:
  /// **'Check Spam'**
  String get spamCheck;

  /// No description provided for @spamEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a message.'**
  String get spamEmpty;

  /// No description provided for @spamTooLong.
  ///
  /// In en, this message translates to:
  /// **'The message is too long ({max} characters at most).'**
  String spamTooLong(int max);

  /// No description provided for @spamVerdictClean.
  ///
  /// In en, this message translates to:
  /// **'✅ Not Spam'**
  String get spamVerdictClean;

  /// No description provided for @spamVerdictSpam.
  ///
  /// In en, this message translates to:
  /// **'🚨 General Spam Detected!'**
  String get spamVerdictSpam;

  /// No description provided for @spamVerdictPhishing.
  ///
  /// In en, this message translates to:
  /// **'🚨 Phishing Spam Detected!'**
  String get spamVerdictPhishing;

  /// No description provided for @sortingTitle.
  ///
  /// In en, this message translates to:
  /// **'Sorting Algorithm Simulation'**
  String get sortingTitle;

  /// No description provided for @sortingSummary.
  ///
  /// In en, this message translates to:
  /// **'Watch six algorithms sort ten numbers'**
  String get sortingSummary;

  /// No description provided for @sortingGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate Numbers'**
  String get sortingGenerate;

  /// No description provided for @sortingStart.
  ///
  /// In en, this message translates to:
  /// **'Start Sorting'**
  String get sortingStart;

  /// No description provided for @sortingInsertion.
  ///
  /// In en, this message translates to:
  /// **'Insertion Sort'**
  String get sortingInsertion;

  /// No description provided for @sortingSelection.
  ///
  /// In en, this message translates to:
  /// **'Selection Sort'**
  String get sortingSelection;

  /// No description provided for @sortingBubble.
  ///
  /// In en, this message translates to:
  /// **'Bubble Sort'**
  String get sortingBubble;

  /// No description provided for @sortingMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge Sort'**
  String get sortingMerge;

  /// No description provided for @sortingQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick Sort'**
  String get sortingQuick;

  /// No description provided for @sortingHeap.
  ///
  /// In en, this message translates to:
  /// **'Heap Sort'**
  String get sortingHeap;

  /// No description provided for @queueTitle.
  ///
  /// In en, this message translates to:
  /// **'Circular Queue'**
  String get queueTitle;

  /// No description provided for @queueSummary.
  ///
  /// In en, this message translates to:
  /// **'Add and remove numbers in a five-slot ring'**
  String get queueSummary;

  /// No description provided for @queueInput.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get queueInput;

  /// No description provided for @queueEnqueue.
  ///
  /// In en, this message translates to:
  /// **'Enqueue'**
  String get queueEnqueue;

  /// No description provided for @queueDequeue.
  ///
  /// In en, this message translates to:
  /// **'Dequeue'**
  String get queueDequeue;

  /// No description provided for @queueFull.
  ///
  /// In en, this message translates to:
  /// **'Queue is Full!'**
  String get queueFull;

  /// No description provided for @queueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Queue is Empty!'**
  String get queueEmpty;

  /// No description provided for @queueEnterNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a number.'**
  String get queueEnterNumber;

  /// No description provided for @queueInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from {min} to {max}.'**
  String queueInvalidNumber(int min, int max);

  /// No description provided for @puzzleTitle.
  ///
  /// In en, this message translates to:
  /// **'Sliding Puzzle'**
  String get puzzleTitle;

  /// No description provided for @puzzleSummary.
  ///
  /// In en, this message translates to:
  /// **'Slide the 4×4 tiles back into order'**
  String get puzzleSummary;

  /// No description provided for @puzzleShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get puzzleShuffle;

  /// No description provided for @puzzleHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get puzzleHint;

  /// No description provided for @puzzleMinMoves.
  ///
  /// In en, this message translates to:
  /// **'At least {count} moves to solve'**
  String puzzleMinMoves(int count);

  /// No description provided for @puzzleSolved.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You solved it!'**
  String get puzzleSolved;

  /// No description provided for @guessTitle.
  ///
  /// In en, this message translates to:
  /// **'Guess The Number'**
  String get guessTitle;

  /// No description provided for @guessSummary.
  ///
  /// In en, this message translates to:
  /// **'Find the secret number in ten tries'**
  String get guessSummary;

  /// No description provided for @guessWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Guess The Number Game!'**
  String get guessWelcome;

  /// No description provided for @guessIntro.
  ///
  /// In en, this message translates to:
  /// **'Try to guess the secret number between {min} and {max} in {limit} tries.\nGood luck!'**
  String guessIntro(int min, int max, int limit);

  /// No description provided for @guessStart.
  ///
  /// In en, this message translates to:
  /// **'Start Game'**
  String get guessStart;

  /// No description provided for @guessGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Page'**
  String get guessGameTitle;

  /// No description provided for @guessPrompt.
  ///
  /// In en, this message translates to:
  /// **'Guess the secret number between {min} and {max}!'**
  String guessPrompt(int min, int max);

  /// No description provided for @guessAttemptsOf.
  ///
  /// In en, this message translates to:
  /// **'Attempts: {count} of {limit}'**
  String guessAttemptsOf(int count, int limit);

  /// No description provided for @guessCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current Guess: {value}'**
  String guessCurrent(String value);

  /// No description provided for @guessTooLow.
  ///
  /// In en, this message translates to:
  /// **'Too low! Try a higher number.'**
  String get guessTooLow;

  /// No description provided for @guessTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Too high! Try a lower number.'**
  String get guessTooHigh;

  /// No description provided for @guessNeedNumber.
  ///
  /// In en, this message translates to:
  /// **'Type a number first.'**
  String get guessNeedNumber;

  /// No description provided for @guessHistory.
  ///
  /// In en, this message translates to:
  /// **'Guesses: {list}'**
  String guessHistory(String list);

  /// No description provided for @guessClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get guessClear;

  /// No description provided for @guessSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get guessSubmit;

  /// No description provided for @guessVictoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Victory!'**
  String get guessVictoryTitle;

  /// No description provided for @guessVictoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You won!'**
  String get guessVictoryMessage;

  /// No description provided for @guessVictoryAttempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts: {count}'**
  String guessVictoryAttempts(int count);

  /// No description provided for @guessVictoryGuesses.
  ///
  /// In en, this message translates to:
  /// **'Your guesses: {list}'**
  String guessVictoryGuesses(String list);

  /// No description provided for @guessOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Over'**
  String get guessOverTitle;

  /// No description provided for @guessOverMessage.
  ///
  /// In en, this message translates to:
  /// **'Game Over!'**
  String get guessOverMessage;

  /// No description provided for @guessReveal.
  ///
  /// In en, this message translates to:
  /// **'The number was {number}.'**
  String guessReveal(int number);

  /// No description provided for @guessRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart Game'**
  String get guessRestart;

  /// No description provided for @guessBackToStart.
  ///
  /// In en, this message translates to:
  /// **'Back to Start Page'**
  String get guessBackToStart;

  /// No description provided for @tapTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the Button Game'**
  String get tapTitle;

  /// No description provided for @tapSummary.
  ///
  /// In en, this message translates to:
  /// **'Hit the jumping button as often as you can in 30 seconds'**
  String get tapSummary;

  /// No description provided for @tapTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time Left: {seconds}'**
  String tapTimeLeft(int seconds);

  /// No description provided for @tapScore.
  ///
  /// In en, this message translates to:
  /// **'Score: {score}'**
  String tapScore(int score);

  /// No description provided for @tapButton.
  ///
  /// In en, this message translates to:
  /// **'Tap me!'**
  String get tapButton;

  /// No description provided for @tapGameOver.
  ///
  /// In en, this message translates to:
  /// **'Game Over!'**
  String get tapGameOver;

  /// No description provided for @tapRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart Game'**
  String get tapRestart;

  /// No description provided for @bullethellTitle.
  ///
  /// In en, this message translates to:
  /// **'Bullet Hell'**
  String get bullethellTitle;

  /// No description provided for @bullethellSummary.
  ///
  /// In en, this message translates to:
  /// **'Dodge spinning rings of bullets'**
  String get bullethellSummary;

  /// No description provided for @bullethellStart.
  ///
  /// In en, this message translates to:
  /// **'Start Game'**
  String get bullethellStart;

  /// No description provided for @bullethellStatus.
  ///
  /// In en, this message translates to:
  /// **'Health: {health} · Drag to move'**
  String bullethellStatus(int health);

  /// No description provided for @bullethellGameOver.
  ///
  /// In en, this message translates to:
  /// **'Game Over'**
  String get bullethellGameOver;

  /// No description provided for @bullethellRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get bullethellRestart;

  /// No description provided for @flameTitle.
  ///
  /// In en, this message translates to:
  /// **'Flame Ability Demo'**
  String get flameTitle;

  /// No description provided for @flameSummary.
  ///
  /// In en, this message translates to:
  /// **'A Flame game prototype: tap to use an ability with a cooldown'**
  String get flameSummary;

  /// No description provided for @flameInstructions.
  ///
  /// In en, this message translates to:
  /// **'Tap the game area to use the ability ({seconds} s cooldown).'**
  String flameInstructions(int seconds);

  /// No description provided for @flameReady.
  ///
  /// In en, this message translates to:
  /// **'Ability ready'**
  String get flameReady;

  /// No description provided for @flameUsed.
  ///
  /// In en, this message translates to:
  /// **'Ability used! Target: ({x}, {y})'**
  String flameUsed(int x, int y);

  /// No description provided for @flameCooldown.
  ///
  /// In en, this message translates to:
  /// **'Ability on cooldown!'**
  String get flameCooldown;

  /// No description provided for @tasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasksTitle;

  /// No description provided for @tasksSummary.
  ///
  /// In en, this message translates to:
  /// **'A to-do list saved in SQLite on this device'**
  String get tasksSummary;

  /// No description provided for @tasksFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get tasksFieldTitle;

  /// No description provided for @tasksFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get tasksFieldDescription;

  /// No description provided for @tasksCreate.
  ///
  /// In en, this message translates to:
  /// **'Create New'**
  String get tasksCreate;

  /// No description provided for @tasksUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get tasksUpdate;

  /// No description provided for @tasksTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get tasksTitleRequired;

  /// No description provided for @tasksDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get tasksDeleteTitle;

  /// No description provided for @tasksDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this task?'**
  String get tasksDeleteMessage;

  /// No description provided for @tasksDeleteYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get tasksDeleteYes;

  /// No description provided for @tasksDeleted.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted a task!'**
  String get tasksDeleted;

  /// No description provided for @tasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Tap + to add one.'**
  String get tasksEmpty;

  /// No description provided for @tasksDbError.
  ///
  /// In en, this message translates to:
  /// **'Could not use the task database.'**
  String get tasksDbError;

  /// No description provided for @contactsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contacts & Groups'**
  String get contactsTitle;

  /// No description provided for @contactsSummary.
  ///
  /// In en, this message translates to:
  /// **'An address book with groups, saved in SQLite'**
  String get contactsSummary;

  /// No description provided for @contactsTabContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsTabContacts;

  /// No description provided for @contactsTabGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get contactsTabGroups;

  /// No description provided for @contactsAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get contactsAddContact;

  /// No description provided for @contactsEditContact.
  ///
  /// In en, this message translates to:
  /// **'Edit contact'**
  String get contactsEditContact;

  /// No description provided for @contactsFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get contactsFirstName;

  /// No description provided for @contactsLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get contactsLastName;

  /// No description provided for @contactsEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactsEmail;

  /// No description provided for @contactsPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactsPhone;

  /// No description provided for @contactsGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get contactsGroup;

  /// No description provided for @contactsNoGroup.
  ///
  /// In en, this message translates to:
  /// **'No group'**
  String get contactsNoGroup;

  /// No description provided for @contactsFirstNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a first name'**
  String get contactsFirstNameRequired;

  /// No description provided for @contactsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet.'**
  String get contactsEmpty;

  /// No description provided for @contactsGroupName.
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get contactsGroupName;

  /// No description provided for @contactsAddGroup.
  ///
  /// In en, this message translates to:
  /// **'Add Group'**
  String get contactsAddGroup;

  /// No description provided for @contactsUpdateGroup.
  ///
  /// In en, this message translates to:
  /// **'Update Group'**
  String get contactsUpdateGroup;

  /// No description provided for @contactsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get contactsClear;

  /// No description provided for @contactsGroupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a group name'**
  String get contactsGroupNameRequired;

  /// No description provided for @contactsNoGroups.
  ///
  /// In en, this message translates to:
  /// **'No groups yet.'**
  String get contactsNoGroups;

  /// No description provided for @contactsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get contactsDeleteTitle;

  /// No description provided for @contactsDeleteContactMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this contact?'**
  String get contactsDeleteContactMessage;

  /// No description provided for @contactsDeleteGroupMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this group? Its contacts are kept without a group.'**
  String get contactsDeleteGroupMessage;

  /// No description provided for @contactsDbError.
  ///
  /// In en, this message translates to:
  /// **'Could not use the contact database.'**
  String get contactsDbError;

  /// No description provided for @inventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventoryTitle;

  /// No description provided for @inventorySummary.
  ///
  /// In en, this message translates to:
  /// **'Items and quantities saved in SQLite'**
  String get inventorySummary;

  /// No description provided for @inventoryName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get inventoryName;

  /// No description provided for @inventoryQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get inventoryQuantity;

  /// No description provided for @inventoryDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get inventoryDescription;

  /// No description provided for @inventoryNewItem.
  ///
  /// In en, this message translates to:
  /// **'New Item'**
  String get inventoryNewItem;

  /// No description provided for @inventoryAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get inventoryAddItem;

  /// No description provided for @inventoryUpdateItem.
  ///
  /// In en, this message translates to:
  /// **'Update Item'**
  String get inventoryUpdateItem;

  /// No description provided for @inventoryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get inventoryNameRequired;

  /// No description provided for @inventoryQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 0 to {max}'**
  String inventoryQuantityInvalid(int max);

  /// No description provided for @inventoryQuantityLine.
  ///
  /// In en, this message translates to:
  /// **'Quantity: {quantity}'**
  String inventoryQuantityLine(int quantity);

  /// No description provided for @inventoryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get inventoryDeleteTitle;

  /// No description provided for @inventoryDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this item?'**
  String get inventoryDeleteMessage;

  /// No description provided for @inventoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items. Tap + to add one.'**
  String get inventoryEmpty;

  /// No description provided for @inventoryDbError.
  ///
  /// In en, this message translates to:
  /// **'Could not use the inventory database.'**
  String get inventoryDbError;

  /// No description provided for @commonSimulateFailure.
  ///
  /// In en, this message translates to:
  /// **'Fail next request'**
  String get commonSimulateFailure;

  /// No description provided for @commonReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get commonReload;

  /// No description provided for @restTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'REST Tasks'**
  String get restTasksTitle;

  /// No description provided for @restTasksSummary.
  ///
  /// In en, this message translates to:
  /// **'List, view, add, edit and delete tasks on a mock server'**
  String get restTasksSummary;

  /// No description provided for @restTasksTabTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get restTasksTabTasks;

  /// No description provided for @restTasksTabItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get restTasksTabItems;

  /// No description provided for @restTasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tasks. Tap + to add one.'**
  String get restTasksEmpty;

  /// No description provided for @restTasksItemsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items.'**
  String get restTasksItemsEmpty;

  /// No description provided for @restTasksError.
  ///
  /// In en, this message translates to:
  /// **'The request failed.'**
  String get restTasksError;

  /// No description provided for @restTasksDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Task Detail'**
  String get restTasksDetailTitle;

  /// No description provided for @restTasksNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Insert new Task'**
  String get restTasksNewTitle;

  /// No description provided for @restTasksEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Task'**
  String get restTasksEditTitle;

  /// No description provided for @restTasksFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get restTasksFieldTitle;

  /// No description provided for @restTasksFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get restTasksFieldDescription;

  /// No description provided for @restTasksFieldFirstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get restTasksFieldFirstName;

  /// No description provided for @restTasksFieldLastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get restTasksFieldLastName;

  /// No description provided for @restTasksFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get restTasksFieldEmail;

  /// No description provided for @restTasksFieldPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get restTasksFieldPhone;

  /// No description provided for @restTasksFieldGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get restTasksFieldGroup;

  /// No description provided for @restTasksDetailLine.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String restTasksDetailLine(String label, String value);

  /// No description provided for @restTasksTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get restTasksTitleRequired;

  /// No description provided for @restTasksCreate.
  ///
  /// In en, this message translates to:
  /// **'Create new'**
  String get restTasksCreate;

  /// No description provided for @restTasksUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get restTasksUpdate;

  /// No description provided for @restTasksSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the task. Your text is kept, so you can try again.'**
  String get restTasksSaveFailed;

  /// No description provided for @restTasksDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get restTasksDeleteTitle;

  /// No description provided for @restTasksDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this task?'**
  String get restTasksDeleteMessage;

  /// No description provided for @restTasksDeleteYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get restTasksDeleteYes;

  /// No description provided for @restTasksDeleted.
  ///
  /// In en, this message translates to:
  /// **'Task deleted.'**
  String get restTasksDeleted;

  /// No description provided for @restTasksDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the task.'**
  String get restTasksDeleteFailed;

  /// No description provided for @albumsTitle.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albumsTitle;

  /// No description provided for @albumsSummary.
  ///
  /// In en, this message translates to:
  /// **'An album list from a mock API, with covers drawn on the device'**
  String get albumsSummary;

  /// No description provided for @albumsError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load albums.'**
  String get albumsError;

  /// No description provided for @albumsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No albums'**
  String get albumsEmpty;

  /// No description provided for @albumsCover.
  ///
  /// In en, this message translates to:
  /// **'Cover of {title}'**
  String albumsCover(String title);

  /// No description provided for @aiTextTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Text (samples)'**
  String get aiTextTitle;

  /// No description provided for @aiTextSummary.
  ///
  /// In en, this message translates to:
  /// **'A text generation screen with prewritten sample replies'**
  String get aiTextSummary;

  /// No description provided for @aiTextNotice.
  ///
  /// In en, this message translates to:
  /// **'No AI model is used. Every reply is a prewritten sample, chosen on this device from the words in your prompt.'**
  String get aiTextNotice;

  /// No description provided for @aiTextPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your prompt'**
  String get aiTextPrompt;

  /// No description provided for @aiTextGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get aiTextGenerate;

  /// No description provided for @aiTextPromptRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a prompt.'**
  String get aiTextPromptRequired;

  /// No description provided for @aiTextError.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate text.'**
  String get aiTextError;

  /// No description provided for @aiTextReplyLabel.
  ///
  /// In en, this message translates to:
  /// **'Sample reply'**
  String get aiTextReplyLabel;

  /// No description provided for @aiTextReplyGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello! This is a sample reply. A real text model would continue the conversation from here.'**
  String get aiTextReplyGreeting;

  /// No description provided for @aiTextReplyFlutter.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: Flutter builds an app from widgets. Describe the screen for the current state, and the framework redraws it when the state changes.'**
  String get aiTextReplyFlutter;

  /// No description provided for @aiTextReplyWeather.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: this app cannot check the weather, because it never goes online. Look outside, or carry an umbrella to be safe.'**
  String get aiTextReplyWeather;

  /// No description provided for @aiTextReplyFood.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: try fried rice with an egg and some vegetables. It is quick and uses what is already in the kitchen.'**
  String get aiTextReplyFood;

  /// No description provided for @aiTextReplyStudy.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: study for 25 minutes, rest for 5, then explain what you learned in your own words.'**
  String get aiTextReplyStudy;

  /// No description provided for @aiTextReplyGeneralA.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: that is an interesting prompt. A real model would write new text about it.'**
  String get aiTextReplyGeneralA;

  /// No description provided for @aiTextReplyGeneralB.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: here is one idea. Split the question into smaller parts and answer them one at a time.'**
  String get aiTextReplyGeneralB;

  /// No description provided for @aiTextReplyGeneralC.
  ///
  /// In en, this message translates to:
  /// **'Sample reply: once upon a time, a small app answered every question without ever leaving the phone.'**
  String get aiTextReplyGeneralC;

  /// No description provided for @mapDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Map'**
  String get mapDemoTitle;

  /// No description provided for @mapDemoSummary.
  ///
  /// In en, this message translates to:
  /// **'Add, edit and delete places on a drawn sample map'**
  String get mapDemoSummary;

  /// No description provided for @mapDemoHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to add a place. Drag to move.'**
  String get mapDemoHint;

  /// No description provided for @mapDemoMapLabel.
  ///
  /// In en, this message translates to:
  /// **'Sample map with place markers'**
  String get mapDemoMapLabel;

  /// No description provided for @mapDemoNotToScale.
  ///
  /// In en, this message translates to:
  /// **'Sample drawing, not a real map'**
  String get mapDemoNotToScale;

  /// No description provided for @mapDemoZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mapDemoZoomIn;

  /// No description provided for @mapDemoZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mapDemoZoomOut;

  /// No description provided for @mapDemoMyLocation.
  ///
  /// In en, this message translates to:
  /// **'My location (sample)'**
  String get mapDemoMyLocation;

  /// No description provided for @mapDemoCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'Sample location: {lat}, {lng}'**
  String mapDemoCurrentLocation(String lat, String lng);

  /// No description provided for @mapDemoSelected.
  ///
  /// In en, this message translates to:
  /// **'{name} — {coordinates}'**
  String mapDemoSelected(String name, String coordinates);

  /// No description provided for @mapDemoCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Lat: {lat}, Lng: {lng}'**
  String mapDemoCoordinates(String lat, String lng);

  /// No description provided for @mapDemoAddPlace.
  ///
  /// In en, this message translates to:
  /// **'Add place'**
  String get mapDemoAddPlace;

  /// No description provided for @mapDemoNewPlace.
  ///
  /// In en, this message translates to:
  /// **'Save location'**
  String get mapDemoNewPlace;

  /// No description provided for @mapDemoEditPlace.
  ///
  /// In en, this message translates to:
  /// **'Edit location'**
  String get mapDemoEditPlace;

  /// No description provided for @mapDemoName.
  ///
  /// In en, this message translates to:
  /// **'Location name'**
  String get mapDemoName;

  /// No description provided for @mapDemoLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get mapDemoLatitude;

  /// No description provided for @mapDemoLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get mapDemoLongitude;

  /// No description provided for @mapDemoNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get mapDemoNameRequired;

  /// No description provided for @mapDemoNumberRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from {min} to {max}'**
  String mapDemoNumberRange(int min, int max);

  /// No description provided for @mapDemoDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Location'**
  String get mapDemoDeleteTitle;

  /// No description provided for @mapDemoDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this location?'**
  String get mapDemoDeleteMessage;

  /// No description provided for @mapDemoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No places yet.'**
  String get mapDemoEmpty;

  /// No description provided for @mapDemoBusy.
  ///
  /// In en, this message translates to:
  /// **'Updating places...'**
  String get mapDemoBusy;

  /// No description provided for @mapDemoError.
  ///
  /// In en, this message translates to:
  /// **'Could not use the sample places.'**
  String get mapDemoError;

  /// No description provided for @musicTitle.
  ///
  /// In en, this message translates to:
  /// **'Music Player'**
  String get musicTitle;

  /// No description provided for @musicSummary.
  ///
  /// In en, this message translates to:
  /// **'Play, pause and stop a melody bundled with the app'**
  String get musicSummary;

  /// No description provided for @musicTrack.
  ///
  /// In en, this message translates to:
  /// **'Sample melody, made for this app'**
  String get musicTrack;

  /// No description provided for @musicPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get musicPlay;

  /// No description provided for @musicPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get musicPause;

  /// No description provided for @musicStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get musicStop;

  /// No description provided for @musicLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get musicLoading;

  /// No description provided for @musicStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get musicStopped;

  /// No description provided for @musicPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing...'**
  String get musicPlaying;

  /// No description provided for @musicPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get musicPaused;

  /// No description provided for @musicError.
  ///
  /// In en, this message translates to:
  /// **'Could not play the sound.'**
  String get musicError;

  /// No description provided for @musicTime.
  ///
  /// In en, this message translates to:
  /// **'{position} / {duration}'**
  String musicTime(String position, String duration);

  /// No description provided for @basicsStateTitle.
  ///
  /// In en, this message translates to:
  /// **'State & counters'**
  String get basicsStateTitle;

  /// No description provided for @basicsStateSummary.
  ///
  /// In en, this message translates to:
  /// **'setState, separate counters and fresh state on each screen'**
  String get basicsStateSummary;

  /// No description provided for @basicsStateTabCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get basicsStateTabCounter;

  /// No description provided for @basicsStateTabTwo.
  ///
  /// In en, this message translates to:
  /// **'Two counters'**
  String get basicsStateTabTwo;

  /// No description provided for @basicsStateWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hello, welcome to the counter app!'**
  String get basicsStateWelcome;

  /// No description provided for @basicsStatePressed.
  ///
  /// In en, this message translates to:
  /// **'You have pressed the button this many times:'**
  String get basicsStatePressed;

  /// No description provided for @basicsStateAddOne.
  ///
  /// In en, this message translates to:
  /// **'Increment'**
  String get basicsStateAddOne;

  /// No description provided for @basicsStateAddTwo.
  ///
  /// In en, this message translates to:
  /// **'Increment twice'**
  String get basicsStateAddTwo;

  /// No description provided for @basicsStateSubtract.
  ///
  /// In en, this message translates to:
  /// **'Decrement'**
  String get basicsStateSubtract;

  /// No description provided for @basicsStateSetTen.
  ///
  /// In en, this message translates to:
  /// **'Set to 10'**
  String get basicsStateSetTen;

  /// No description provided for @basicsStateReset.
  ///
  /// In en, this message translates to:
  /// **'Set to 0'**
  String get basicsStateReset;

  /// No description provided for @basicsStateCounterValue.
  ///
  /// In en, this message translates to:
  /// **'Counter {number}: {count}'**
  String basicsStateCounterValue(String number, String count);

  /// No description provided for @basicsStateCounterAdd.
  ///
  /// In en, this message translates to:
  /// **'Increment counter {number}'**
  String basicsStateCounterAdd(String number);

  /// No description provided for @basicsStateOpenScreen.
  ///
  /// In en, this message translates to:
  /// **'Open another screen'**
  String get basicsStateOpenScreen;

  /// No description provided for @basicsStateScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'WOWZERS'**
  String get basicsStateScreenTitle;

  /// No description provided for @basicsStateScreenNumber.
  ///
  /// In en, this message translates to:
  /// **'Screen {number}'**
  String basicsStateScreenNumber(String number);

  /// No description provided for @basicsStateThirdScreen.
  ///
  /// In en, this message translates to:
  /// **'Go to screen 3'**
  String get basicsStateThirdScreen;

  /// No description provided for @basicsStateBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get basicsStateBack;

  /// No description provided for @basicsLayoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Layout & responsive'**
  String get basicsLayoutTitle;

  /// No description provided for @basicsLayoutSummary.
  ///
  /// In en, this message translates to:
  /// **'MediaQuery, OrientationBuilder, LayoutBuilder and OverflowBar'**
  String get basicsLayoutSummary;

  /// No description provided for @basicsLayoutTabScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen size'**
  String get basicsLayoutTabScreen;

  /// No description provided for @basicsLayoutTabOrientation.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get basicsLayoutTabOrientation;

  /// No description provided for @basicsLayoutTabBreakpoints.
  ///
  /// In en, this message translates to:
  /// **'Breakpoints'**
  String get basicsLayoutTabBreakpoints;

  /// No description provided for @basicsLayoutTabOverflow.
  ///
  /// In en, this message translates to:
  /// **'OverflowBar'**
  String get basicsLayoutTabOverflow;

  /// No description provided for @basicsLayoutInfo.
  ///
  /// In en, this message translates to:
  /// **'Width: {width}\nHeight: {height}\nOrientation: {orientation}'**
  String basicsLayoutInfo(String width, String height, String orientation);

  /// No description provided for @basicsLayoutOrientationName.
  ///
  /// In en, this message translates to:
  /// **'{orientation, select, portrait{portrait} other{landscape}}'**
  String basicsLayoutOrientationName(String orientation);

  /// No description provided for @basicsLayoutWideBox.
  ///
  /// In en, this message translates to:
  /// **'Responsive Container'**
  String get basicsLayoutWideBox;

  /// No description provided for @basicsLayoutPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait Layout'**
  String get basicsLayoutPortrait;

  /// No description provided for @basicsLayoutLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape Layout'**
  String get basicsLayoutLandscape;

  /// No description provided for @basicsLayoutNumber.
  ///
  /// In en, this message translates to:
  /// **'{number, select, n1{One} n2{Two} n3{Three} n4{Four} n5{Five} n6{Six} n7{Seven} n8{Eight} n9{Nine} n10{Ten} other{?}}'**
  String basicsLayoutNumber(String number);

  /// No description provided for @basicsLayoutColumns.
  ///
  /// In en, this message translates to:
  /// **'Available width {width}: {columns} columns'**
  String basicsLayoutColumns(String width, String columns);

  /// No description provided for @basicsLayoutOverflowHint.
  ///
  /// In en, this message translates to:
  /// **'OverflowBar keeps these icons in a row, and stacks them when they do not fit.'**
  String get basicsLayoutOverflowHint;

  /// No description provided for @basicsNavigationTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation & passing data'**
  String get basicsNavigationTitle;

  /// No description provided for @basicsNavigationSummary.
  ///
  /// In en, this message translates to:
  /// **'Push, pop, a drawer, and data sent to the next page and back'**
  String get basicsNavigationSummary;

  /// No description provided for @basicsNavigationTabPush.
  ///
  /// In en, this message translates to:
  /// **'Push and pop'**
  String get basicsNavigationTabPush;

  /// No description provided for @basicsNavigationTabData.
  ///
  /// In en, this message translates to:
  /// **'Pass data'**
  String get basicsNavigationTabData;

  /// No description provided for @basicsNavigationGoSecond.
  ///
  /// In en, this message translates to:
  /// **'Go to second screen'**
  String get basicsNavigationGoSecond;

  /// No description provided for @basicsNavigationSecondTitle.
  ///
  /// In en, this message translates to:
  /// **'Second Screen'**
  String get basicsNavigationSecondTitle;

  /// No description provided for @basicsNavigationGoBackFirst.
  ///
  /// In en, this message translates to:
  /// **'Go back to first screen'**
  String get basicsNavigationGoBackFirst;

  /// No description provided for @basicsNavigationMenuHint.
  ///
  /// In en, this message translates to:
  /// **'The menu button at the top right opens the drawer.'**
  String get basicsNavigationMenuHint;

  /// No description provided for @basicsNavigationDrawerHeader.
  ///
  /// In en, this message translates to:
  /// **'Drawer Header'**
  String get basicsNavigationDrawerHeader;

  /// No description provided for @basicsNavigationItem.
  ///
  /// In en, this message translates to:
  /// **'Item {number}'**
  String basicsNavigationItem(String number);

  /// No description provided for @basicsNavigationLastChoice.
  ///
  /// In en, this message translates to:
  /// **'Last menu choice: {item}'**
  String basicsNavigationLastChoice(String item);

  /// No description provided for @basicsNavigationFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get basicsNavigationFirstName;

  /// No description provided for @basicsNavigationLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get basicsNavigationLastName;

  /// No description provided for @basicsNavigationEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get basicsNavigationEmail;

  /// No description provided for @basicsNavigationPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get basicsNavigationPhone;

  /// No description provided for @basicsNavigationFirstNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a first name'**
  String get basicsNavigationFirstNameRequired;

  /// No description provided for @basicsNavigationLastNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a last name'**
  String get basicsNavigationLastNameRequired;

  /// No description provided for @basicsNavigationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter an email address'**
  String get basicsNavigationEmailRequired;

  /// No description provided for @basicsNavigationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get basicsNavigationEmailInvalid;

  /// No description provided for @basicsNavigationPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a phone number'**
  String get basicsNavigationPhoneRequired;

  /// No description provided for @basicsNavigationPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number with 6 to 15 digits'**
  String get basicsNavigationPhoneInvalid;

  /// No description provided for @basicsNavigationSend.
  ///
  /// In en, this message translates to:
  /// **'Send data'**
  String get basicsNavigationSend;

  /// No description provided for @basicsNavigationPageTwo.
  ///
  /// In en, this message translates to:
  /// **'Page two'**
  String get basicsNavigationPageTwo;

  /// No description provided for @basicsNavigationShowFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name: {value}'**
  String basicsNavigationShowFirstName(String value);

  /// No description provided for @basicsNavigationShowLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name: {value}'**
  String basicsNavigationShowLastName(String value);

  /// No description provided for @basicsNavigationShowEmail.
  ///
  /// In en, this message translates to:
  /// **'Email: {value}'**
  String basicsNavigationShowEmail(String value);

  /// No description provided for @basicsNavigationShowPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone: {value}'**
  String basicsNavigationShowPhone(String value);

  /// No description provided for @basicsNavigationReplyLabel.
  ///
  /// In en, this message translates to:
  /// **'Reply to page one'**
  String get basicsNavigationReplyLabel;

  /// No description provided for @basicsNavigationReplyRequired.
  ///
  /// In en, this message translates to:
  /// **'Please type a reply'**
  String get basicsNavigationReplyRequired;

  /// No description provided for @basicsNavigationSendBack.
  ///
  /// In en, this message translates to:
  /// **'Send back'**
  String get basicsNavigationSendBack;

  /// No description provided for @basicsNavigationReply.
  ///
  /// In en, this message translates to:
  /// **'Reply from page two: {reply}'**
  String basicsNavigationReply(String reply);

  /// No description provided for @basicsNavigationNoReply.
  ///
  /// In en, this message translates to:
  /// **'Page two closed without a reply'**
  String get basicsNavigationNoReply;

  /// No description provided for @basicsFormsTitle.
  ///
  /// In en, this message translates to:
  /// **'Forms & input'**
  String get basicsFormsTitle;

  /// No description provided for @basicsFormsSummary.
  ///
  /// In en, this message translates to:
  /// **'Text fields, saved input, a demo login and contact details'**
  String get basicsFormsSummary;

  /// No description provided for @basicsFormsTabText.
  ///
  /// In en, this message translates to:
  /// **'Text input'**
  String get basicsFormsTabText;

  /// No description provided for @basicsFormsTabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved list'**
  String get basicsFormsTabSaved;

  /// No description provided for @basicsFormsTabLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get basicsFormsTabLogin;

  /// No description provided for @basicsFormsTabInfo.
  ///
  /// In en, this message translates to:
  /// **'Contact info'**
  String get basicsFormsTabInfo;

  /// No description provided for @basicsFormsEchoLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter some text'**
  String get basicsFormsEchoLabel;

  /// No description provided for @basicsFormsEchoRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter some text'**
  String get basicsFormsEchoRequired;

  /// No description provided for @basicsFormsSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get basicsFormsSubmit;

  /// No description provided for @basicsFormsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get basicsFormsClear;

  /// No description provided for @basicsFormsEchoResult.
  ///
  /// In en, this message translates to:
  /// **'You entered: {text}'**
  String basicsFormsEchoResult(String text);

  /// No description provided for @basicsFormsSaveLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter something'**
  String get basicsFormsSaveLabel;

  /// No description provided for @basicsFormsSaveRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter something to save'**
  String get basicsFormsSaveRequired;

  /// No description provided for @basicsFormsClearField.
  ///
  /// In en, this message translates to:
  /// **'Clear the field'**
  String get basicsFormsClearField;

  /// No description provided for @basicsFormsNoSaved.
  ///
  /// In en, this message translates to:
  /// **'No items saved yet!'**
  String get basicsFormsNoSaved;

  /// No description provided for @basicsFormsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the saved items.'**
  String get basicsFormsLoadFailed;

  /// No description provided for @basicsFormsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. The new item may be gone after you leave.'**
  String get basicsFormsSaveFailed;

  /// No description provided for @basicsFormsDemoAccount.
  ///
  /// In en, this message translates to:
  /// **'Demo account. Username: {username}  Password: {password}'**
  String basicsFormsDemoAccount(String username, String password);

  /// No description provided for @basicsFormsUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get basicsFormsUsername;

  /// No description provided for @basicsFormsPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get basicsFormsPassword;

  /// No description provided for @basicsFormsUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a username'**
  String get basicsFormsUsernameRequired;

  /// No description provided for @basicsFormsPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get basicsFormsPasswordRequired;

  /// No description provided for @basicsFormsLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get basicsFormsLogin;

  /// No description provided for @basicsFormsLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Invalid username or password!'**
  String get basicsFormsLoginFailed;

  /// No description provided for @basicsFormsWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {username}'**
  String basicsFormsWelcome(String username);

  /// No description provided for @basicsFormsLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'You are logged in as {username}'**
  String basicsFormsLoggedIn(String username);

  /// No description provided for @basicsFormsLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get basicsFormsLogout;

  /// No description provided for @basicsFormsInfoHeading.
  ///
  /// In en, this message translates to:
  /// **'Enter your contact details'**
  String get basicsFormsInfoHeading;

  /// No description provided for @basicsFormsEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get basicsFormsEmail;

  /// No description provided for @basicsFormsName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get basicsFormsName;

  /// No description provided for @basicsFormsPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get basicsFormsPhone;

  /// No description provided for @basicsFormsEmailHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. sample@example.com'**
  String get basicsFormsEmailHint;

  /// No description provided for @basicsFormsNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sample Name'**
  String get basicsFormsNameHint;

  /// No description provided for @basicsFormsPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 000-000-0000'**
  String get basicsFormsPhoneHint;

  /// No description provided for @basicsFormsEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter an email address'**
  String get basicsFormsEmailRequired;

  /// No description provided for @basicsFormsEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get basicsFormsEmailInvalid;

  /// No description provided for @basicsFormsNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get basicsFormsNameRequired;

  /// No description provided for @basicsFormsPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a phone number'**
  String get basicsFormsPhoneRequired;

  /// No description provided for @basicsFormsPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number with 6 to 15 digits'**
  String get basicsFormsPhoneInvalid;

  /// No description provided for @basicsFormsShowInfo.
  ///
  /// In en, this message translates to:
  /// **'Show info'**
  String get basicsFormsShowInfo;

  /// No description provided for @basicsFormsInfoResult.
  ///
  /// In en, this message translates to:
  /// **'Email: {email}\nName: {name}\nPhone: {phone}'**
  String basicsFormsInfoResult(String email, String name, String phone);

  /// No description provided for @basicsClockTitle.
  ///
  /// In en, this message translates to:
  /// **'Clock & buttons'**
  String get basicsClockTitle;

  /// No description provided for @basicsClockSummary.
  ///
  /// In en, this message translates to:
  /// **'A live clock, a button counter, and typed numbers added up'**
  String get basicsClockSummary;

  /// No description provided for @basicsClockTabClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get basicsClockTabClock;

  /// No description provided for @basicsClockTabButton.
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get basicsClockTabButton;

  /// No description provided for @basicsClockTabAdd.
  ///
  /// In en, this message translates to:
  /// **'Type and add'**
  String get basicsClockTabAdd;

  /// No description provided for @basicsClockHello.
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get basicsClockHello;

  /// No description provided for @basicsClockSecondText.
  ///
  /// In en, this message translates to:
  /// **'This is another text box'**
  String get basicsClockSecondText;

  /// No description provided for @basicsClockThirdText.
  ///
  /// In en, this message translates to:
  /// **'And this is a third one'**
  String get basicsClockThirdText;

  /// No description provided for @basicsClockWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Flutter!'**
  String get basicsClockWelcome;

  /// No description provided for @basicsClockBuild.
  ///
  /// In en, this message translates to:
  /// **'Let\'s build something amazing.'**
  String get basicsClockBuild;

  /// No description provided for @basicsClockPressMe.
  ///
  /// In en, this message translates to:
  /// **'Press Me'**
  String get basicsClockPressMe;

  /// No description provided for @basicsClockCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter: {count}'**
  String basicsClockCounter(String count);

  /// No description provided for @basicsClockHi.
  ///
  /// In en, this message translates to:
  /// **'Hi!'**
  String get basicsClockHi;

  /// No description provided for @basicsClockTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Type something here'**
  String get basicsClockTypeHint;

  /// No description provided for @basicsClockAdd.
  ///
  /// In en, this message translates to:
  /// **'Press me!'**
  String get basicsClockAdd;

  /// No description provided for @basicsClockNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 0 to 1,000,000,000'**
  String get basicsClockNumberError;

  /// No description provided for @basicsClockSum.
  ///
  /// In en, this message translates to:
  /// **'Sum: {sum}'**
  String basicsClockSum(String sum);

  /// No description provided for @basicsHtmlTitle.
  ///
  /// In en, this message translates to:
  /// **'Change HTML text'**
  String get basicsHtmlTitle;

  /// No description provided for @basicsHtmlSummary.
  ///
  /// In en, this message translates to:
  /// **'A local page in a WebView, with your text escaped'**
  String get basicsHtmlSummary;

  /// No description provided for @basicsHtmlInitial.
  ///
  /// In en, this message translates to:
  /// **'Hello, World!'**
  String get basicsHtmlInitial;

  /// No description provided for @basicsHtmlInput.
  ///
  /// In en, this message translates to:
  /// **'Enter new text'**
  String get basicsHtmlInput;

  /// No description provided for @basicsHtmlRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter some text'**
  String get basicsHtmlRequired;

  /// No description provided for @basicsHtmlChange.
  ///
  /// In en, this message translates to:
  /// **'Change Text'**
  String get basicsHtmlChange;

  /// No description provided for @basicsHtmlNote.
  ///
  /// In en, this message translates to:
  /// **'JavaScript is off. The app rebuilds the page with your text escaped.'**
  String get basicsHtmlNote;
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
      <String>['en', 'th'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'th':
      return AppLocalizationsTh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
