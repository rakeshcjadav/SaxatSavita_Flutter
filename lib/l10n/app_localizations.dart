import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('gu'),
  ];

  /// No description provided for @sampRakhjo.
  ///
  /// In en, this message translates to:
  /// **'Samp rakhjo'**
  String get sampRakhjo;

  /// No description provided for @sakshatSavita.
  ///
  /// In en, this message translates to:
  /// **'Sakshat Savita'**
  String get sakshatSavita;

  /// No description provided for @aashirvachan.
  ///
  /// In en, this message translates to:
  /// **'Aashirvachan'**
  String get aashirvachan;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @readingStatistics.
  ///
  /// In en, this message translates to:
  /// **'Reading Statistics'**
  String get readingStatistics;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get totalTime;

  /// No description provided for @sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get sessions;

  /// No description provided for @kirans.
  ///
  /// In en, this message translates to:
  /// **'Kirans'**
  String get kirans;

  /// No description provided for @activePlan.
  ///
  /// In en, this message translates to:
  /// **'Active Reading Plan'**
  String get activePlan;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @noActivePlan.
  ///
  /// In en, this message translates to:
  /// **'No Active Reading Plan'**
  String get noActivePlan;

  /// No description provided for @noActivePlanMessage.
  ///
  /// In en, this message translates to:
  /// **'Create a personalized reading plan to track your daily progress and stay motivated.'**
  String get noActivePlanMessage;

  /// No description provided for @createPlan.
  ///
  /// In en, this message translates to:
  /// **'Create Plan'**
  String get createPlan;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @noActivityYet.
  ///
  /// In en, this message translates to:
  /// **'No reading activity yet'**
  String get noActivityYet;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// No description provided for @longestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest Streak'**
  String get longestStreak;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get goodEvening;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @plan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get plan;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @quotes.
  ///
  /// In en, this message translates to:
  /// **'Quotes'**
  String get quotes;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @information_section.
  ///
  /// In en, this message translates to:
  /// **'Information Section'**
  String get information_section;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @reading_history.
  ///
  /// In en, this message translates to:
  /// **'Reading History'**
  String get reading_history;

  /// No description provided for @reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get reading;

  /// No description provided for @loginWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get loginWithGoogle;

  /// No description provided for @loginWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get loginWithApple;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Application Language'**
  String get language;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @part1.
  ///
  /// In en, this message translates to:
  /// **'Part 1'**
  String get part1;

  /// No description provided for @part2.
  ///
  /// In en, this message translates to:
  /// **'Part 2'**
  String get part2;

  /// No description provided for @part3.
  ///
  /// In en, this message translates to:
  /// **'Part 3'**
  String get part3;

  /// No description provided for @part4.
  ///
  /// In en, this message translates to:
  /// **'Part 4'**
  String get part4;

  /// No description provided for @part5.
  ///
  /// In en, this message translates to:
  /// **'Part 5'**
  String get part5;

  /// No description provided for @read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// No description provided for @preface.
  ///
  /// In en, this message translates to:
  /// **'Preface'**
  String get preface;

  /// No description provided for @kiran_start.
  ///
  /// In en, this message translates to:
  /// **'।। સ્વામિનારાયણ હરે, સ્વામિનારાયણ હરે ।।'**
  String get kiran_start;

  /// No description provided for @kiran_end.
  ///
  /// In en, this message translates to:
  /// **'શ્રી સહજાનંદસ્વામી મહારાજની જય'**
  String get kiran_end;

  /// No description provided for @kiran_place.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get kiran_place;

  /// No description provided for @filter_by_village.
  ///
  /// In en, this message translates to:
  /// **'Filter by village'**
  String get filter_by_village;

  /// No description provided for @all_villages.
  ///
  /// In en, this message translates to:
  /// **'All villages'**
  String get all_villages;

  /// No description provided for @kiran_venue.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get kiran_venue;

  /// No description provided for @kiran_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get kiran_date;

  /// No description provided for @kiran_moral.
  ///
  /// In en, this message translates to:
  /// **'Teaching'**
  String get kiran_moral;

  /// No description provided for @kiran_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get kiran_history;

  /// No description provided for @kiran_summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get kiran_summary;

  /// No description provided for @kiran_info.
  ///
  /// In en, this message translates to:
  /// **'Kiran Info'**
  String get kiran_info;

  /// No description provided for @kiran_info_short.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get kiran_info_short;

  /// No description provided for @kiran_info_ai_generated.
  ///
  /// In en, this message translates to:
  /// **'AI generated'**
  String get kiran_info_ai_generated;

  /// No description provided for @tag_line.
  ///
  /// In en, this message translates to:
  /// **'।। વિચાર કરો તો ખબર પડે ।।'**
  String get tag_line;

  /// No description provided for @kiran.
  ///
  /// In en, this message translates to:
  /// **'Kiran'**
  String get kiran;

  /// No description provided for @font_size.
  ///
  /// In en, this message translates to:
  /// **'Reading text size'**
  String get font_size;

  /// No description provided for @app_font_size.
  ///
  /// In en, this message translates to:
  /// **'App text size'**
  String get app_font_size;

  /// No description provided for @line_height.
  ///
  /// In en, this message translates to:
  /// **'Line Height'**
  String get line_height;

  /// No description provided for @theme_color.
  ///
  /// In en, this message translates to:
  /// **'Theme Color'**
  String get theme_color;

  /// No description provided for @theme_variant.
  ///
  /// In en, this message translates to:
  /// **'Theme Variant'**
  String get theme_variant;

  /// No description provided for @theme_mode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get theme_mode;

  /// No description provided for @theme_contrast.
  ///
  /// In en, this message translates to:
  /// **'Theme Contrast'**
  String get theme_contrast;

  /// No description provided for @reading_speed.
  ///
  /// In en, this message translates to:
  /// **'Reading Speed'**
  String get reading_speed;

  /// No description provided for @select_language.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get select_language;

  /// Indicates how many times the user has read a particular item.
  ///
  /// In en, this message translates to:
  /// **'Read {count} times'**
  String reading_count(int count);

  /// No description provided for @kiran_read_finished.
  ///
  /// In en, this message translates to:
  /// **'Read the kiran'**
  String get kiran_read_finished;

  /// No description provided for @kiran_read_finished_message.
  ///
  /// In en, this message translates to:
  /// **'You have read this kiran {count} times.'**
  String kiran_read_finished_message(Object count);

  /// No description provided for @not_yet_read.
  ///
  /// In en, this message translates to:
  /// **'Not yet read'**
  String get not_yet_read;

  /// Indicates the last date the user read a particular item.
  ///
  /// In en, this message translates to:
  /// **'{time},{date}'**
  String last_read(DateTime time, DateTime date);

  /// Indicates the format for displaying time.
  ///
  /// In en, this message translates to:
  /// **'{time}'**
  String time_format(DateTime time);

  /// Indicates the estimated time to read a particular item.
  ///
  /// In en, this message translates to:
  /// **'{time}'**
  String time_to_read(String time);

  /// Indicates the number of words in a particular item.
  ///
  /// In en, this message translates to:
  /// **'Number of words : {count}'**
  String word_count(int count);

  /// No description provided for @words_per_minute.
  ///
  /// In en, this message translates to:
  /// **'words per min'**
  String get words_per_minute;

  /// No description provided for @header_slok.
  ///
  /// In en, this message translates to:
  /// **'।। શ્રી સ્વામિનારાયણો વિજયતેતરામ્‌ ।।\n\nશ્રી સહજાનંદ સંસ્કારધામ\nમહામંત્રપીઠ - ફરેણી'**
  String get header_slok;

  /// No description provided for @search_kiranas.
  ///
  /// In en, this message translates to:
  /// **'Search kiranas by title or content...'**
  String get search_kiranas;

  /// No description provided for @search_all_kiranas.
  ///
  /// In en, this message translates to:
  /// **'Search through all Kirans'**
  String get search_all_kiranas;

  /// No description provided for @enter_keywords.
  ///
  /// In en, this message translates to:
  /// **'Enter keywords to find relevant content'**
  String get enter_keywords;

  /// No description provided for @no_results_found.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get no_results_found;

  /// No description provided for @try_different_keywords.
  ///
  /// In en, this message translates to:
  /// **'Try different keywords or check spelling'**
  String get try_different_keywords;

  /// Number of search results
  ///
  /// In en, this message translates to:
  /// **'{count} results found'**
  String results_found(int count);

  /// No description provided for @search_min_chars.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 2 characters to search'**
  String get search_min_chars;

  /// No description provided for @content_match.
  ///
  /// In en, this message translates to:
  /// **'Kiran Content'**
  String get content_match;

  /// No description provided for @title_match.
  ///
  /// In en, this message translates to:
  /// **'Kiran Title'**
  String get title_match;

  /// No description provided for @haribhakt_match.
  ///
  /// In en, this message translates to:
  /// **'Haribhakt'**
  String get haribhakt_match;

  /// No description provided for @haribhakts.
  ///
  /// In en, this message translates to:
  /// **'Haribhakts'**
  String get haribhakts;

  /// No description provided for @haribhakt_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search haribhakt names'**
  String get haribhakt_search_hint;

  /// No description provided for @haribhakt_empty.
  ///
  /// In en, this message translates to:
  /// **'No named haribhakts found'**
  String get haribhakt_empty;

  /// No description provided for @haribhakt_no_matches.
  ///
  /// In en, this message translates to:
  /// **'No haribhakts match this search'**
  String get haribhakt_no_matches;

  /// No description provided for @haribhakt_role_host.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get haribhakt_role_host;

  /// No description provided for @haribhakt_role_reader.
  ///
  /// In en, this message translates to:
  /// **'Reader'**
  String get haribhakt_role_reader;

  /// No description provided for @haribhakt_role_question.
  ///
  /// In en, this message translates to:
  /// **'Asked'**
  String get haribhakt_role_question;

  /// No description provided for @haribhakt_role_mentioned.
  ///
  /// In en, this message translates to:
  /// **'Mentioned'**
  String get haribhakt_role_mentioned;

  /// No description provided for @haribhakt_questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get haribhakt_questions;

  /// Number of kirans a haribhakt appears in
  ///
  /// In en, this message translates to:
  /// **'{count} kirans'**
  String haribhakt_kiran_count(int count);

  /// Number of people in the haribhakt list
  ///
  /// In en, this message translates to:
  /// **'{count} haribhakts'**
  String haribhakt_people_count(int count);

  /// How many kirans this person hosted
  ///
  /// In en, this message translates to:
  /// **'{count} as host'**
  String haribhakt_host_count(int count);

  /// How many kirans this person read
  ///
  /// In en, this message translates to:
  /// **'{count} as reader'**
  String haribhakt_reader_count(int count);

  /// How many kirans this person asked a question in
  ///
  /// In en, this message translates to:
  /// **'{count} asked'**
  String haribhakt_question_count(int count);

  /// How many kirans mention this person in the talk
  ///
  /// In en, this message translates to:
  /// **'{count} mentioned'**
  String haribhakt_mentioned_count(int count);

  /// No description provided for @haribhakt_sort_name.
  ///
  /// In en, this message translates to:
  /// **'Sort by name'**
  String get haribhakt_sort_name;

  /// No description provided for @haribhakt_sort_count.
  ///
  /// In en, this message translates to:
  /// **'Sort by kirans'**
  String get haribhakt_sort_count;

  /// No description provided for @haribhakt_filter_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get haribhakt_filter_all;

  /// No description provided for @haribhakt_try_different_name.
  ///
  /// In en, this message translates to:
  /// **'Try a different name'**
  String get haribhakt_try_different_name;

  /// No description provided for @haribhakt_open_profile.
  ///
  /// In en, this message translates to:
  /// **'Open profile'**
  String get haribhakt_open_profile;

  /// No description provided for @haribhakt_chip_hint.
  ///
  /// In en, this message translates to:
  /// **'Tap to find in kiran. Long-press to open profile.'**
  String get haribhakt_chip_hint;

  /// No description provided for @swami_match.
  ///
  /// In en, this message translates to:
  /// **'Swami'**
  String get swami_match;

  /// No description provided for @swamis.
  ///
  /// In en, this message translates to:
  /// **'Swamis'**
  String get swamis;

  /// No description provided for @swami_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search swami names'**
  String get swami_search_hint;

  /// No description provided for @swami_empty.
  ///
  /// In en, this message translates to:
  /// **'No named swamis found'**
  String get swami_empty;

  /// No description provided for @swami_no_matches.
  ///
  /// In en, this message translates to:
  /// **'No swamis match this search'**
  String get swami_no_matches;

  /// Number of people in the swami list
  ///
  /// In en, this message translates to:
  /// **'{count} swamis'**
  String swami_people_count(int count);

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'Haribhakts & Swamis'**
  String get people;

  /// No description provided for @people_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search names'**
  String get people_search_hint;

  /// No description provided for @people_empty.
  ///
  /// In en, this message translates to:
  /// **'No named people found'**
  String get people_empty;

  /// No description provided for @people_no_matches.
  ///
  /// In en, this message translates to:
  /// **'No names match this search'**
  String get people_no_matches;

  /// Number of haribhakts and swamis in the combined list
  ///
  /// In en, this message translates to:
  /// **'{count} names'**
  String people_count(int count);

  /// Link to the full kiran list for one haribhakt
  ///
  /// In en, this message translates to:
  /// **'See all kirans for {name}'**
  String see_all_kirans_for(String name);

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @clear_all_filters.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clear_all_filters;

  /// No description provided for @match_type.
  ///
  /// In en, this message translates to:
  /// **'Match Type'**
  String get match_type;

  /// No description provided for @book_parts.
  ///
  /// In en, this message translates to:
  /// **'Book Parts'**
  String get book_parts;

  /// No description provided for @no_filtered_results.
  ///
  /// In en, this message translates to:
  /// **'No results match current filters'**
  String get no_filtered_results;

  /// No description provided for @adjust_filters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filter settings'**
  String get adjust_filters;

  /// Shows filtered vs total results
  ///
  /// In en, this message translates to:
  /// **'{filtered} of {total} results shown'**
  String results_filtered(int filtered, int total);

  /// No description provided for @expand_filters.
  ///
  /// In en, this message translates to:
  /// **'Expand Filters'**
  String get expand_filters;

  /// No description provided for @collapse_filters.
  ///
  /// In en, this message translates to:
  /// **'Collapse Filters'**
  String get collapse_filters;

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search in this kiran... (Enter: search)'**
  String get search_hint;

  /// No description provided for @no_match_found.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get no_match_found;

  /// No description provided for @search_in_kiran.
  ///
  /// In en, this message translates to:
  /// **'Search in Kiran'**
  String get search_in_kiran;

  /// No description provided for @close_search.
  ///
  /// In en, this message translates to:
  /// **'Close Search'**
  String get close_search;

  /// No description provided for @edit_notes.
  ///
  /// In en, this message translates to:
  /// **'Edit Notes'**
  String get edit_notes;

  /// No description provided for @save_notes.
  ///
  /// In en, this message translates to:
  /// **'Save Notes'**
  String get save_notes;

  /// No description provided for @add_notes.
  ///
  /// In en, this message translates to:
  /// **'Add Notes'**
  String get add_notes;

  /// No description provided for @notes_hint.
  ///
  /// In en, this message translates to:
  /// **'Add your personal notes here...'**
  String get notes_hint;

  /// No description provided for @notesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notes saved successfully'**
  String get notesSaved;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteNoteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this note?'**
  String get deleteNoteConfirm;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @noteDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Note deleted successfully'**
  String get noteDeletedSuccess;

  /// No description provided for @errorDeletingNote.
  ///
  /// In en, this message translates to:
  /// **'Error deleting note: {error}'**
  String errorDeletingNote(String error);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days} days ago'**
  String daysAgo(int days);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours ago'**
  String hoursAgo(int hours);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes ago'**
  String minutesAgo(int minutes);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @lastModified.
  ///
  /// In en, this message translates to:
  /// **'Last Modified'**
  String get lastModified;

  /// No description provided for @searchNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Search notes and titles...'**
  String get searchNotesHint;

  /// No description provided for @notesCount.
  ///
  /// In en, this message translates to:
  /// **'{filtered} of {total} notes'**
  String notesCount(int filtered, int total);

  /// No description provided for @sortedBy.
  ///
  /// In en, this message translates to:
  /// **'Sorted by {sortName} {direction}'**
  String sortedBy(String sortName, String direction);

  /// No description provided for @noNotesFound.
  ///
  /// In en, this message translates to:
  /// **'No Notes Found'**
  String get noNotesFound;

  /// No description provided for @startTakingNotes.
  ///
  /// In en, this message translates to:
  /// **'Start taking notes while reading Kiranas'**
  String get startTakingNotes;

  /// No description provided for @noMatchingNotes.
  ///
  /// In en, this message translates to:
  /// **'No matching notes'**
  String get noMatchingNotes;

  /// No description provided for @characters.
  ///
  /// In en, this message translates to:
  /// **'characters'**
  String get characters;

  /// No description provided for @tapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit'**
  String get tapToEdit;

  /// No description provided for @adjustSearchFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or filters'**
  String get adjustSearchFilters;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get editNote;

  /// No description provided for @viewKiran.
  ///
  /// In en, this message translates to:
  /// **'View Kiran'**
  String get viewKiran;

  /// No description provided for @deleteNote.
  ///
  /// In en, this message translates to:
  /// **'Delete Note'**
  String get deleteNote;

  /// No description provided for @bookPart.
  ///
  /// In en, this message translates to:
  /// **'Book Part'**
  String get bookPart;

  /// No description provided for @noteLength.
  ///
  /// In en, this message translates to:
  /// **'Note Length'**
  String get noteLength;

  /// No description provided for @bookParts.
  ///
  /// In en, this message translates to:
  /// **'Book Parts:'**
  String get bookParts;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @favoriteKiranSuccess.
  ///
  /// In en, this message translates to:
  /// **'Kiran favorited successfully'**
  String get favoriteKiranSuccess;

  /// No description provided for @showFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Show Favorites Only'**
  String get showFavoritesOnly;

  /// No description provided for @showAllKirans.
  ///
  /// In en, this message translates to:
  /// **'Show All Kirans'**
  String get showAllKirans;

  /// No description provided for @noFavoriteKirans.
  ///
  /// In en, this message translates to:
  /// **'No Favorite Kirans'**
  String get noFavoriteKirans;

  /// No description provided for @noFavoriteKiransMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon on any Kiran to add it to favorites'**
  String get noFavoriteKiransMessage;

  /// No description provided for @readingHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading History'**
  String get readingHistoryTitle;

  /// No description provided for @totalReadingTime.
  ///
  /// In en, this message translates to:
  /// **'Total Reading Time'**
  String get totalReadingTime;

  /// No description provided for @readingSessions.
  ///
  /// In en, this message translates to:
  /// **'Reading Sessions'**
  String get readingSessions;

  /// No description provided for @noReadingHistory.
  ///
  /// In en, this message translates to:
  /// **'No Reading History'**
  String get noReadingHistory;

  /// No description provided for @startReadingMessage.
  ///
  /// In en, this message translates to:
  /// **'Start reading Kiranas to track your progress'**
  String get startReadingMessage;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @older.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get older;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @readingSession.
  ///
  /// In en, this message translates to:
  /// **'Reading Session'**
  String get readingSession;

  /// No description provided for @short_reading_session_discarded.
  ///
  /// In en, this message translates to:
  /// **'Reading session too short — discarded'**
  String get short_reading_session_discarded;

  /// No description provided for @filterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get filterByCategory;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @expandAll.
  ///
  /// In en, this message translates to:
  /// **'Expand All'**
  String get expandAll;

  /// No description provided for @collapseAll.
  ///
  /// In en, this message translates to:
  /// **'Collapse All'**
  String get collapseAll;

  /// No description provided for @filterByDate.
  ///
  /// In en, this message translates to:
  /// **'Filter by Date'**
  String get filterByDate;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @allYears.
  ///
  /// In en, this message translates to:
  /// **'All Years'**
  String get allYears;

  /// No description provided for @allMonths.
  ///
  /// In en, this message translates to:
  /// **'All Months'**
  String get allMonths;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @dailyChart.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyChart;

  /// No description provided for @weeklyChart.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weeklyChart;

  /// No description provided for @partsChart.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get partsChart;

  /// No description provided for @durationChart.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationChart;

  /// No description provided for @dailyReadingMinutes.
  ///
  /// In en, this message translates to:
  /// **'Daily Reading Minutes'**
  String get dailyReadingMinutes;

  /// No description provided for @weeklyReadingHours.
  ///
  /// In en, this message translates to:
  /// **'Weekly Reading Hours'**
  String get weeklyReadingHours;

  /// No description provided for @readingDistributionByParts.
  ///
  /// In en, this message translates to:
  /// **'Reading Distribution by Parts'**
  String get readingDistributionByParts;

  /// No description provided for @readingSessionDurationAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Reading Session Duration Analysis'**
  String get readingSessionDurationAnalysis;

  /// No description provided for @noAnalyticsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Analytics Available'**
  String get noAnalyticsAvailable;

  /// No description provided for @startReadingForAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Start reading to see your analytics and insights.'**
  String get startReadingForAnalytics;

  /// No description provided for @chartMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get chartMinutesLabel;

  /// No description provided for @chartHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get chartHoursLabel;

  /// No description provided for @chartSessionsLabel.
  ///
  /// In en, this message translates to:
  /// **'sessions'**
  String get chartSessionsLabel;

  /// No description provided for @dailyChartDescription.
  ///
  /// In en, this message translates to:
  /// **'Track your daily reading habits with this line chart showing minutes read per day over the last 30 days. Peaks indicate your most productive reading days.'**
  String get dailyChartDescription;

  /// No description provided for @dailyChartLatestRange.
  ///
  /// In en, this message translates to:
  /// **'Latest ← • → 30 days back'**
  String get dailyChartLatestRange;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @offlineMessage.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Please check your internet connection.'**
  String get offlineMessage;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @onlineMessage.
  ///
  /// In en, this message translates to:
  /// **'You are online.'**
  String get onlineMessage;

  /// No description provided for @weeklyChartDescription.
  ///
  /// In en, this message translates to:
  /// **'View your weekly reading patterns with this bar chart displaying total hours read per week over the last 12 weeks. Helps identify consistent reading periods.'**
  String get weeklyChartDescription;

  /// No description provided for @partsChartDescription.
  ///
  /// In en, this message translates to:
  /// **'See how your reading is distributed across different parts of the book with this pie chart. Shows the percentage breakdown of your reading sessions by part.'**
  String get partsChartDescription;

  /// No description provided for @durationChartDescription.
  ///
  /// In en, this message translates to:
  /// **'Analyze your reading session lengths with this bar chart. Groups your sessions by duration ranges to help you understand your reading stamina patterns.'**
  String get durationChartDescription;

  /// No description provided for @settings_saved.
  ///
  /// In en, this message translates to:
  /// **'ettings saved successfully'**
  String get settings_saved;

  /// No description provided for @changes_discarded.
  ///
  /// In en, this message translates to:
  /// **'Changes discarded'**
  String get changes_discarded;

  /// No description provided for @unsaved_changes.
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get unsaved_changes;

  /// No description provided for @unsaved_changes_message.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. What would you like to do?'**
  String get unsaved_changes_message;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @you_have_unsaved_changes.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes'**
  String get you_have_unsaved_changes;

  /// No description provided for @discard_changes.
  ///
  /// In en, this message translates to:
  /// **'Discard Changes'**
  String get discard_changes;

  /// No description provided for @save_settings.
  ///
  /// In en, this message translates to:
  /// **'Save Settings'**
  String get save_settings;

  /// No description provided for @reading_plans.
  ///
  /// In en, this message translates to:
  /// **'Reading Plans'**
  String get reading_plans;

  /// No description provided for @reading_plans_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get reading_plans_today;

  /// No description provided for @reading_plans_my_plans.
  ///
  /// In en, this message translates to:
  /// **'My Plans'**
  String get reading_plans_my_plans;

  /// No description provided for @reading_plans_progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get reading_plans_progress;

  /// No description provided for @today_goal_achieved.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Goal Achieved!'**
  String get today_goal_achieved;

  /// No description provided for @today_progress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Progress'**
  String get today_progress;

  /// No description provided for @reading_time.
  ///
  /// In en, this message translates to:
  /// **'Reading Time'**
  String get reading_time;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @quick_actions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quick_actions;

  /// No description provided for @start_reading.
  ///
  /// In en, this message translates to:
  /// **'Start Reading'**
  String get start_reading;

  /// No description provided for @edit_plan.
  ///
  /// In en, this message translates to:
  /// **'Edit Plan'**
  String get edit_plan;

  /// No description provided for @test_reminder.
  ///
  /// In en, this message translates to:
  /// **'Test Reminder'**
  String get test_reminder;

  /// No description provided for @your_statistics.
  ///
  /// In en, this message translates to:
  /// **'Your Statistics'**
  String get your_statistics;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @this_week.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get this_week;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'goals'**
  String get goals;

  /// No description provided for @total_time.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get total_time;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @excellent_work_today.
  ///
  /// In en, this message translates to:
  /// **'Excellent work today! You\'re building a powerful spiritual habit. 🌟'**
  String get excellent_work_today;

  /// Message when user has a long streak
  ///
  /// In en, this message translates to:
  /// **'You\'re on fire! {streak} days streak. Keep the momentum going! 🔥'**
  String on_fire_streak(int streak);

  /// No description provided for @great_start.
  ///
  /// In en, this message translates to:
  /// **'Great start! Every minute of spiritual reading counts. 📚'**
  String get great_start;

  /// No description provided for @ready_to_start.
  ///
  /// In en, this message translates to:
  /// **'Ready to start today\'s spiritual journey? Your wisdom awaits! ✨'**
  String get ready_to_start;

  /// No description provided for @already_active.
  ///
  /// In en, this message translates to:
  /// **'Already Active'**
  String get already_active;

  /// No description provided for @set_as_active.
  ///
  /// In en, this message translates to:
  /// **'Set as Active'**
  String get set_as_active;

  /// No description provided for @reading_plans_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get reading_plans_edit;

  /// No description provided for @reading_plans_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get reading_plans_delete;

  /// No description provided for @last_30_days_progress.
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days Progress'**
  String get last_30_days_progress;

  /// No description provided for @progress_calendar.
  ///
  /// In en, this message translates to:
  /// **'Progress Calendar'**
  String get progress_calendar;

  /// No description provided for @goal_achieved.
  ///
  /// In en, this message translates to:
  /// **'Goal Achieved'**
  String get goal_achieved;

  /// No description provided for @partial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get partial;

  /// No description provided for @started.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get started;

  /// No description provided for @no_activity.
  ///
  /// In en, this message translates to:
  /// **'No Activity'**
  String get no_activity;

  /// No description provided for @no_reading_plan.
  ///
  /// In en, this message translates to:
  /// **'No Reading Plan'**
  String get no_reading_plan;

  /// No description provided for @create_first_reading_plan.
  ///
  /// In en, this message translates to:
  /// **'Create your first reading plan to start building a consistent spiritual reading habit.'**
  String get create_first_reading_plan;

  /// No description provided for @create_reading_plan.
  ///
  /// In en, this message translates to:
  /// **'Create Reading Plan'**
  String get create_reading_plan;

  /// No description provided for @plan_details_coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Plan details page coming soon!'**
  String get plan_details_coming_soon;

  /// Message when a plan is set as active
  ///
  /// In en, this message translates to:
  /// **'{title} is now your active plan'**
  String plan_now_active(String title);

  /// No description provided for @delete_reading_plan.
  ///
  /// In en, this message translates to:
  /// **'Delete Reading Plan'**
  String get delete_reading_plan;

  /// Confirmation message for deleting a plan
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"? This cannot be undone.'**
  String confirm_delete_plan(String title);

  /// No description provided for @reading_plans_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get reading_plans_cancel;

  /// No description provided for @reading_plan_deleted.
  ///
  /// In en, this message translates to:
  /// **'Reading plan deleted'**
  String get reading_plan_deleted;

  /// No description provided for @test_reminder_sent.
  ///
  /// In en, this message translates to:
  /// **'Test reminder sent!'**
  String get test_reminder_sent;

  /// Display streak in days
  ///
  /// In en, this message translates to:
  /// **'{days} day streak'**
  String day_streak(int days);

  /// Minutes per day target
  ///
  /// In en, this message translates to:
  /// **'{minutes} min/day'**
  String min_per_day(int minutes);

  /// Number of Kirans target
  ///
  /// In en, this message translates to:
  /// **'{count} Kirans'**
  String kirans_target(int count);

  /// No description provided for @create_plan_title.
  ///
  /// In en, this message translates to:
  /// **'Create Reading Plan'**
  String get create_plan_title;

  /// No description provided for @edit_plan_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Reading Plan'**
  String get edit_plan_title;

  /// No description provided for @basic_information.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basic_information;

  /// No description provided for @plan_title.
  ///
  /// In en, this message translates to:
  /// **'Plan Title'**
  String get plan_title;

  /// No description provided for @plan_title_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Morning Spiritual Reading'**
  String get plan_title_hint;

  /// No description provided for @plan_title_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title for your reading plan'**
  String get plan_title_error;

  /// No description provided for @description_optional.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get description_optional;

  /// No description provided for @description_hint.
  ///
  /// In en, this message translates to:
  /// **'Brief description of your reading plan'**
  String get description_hint;

  /// No description provided for @daily_goals.
  ///
  /// In en, this message translates to:
  /// **'Daily Goals'**
  String get daily_goals;

  /// No description provided for @reading_time_goal.
  ///
  /// In en, this message translates to:
  /// **'Reading Time Goal'**
  String get reading_time_goal;

  /// No description provided for @create_plan_minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get create_plan_minutes;

  /// No description provided for @kirans_to_complete.
  ///
  /// In en, this message translates to:
  /// **'Kirans to Complete'**
  String get kirans_to_complete;

  /// No description provided for @daily_goals_recommendation.
  ///
  /// In en, this message translates to:
  /// **'Recommended: Start with shorter goals and gradually increase'**
  String get daily_goals_recommendation;

  /// No description provided for @create_plan_reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get create_plan_reminders;

  /// No description provided for @enable_daily_reminders.
  ///
  /// In en, this message translates to:
  /// **'Enable Daily Reminders'**
  String get enable_daily_reminders;

  /// No description provided for @reminder_time.
  ///
  /// In en, this message translates to:
  /// **'Reminder Time'**
  String get reminder_time;

  /// Shows when daily reminder is set
  ///
  /// In en, this message translates to:
  /// **'Daily reminder at {time}'**
  String daily_reminder_at(String time);

  /// No description provided for @no_reminders_set.
  ///
  /// In en, this message translates to:
  /// **'No reminders set'**
  String get no_reminders_set;

  /// No description provided for @plan_preview.
  ///
  /// In en, this message translates to:
  /// **'Plan Preview'**
  String get plan_preview;

  /// No description provided for @daily_reading.
  ///
  /// In en, this message translates to:
  /// **'Daily Reading'**
  String get daily_reading;

  /// No description provided for @preview_kirans.
  ///
  /// In en, this message translates to:
  /// **'Kirans'**
  String get preview_kirans;

  /// No description provided for @reminders_on.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get reminders_on;

  /// No description provided for @reminders_off.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get reminders_off;

  /// Format for displaying minutes
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String minutes_format(int minutes);

  /// No description provided for @create_plan_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get create_plan_cancel;

  /// No description provided for @update_plan.
  ///
  /// In en, this message translates to:
  /// **'Update Plan'**
  String get update_plan;

  /// No description provided for @create_plan.
  ///
  /// In en, this message translates to:
  /// **'Create Plan'**
  String get create_plan;

  /// No description provided for @select_reminder_time.
  ///
  /// In en, this message translates to:
  /// **'Select Reminder Time'**
  String get select_reminder_time;

  /// No description provided for @time_picker_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get time_picker_cancel;

  /// No description provided for @time_picker_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get time_picker_save;

  /// No description provided for @plan_updated_success.
  ///
  /// In en, this message translates to:
  /// **'Reading plan updated successfully!'**
  String get plan_updated_success;

  /// No description provided for @plan_created_success.
  ///
  /// In en, this message translates to:
  /// **'Reading plan created successfully!'**
  String get plan_created_success;

  /// Error message when saving plan fails
  ///
  /// In en, this message translates to:
  /// **'Error saving plan: {error}'**
  String plan_save_error(String error);

  /// No description provided for @reminders_enabled_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Get notified to maintain your reading habit'**
  String get reminders_enabled_subtitle;

  /// No description provided for @reminders_disabled_subtitle.
  ///
  /// In en, this message translates to:
  /// **'No reminders will be sent'**
  String get reminders_disabled_subtitle;

  /// No description provided for @start_kiran.
  ///
  /// In en, this message translates to:
  /// **'Starting kiran'**
  String get start_kiran;

  /// No description provided for @start_kiran_hint.
  ///
  /// In en, this message translates to:
  /// **'Kiran number from 1 to {last}'**
  String start_kiran_hint(int last);

  /// No description provided for @start_kiran_error.
  ///
  /// In en, this message translates to:
  /// **'Enter a kiran from 1 to {last}'**
  String start_kiran_error(int last);

  /// No description provided for @kirans_per_day.
  ///
  /// In en, this message translates to:
  /// **'{count} per day'**
  String kirans_per_day(int count);

  /// No description provided for @kirans_per_week.
  ///
  /// In en, this message translates to:
  /// **'{count} per week'**
  String kirans_per_week(int count);

  /// No description provided for @plan_starts_at_kiran.
  ///
  /// In en, this message translates to:
  /// **'Starts at kiran {kiran}'**
  String plan_starts_at_kiran(int kiran);

  /// No description provided for @choose_start_kiran.
  ///
  /// In en, this message translates to:
  /// **'Choose a starting kiran'**
  String get choose_start_kiran;

  /// No description provided for @choose_start_kiran_body.
  ///
  /// In en, this message translates to:
  /// **'This plan needs a starting kiran and how many kirans to read each day.'**
  String get choose_start_kiran_body;

  /// No description provided for @set_start_kiran.
  ///
  /// In en, this message translates to:
  /// **'Set starting kiran'**
  String get set_start_kiran;

  /// No description provided for @backlog_kirans.
  ///
  /// In en, this message translates to:
  /// **'{count} carried over from missed days'**
  String backlog_kirans(int count);

  /// No description provided for @extra_kirans_today.
  ///
  /// In en, this message translates to:
  /// **'Extra today: {kirans}'**
  String extra_kirans_today(String kirans);

  /// No description provided for @week_progress_count.
  ///
  /// In en, this message translates to:
  /// **'{read} of {target}'**
  String week_progress_count(int read, int target);

  /// No description provided for @week_successful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get week_successful;

  /// No description provided for @week_missed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get week_missed;

  /// No description provided for @week_in_progress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get week_in_progress;

  /// No description provided for @no_kirans_due_today.
  ///
  /// In en, this message translates to:
  /// **'Today\'s kirans are done'**
  String get no_kirans_due_today;

  /// No description provided for @tomorrow_starts_at.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow starts at kiran {kiran}'**
  String tomorrow_starts_at(int kiran);

  /// No description provided for @reading_plan_complete.
  ///
  /// In en, this message translates to:
  /// **'Reading plan complete'**
  String get reading_plan_complete;

  /// No description provided for @reading_plan_notification_title.
  ///
  /// In en, this message translates to:
  /// **'Today\'s kiran'**
  String get reading_plan_notification_title;

  /// No description provided for @home_plan_kiran.
  ///
  /// In en, this message translates to:
  /// **'Kiran {kiran}'**
  String home_plan_kiran(int kiran);

  /// No description provided for @reading_plan_read_kiran.
  ///
  /// In en, this message translates to:
  /// **'Today read kiran {kiran}.'**
  String reading_plan_read_kiran(int kiran);

  /// No description provided for @reading_plan_read_kirans.
  ///
  /// In en, this message translates to:
  /// **'Today read kirans {kirans}.'**
  String reading_plan_read_kirans(String kirans);

  /// No description provided for @reading_plan_read_kiran_range.
  ///
  /// In en, this message translates to:
  /// **'Today read kirans from {from} to {to}.'**
  String reading_plan_read_kiran_range(int from, int to);

  /// No description provided for @reading_plan_weekly_title.
  ///
  /// In en, this message translates to:
  /// **'Weekly reading review'**
  String get reading_plan_weekly_title;

  /// No description provided for @reading_plan_week_successful.
  ///
  /// In en, this message translates to:
  /// **'Last week: {read} of {target} kirans. Week successful.'**
  String reading_plan_week_successful(int read, int target);

  /// No description provided for @reading_plan_week_missed.
  ///
  /// In en, this message translates to:
  /// **'Last week: {read} of {target} kirans. Week missed.'**
  String reading_plan_week_missed(int read, int target);

  /// No description provided for @reading_plan_start_today.
  ///
  /// In en, this message translates to:
  /// **'Today start with kiran {kirans}.'**
  String reading_plan_start_today(String kirans);

  /// No description provided for @reading_plan_weeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get reading_plan_weeks;

  /// No description provided for @reading_plan_goal_body.
  ///
  /// In en, this message translates to:
  /// **'Today\'s kirans are done. Tomorrow starts at kiran {kiran}.'**
  String reading_plan_goal_body(int kiran);

  /// No description provided for @reading_plan_complete_body.
  ///
  /// In en, this message translates to:
  /// **'You have finished every kiran in this reading plan.'**
  String get reading_plan_complete_body;

  /// No description provided for @widget_today_done.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get widget_today_done;

  /// No description provided for @widget_plan_complete.
  ///
  /// In en, this message translates to:
  /// **'Plan complete'**
  String get widget_plan_complete;

  /// No description provided for @quotes_image_generator.
  ///
  /// In en, this message translates to:
  /// **'Quotes Generator'**
  String get quotes_image_generator;

  /// No description provided for @inspirational_quotes.
  ///
  /// In en, this message translates to:
  /// **'Inspirational Quotes'**
  String get inspirational_quotes;

  /// No description provided for @create_share_quotes.
  ///
  /// In en, this message translates to:
  /// **'Create and share beautiful quote images'**
  String get create_share_quotes;

  /// No description provided for @quote_text.
  ///
  /// In en, this message translates to:
  /// **'Quote Text'**
  String get quote_text;

  /// No description provided for @enter_quote.
  ///
  /// In en, this message translates to:
  /// **'Enter your inspirational quote'**
  String get enter_quote;

  /// No description provided for @quote_font_size.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get quote_font_size;

  /// No description provided for @background_color.
  ///
  /// In en, this message translates to:
  /// **'Background Color'**
  String get background_color;

  /// No description provided for @text_color.
  ///
  /// In en, this message translates to:
  /// **'Text Color'**
  String get text_color;

  /// No description provided for @template.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get template;

  /// No description provided for @gradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get gradient;

  /// No description provided for @solid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get solid;

  /// No description provided for @geometric.
  ///
  /// In en, this message translates to:
  /// **'Geometric'**
  String get geometric;

  /// No description provided for @simple.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get simple;

  /// No description provided for @elegant.
  ///
  /// In en, this message translates to:
  /// **'Elegant'**
  String get elegant;

  /// No description provided for @modern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get modern;

  /// No description provided for @share_quote.
  ///
  /// In en, this message translates to:
  /// **'Share Quote'**
  String get share_quote;

  /// No description provided for @save_quote.
  ///
  /// In en, this message translates to:
  /// **'Save Quote'**
  String get save_quote;

  /// No description provided for @save_suvichar.
  ///
  /// In en, this message translates to:
  /// **'Save Suvichar'**
  String get save_suvichar;

  /// No description provided for @update_suvichar.
  ///
  /// In en, this message translates to:
  /// **'Update Suvichar'**
  String get update_suvichar;

  /// No description provided for @suvichar_saved.
  ///
  /// In en, this message translates to:
  /// **'Suvichar saved'**
  String get suvichar_saved;

  /// No description provided for @suvichar_updated.
  ///
  /// In en, this message translates to:
  /// **'Suvichar updated'**
  String get suvichar_updated;

  /// No description provided for @my_suvichars.
  ///
  /// In en, this message translates to:
  /// **'My Suvichars'**
  String get my_suvichars;

  /// No description provided for @no_saved_suvichars.
  ///
  /// In en, this message translates to:
  /// **'No saved Suvichars yet'**
  String get no_saved_suvichars;

  /// No description provided for @no_saved_suvichars_hint.
  ///
  /// In en, this message translates to:
  /// **'Save the text and template from the quote generator, then open it here to share or download.'**
  String get no_saved_suvichars_hint;

  /// No description provided for @delete_suvichar.
  ///
  /// In en, this message translates to:
  /// **'Delete Suvichar'**
  String get delete_suvichar;

  /// No description provided for @suvichar_delete_confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this saved Suvichar?'**
  String get suvichar_delete_confirm;

  /// No description provided for @suvichar_deleted.
  ///
  /// In en, this message translates to:
  /// **'Suvichar deleted'**
  String get suvichar_deleted;

  /// No description provided for @suvichar_text_required.
  ///
  /// In en, this message translates to:
  /// **'Enter Suvichar text before saving'**
  String get suvichar_text_required;

  /// No description provided for @download_image.
  ///
  /// In en, this message translates to:
  /// **'Download image'**
  String get download_image;

  /// No description provided for @search_suvichars.
  ///
  /// In en, this message translates to:
  /// **'Search quote or author'**
  String get search_suvichars;

  /// No description provided for @any_time.
  ///
  /// In en, this message translates to:
  /// **'Any time'**
  String get any_time;

  /// No description provided for @last_30_days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last_30_days;

  /// No description provided for @custom_range.
  ///
  /// In en, this message translates to:
  /// **'Custom dates'**
  String get custom_range;

  /// No description provided for @from_date.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from_date;

  /// No description provided for @to_date.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to_date;

  /// No description provided for @no_author.
  ///
  /// In en, this message translates to:
  /// **'No author'**
  String get no_author;

  /// No description provided for @no_part.
  ///
  /// In en, this message translates to:
  /// **'No part'**
  String get no_part;

  /// No description provided for @filter_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get filter_date;

  /// Error message when saving a Suvichar fails
  ///
  /// In en, this message translates to:
  /// **'Error saving Suvichar: {error}'**
  String error_saving_suvichar(String error);

  /// Error message when loading saved Suvichars fails
  ///
  /// In en, this message translates to:
  /// **'Could not load saved Suvichars: {error}'**
  String error_loading_suvichars(String error);

  /// No description provided for @random_quote.
  ///
  /// In en, this message translates to:
  /// **'Random Quote'**
  String get random_quote;

  /// No description provided for @image_saved.
  ///
  /// In en, this message translates to:
  /// **'Image saved to gallery'**
  String get image_saved;

  /// Error message when saving image fails
  ///
  /// In en, this message translates to:
  /// **'Error saving image: {error}'**
  String error_saving_image(String error);

  /// No description provided for @create_quote_image.
  ///
  /// In en, this message translates to:
  /// **'Create Quote'**
  String get create_quote_image;

  /// No description provided for @quote_content.
  ///
  /// In en, this message translates to:
  /// **'Quote Content'**
  String get quote_content;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @quote_author_hint.
  ///
  /// In en, this message translates to:
  /// **'Quote author or source'**
  String get quote_author_hint;

  /// No description provided for @enter_author.
  ///
  /// In en, this message translates to:
  /// **'Enter author or source'**
  String get enter_author;

  /// No description provided for @customization.
  ///
  /// In en, this message translates to:
  /// **'Customization'**
  String get customization;

  /// No description provided for @template_style.
  ///
  /// In en, this message translates to:
  /// **'Template Style'**
  String get template_style;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get background;

  /// No description provided for @reading_preferences.
  ///
  /// In en, this message translates to:
  /// **'Reading Preferences'**
  String get reading_preferences;

  /// No description provided for @theme_appearance.
  ///
  /// In en, this message translates to:
  /// **'Theme & Appearance'**
  String get theme_appearance;

  /// No description provided for @language_localization.
  ///
  /// In en, this message translates to:
  /// **'Language & Localization'**
  String get language_localization;

  /// No description provided for @light_mode_option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light_mode_option;

  /// No description provided for @dark_mode_option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark_mode_option;

  /// No description provided for @error_saving_settings.
  ///
  /// In en, this message translates to:
  /// **'Error saving settings'**
  String get error_saving_settings;

  /// No description provided for @language_gujarati.
  ///
  /// In en, this message translates to:
  /// **'ગુજરાતી'**
  String get language_gujarati;

  /// No description provided for @language_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language_english;

  /// No description provided for @account_and_privacy.
  ///
  /// In en, this message translates to:
  /// **'Account & Privacy'**
  String get account_and_privacy;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// No description provided for @delete_account_description.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account and all associated data from this app.'**
  String get delete_account_description;

  /// No description provided for @delete_account_button.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account_button;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirm_delete_account_message.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your account and all associated data. This action cannot be undone.'**
  String get confirm_delete_account_message;

  /// No description provided for @delete_account_requires_relogin.
  ///
  /// In en, this message translates to:
  /// **'Account deletion requires you to re-authenticate. Please try again.'**
  String get delete_account_requires_relogin;

  /// No description provided for @delete_account_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account. Please contact support.'**
  String get delete_account_failed;

  /// No description provided for @quote_preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get quote_preview;

  /// No description provided for @swipe_templates.
  ///
  /// In en, this message translates to:
  /// **'Swipe to see all templates →'**
  String get swipe_templates;

  /// No description provided for @spiritual_seeker.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Seeker'**
  String get spiritual_seeker;

  /// No description provided for @devotee_of_sakshat_savita.
  ///
  /// In en, this message translates to:
  /// **'Devotee of Sakshat Savita'**
  String get devotee_of_sakshat_savita;

  /// No description provided for @tab_colors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get tab_colors;

  /// No description provided for @tab_font_size.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get tab_font_size;

  /// No description provided for @tab_image_size.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get tab_image_size;

  /// No description provided for @tab_user_info.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get tab_user_info;

  /// No description provided for @tab_stickers.
  ///
  /// In en, this message translates to:
  /// **'Stickers'**
  String get tab_stickers;

  /// No description provided for @tab_templates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get tab_templates;

  /// No description provided for @sign_in_to_show_profile.
  ///
  /// In en, this message translates to:
  /// **'Sign in to show your profile info'**
  String get sign_in_to_show_profile;

  /// No description provided for @show_avatar.
  ///
  /// In en, this message translates to:
  /// **'Show Avatar'**
  String get show_avatar;

  /// No description provided for @show_name.
  ///
  /// In en, this message translates to:
  /// **'Show Name'**
  String get show_name;

  /// No description provided for @template_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get template_profile;

  /// No description provided for @template_card.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get template_card;

  /// No description provided for @template_simple.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get template_simple;

  /// No description provided for @template_geometric.
  ///
  /// In en, this message translates to:
  /// **'Geometric'**
  String get template_geometric;

  /// No description provided for @template_spiritual.
  ///
  /// In en, this message translates to:
  /// **'Spiritual'**
  String get template_spiritual;

  /// No description provided for @template_mandala.
  ///
  /// In en, this message translates to:
  /// **'Mandala'**
  String get template_mandala;

  /// No description provided for @template_elegant.
  ///
  /// In en, this message translates to:
  /// **'Elegant'**
  String get template_elegant;

  /// No description provided for @template_modern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get template_modern;

  /// No description provided for @template_classic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get template_classic;

  /// No description provided for @template_social.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get template_social;

  /// No description provided for @template_story.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get template_story;

  /// No description provided for @predefined_quotes.
  ///
  /// In en, this message translates to:
  /// **'Predefined Spiritual Quotes'**
  String get predefined_quotes;

  /// No description provided for @quote_font.
  ///
  /// In en, this message translates to:
  /// **'Quote'**
  String get quote_font;

  /// No description provided for @author_font.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author_font;

  /// No description provided for @height_label.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height_label;

  /// No description provided for @width_label.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width_label;

  /// No description provided for @part_label.
  ///
  /// In en, this message translates to:
  /// **'Part'**
  String get part_label;

  /// No description provided for @kiran_label.
  ///
  /// In en, this message translates to:
  /// **'Kiran'**
  String get kiran_label;

  /// No description provided for @sharing_spiritual_wisdom.
  ///
  /// In en, this message translates to:
  /// **'Sharing Spiritual Wisdom'**
  String get sharing_spiritual_wisdom;

  /// No description provided for @shared_spiritual_thought.
  ///
  /// In en, this message translates to:
  /// **'shared a spiritual thought'**
  String get shared_spiritual_thought;

  /// No description provided for @error_sharing_image.
  ///
  /// In en, this message translates to:
  /// **'Error sharing image'**
  String get error_sharing_image;

  /// No description provided for @share_text.
  ///
  /// In en, this message translates to:
  /// **'Inspirational quote generated with Sakshat Savita app'**
  String get share_text;

  /// No description provided for @album_name.
  ///
  /// In en, this message translates to:
  /// **'Sakshat Savita Quotes'**
  String get album_name;

  /// No description provided for @predefined_quote_1.
  ///
  /// In en, this message translates to:
  /// **'🙏 Connecting with the soul is life\'s greatest achievement.'**
  String get predefined_quote_1;

  /// No description provided for @predefined_quote_2.
  ///
  /// In en, this message translates to:
  /// **'📖 Daily spiritual reading brings light to your life.'**
  String get predefined_quote_2;

  /// No description provided for @predefined_quote_3.
  ///
  /// In en, this message translates to:
  /// **'✨ Peace comes not from outside, but from within.'**
  String get predefined_quote_3;

  /// No description provided for @predefined_quote_4.
  ///
  /// In en, this message translates to:
  /// **'🌅 Every new day is an opportunity for spiritual growth.'**
  String get predefined_quote_4;

  /// No description provided for @predefined_quote_5.
  ///
  /// In en, this message translates to:
  /// **'💫 Truth, love and compassion - these three are the foundation of life.'**
  String get predefined_quote_5;

  /// No description provided for @jogi_swami.
  ///
  /// In en, this message translates to:
  /// **'પ.પૂ.પ્ર.બ્ર.સ્વ. સદ્. જોગીસ્વામી\nશ્રી ધર્મપ્રસાદદાસજી સ્વામી'**
  String get jogi_swami;

  /// No description provided for @shastri_swami.
  ///
  /// In en, this message translates to:
  /// **'વચનામૃત મર્મજ્ઞ પ.પૂ. સદ્. શાસ્ત્રી\nશ્રી બાલકૃષ્ણદાસજી સ્વામી'**
  String get shastri_swami;

  /// No description provided for @below_target.
  ///
  /// In en, this message translates to:
  /// **'Below Target'**
  String get below_target;

  /// No description provided for @target_achieved.
  ///
  /// In en, this message translates to:
  /// **'Target Achieved'**
  String get target_achieved;

  /// No description provided for @reminder_6am.
  ///
  /// In en, this message translates to:
  /// **'🌅 Start your day with spiritual wisdom! Time for your {minutes}-minute reading.'**
  String reminder_6am(int minutes);

  /// No description provided for @reminder_7am.
  ///
  /// In en, this message translates to:
  /// **'☀️ Good morning! Begin today with {kirans} Kiran(s) from Saxat Savita.'**
  String reminder_7am(int kirans);

  /// No description provided for @reminder_8am.
  ///
  /// In en, this message translates to:
  /// **'🌤️ Morning reading time! Your daily spiritual journey awaits.'**
  String get reminder_8am;

  /// No description provided for @reminder_9am.
  ///
  /// In en, this message translates to:
  /// **'🌞 It\'s 9 AM - perfect time for your daily reading practice.'**
  String get reminder_9am;

  /// No description provided for @reminder_12pm.
  ///
  /// In en, this message translates to:
  /// **'🌤️ Midday spiritual break! Take {minutes} minutes for inner peace.'**
  String reminder_12pm(int minutes);

  /// No description provided for @reminder_3pm.
  ///
  /// In en, this message translates to:
  /// **'🌤️ Afternoon reading session! Continue your spiritual growth.'**
  String get reminder_3pm;

  /// No description provided for @reminder_6pm.
  ///
  /// In en, this message translates to:
  /// **'🌇 Evening reading time! Reflect on today with spiritual wisdom.'**
  String get reminder_6pm;

  /// No description provided for @reminder_7pm.
  ///
  /// In en, this message translates to:
  /// **'🌆 Wind down with your evening reading. {kirans} Kiran(s) to go!'**
  String reminder_7pm(int kirans);

  /// No description provided for @reminder_8pm.
  ///
  /// In en, this message translates to:
  /// **'🌙 Evening spiritual time! Complete your daily reading goal.'**
  String get reminder_8pm;

  /// No description provided for @reminder_9pm.
  ///
  /// In en, this message translates to:
  /// **'✨ Before bed, nourish your soul with divine wisdom.'**
  String get reminder_9pm;

  /// No description provided for @reminder_default.
  ///
  /// In en, this message translates to:
  /// **'📖 Reading reminder! Don\'t forget your daily {minutes}-minute spiritual practice.'**
  String reminder_default(int minutes);

  /// No description provided for @read_now.
  ///
  /// In en, this message translates to:
  /// **'Read Now'**
  String get read_now;

  /// No description provided for @remind_later.
  ///
  /// In en, this message translates to:
  /// **'Remind Later'**
  String get remind_later;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @welcome_tour.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome_tour;

  /// No description provided for @welcome_spiritual_reading.
  ///
  /// In en, this message translates to:
  /// **'P.P. Sad. Jogiswami explained the secrets of Vachanamrut and transformed souls into Brahmarup. Shastri Balkrishndasji Swami compiled these divine discourses under the name \'Sakshat Savita\'.'**
  String get welcome_spiritual_reading;

  /// No description provided for @welcome_aashirvachan_desc.
  ///
  /// In en, this message translates to:
  /// **'Receive divine blessings and spiritual guidance through the sacred words of P.P.Pr.Br.Sw. Sad. Jogiswami and Vachanamrut expert P.P. Sad. Shastri Shri Balkrishndasji Swami.'**
  String get welcome_aashirvachan_desc;

  /// No description provided for @welcome_search_desc.
  ///
  /// In en, this message translates to:
  /// **'Quickly search for specific Kirans, verses, or topics with powerful search functionality.'**
  String get welcome_search_desc;

  /// No description provided for @welcome_notes_desc.
  ///
  /// In en, this message translates to:
  /// **'Capture your spiritual insights and create personal notes to enhance your learning and meditation practice.'**
  String get welcome_notes_desc;

  /// No description provided for @welcome_reading_plans_desc.
  ///
  /// In en, this message translates to:
  /// **'Set personal reading goals and track your progress with daily plans for regular spiritual reading.'**
  String get welcome_reading_plans_desc;

  /// No description provided for @welcome_reading_history_desc.
  ///
  /// In en, this message translates to:
  /// **'Keep track of your spiritual journey with detailed reading history and personal milestones.'**
  String get welcome_reading_history_desc;

  /// No description provided for @welcome_quotes_generator_desc.
  ///
  /// In en, this message translates to:
  /// **'Create beautiful, shareable quote images from inspirational spiritual texts to spread knowledge and positivity.'**
  String get welcome_quotes_generator_desc;

  /// No description provided for @welcome_information_desc.
  ///
  /// In en, this message translates to:
  /// **'Get detailed information about P.P.Pr.Br.Sw. Sad. Jogiswami\'s biography, the origin of Sakshat Savita, and Shri Sahjanand Sanskardham Mahamantrapith - Fareni.'**
  String get welcome_information_desc;

  /// No description provided for @welcome_book_parts_desc.
  ///
  /// In en, this message translates to:
  /// **'Access all five parts of Sakshat Savita, including the preface and divine discourses.'**
  String get welcome_book_parts_desc;

  /// No description provided for @welcome_book_parts_title.
  ///
  /// In en, this message translates to:
  /// **'All Five Parts'**
  String get welcome_book_parts_title;

  /// No description provided for @welcome_kiran_list_title.
  ///
  /// In en, this message translates to:
  /// **'Kiran List'**
  String get welcome_kiran_list_title;

  /// No description provided for @welcome_kiran_list_desc.
  ///
  /// In en, this message translates to:
  /// **'Easily navigate through the Kiran List to get detailed insights on each Kiran.'**
  String get welcome_kiran_list_desc;

  /// No description provided for @welcome_kiran_reading_title.
  ///
  /// In en, this message translates to:
  /// **'Kiran Reading'**
  String get welcome_kiran_reading_title;

  /// No description provided for @welcome_kiran_reading_desc.
  ///
  /// In en, this message translates to:
  /// **'Enjoy a seamless reading experience with customizable font sizes, themes, and reading speeds.'**
  String get welcome_kiran_reading_desc;

  /// No description provided for @welcome_kiran_reading_plan_desc.
  ///
  /// In en, this message translates to:
  /// **'Create custom reading plans, track your daily progress, and build consistent reading habits with streak tracking.'**
  String get welcome_kiran_reading_plan_desc;

  /// No description provided for @welcome_kiran_favorites_desc.
  ///
  /// In en, this message translates to:
  /// **'Save favorites and bookmarks for quick access to Kirans.'**
  String get welcome_kiran_favorites_desc;

  /// No description provided for @welcome_kiran_settings_desc.
  ///
  /// In en, this message translates to:
  /// **'Customize your reading experience with customizable font sizes, themes, and reading speeds.'**
  String get welcome_kiran_settings_desc;

  /// No description provided for @welcome_feature_spiritual_texts.
  ///
  /// In en, this message translates to:
  /// **'Understand \"Vachanamrut\"'**
  String get welcome_feature_spiritual_texts;

  /// No description provided for @welcome_feature_five_parts.
  ///
  /// In en, this message translates to:
  /// **'All five parts'**
  String get welcome_feature_five_parts;

  /// No description provided for @welcome_feature_gujarati_english.
  ///
  /// In en, this message translates to:
  /// **'Available in Gujarati and English'**
  String get welcome_feature_gujarati_english;

  /// No description provided for @welcome_feature_divine_blessings.
  ///
  /// In en, this message translates to:
  /// **'Receive daily divine blessings'**
  String get welcome_feature_divine_blessings;

  /// No description provided for @welcome_feature_spiritual_guidance.
  ///
  /// In en, this message translates to:
  /// **'Get spiritual guidance for life'**
  String get welcome_feature_spiritual_guidance;

  /// No description provided for @welcome_feature_advanced_search.
  ///
  /// In en, this message translates to:
  /// **'Advanced search capabilities'**
  String get welcome_feature_advanced_search;

  /// No description provided for @welcome_feature_instant_results.
  ///
  /// In en, this message translates to:
  /// **'Get instant, relevant results'**
  String get welcome_feature_instant_results;

  /// No description provided for @welcome_feature_personal_notes.
  ///
  /// In en, this message translates to:
  /// **'Write and organize personal notes'**
  String get welcome_feature_personal_notes;

  /// No description provided for @welcome_feature_sync_across_devices.
  ///
  /// In en, this message translates to:
  /// **'Sync across all your devices (mobile, tablet)'**
  String get welcome_feature_sync_across_devices;

  /// No description provided for @welcome_feature_custom_reading_goals.
  ///
  /// In en, this message translates to:
  /// **'Set daily reading goals'**
  String get welcome_feature_custom_reading_goals;

  /// No description provided for @welcome_feature_progress_tracking.
  ///
  /// In en, this message translates to:
  /// **'Track your reading progress'**
  String get welcome_feature_progress_tracking;

  /// No description provided for @welcome_feature_beautiful_quotes.
  ///
  /// In en, this message translates to:
  /// **'Create beautiful quote images'**
  String get welcome_feature_beautiful_quotes;

  /// No description provided for @welcome_feature_share_inspiration.
  ///
  /// In en, this message translates to:
  /// **'Inspire others'**
  String get welcome_feature_share_inspiration;

  /// No description provided for @login_required.
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get login_required;

  /// No description provided for @login_to_sync_progress.
  ///
  /// In en, this message translates to:
  /// **'Please login to sync your reading progress and access all features.'**
  String get login_to_sync_progress;

  /// No description provided for @recent_searches.
  ///
  /// In en, this message translates to:
  /// **'Recent Searches'**
  String get recent_searches;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @deleteReadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Delete Reading History'**
  String get deleteReadingHistory;

  /// No description provided for @confirmDeleteReadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this reading history entry? This action cannot be undone.'**
  String get confirmDeleteReadingHistory;

  /// No description provided for @readingHistoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Reading history deleted successfully'**
  String get readingHistoryDeleted;

  /// No description provided for @errorDeletingHistory.
  ///
  /// In en, this message translates to:
  /// **'Error deleting reading history'**
  String get errorDeletingHistory;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get updateAvailable;

  /// No description provided for @updateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of the app is available. Update now to enjoy the latest features and improvements.'**
  String get updateAvailableMessage;

  /// No description provided for @criticalUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'This is a critical update that is required to continue using the app.'**
  String get criticalUpdateMessage;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkForUpdates;

  /// No description provided for @iOSUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'Visit the App Store to check for the latest version of the app.'**
  String get iOSUpdateMessage;

  /// No description provided for @openAppStore.
  ///
  /// In en, this message translates to:
  /// **'Open App Store'**
  String get openAppStore;

  /// No description provided for @upToDate.
  ///
  /// In en, this message translates to:
  /// **'Up to Date'**
  String get upToDate;

  /// No description provided for @noUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'You\'re using the latest version of the app.'**
  String get noUpdateAvailable;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Update check failed'**
  String get updateCheckFailed;

  /// No description provided for @updateReady.
  ///
  /// In en, this message translates to:
  /// **'Update Ready'**
  String get updateReady;

  /// No description provided for @updateReadyMessage.
  ///
  /// In en, this message translates to:
  /// **'The update has been downloaded and is ready to install. Restart the app to complete the update.'**
  String get updateReadyMessage;

  /// No description provided for @restartNow.
  ///
  /// In en, this message translates to:
  /// **'Restart Now'**
  String get restartNow;

  /// No description provided for @app_settings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get app_settings;

  /// No description provided for @checkForUpdatesDescription.
  ///
  /// In en, this message translates to:
  /// **'Check if a newer version of the app is available for download.'**
  String get checkForUpdatesDescription;

  /// No description provided for @app_version.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get app_version;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep Screen On'**
  String get keepScreenOn;

  /// No description provided for @keepScreenOnDescription.
  ///
  /// In en, this message translates to:
  /// **'Prevent screen from turning off while reading'**
  String get keepScreenOnDescription;

  /// No description provided for @showEdgeNavButtons.
  ///
  /// In en, this message translates to:
  /// **'Show Edge Navigation Buttons'**
  String get showEdgeNavButtons;

  /// No description provided for @showEdgeNavButtonsDescription.
  ///
  /// In en, this message translates to:
  /// **'Show left/right navigation buttons on page edges'**
  String get showEdgeNavButtonsDescription;

  /// No description provided for @edgePadding.
  ///
  /// In en, this message translates to:
  /// **'Page left/right margin'**
  String get edgePadding;

  /// No description provided for @edgePaddingDescription.
  ///
  /// In en, this message translates to:
  /// **'Horizontal padding'**
  String get edgePaddingDescription;

  /// No description provided for @useColorfulPartStyle.
  ///
  /// In en, this message translates to:
  /// **'Colorful Part Style'**
  String get useColorfulPartStyle;

  /// No description provided for @useColorfulPartStyleDescription.
  ///
  /// In en, this message translates to:
  /// **'Use colorful theme for each part'**
  String get useColorfulPartStyleDescription;

  /// No description provided for @ttsSettings.
  ///
  /// In en, this message translates to:
  /// **'Text-to-Speech'**
  String get ttsSettings;

  /// No description provided for @ttsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Text-to-Speech'**
  String get ttsEnabled;

  /// No description provided for @ttsEnabledDescription.
  ///
  /// In en, this message translates to:
  /// **'Read Kiran aloud using speech synthesis'**
  String get ttsEnabledDescription;

  /// No description provided for @ttsSpeechRate.
  ///
  /// In en, this message translates to:
  /// **'Speech Rate'**
  String get ttsSpeechRate;

  /// No description provided for @ttsVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get ttsVoice;

  /// No description provided for @ttsVoiceDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get ttsVoiceDefault;

  /// No description provided for @ttsVoiceNoneAvailable.
  ///
  /// In en, this message translates to:
  /// **'No voices available'**
  String get ttsVoiceNoneAvailable;

  /// No description provided for @plan_name.
  ///
  /// In en, this message translates to:
  /// **'Plan Name'**
  String get plan_name;

  /// No description provided for @start_date.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get start_date;

  /// No description provided for @end_date.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get end_date;

  /// No description provided for @total_kirans.
  ///
  /// In en, this message translates to:
  /// **'Total Kirans'**
  String get total_kirans;

  /// No description provided for @goals_achieved.
  ///
  /// In en, this message translates to:
  /// **'Goals Achieved'**
  String get goals_achieved;

  /// No description provided for @completion_rate.
  ///
  /// In en, this message translates to:
  /// **'Completion Rate'**
  String get completion_rate;

  /// No description provided for @streak_days.
  ///
  /// In en, this message translates to:
  /// **'Streak Days'**
  String get streak_days;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @personal_information.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personal_information;

  /// No description provided for @first_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get first_name;

  /// No description provided for @last_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get last_name;

  /// No description provided for @city_or_village.
  ///
  /// In en, this message translates to:
  /// **'City/Village'**
  String get city_or_village;

  /// No description provided for @first_name_required.
  ///
  /// In en, this message translates to:
  /// **'First name is required'**
  String get first_name_required;

  /// No description provided for @last_name_required.
  ///
  /// In en, this message translates to:
  /// **'Last name is required'**
  String get last_name_required;

  /// No description provided for @city_or_village_required.
  ///
  /// In en, this message translates to:
  /// **'City or village is required'**
  String get city_or_village_required;

  /// No description provided for @save_profile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get save_profile;

  /// No description provided for @profile_updated_successfully.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profile_updated_successfully;

  /// No description provided for @profile_update_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile. Please try again.'**
  String get profile_update_failed;

  /// No description provided for @incomplete_profile.
  ///
  /// In en, this message translates to:
  /// **'Incomplete Profile'**
  String get incomplete_profile;

  /// No description provided for @please_complete_profile.
  ///
  /// In en, this message translates to:
  /// **'Please complete all required fields to continue.'**
  String get please_complete_profile;

  /// No description provided for @continue_editing.
  ///
  /// In en, this message translates to:
  /// **'Continue Editing'**
  String get continue_editing;

  /// No description provided for @exit_anyway.
  ///
  /// In en, this message translates to:
  /// **'Exit Anyway'**
  String get exit_anyway;

  /// No description provided for @reading_mode_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'How would you like to read?'**
  String get reading_mode_dialog_title;

  /// No description provided for @reading_mode.
  ///
  /// In en, this message translates to:
  /// **'Reading Mode'**
  String get reading_mode;

  /// No description provided for @reading_mode_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Track progress and save history'**
  String get reading_mode_subtitle;

  /// No description provided for @browse_mode.
  ///
  /// In en, this message translates to:
  /// **'Browse Mode'**
  String get browse_mode;

  /// No description provided for @browse_mode_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Quick look, no tracking'**
  String get browse_mode_subtitle;

  /// No description provided for @continue_reading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading?'**
  String get continue_reading;

  /// No description provided for @ongoing_session.
  ///
  /// In en, this message translates to:
  /// **'You have an ongoing session:'**
  String get ongoing_session;

  /// Shows reading progress percentage
  ///
  /// In en, this message translates to:
  /// **'{progress}% complete'**
  String percent_complete(int progress);

  /// Shows duration already spent reading
  ///
  /// In en, this message translates to:
  /// **'{duration} read'**
  String time_read(String duration);

  /// No description provided for @just_browse.
  ///
  /// In en, this message translates to:
  /// **'Just Browse'**
  String get just_browse;

  /// No description provided for @start_new.
  ///
  /// In en, this message translates to:
  /// **'Start New'**
  String get start_new;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @kiran_calendar.
  ///
  /// In en, this message translates to:
  /// **'Kiran Origin Calendar'**
  String get kiran_calendar;

  /// No description provided for @kirans_by_date.
  ///
  /// In en, this message translates to:
  /// **'Kirans by Date'**
  String get kirans_by_date;

  /// No description provided for @select_date_to_view_kirans.
  ///
  /// In en, this message translates to:
  /// **'Select a date to view kirans'**
  String get select_date_to_view_kirans;

  /// No description provided for @no_kirans_on_this_date.
  ///
  /// In en, this message translates to:
  /// **'No kirans on this date'**
  String get no_kirans_on_this_date;

  /// No description provided for @resume_reading.
  ///
  /// In en, this message translates to:
  /// **'Resume Reading?'**
  String get resume_reading;

  /// No description provided for @resume_reading_message.
  ///
  /// In en, this message translates to:
  /// **'You have a reading session in progress ({duration}). Would you like to resume or start a new session?'**
  String resume_reading_message(String duration);

  /// No description provided for @migrating_data.
  ///
  /// In en, this message translates to:
  /// **'Migrating your data...'**
  String get migrating_data;

  /// No description provided for @migration_wait_message.
  ///
  /// In en, this message translates to:
  /// **'Please wait while we update your reading progress'**
  String get migration_wait_message;

  /// No description provided for @migrating_reading_history.
  ///
  /// In en, this message translates to:
  /// **'Migrating reading history...'**
  String get migrating_reading_history;

  /// No description provided for @migrating_kiran_progress.
  ///
  /// In en, this message translates to:
  /// **'Migrating kiran progress...'**
  String get migrating_kiran_progress;

  /// No description provided for @migration_complete.
  ///
  /// In en, this message translates to:
  /// **'Migration complete'**
  String get migration_complete;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @take_quiz.
  ///
  /// In en, this message translates to:
  /// **'Take quiz'**
  String get take_quiz;

  /// No description provided for @quiz_points.
  ///
  /// In en, this message translates to:
  /// **'Quiz points'**
  String get quiz_points;

  /// No description provided for @quiz_points_count.
  ///
  /// In en, this message translates to:
  /// **'{count} points'**
  String quiz_points_count(int count);

  /// No description provided for @quiz_score.
  ///
  /// In en, this message translates to:
  /// **'{score} / {total}'**
  String quiz_score(int score, int total);

  /// No description provided for @quiz_perfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect score!'**
  String get quiz_perfect;

  /// No description provided for @quiz_already_scored.
  ///
  /// In en, this message translates to:
  /// **'Practice — points already earned for this kiran'**
  String get quiz_already_scored;

  /// No description provided for @quiz_no_questions.
  ///
  /// In en, this message translates to:
  /// **'No quiz for this kiran yet'**
  String get quiz_no_questions;

  /// No description provided for @quiz_first_badge.
  ///
  /// In en, this message translates to:
  /// **'First quiz'**
  String get quiz_first_badge;

  /// No description provided for @quiz_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get quiz_next;

  /// No description provided for @quiz_see_result.
  ///
  /// In en, this message translates to:
  /// **'See result'**
  String get quiz_see_result;

  /// No description provided for @quiz_correct.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get quiz_correct;

  /// No description provided for @quiz_incorrect.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get quiz_incorrect;

  /// No description provided for @quiz_explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get quiz_explanation;

  /// No description provided for @quizzes_completed.
  ///
  /// In en, this message translates to:
  /// **'Quizzes'**
  String get quizzes_completed;

  /// No description provided for @quiz_question_of.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String quiz_question_of(int current, int total);

  /// No description provided for @quiz_more_questions.
  ///
  /// In en, this message translates to:
  /// **'{count} more questions'**
  String quiz_more_questions(int count);

  /// No description provided for @daily_quiz.
  ///
  /// In en, this message translates to:
  /// **'Daily quiz'**
  String get daily_quiz;

  /// No description provided for @daily_quiz_intro_title.
  ///
  /// In en, this message translates to:
  /// **'Today\'s teaching'**
  String get daily_quiz_intro_title;

  /// No description provided for @daily_quiz_intro_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Five teachings from the whole granth — not from one kiran. Think first; the source kiran is revealed after you answer.'**
  String get daily_quiz_intro_subtitle;

  /// No description provided for @daily_quiz_start.
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get daily_quiz_start;

  /// No description provided for @daily_quiz_review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get daily_quiz_review;

  /// No description provided for @daily_quiz_read_kiran.
  ///
  /// In en, this message translates to:
  /// **'Read this kiran'**
  String get daily_quiz_read_kiran;

  /// No description provided for @daily_quiz_already_scored.
  ///
  /// In en, this message translates to:
  /// **'Practice — points already earned for today'**
  String get daily_quiz_already_scored;

  /// No description provided for @daily_quiz_streak.
  ///
  /// In en, this message translates to:
  /// **'Daily quiz streak'**
  String get daily_quiz_streak;

  /// No description provided for @daily_quiz_streak_count.
  ///
  /// In en, this message translates to:
  /// **'{count} day streak'**
  String daily_quiz_streak_count(int count);

  /// No description provided for @daily_quiz_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get daily_quiz_today;

  /// No description provided for @daily_quiz_questions_count.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String daily_quiz_questions_count(int count);

  /// No description provided for @daily_quiz_reminder.
  ///
  /// In en, this message translates to:
  /// **'Daily quiz reminder'**
  String get daily_quiz_reminder;

  /// No description provided for @daily_quiz_reminder_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Get a local reminder when today\'s teaching is ready'**
  String get daily_quiz_reminder_subtitle;

  /// No description provided for @daily_quiz_reminder_time.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get daily_quiz_reminder_time;

  /// No description provided for @daily_quiz_notification_title.
  ///
  /// In en, this message translates to:
  /// **'Today\'s teaching is ready'**
  String get daily_quiz_notification_title;

  /// No description provided for @daily_quiz_notification_body.
  ///
  /// In en, this message translates to:
  /// **'Five teachings from Sakshat Savita — take today\'s quiz.'**
  String get daily_quiz_notification_body;

  /// No description provided for @daily_quiz_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Today\'s quiz is not available yet'**
  String get daily_quiz_unavailable;

  /// No description provided for @daily_quiz_source_heading.
  ///
  /// In en, this message translates to:
  /// **'From the granth'**
  String get daily_quiz_source_heading;

  /// No description provided for @daily_quiz_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed today'**
  String get daily_quiz_completed;

  /// No description provided for @daily_quiz_leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get daily_quiz_leaderboard;

  /// No description provided for @daily_quiz_leaderboard_daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily_quiz_leaderboard_daily;

  /// No description provided for @daily_quiz_leaderboard_weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get daily_quiz_leaderboard_weekly;

  /// No description provided for @daily_quiz_leaderboard_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get daily_quiz_leaderboard_monthly;

  /// No description provided for @daily_quiz_leaderboard_yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get daily_quiz_leaderboard_yearly;

  /// No description provided for @daily_quiz_leaderboard_see_all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get daily_quiz_leaderboard_see_all;

  /// No description provided for @daily_quiz_leaderboard_empty.
  ///
  /// In en, this message translates to:
  /// **'No scores yet today. Complete the quiz to appear here.'**
  String get daily_quiz_leaderboard_empty;

  /// No description provided for @daily_quiz_leaderboard_empty_week.
  ///
  /// In en, this message translates to:
  /// **'No scores this week yet.'**
  String get daily_quiz_leaderboard_empty_week;

  /// No description provided for @daily_quiz_leaderboard_empty_month.
  ///
  /// In en, this message translates to:
  /// **'No scores this month yet.'**
  String get daily_quiz_leaderboard_empty_month;

  /// No description provided for @daily_quiz_leaderboard_empty_year.
  ///
  /// In en, this message translates to:
  /// **'No scores this year yet.'**
  String get daily_quiz_leaderboard_empty_year;

  /// No description provided for @daily_quiz_leaderboard_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see the leaderboard'**
  String get daily_quiz_leaderboard_sign_in;

  /// No description provided for @daily_quiz_leaderboard_you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get daily_quiz_leaderboard_you;

  /// No description provided for @daily_quiz_leaderboard_anonymous.
  ///
  /// In en, this message translates to:
  /// **'Reader'**
  String get daily_quiz_leaderboard_anonymous;

  /// No description provided for @daily_quiz_leaderboard_participants.
  ///
  /// In en, this message translates to:
  /// **'{count} participants'**
  String daily_quiz_leaderboard_participants(int count);

  /// No description provided for @kiran_map.
  ///
  /// In en, this message translates to:
  /// **'Vicharan map'**
  String get kiran_map;

  /// No description provided for @kiran_map_all_years.
  ///
  /// In en, this message translates to:
  /// **'All years'**
  String get kiran_map_all_years;

  /// No description provided for @kiran_map_vicharan.
  ///
  /// In en, this message translates to:
  /// **'Vicharan'**
  String get kiran_map_vicharan;

  /// No description provided for @kiran_map_osm_attribution.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get kiran_map_osm_attribution;

  /// No description provided for @kiran_map_empty.
  ///
  /// In en, this message translates to:
  /// **'No villages to show'**
  String get kiran_map_empty;

  /// No description provided for @kiran_map_unmapped.
  ///
  /// In en, this message translates to:
  /// **'Location not on the map'**
  String get kiran_map_unmapped;

  /// No description provided for @kiran_map_kirans_at.
  ///
  /// In en, this message translates to:
  /// **'Kirans at {village}'**
  String kiran_map_kirans_at(String village);

  /// No description provided for @kiran_map_kiran_count.
  ///
  /// In en, this message translates to:
  /// **'{count} kirans'**
  String kiran_map_kiran_count(int count);

  /// No description provided for @kiran_map_home.
  ///
  /// In en, this message translates to:
  /// **'Dikshadham · Piplana'**
  String get kiran_map_home;

  /// No description provided for @kiran_map_outbound.
  ///
  /// In en, this message translates to:
  /// **'Going out'**
  String get kiran_map_outbound;

  /// No description provided for @kiran_map_inbound.
  ///
  /// In en, this message translates to:
  /// **'Coming back'**
  String get kiran_map_inbound;

  /// No description provided for @kiran_map_vicharans.
  ///
  /// In en, this message translates to:
  /// **'Vicharans'**
  String get kiran_map_vicharans;

  /// No description provided for @kiran_map_vicharan_n.
  ///
  /// In en, this message translates to:
  /// **'Vicharan {n}'**
  String kiran_map_vicharan_n(int n);

  /// No description provided for @kiran_map_all_vicharans.
  ///
  /// In en, this message translates to:
  /// **'All vicharans'**
  String get kiran_map_all_vicharans;

  /// No description provided for @kiran_map_open_ended.
  ///
  /// In en, this message translates to:
  /// **'Did not return to Dikshadham'**
  String get kiran_map_open_ended;

  /// No description provided for @kiran_map_returned_home.
  ///
  /// In en, this message translates to:
  /// **'Returned to Dikshadham'**
  String get kiran_map_returned_home;

  /// No description provided for @kiran_map_locations.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get kiran_map_locations;

  /// No description provided for @kiran_map_kirans.
  ///
  /// In en, this message translates to:
  /// **'Kirans'**
  String get kiran_map_kirans;

  /// No description provided for @kiran_map_place_count.
  ///
  /// In en, this message translates to:
  /// **'{count} places'**
  String kiran_map_place_count(int count);

  /// No description provided for @kiran_map_vicharan_missing.
  ///
  /// In en, this message translates to:
  /// **'This vicharan could not be found'**
  String get kiran_map_vicharan_missing;

  /// No description provided for @push_test_section.
  ///
  /// In en, this message translates to:
  /// **'Firebase test message'**
  String get push_test_section;

  /// No description provided for @push_test_hint.
  ///
  /// In en, this message translates to:
  /// **'Tap FCM registration token to copy the full token. In Firebase, paste it, tap +, then Test. Leave this app in the background.'**
  String get push_test_hint;

  /// No description provided for @fcm_registration_token.
  ///
  /// In en, this message translates to:
  /// **'FCM registration token'**
  String get fcm_registration_token;

  /// No description provided for @firebase_installation_id.
  ///
  /// In en, this message translates to:
  /// **'Firebase installation ID'**
  String get firebase_installation_id;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @push_notifications_off.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get push_notifications_off;

  /// No description provided for @push_id_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get push_id_unavailable;

  /// No description provided for @push_token_ready.
  ///
  /// In en, this message translates to:
  /// **'{count} characters. Tap to copy the full token.'**
  String push_token_ready(int count);

  /// No description provided for @push_token_copied.
  ///
  /// In en, this message translates to:
  /// **'Copied {count} characters. In Firebase, tap + then Test.'**
  String push_token_copied(int count);

  /// No description provided for @push_installation_missing.
  ///
  /// In en, this message translates to:
  /// **'Not available until you stop the app and run it again. Use the FCM token above.'**
  String get push_installation_missing;

  /// No description provided for @push_show_test_notification.
  ///
  /// In en, this message translates to:
  /// **'Show test notification'**
  String get push_show_test_notification;

  /// No description provided for @push_test_notification_sent.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent on this phone'**
  String get push_test_notification_sent;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notifications_empty.
  ///
  /// In en, this message translates to:
  /// **'No recent notifications'**
  String get notifications_empty;

  /// No description provided for @recap.
  ///
  /// In en, this message translates to:
  /// **'Recap'**
  String get recap;

  /// No description provided for @recap_month.
  ///
  /// In en, this message translates to:
  /// **'Month recap'**
  String get recap_month;

  /// No description provided for @recap_year.
  ///
  /// In en, this message translates to:
  /// **'Year recap'**
  String get recap_year;

  /// No description provided for @recap_month_tab.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get recap_month_tab;

  /// No description provided for @recap_year_tab.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get recap_year_tab;

  /// No description provided for @recap_empty.
  ///
  /// In en, this message translates to:
  /// **'No activity in this period'**
  String get recap_empty;

  /// No description provided for @recap_empty_hint.
  ///
  /// In en, this message translates to:
  /// **'Read a kiran or take a quiz, then come back to see your recap.'**
  String get recap_empty_hint;

  /// No description provided for @recap_reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get recap_reading;

  /// No description provided for @recap_sessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get recap_sessions;

  /// No description provided for @recap_minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get recap_minutes;

  /// No description provided for @recap_unique_kirans.
  ///
  /// In en, this message translates to:
  /// **'Kirans read'**
  String get recap_unique_kirans;

  /// No description provided for @recap_days_read.
  ///
  /// In en, this message translates to:
  /// **'Days read'**
  String get recap_days_read;

  /// No description provided for @recap_longest_streak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get recap_longest_streak;

  /// No description provided for @recap_highlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get recap_highlights;

  /// No description provided for @recap_most_read_kiran.
  ///
  /// In en, this message translates to:
  /// **'Most-read kiran'**
  String get recap_most_read_kiran;

  /// No description provided for @recap_top_part.
  ///
  /// In en, this message translates to:
  /// **'Top part'**
  String get recap_top_part;

  /// No description provided for @recap_top_time.
  ///
  /// In en, this message translates to:
  /// **'Favourite time'**
  String get recap_top_time;

  /// No description provided for @recap_daily_quiz.
  ///
  /// In en, this message translates to:
  /// **'Daily quiz'**
  String get recap_daily_quiz;

  /// No description provided for @recap_daily_quiz_days.
  ///
  /// In en, this message translates to:
  /// **'Quiz days'**
  String get recap_daily_quiz_days;

  /// No description provided for @recap_daily_quiz_average.
  ///
  /// In en, this message translates to:
  /// **'Average score'**
  String get recap_daily_quiz_average;

  /// No description provided for @recap_daily_quiz_points.
  ///
  /// In en, this message translates to:
  /// **'Quiz points'**
  String get recap_daily_quiz_points;

  /// No description provided for @recap_daily_quiz_streak.
  ///
  /// In en, this message translates to:
  /// **'Best quiz streak'**
  String get recap_daily_quiz_streak;

  /// No description provided for @recap_kiran_quiz.
  ///
  /// In en, this message translates to:
  /// **'Kiran quizzes'**
  String get recap_kiran_quiz;

  /// No description provided for @recap_kiran_quizzes.
  ///
  /// In en, this message translates to:
  /// **'Quizzes completed'**
  String get recap_kiran_quizzes;

  /// No description provided for @recap_kiran_quiz_points.
  ///
  /// In en, this message translates to:
  /// **'Kiran quiz points'**
  String get recap_kiran_quiz_points;

  /// No description provided for @recap_plan_goal_days.
  ///
  /// In en, this message translates to:
  /// **'Plan goal days'**
  String get recap_plan_goal_days;

  /// No description provided for @recap_suvichars.
  ///
  /// In en, this message translates to:
  /// **'Suvichars saved'**
  String get recap_suvichars;

  /// No description provided for @recap_chart_title.
  ///
  /// In en, this message translates to:
  /// **'Daily reading minutes'**
  String get recap_chart_title;

  /// No description provided for @recap_share.
  ///
  /// In en, this message translates to:
  /// **'Share recap'**
  String get recap_share;

  /// No description provided for @recap_save.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get recap_save;

  /// No description provided for @recap_share_text.
  ///
  /// In en, this message translates to:
  /// **'My Sakshat Savita recap'**
  String get recap_share_text;

  /// No description provided for @recap_ready_title_month.
  ///
  /// In en, this message translates to:
  /// **'Your month recap is ready'**
  String get recap_ready_title_month;

  /// No description provided for @recap_ready_title_year.
  ///
  /// In en, this message translates to:
  /// **'Your year recap is ready'**
  String get recap_ready_title_year;

  /// No description provided for @recap_ready_body_month.
  ///
  /// In en, this message translates to:
  /// **'See how you read and learned last month.'**
  String get recap_ready_body_month;

  /// No description provided for @recap_ready_body_year.
  ///
  /// In en, this message translates to:
  /// **'See how you read and learned last year.'**
  String get recap_ready_body_year;

  /// No description provided for @recap_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Your recap is ready'**
  String get recap_dashboard_title;

  /// No description provided for @recap_dashboard_body.
  ///
  /// In en, this message translates to:
  /// **'Open your latest month or year recap.'**
  String get recap_dashboard_body;

  /// No description provided for @recap_open.
  ///
  /// In en, this message translates to:
  /// **'Open recap'**
  String get recap_open;

  /// No description provided for @recap_part_label.
  ///
  /// In en, this message translates to:
  /// **'Part {part}'**
  String recap_part_label(int part);

  /// No description provided for @recap_time_morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get recap_time_morning;

  /// No description provided for @recap_time_afternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get recap_time_afternoon;

  /// No description provided for @recap_time_evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get recap_time_evening;

  /// No description provided for @recap_time_night.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get recap_time_night;

  /// No description provided for @recap_share_kirans.
  ///
  /// In en, this message translates to:
  /// **'{count} kirans'**
  String recap_share_kirans(int count);

  /// No description provided for @recap_share_minutes.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes'**
  String recap_share_minutes(int count);

  /// No description provided for @recap_share_streak.
  ///
  /// In en, this message translates to:
  /// **'{count} day streak'**
  String recap_share_streak(int count);

  /// No description provided for @recap_share_quiz_days.
  ///
  /// In en, this message translates to:
  /// **'{count} quiz days'**
  String recap_share_quiz_days(int count);

  /// No description provided for @recap_year_hero_title.
  ///
  /// In en, this message translates to:
  /// **'Your year of reading'**
  String get recap_year_hero_title;

  /// No description provided for @recap_year_hero_subtitle.
  ///
  /// In en, this message translates to:
  /// **'A year with Sakshat Savita'**
  String get recap_year_hero_subtitle;

  /// No description provided for @recap_style_title.
  ///
  /// In en, this message translates to:
  /// **'Your reading style'**
  String get recap_style_title;

  /// No description provided for @recap_style_morning.
  ///
  /// In en, this message translates to:
  /// **'You are a morning reader'**
  String get recap_style_morning;

  /// No description provided for @recap_style_afternoon.
  ///
  /// In en, this message translates to:
  /// **'You are an afternoon reader'**
  String get recap_style_afternoon;

  /// No description provided for @recap_style_evening.
  ///
  /// In en, this message translates to:
  /// **'You are an evening reader'**
  String get recap_style_evening;

  /// No description provided for @recap_style_night.
  ///
  /// In en, this message translates to:
  /// **'You are a night reader'**
  String get recap_style_night;

  /// No description provided for @recap_style_explorer.
  ///
  /// In en, this message translates to:
  /// **'You explored {count} kirans this year'**
  String recap_style_explorer(int count);

  /// No description provided for @recap_style_steady.
  ///
  /// In en, this message translates to:
  /// **'You came back on {count} days'**
  String recap_style_steady(int count);

  /// No description provided for @recap_featured_kiran.
  ///
  /// In en, this message translates to:
  /// **'The kiran you returned to'**
  String get recap_featured_kiran;

  /// No description provided for @recap_returned_times.
  ///
  /// In en, this message translates to:
  /// **'Read {count} times'**
  String recap_returned_times(int count);

  /// No description provided for @recap_kiran_place.
  ///
  /// In en, this message translates to:
  /// **'Spoken in {place}'**
  String recap_kiran_place(String place);

  /// No description provided for @recap_top_kirans.
  ///
  /// In en, this message translates to:
  /// **'Kirans that stayed with you'**
  String get recap_top_kirans;

  /// No description provided for @recap_parts_journey.
  ///
  /// In en, this message translates to:
  /// **'Parts you walked through'**
  String get recap_parts_journey;

  /// No description provided for @recap_year_journey.
  ///
  /// In en, this message translates to:
  /// **'Your year in months'**
  String get recap_year_journey;

  /// No description provided for @recap_best_month.
  ///
  /// In en, this message translates to:
  /// **'Strongest month'**
  String get recap_best_month;

  /// No description provided for @recap_avg_session.
  ///
  /// In en, this message translates to:
  /// **'Average sitting'**
  String get recap_avg_session;

  /// No description provided for @recap_first_kiran.
  ///
  /// In en, this message translates to:
  /// **'First kiran this year'**
  String get recap_first_kiran;

  /// No description provided for @recap_last_kiran.
  ///
  /// In en, this message translates to:
  /// **'Latest kiran this year'**
  String get recap_last_kiran;

  /// No description provided for @recap_parts_explored.
  ///
  /// In en, this message translates to:
  /// **'{count} parts'**
  String recap_parts_explored(int count);

  /// No description provided for @recap_image_saved.
  ///
  /// In en, this message translates to:
  /// **'Recap image saved to gallery'**
  String get recap_image_saved;

  /// No description provided for @recap_month_hero_title.
  ///
  /// In en, this message translates to:
  /// **'Your month of reading'**
  String get recap_month_hero_title;

  /// No description provided for @recap_style_explorer_month.
  ///
  /// In en, this message translates to:
  /// **'You explored {count} kirans this month'**
  String recap_style_explorer_month(int count);

  /// No description provided for @recap_month_journey.
  ///
  /// In en, this message translates to:
  /// **'Your month in days'**
  String get recap_month_journey;

  /// No description provided for @recap_best_day.
  ///
  /// In en, this message translates to:
  /// **'Strongest day'**
  String get recap_best_day;

  /// No description provided for @recap_first_kiran_month.
  ///
  /// In en, this message translates to:
  /// **'First kiran this month'**
  String get recap_first_kiran_month;

  /// No description provided for @recap_last_kiran_month.
  ///
  /// In en, this message translates to:
  /// **'Latest kiran this month'**
  String get recap_last_kiran_month;

  /// No description provided for @recap_mood_january.
  ///
  /// In en, this message translates to:
  /// **'A new year of reading'**
  String get recap_mood_january;

  /// No description provided for @recap_mood_february.
  ///
  /// In en, this message translates to:
  /// **'Quiet winter reading'**
  String get recap_mood_february;

  /// No description provided for @recap_mood_march.
  ///
  /// In en, this message translates to:
  /// **'Reading into spring'**
  String get recap_mood_march;

  /// No description provided for @recap_mood_april.
  ///
  /// In en, this message translates to:
  /// **'A month of fresh starts'**
  String get recap_mood_april;

  /// No description provided for @recap_mood_may.
  ///
  /// In en, this message translates to:
  /// **'Summer reading days'**
  String get recap_mood_may;

  /// No description provided for @recap_mood_june.
  ///
  /// In en, this message translates to:
  /// **'Monsoon begins'**
  String get recap_mood_june;

  /// No description provided for @recap_mood_july.
  ///
  /// In en, this message translates to:
  /// **'Reading through the rains'**
  String get recap_mood_july;

  /// No description provided for @recap_mood_august.
  ///
  /// In en, this message translates to:
  /// **'A month of devotion'**
  String get recap_mood_august;

  /// No description provided for @recap_mood_september.
  ///
  /// In en, this message translates to:
  /// **'Early autumn reading'**
  String get recap_mood_september;

  /// No description provided for @recap_mood_october.
  ///
  /// In en, this message translates to:
  /// **'Festival lights and reading'**
  String get recap_mood_october;

  /// No description provided for @recap_mood_november.
  ///
  /// In en, this message translates to:
  /// **'Reading in Diwali glow'**
  String get recap_mood_november;

  /// No description provided for @recap_mood_december.
  ///
  /// In en, this message translates to:
  /// **'Closing the year with kirans'**
  String get recap_mood_december;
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
      <String>['en', 'gu'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
