// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter Portfolio';

  @override
  String get settingsTitle => 'About & settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsSystemLanguage => 'System';

  @override
  String get aboutBody =>
      'Coursework projects combined into one offline Android app. Network features use built-in sample data.';

  @override
  String get aboutSources => 'Original projects';

  @override
  String get categoryTools => 'Tools';

  @override
  String get categoryGames => 'Games';

  @override
  String get categoryLocalData => 'On-device database';

  @override
  String get categoryMockApi => 'Mock API';

  @override
  String get categoryMaps => 'Maps';

  @override
  String get categoryMedia => 'Media';

  @override
  String get categoryBasics => 'Flutter Basics';

  @override
  String get commonMockData => 'Sample data — nothing leaves this device';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSave => 'Save';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonEdit => 'Edit';

  @override
  String get bmrTitle => 'BMR & TDEE Calculator';

  @override
  String get bmrSummary =>
      'Daily energy needs from the Harris-Benedict formula';

  @override
  String get bmrGender => 'Gender';

  @override
  String get bmrMale => 'Male';

  @override
  String get bmrFemale => 'Female';

  @override
  String get bmrAge => 'Enter age (years)';

  @override
  String get bmrWeight => 'Enter weight (kg)';

  @override
  String get bmrHeight => 'Enter height (cm)';

  @override
  String get bmrActivity => 'Activity Level';

  @override
  String get bmrActivityNone => 'No Exercise';

  @override
  String get bmrActivityLight => 'Light Exercise (1-3 days/week)';

  @override
  String get bmrActivityModerate => 'Moderate Exercise (4-5 days/week)';

  @override
  String get bmrActivityHeavy => 'Heavy Exercise (6-7 days/week)';

  @override
  String get bmrActivityAthlete => 'Athlete (2 times/day)';

  @override
  String get bmrCalculate => 'Calculate';

  @override
  String get bmrInvalid =>
      'Please fill all fields correctly. Age 1–120, weight 1–500 kg, height 30–300 cm.';

  @override
  String bmrResultBmr(String value) {
    return 'BMR: $value cal';
  }

  @override
  String bmrResultTdee(String value) {
    return 'TDEE: $value cal';
  }

  @override
  String get spamTitle => 'Spam Detector';

  @override
  String get spamSummary => 'Highlights spam and phishing wording in a message';

  @override
  String get spamMessage => 'Enter a message';

  @override
  String get spamEnglishOnly =>
      'Only English wording is checked. Spam in other languages is not detected.';

  @override
  String get spamCheck => 'Check Spam';

  @override
  String get spamEmpty => 'Please enter a message.';

  @override
  String spamTooLong(int max) {
    return 'The message is too long ($max characters at most).';
  }

  @override
  String get spamVerdictClean => '✅ Not Spam';

  @override
  String get spamVerdictSpam => '🚨 General Spam Detected!';

  @override
  String get spamVerdictPhishing => '🚨 Phishing Spam Detected!';

  @override
  String get sortingTitle => 'Sorting Algorithm Simulation';

  @override
  String get sortingSummary => 'Watch six algorithms sort ten numbers';

  @override
  String get sortingGenerate => 'Generate Numbers';

  @override
  String get sortingStart => 'Start Sorting';

  @override
  String get sortingInsertion => 'Insertion Sort';

  @override
  String get sortingSelection => 'Selection Sort';

  @override
  String get sortingBubble => 'Bubble Sort';

  @override
  String get sortingMerge => 'Merge Sort';

  @override
  String get sortingQuick => 'Quick Sort';

  @override
  String get sortingHeap => 'Heap Sort';

  @override
  String get queueTitle => 'Circular Queue';

  @override
  String get queueSummary => 'Add and remove numbers in a five-slot ring';

  @override
  String get queueInput => 'Enter a number';

  @override
  String get queueEnqueue => 'Enqueue';

  @override
  String get queueDequeue => 'Dequeue';

  @override
  String get queueFull => 'Queue is Full!';

  @override
  String get queueEmpty => 'Queue is Empty!';

  @override
  String get queueEnterNumber => 'Please enter a number.';

  @override
  String queueInvalidNumber(int min, int max) {
    return 'Enter a whole number from $min to $max.';
  }

  @override
  String get puzzleTitle => 'Sliding Puzzle';

  @override
  String get puzzleSummary => 'Slide the 4×4 tiles back into order';

  @override
  String get puzzleShuffle => 'Shuffle';

  @override
  String get puzzleHint => 'Hint';

  @override
  String puzzleMinMoves(int count) {
    return 'At least $count moves to solve';
  }

  @override
  String get puzzleSolved => 'Congratulations! You solved it!';

  @override
  String get guessTitle => 'Guess The Number';

  @override
  String get guessSummary => 'Find the secret number in ten tries';

  @override
  String get guessWelcome => 'Welcome to the Guess The Number Game!';

  @override
  String guessIntro(int min, int max, int limit) {
    return 'Try to guess the secret number between $min and $max in $limit tries.\nGood luck!';
  }

  @override
  String get guessStart => 'Start Game';

  @override
  String get guessGameTitle => 'Game Page';

  @override
  String guessPrompt(int min, int max) {
    return 'Guess the secret number between $min and $max!';
  }

  @override
  String guessAttemptsOf(int count, int limit) {
    return 'Attempts: $count of $limit';
  }

  @override
  String guessCurrent(String value) {
    return 'Current Guess: $value';
  }

  @override
  String get guessTooLow => 'Too low! Try a higher number.';

  @override
  String get guessTooHigh => 'Too high! Try a lower number.';

  @override
  String get guessNeedNumber => 'Type a number first.';

  @override
  String guessHistory(String list) {
    return 'Guesses: $list';
  }

  @override
  String get guessClear => 'Clear';

  @override
  String get guessSubmit => 'Submit';

  @override
  String get guessVictoryTitle => 'Victory!';

  @override
  String get guessVictoryMessage => 'Congratulations! You won!';

  @override
  String guessVictoryAttempts(int count) {
    return 'Attempts: $count';
  }

  @override
  String guessVictoryGuesses(String list) {
    return 'Your guesses: $list';
  }

  @override
  String get guessOverTitle => 'Game Over';

  @override
  String get guessOverMessage => 'Game Over!';

  @override
  String guessReveal(int number) {
    return 'The number was $number.';
  }

  @override
  String get guessRestart => 'Restart Game';

  @override
  String get guessBackToStart => 'Back to Start Page';

  @override
  String get tapTitle => 'Tap the Button Game';

  @override
  String get tapSummary =>
      'Hit the jumping button as often as you can in 30 seconds';

  @override
  String tapTimeLeft(int seconds) {
    return 'Time Left: $seconds';
  }

  @override
  String tapScore(int score) {
    return 'Score: $score';
  }

  @override
  String get tapButton => 'Tap me!';

  @override
  String get tapGameOver => 'Game Over!';

  @override
  String get tapRestart => 'Restart Game';

  @override
  String get bullethellTitle => 'Bullet Hell';

  @override
  String get bullethellSummary => 'Dodge spinning rings of bullets';

  @override
  String get bullethellStart => 'Start Game';

  @override
  String bullethellStatus(int health) {
    return 'Health: $health · Drag to move';
  }

  @override
  String get bullethellGameOver => 'Game Over';

  @override
  String get bullethellRestart => 'Restart';

  @override
  String get flameTitle => 'Flame Ability Demo';

  @override
  String get flameSummary =>
      'A Flame game prototype: tap to use an ability with a cooldown';

  @override
  String flameInstructions(int seconds) {
    return 'Tap the game area to use the ability ($seconds s cooldown).';
  }

  @override
  String get flameReady => 'Ability ready';

  @override
  String flameUsed(int x, int y) {
    return 'Ability used! Target: ($x, $y)';
  }

  @override
  String get flameCooldown => 'Ability on cooldown!';

  @override
  String get tasksTitle => 'Tasks';

  @override
  String get tasksSummary => 'A to-do list saved in SQLite on this device';

  @override
  String get tasksFieldTitle => 'Title';

  @override
  String get tasksFieldDescription => 'Description';

  @override
  String get tasksCreate => 'Create New';

  @override
  String get tasksUpdate => 'Update';

  @override
  String get tasksTitleRequired => 'Please enter a title';

  @override
  String get tasksDeleteTitle => 'Confirm Delete';

  @override
  String get tasksDeleteMessage => 'Do you want to delete this task?';

  @override
  String get tasksDeleteYes => 'Yes';

  @override
  String get tasksDeleted => 'Successfully deleted a task!';

  @override
  String get tasksEmpty => 'No tasks yet. Tap + to add one.';

  @override
  String get tasksDbError => 'Could not use the task database.';

  @override
  String get contactsTitle => 'Contacts & Groups';

  @override
  String get contactsSummary => 'An address book with groups, saved in SQLite';

  @override
  String get contactsTabContacts => 'Contacts';

  @override
  String get contactsTabGroups => 'Groups';

  @override
  String get contactsAddContact => 'Add contact';

  @override
  String get contactsEditContact => 'Edit contact';

  @override
  String get contactsFirstName => 'First name';

  @override
  String get contactsLastName => 'Last name';

  @override
  String get contactsEmail => 'Email';

  @override
  String get contactsPhone => 'Phone';

  @override
  String get contactsGroup => 'Group';

  @override
  String get contactsNoGroup => 'No group';

  @override
  String get contactsFirstNameRequired => 'Please enter a first name';

  @override
  String get contactsEmpty => 'No contacts yet.';

  @override
  String get contactsGroupName => 'Group Name';

  @override
  String get contactsAddGroup => 'Add Group';

  @override
  String get contactsUpdateGroup => 'Update Group';

  @override
  String get contactsClear => 'Clear';

  @override
  String get contactsGroupNameRequired => 'Please enter a group name';

  @override
  String get contactsNoGroups => 'No groups yet.';

  @override
  String get contactsDeleteTitle => 'Confirm Delete';

  @override
  String get contactsDeleteContactMessage =>
      'Are you sure you want to delete this contact?';

  @override
  String get contactsDeleteGroupMessage =>
      'Are you sure you want to delete this group? Its contacts are kept without a group.';

  @override
  String get contactsDbError => 'Could not use the contact database.';

  @override
  String get inventoryTitle => 'Inventory';

  @override
  String get inventorySummary => 'Items and quantities saved in SQLite';

  @override
  String get inventoryName => 'Name';

  @override
  String get inventoryQuantity => 'Quantity';

  @override
  String get inventoryDescription => 'Description';

  @override
  String get inventoryNewItem => 'New Item';

  @override
  String get inventoryAddItem => 'Add Item';

  @override
  String get inventoryUpdateItem => 'Update Item';

  @override
  String get inventoryNameRequired => 'Please enter a name';

  @override
  String inventoryQuantityInvalid(int max) {
    return 'Enter a whole number from 0 to $max';
  }

  @override
  String inventoryQuantityLine(int quantity) {
    return 'Quantity: $quantity';
  }

  @override
  String get inventoryDeleteTitle => 'Confirm Delete';

  @override
  String get inventoryDeleteMessage => 'Do you want to delete this item?';

  @override
  String get inventoryEmpty => 'No items. Tap + to add one.';

  @override
  String get inventoryDbError => 'Could not use the inventory database.';

  @override
  String get commonSimulateFailure => 'Fail next request';

  @override
  String get commonReload => 'Reload';

  @override
  String get restTasksTitle => 'REST Tasks';

  @override
  String get restTasksSummary =>
      'List, view, add, edit and delete tasks on a mock server';

  @override
  String get restTasksTabTasks => 'Tasks';

  @override
  String get restTasksTabItems => 'Items';

  @override
  String get restTasksEmpty => 'No tasks. Tap + to add one.';

  @override
  String get restTasksItemsEmpty => 'No items.';

  @override
  String get restTasksError => 'The request failed.';

  @override
  String get restTasksDetailTitle => 'Task Detail';

  @override
  String get restTasksNewTitle => 'Insert new Task';

  @override
  String get restTasksEditTitle => 'Update Task';

  @override
  String get restTasksFieldTitle => 'Title';

  @override
  String get restTasksFieldDescription => 'Description';

  @override
  String get restTasksFieldFirstName => 'First Name';

  @override
  String get restTasksFieldLastName => 'Last Name';

  @override
  String get restTasksFieldEmail => 'Email';

  @override
  String get restTasksFieldPhone => 'Phone';

  @override
  String get restTasksFieldGroup => 'Group';

  @override
  String restTasksDetailLine(String label, String value) {
    return '$label: $value';
  }

  @override
  String get restTasksTitleRequired => 'Please enter a title';

  @override
  String get restTasksCreate => 'Create new';

  @override
  String get restTasksUpdate => 'Update';

  @override
  String get restTasksSaveFailed =>
      'Could not save the task. Your text is kept, so you can try again.';

  @override
  String get restTasksDeleteTitle => 'Confirm Delete';

  @override
  String get restTasksDeleteMessage => 'Do you want to delete this task?';

  @override
  String get restTasksDeleteYes => 'Yes';

  @override
  String get restTasksDeleted => 'Task deleted.';

  @override
  String get restTasksDeleteFailed => 'Could not delete the task.';

  @override
  String get albumsTitle => 'Albums';

  @override
  String get albumsSummary =>
      'An album list from a mock API, with covers drawn on the device';

  @override
  String get albumsError => 'Failed to load albums.';

  @override
  String get albumsEmpty => 'No albums';

  @override
  String albumsCover(String title) {
    return 'Cover of $title';
  }

  @override
  String get aiTextTitle => 'AI Text (samples)';

  @override
  String get aiTextSummary =>
      'A text generation screen with prewritten sample replies';

  @override
  String get aiTextNotice =>
      'No AI model is used. Every reply is a prewritten sample, chosen on this device from the words in your prompt.';

  @override
  String get aiTextPrompt => 'Enter your prompt';

  @override
  String get aiTextGenerate => 'Generate';

  @override
  String get aiTextPromptRequired => 'Please enter a prompt.';

  @override
  String get aiTextError => 'Failed to generate text.';

  @override
  String get aiTextReplyLabel => 'Sample reply';

  @override
  String get aiTextReplyGreeting =>
      'Hello! This is a sample reply. A real text model would continue the conversation from here.';

  @override
  String get aiTextReplyFlutter =>
      'Sample reply: Flutter builds an app from widgets. Describe the screen for the current state, and the framework redraws it when the state changes.';

  @override
  String get aiTextReplyWeather =>
      'Sample reply: this app cannot check the weather, because it never goes online. Look outside, or carry an umbrella to be safe.';

  @override
  String get aiTextReplyFood =>
      'Sample reply: try fried rice with an egg and some vegetables. It is quick and uses what is already in the kitchen.';

  @override
  String get aiTextReplyStudy =>
      'Sample reply: study for 25 minutes, rest for 5, then explain what you learned in your own words.';

  @override
  String get aiTextReplyGeneralA =>
      'Sample reply: that is an interesting prompt. A real model would write new text about it.';

  @override
  String get aiTextReplyGeneralB =>
      'Sample reply: here is one idea. Split the question into smaller parts and answer them one at a time.';

  @override
  String get aiTextReplyGeneralC =>
      'Sample reply: once upon a time, a small app answered every question without ever leaving the phone.';

  @override
  String get mapDemoTitle => 'Offline Map';

  @override
  String get mapDemoSummary =>
      'Add, edit and delete places on a drawn sample map';

  @override
  String get mapDemoHint => 'Tap the map to add a place. Drag to move.';

  @override
  String get mapDemoMapLabel => 'Sample map with place markers';

  @override
  String get mapDemoNotToScale => 'Sample drawing, not a real map';

  @override
  String get mapDemoZoomIn => 'Zoom in';

  @override
  String get mapDemoZoomOut => 'Zoom out';

  @override
  String get mapDemoMyLocation => 'My location (sample)';

  @override
  String mapDemoCurrentLocation(String lat, String lng) {
    return 'Sample location: $lat, $lng';
  }

  @override
  String mapDemoSelected(String name, String coordinates) {
    return '$name — $coordinates';
  }

  @override
  String mapDemoCoordinates(String lat, String lng) {
    return 'Lat: $lat, Lng: $lng';
  }

  @override
  String get mapDemoAddPlace => 'Add place';

  @override
  String get mapDemoNewPlace => 'Save location';

  @override
  String get mapDemoEditPlace => 'Edit location';

  @override
  String get mapDemoName => 'Location name';

  @override
  String get mapDemoLatitude => 'Latitude';

  @override
  String get mapDemoLongitude => 'Longitude';

  @override
  String get mapDemoNameRequired => 'Please enter a name';

  @override
  String mapDemoNumberRange(int min, int max) {
    return 'Enter a number from $min to $max';
  }

  @override
  String get mapDemoDeleteTitle => 'Delete Location';

  @override
  String get mapDemoDeleteMessage =>
      'Are you sure you want to delete this location?';

  @override
  String get mapDemoEmpty => 'No places yet.';

  @override
  String get mapDemoBusy => 'Updating places...';

  @override
  String get mapDemoError => 'Could not use the sample places.';

  @override
  String get musicTitle => 'Music Player';

  @override
  String get musicSummary =>
      'Play, pause and stop a melody bundled with the app';

  @override
  String get musicTrack => 'Sample melody, made for this app';

  @override
  String get musicPlay => 'Play';

  @override
  String get musicPause => 'Pause';

  @override
  String get musicStop => 'Stop';

  @override
  String get musicLoading => 'Loading...';

  @override
  String get musicStopped => 'Stopped';

  @override
  String get musicPlaying => 'Playing...';

  @override
  String get musicPaused => 'Paused';

  @override
  String get musicError => 'Could not play the sound.';

  @override
  String musicTime(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get basicsStateTitle => 'State & counters';

  @override
  String get basicsStateSummary =>
      'setState, separate counters and fresh state on each screen';

  @override
  String get basicsStateTabCounter => 'Counter';

  @override
  String get basicsStateTabTwo => 'Two counters';

  @override
  String get basicsStateWelcome => 'Hello, welcome to the counter app!';

  @override
  String get basicsStatePressed =>
      'You have pressed the button this many times:';

  @override
  String get basicsStateAddOne => 'Increment';

  @override
  String get basicsStateAddTwo => 'Increment twice';

  @override
  String get basicsStateSubtract => 'Decrement';

  @override
  String get basicsStateSetTen => 'Set to 10';

  @override
  String get basicsStateReset => 'Set to 0';

  @override
  String basicsStateCounterValue(String number, String count) {
    return 'Counter $number: $count';
  }

  @override
  String basicsStateCounterAdd(String number) {
    return 'Increment counter $number';
  }

  @override
  String get basicsStateOpenScreen => 'Open another screen';

  @override
  String get basicsStateScreenTitle => 'WOWZERS';

  @override
  String basicsStateScreenNumber(String number) {
    return 'Screen $number';
  }

  @override
  String get basicsStateThirdScreen => 'Go to screen 3';

  @override
  String get basicsStateBack => 'Go back';

  @override
  String get basicsLayoutTitle => 'Layout & responsive';

  @override
  String get basicsLayoutSummary =>
      'MediaQuery, OrientationBuilder, LayoutBuilder and OverflowBar';

  @override
  String get basicsLayoutTabScreen => 'Screen size';

  @override
  String get basicsLayoutTabOrientation => 'Orientation';

  @override
  String get basicsLayoutTabBreakpoints => 'Breakpoints';

  @override
  String get basicsLayoutTabOverflow => 'OverflowBar';

  @override
  String basicsLayoutInfo(String width, String height, String orientation) {
    return 'Width: $width\nHeight: $height\nOrientation: $orientation';
  }

  @override
  String basicsLayoutOrientationName(String orientation) {
    String _temp0 = intl.Intl.selectLogic(orientation, {
      'portrait': 'portrait',
      'other': 'landscape',
    });
    return '$_temp0';
  }

  @override
  String get basicsLayoutWideBox => 'Responsive Container';

  @override
  String get basicsLayoutPortrait => 'Portrait Layout';

  @override
  String get basicsLayoutLandscape => 'Landscape Layout';

  @override
  String basicsLayoutNumber(String number) {
    String _temp0 = intl.Intl.selectLogic(number, {
      'n1': 'One',
      'n2': 'Two',
      'n3': 'Three',
      'n4': 'Four',
      'n5': 'Five',
      'n6': 'Six',
      'n7': 'Seven',
      'n8': 'Eight',
      'n9': 'Nine',
      'n10': 'Ten',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String basicsLayoutColumns(String width, String columns) {
    return 'Available width $width: $columns columns';
  }

  @override
  String get basicsLayoutOverflowHint =>
      'OverflowBar keeps these icons in a row, and stacks them when they do not fit.';

  @override
  String get basicsNavigationTitle => 'Navigation & passing data';

  @override
  String get basicsNavigationSummary =>
      'Push, pop, a drawer, and data sent to the next page and back';

  @override
  String get basicsNavigationTabPush => 'Push and pop';

  @override
  String get basicsNavigationTabData => 'Pass data';

  @override
  String get basicsNavigationGoSecond => 'Go to second screen';

  @override
  String get basicsNavigationSecondTitle => 'Second Screen';

  @override
  String get basicsNavigationGoBackFirst => 'Go back to first screen';

  @override
  String get basicsNavigationMenuHint =>
      'The menu button at the top right opens the drawer.';

  @override
  String get basicsNavigationDrawerHeader => 'Drawer Header';

  @override
  String basicsNavigationItem(String number) {
    return 'Item $number';
  }

  @override
  String basicsNavigationLastChoice(String item) {
    return 'Last menu choice: $item';
  }

  @override
  String get basicsNavigationFirstName => 'First name';

  @override
  String get basicsNavigationLastName => 'Last name';

  @override
  String get basicsNavigationEmail => 'Email';

  @override
  String get basicsNavigationPhone => 'Phone';

  @override
  String get basicsNavigationFirstNameRequired => 'Please enter a first name';

  @override
  String get basicsNavigationLastNameRequired => 'Please enter a last name';

  @override
  String get basicsNavigationEmailRequired => 'Please enter an email address';

  @override
  String get basicsNavigationEmailInvalid => 'Enter a valid email address';

  @override
  String get basicsNavigationPhoneRequired => 'Please enter a phone number';

  @override
  String get basicsNavigationPhoneInvalid =>
      'Enter a phone number with 6 to 15 digits';

  @override
  String get basicsNavigationSend => 'Send data';

  @override
  String get basicsNavigationPageTwo => 'Page two';

  @override
  String basicsNavigationShowFirstName(String value) {
    return 'First name: $value';
  }

  @override
  String basicsNavigationShowLastName(String value) {
    return 'Last name: $value';
  }

  @override
  String basicsNavigationShowEmail(String value) {
    return 'Email: $value';
  }

  @override
  String basicsNavigationShowPhone(String value) {
    return 'Phone: $value';
  }

  @override
  String get basicsNavigationReplyLabel => 'Reply to page one';

  @override
  String get basicsNavigationReplyRequired => 'Please type a reply';

  @override
  String get basicsNavigationSendBack => 'Send back';

  @override
  String basicsNavigationReply(String reply) {
    return 'Reply from page two: $reply';
  }

  @override
  String get basicsNavigationNoReply => 'Page two closed without a reply';

  @override
  String get basicsFormsTitle => 'Forms & input';

  @override
  String get basicsFormsSummary =>
      'Text fields, saved input, a demo login and contact details';

  @override
  String get basicsFormsTabText => 'Text input';

  @override
  String get basicsFormsTabSaved => 'Saved list';

  @override
  String get basicsFormsTabLogin => 'Login';

  @override
  String get basicsFormsTabInfo => 'Contact info';

  @override
  String get basicsFormsEchoLabel => 'Enter some text';

  @override
  String get basicsFormsEchoRequired => 'Please enter some text';

  @override
  String get basicsFormsSubmit => 'Submit';

  @override
  String get basicsFormsClear => 'Clear';

  @override
  String basicsFormsEchoResult(String text) {
    return 'You entered: $text';
  }

  @override
  String get basicsFormsSaveLabel => 'Enter something';

  @override
  String get basicsFormsSaveRequired => 'Please enter something to save';

  @override
  String get basicsFormsClearField => 'Clear the field';

  @override
  String get basicsFormsNoSaved => 'No items saved yet!';

  @override
  String get basicsFormsLoadFailed => 'Could not read the saved items.';

  @override
  String get basicsFormsSaveFailed =>
      'Could not save. The new item may be gone after you leave.';

  @override
  String basicsFormsDemoAccount(String username, String password) {
    return 'Demo account. Username: $username  Password: $password';
  }

  @override
  String get basicsFormsUsername => 'Username';

  @override
  String get basicsFormsPassword => 'Password';

  @override
  String get basicsFormsUsernameRequired => 'Please enter a username';

  @override
  String get basicsFormsPasswordRequired => 'Please enter a password';

  @override
  String get basicsFormsLogin => 'Login';

  @override
  String get basicsFormsLoginFailed => 'Invalid username or password!';

  @override
  String basicsFormsWelcome(String username) {
    return 'Welcome, $username';
  }

  @override
  String basicsFormsLoggedIn(String username) {
    return 'You are logged in as $username';
  }

  @override
  String get basicsFormsLogout => 'Logout';

  @override
  String get basicsFormsInfoHeading => 'Enter your contact details';

  @override
  String get basicsFormsEmail => 'Email';

  @override
  String get basicsFormsName => 'Name';

  @override
  String get basicsFormsPhone => 'Phone';

  @override
  String get basicsFormsEmailHint => 'e.g. sample@example.com';

  @override
  String get basicsFormsNameHint => 'e.g. Sample Name';

  @override
  String get basicsFormsPhoneHint => 'e.g. 000-000-0000';

  @override
  String get basicsFormsEmailRequired => 'Please enter an email address';

  @override
  String get basicsFormsEmailInvalid => 'Enter a valid email address';

  @override
  String get basicsFormsNameRequired => 'Please enter a name';

  @override
  String get basicsFormsPhoneRequired => 'Please enter a phone number';

  @override
  String get basicsFormsPhoneInvalid =>
      'Enter a phone number with 6 to 15 digits';

  @override
  String get basicsFormsShowInfo => 'Show info';

  @override
  String basicsFormsInfoResult(String email, String name, String phone) {
    return 'Email: $email\nName: $name\nPhone: $phone';
  }

  @override
  String get basicsClockTitle => 'Clock & buttons';

  @override
  String get basicsClockSummary =>
      'A live clock, a button counter, and typed numbers added up';

  @override
  String get basicsClockTabClock => 'Clock';

  @override
  String get basicsClockTabButton => 'Button';

  @override
  String get basicsClockTabAdd => 'Type and add';

  @override
  String get basicsClockHello => 'Hello World!';

  @override
  String get basicsClockSecondText => 'This is another text box';

  @override
  String get basicsClockThirdText => 'And this is a third one';

  @override
  String get basicsClockWelcome => 'Welcome to Flutter!';

  @override
  String get basicsClockBuild => 'Let\'s build something amazing.';

  @override
  String get basicsClockPressMe => 'Press Me';

  @override
  String basicsClockCounter(String count) {
    return 'Counter: $count';
  }

  @override
  String get basicsClockHi => 'Hi!';

  @override
  String get basicsClockTypeHint => 'Type something here';

  @override
  String get basicsClockAdd => 'Press me!';

  @override
  String get basicsClockNumberError =>
      'Enter a whole number from 0 to 1,000,000,000';

  @override
  String basicsClockSum(String sum) {
    return 'Sum: $sum';
  }

  @override
  String get basicsHtmlTitle => 'Change HTML text';

  @override
  String get basicsHtmlSummary =>
      'A local page in a WebView, with your text escaped';

  @override
  String get basicsHtmlInitial => 'Hello, World!';

  @override
  String get basicsHtmlInput => 'Enter new text';

  @override
  String get basicsHtmlRequired => 'Please enter some text';

  @override
  String get basicsHtmlChange => 'Change Text';

  @override
  String get basicsHtmlNote =>
      'JavaScript is off. The app rebuilds the page with your text escaped.';
}
