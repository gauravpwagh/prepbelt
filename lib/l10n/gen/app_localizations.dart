import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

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
/// import 'gen/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'PrepBelt'**
  String get appTitle;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navExams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get navExams;

  /// No description provided for @navSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get navSources;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get navQuickAdd;

  /// No description provided for @beltWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get beltWhite;

  /// No description provided for @beltYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get beltYellow;

  /// No description provided for @beltOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get beltOrange;

  /// No description provided for @beltGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get beltGreen;

  /// No description provided for @beltBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get beltBlue;

  /// No description provided for @beltBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get beltBrown;

  /// No description provided for @beltBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get beltBlack;

  /// No description provided for @beltName.
  ///
  /// In en, this message translates to:
  /// **'{color} belt'**
  String beltName(String color);

  /// No description provided for @beltNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get beltNotStarted;

  /// No description provided for @beltSemantics.
  ///
  /// In en, this message translates to:
  /// **'{belt}, level {level}, {stripes, plural, =0{no stripes} =1{1 stripe} other{{stripes} stripes}}'**
  String beltSemantics(String belt, int level, int stripes);

  /// No description provided for @beltSemanticsFading.
  ///
  /// In en, this message translates to:
  /// **'{belt}, level {level}, fading'**
  String beltSemanticsFading(String belt, int level);

  /// No description provided for @beltFading.
  ///
  /// In en, this message translates to:
  /// **'fading'**
  String get beltFading;

  /// No description provided for @beltNew.
  ///
  /// In en, this message translates to:
  /// **'new'**
  String get beltNew;

  /// No description provided for @levelActionPromote.
  ///
  /// In en, this message translates to:
  /// **'Promote'**
  String get levelActionPromote;

  /// No description provided for @sessionKindReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get sessionKindReview;

  /// No description provided for @sessionKindFirstRead.
  ///
  /// In en, this message translates to:
  /// **'First read'**
  String get sessionKindFirstRead;

  /// No description provided for @sessionKindFinalReview.
  ///
  /// In en, this message translates to:
  /// **'Final review'**
  String get sessionKindFinalReview;

  /// No description provided for @sessionOverdueDays.
  ///
  /// In en, this message translates to:
  /// **'Overdue {days, plural, =1{1 day} other{{days} days}}'**
  String sessionOverdueDays(int days);

  /// No description provided for @sessionMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sessionMinutes(int minutes);

  /// No description provided for @sessionStart.
  ///
  /// In en, this message translates to:
  /// **'Start {title} {kind}'**
  String sessionStart(String title, String kind);

  /// No description provided for @placeholderComingSoon.
  ///
  /// In en, this message translates to:
  /// **'{screen} arrives in a later milestone.'**
  String placeholderComingSoon(String screen);

  /// No description provided for @screenToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s training'**
  String get screenToday;

  /// No description provided for @screenExams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get screenExams;

  /// No description provided for @screenSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get screenSources;

  /// No description provided for @screenProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get screenProgress;

  /// No description provided for @screenSession.
  ///
  /// In en, this message translates to:
  /// **'Review session'**
  String get screenSession;

  /// No description provided for @screenAddSource.
  ///
  /// In en, this message translates to:
  /// **'Add source'**
  String get screenAddSource;

  /// No description provided for @screenSurvey.
  ///
  /// In en, this message translates to:
  /// **'Survey'**
  String get screenSurvey;

  /// No description provided for @screenExam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get screenExam;

  /// No description provided for @screenTask.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get screenTask;

  /// No description provided for @screenRedefine.
  ///
  /// In en, this message translates to:
  /// **'Redefine task'**
  String get screenRedefine;

  /// No description provided for @screenSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get screenSettings;

  /// No description provided for @screenOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get screenOnboarding;

  /// No description provided for @debugRebuild.
  ///
  /// In en, this message translates to:
  /// **'Rebuild mastery from reviews'**
  String get debugRebuild;

  /// No description provided for @debugRebuildDone.
  ///
  /// In en, this message translates to:
  /// **'Rebuilt {count, plural, =1{1 task} other{{count} tasks}}'**
  String debugRebuildDone(int count);

  /// No description provided for @surveyKicker.
  ///
  /// In en, this message translates to:
  /// **'Scouting the terrain'**
  String get surveyKicker;

  /// No description provided for @surveyProgress.
  ///
  /// In en, this message translates to:
  /// **'Chapter {current} of {total}'**
  String surveyProgress(int current, int total);

  /// No description provided for @surveyTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'about {minutes, plural, =1{1 min} other{{minutes} min}} left'**
  String surveyTimeLeft(int minutes);

  /// No description provided for @surveyDone.
  ///
  /// In en, this message translates to:
  /// **'All chapters surveyed'**
  String get surveyDone;

  /// No description provided for @surveyChapterLabel.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER {number}'**
  String surveyChapterLabel(int number);

  /// No description provided for @surveyRange.
  ///
  /// In en, this message translates to:
  /// **'Pages {start}–{end} · {pages, plural, =1{1 page} other{{pages} pages}}'**
  String surveyRange(int start, int end, int pages);

  /// No description provided for @surveyImportanceFor.
  ///
  /// In en, this message translates to:
  /// **'Importance for {exam}'**
  String surveyImportanceFor(String exam);

  /// No description provided for @surveyFamiliarity.
  ///
  /// In en, this message translates to:
  /// **'Studied it before?'**
  String get surveyFamiliarity;

  /// No description provided for @importanceHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get importanceHigh;

  /// No description provided for @importanceMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get importanceMedium;

  /// No description provided for @importanceLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get importanceLow;

  /// No description provided for @familiarityNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get familiarityNew;

  /// No description provided for @familiaritySeen.
  ///
  /// In en, this message translates to:
  /// **'Seen it'**
  String get familiaritySeen;

  /// No description provided for @familiarityComfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get familiarityComfortable;

  /// No description provided for @surveyFirstRead.
  ///
  /// In en, this message translates to:
  /// **'First read'**
  String get surveyFirstRead;

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String durationHours(int hours);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// No description provided for @approximately.
  ///
  /// In en, this message translates to:
  /// **'≈ {value}'**
  String approximately(String value);

  /// No description provided for @surveyMarkRest.
  ///
  /// In en, this message translates to:
  /// **'Mark the other {count} as Medium'**
  String surveyMarkRest(int count);

  /// No description provided for @surveyPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get surveyPrevious;

  /// No description provided for @surveyNext.
  ///
  /// In en, this message translates to:
  /// **'Next chapter'**
  String get surveyNext;

  /// No description provided for @surveyFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish survey'**
  String get surveyFinish;

  /// No description provided for @surveyEmpty.
  ///
  /// In en, this message translates to:
  /// **'This source has no chapters yet.'**
  String get surveyEmpty;

  /// No description provided for @chaptersSplitAsYouRead.
  ///
  /// In en, this message translates to:
  /// **'No chapters yet. Start reading: each sitting becomes the next part, with its own task.'**
  String get chaptersSplitAsYouRead;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this. Try again.'**
  String get loadError;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @sourcesSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 source} other{{count} sources}} · {surveyed} surveyed'**
  String sourcesSummary(int count, int surveyed);

  /// No description provided for @sourcesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No sources yet'**
  String get sourcesEmptyTitle;

  /// No description provided for @sourcesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a PDF, book, video or link you\'ll study from.'**
  String get sourcesEmptyBody;

  /// No description provided for @sourcesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a source'**
  String get sourcesAdd;

  /// No description provided for @sourcesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your sources.'**
  String get sourcesLoadError;

  /// No description provided for @sourceTypePdf.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get sourceTypePdf;

  /// No description provided for @sourceTypeBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get sourceTypeBook;

  /// No description provided for @sourceTypeVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get sourceTypeVideo;

  /// No description provided for @sourceTypeLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get sourceTypeLink;

  /// No description provided for @sourceTypeNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get sourceTypeNotes;

  /// No description provided for @sourceTypeQbank.
  ///
  /// In en, this message translates to:
  /// **'Question bank'**
  String get sourceTypeQbank;

  /// No description provided for @sourceUnits.
  ///
  /// In en, this message translates to:
  /// **'{unit, select, page{{count, plural, =1{1 page} other{{count} pages}}} minute{{count} min} question{{count, plural, =1{1 question} other{{count} questions}}} other{{count} items}}'**
  String sourceUnits(String unit, int count);

  /// No description provided for @sourceChapters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter} other{{count} chapters}}'**
  String sourceChapters(int count);

  /// No description provided for @sourceSurveyedOf.
  ///
  /// In en, this message translates to:
  /// **'Surveyed {done} of {total}'**
  String sourceSurveyedOf(int done, int total);

  /// No description provided for @sourceSurvey.
  ///
  /// In en, this message translates to:
  /// **'Survey'**
  String get sourceSurvey;

  /// No description provided for @sourceSurveyed.
  ///
  /// In en, this message translates to:
  /// **'Surveyed'**
  String get sourceSurveyed;

  /// No description provided for @sourceCardSemantics.
  ///
  /// In en, this message translates to:
  /// **'{title}, {type}, {size}, surveyed {done} of {total} chapters.'**
  String sourceCardSemantics(
    String title,
    String type,
    String size,
    int done,
    int total,
  );

  /// No description provided for @sourceCardHintOpen.
  ///
  /// In en, this message translates to:
  /// **'Open its chapters'**
  String get sourceCardHintOpen;

  /// No description provided for @sourceMenu.
  ///
  /// In en, this message translates to:
  /// **'Source options'**
  String get sourceMenu;

  /// No description provided for @sourceRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {title}?'**
  String sourceRemoveTitle(String title);

  /// No description provided for @sourceRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Its chapters and reading progress go too.} =1{Its chapters and its 1 task, with its belt, go too.} other{Its chapters and its {count} tasks, with their belts, go too.}} You can undo this right after.'**
  String sourceRemoveBody(int count);

  /// No description provided for @sourceRemoveBusy.
  ///
  /// In en, this message translates to:
  /// **'Finish the open review of this source first.'**
  String get sourceRemoveBusy;

  /// No description provided for @sourceRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sourceRemove;

  /// No description provided for @sourceRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed {title}'**
  String sourceRemoved(String title);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @addSourceWhat.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get addSourceWhat;

  /// No description provided for @addSourceDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get addSourceDetails;

  /// No description provided for @addSourceChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get addSourceChapters;

  /// No description provided for @addSourceChoosePdf.
  ///
  /// In en, this message translates to:
  /// **'Choose PDF'**
  String get addSourceChoosePdf;

  /// No description provided for @addSourceChooseOther.
  ///
  /// In en, this message translates to:
  /// **'Choose another'**
  String get addSourceChooseOther;

  /// No description provided for @addSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get addSourceTitle;

  /// No description provided for @addSourcePages.
  ///
  /// In en, this message translates to:
  /// **'Total pages'**
  String get addSourcePages;

  /// No description provided for @addSourceLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get addSourceLink;

  /// No description provided for @addSourceLinkOptional.
  ///
  /// In en, this message translates to:
  /// **'Link (optional)'**
  String get addSourceLinkOptional;

  /// No description provided for @addSourceMinutes.
  ///
  /// In en, this message translates to:
  /// **'Length in minutes'**
  String get addSourceMinutes;

  /// No description provided for @addSourceQuestions.
  ///
  /// In en, this message translates to:
  /// **'Number of questions'**
  String get addSourceQuestions;

  /// No description provided for @addSourceReading.
  ///
  /// In en, this message translates to:
  /// **'Reading bookmarks…'**
  String get addSourceReading;

  /// No description provided for @addSourceFileInfo.
  ///
  /// In en, this message translates to:
  /// **'{size} · {pages}'**
  String addSourceFileInfo(String size, String pages);

  /// No description provided for @addSourceMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String addSourceMegabytes(String value);

  /// No description provided for @addSourceKilobytes.
  ///
  /// In en, this message translates to:
  /// **'{value} KB'**
  String addSourceKilobytes(String value);

  /// No description provided for @addSourceFoundBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Found {count, plural, =1{1 chapter} other{{count} chapters}} in the bookmarks'**
  String addSourceFoundBookmarks(int count);

  /// No description provided for @addSourceUseBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Use these'**
  String get addSourceUseBookmarks;

  /// No description provided for @addSourceNoBookmarks.
  ///
  /// In en, this message translates to:
  /// **'This PDF has no bookmarks we can read.'**
  String get addSourceNoBookmarks;

  /// No description provided for @addSourceFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this file. Choose the PDF again.'**
  String get addSourceFileFailed;

  /// No description provided for @addSourceDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Already added as {title}'**
  String addSourceDuplicate(String title);

  /// No description provided for @addSourceOpenIt.
  ///
  /// In en, this message translates to:
  /// **'Open it'**
  String get addSourceOpenIt;

  /// No description provided for @addSourcePaste.
  ///
  /// In en, this message translates to:
  /// **'Paste a chapter list'**
  String get addSourcePaste;

  /// No description provided for @addSourcePasteHint.
  ///
  /// In en, this message translates to:
  /// **'Rest and motion 40\nForce 63'**
  String get addSourcePasteHint;

  /// No description provided for @addSourcePasteHelp.
  ///
  /// In en, this message translates to:
  /// **'One chapter per line, ending in its first page.'**
  String get addSourcePasteHelp;

  /// No description provided for @addSourcePasteErrors.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Line {lines} has no page number.} other{Lines {lines} have no page number.}}'**
  String addSourcePasteErrors(int count, String lines);

  /// No description provided for @addSourceSplitEvery.
  ///
  /// In en, this message translates to:
  /// **'Split every {size}'**
  String addSourceSplitEvery(String size);

  /// No description provided for @addSourceKeepOne.
  ///
  /// In en, this message translates to:
  /// **'Keep as one'**
  String get addSourceKeepOne;

  /// No description provided for @readingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue {chapter}'**
  String readingContinue(String chapter);

  /// No description provided for @readingInChapter.
  ///
  /// In en, this message translates to:
  /// **'{chapter} · in progress'**
  String readingInChapter(String chapter);

  /// No description provided for @readingFinishedIt.
  ///
  /// In en, this message translates to:
  /// **'Finished it'**
  String get readingFinishedIt;

  /// No description provided for @readingStillInIt.
  ///
  /// In en, this message translates to:
  /// **'Still in it'**
  String get readingStillInIt;

  /// No description provided for @readingPartsDone.
  ///
  /// In en, this message translates to:
  /// **'Finished part {part} of {parts}'**
  String readingPartsDone(int part, int parts);

  /// No description provided for @readingPreviewTaskOnly.
  ///
  /// In en, this message translates to:
  /// **'Creates task {title}.'**
  String readingPreviewTaskOnly(String title);

  /// No description provided for @readingPreviewInChapter.
  ///
  /// In en, this message translates to:
  /// **'{chapter}: in progress.'**
  String readingPreviewInChapter(String chapter);

  /// No description provided for @chapterInProgress.
  ///
  /// In en, this message translates to:
  /// **'in progress'**
  String get chapterInProgress;

  /// No description provided for @chapterPartOf.
  ///
  /// In en, this message translates to:
  /// **'Part {part} of {parts}'**
  String chapterPartOf(int part, int parts);

  /// No description provided for @addTaskCovers.
  ///
  /// In en, this message translates to:
  /// **'Covers'**
  String get addTaskCovers;

  /// No description provided for @addTaskWhole.
  ///
  /// In en, this message translates to:
  /// **'Whole chapter'**
  String get addTaskWhole;

  /// No description provided for @addTaskSomePages.
  ///
  /// In en, this message translates to:
  /// **'Some pages'**
  String get addTaskSomePages;

  /// No description provided for @addTaskParts.
  ///
  /// In en, this message translates to:
  /// **'Split into parts'**
  String get addTaskParts;

  /// No description provided for @addTaskFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get addTaskFrom;

  /// No description provided for @addTaskTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get addTaskTo;

  /// No description provided for @addTaskPartsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} parts'**
  String addTaskPartsCount(int count);

  /// No description provided for @addTaskPartsHint.
  ///
  /// In en, this message translates to:
  /// **'Makes a task for each part: {example}, and so on.'**
  String addTaskPartsHint(String example);

  /// No description provided for @addTaskShort.
  ///
  /// In en, this message translates to:
  /// **'Short: under 10 minutes. Each task brings its own reviews.'**
  String get addTaskShort;

  /// No description provided for @taskPagesTitle.
  ///
  /// In en, this message translates to:
  /// **'{chapter} · {range}'**
  String taskPagesTitle(String chapter, String range);

  /// No description provided for @taskPartTitle.
  ///
  /// In en, this message translates to:
  /// **'{chapter} · part {part} of {parts}'**
  String taskPartTitle(String chapter, int part, int parts);

  /// No description provided for @addSourceChapterCount.
  ///
  /// In en, this message translates to:
  /// **'Number of chapters: {count}'**
  String addSourceChapterCount(int count);

  /// No description provided for @addSourceSplitAsRead.
  ///
  /// In en, this message translates to:
  /// **'Split as I read'**
  String get addSourceSplitAsRead;

  /// No description provided for @addSourceSplitAsReadHelp.
  ///
  /// In en, this message translates to:
  /// **'Each reading sitting becomes the next part, with its own task.'**
  String get addSourceSplitAsReadHelp;

  /// No description provided for @chapterNumbered.
  ///
  /// In en, this message translates to:
  /// **'Ch {n}'**
  String chapterNumbered(int n);

  /// No description provided for @addSourceFewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer'**
  String get addSourceFewer;

  /// No description provided for @addSourceMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get addSourceMore;

  /// No description provided for @addSourceRangePage.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String addSourceRangePage(int page);

  /// No description provided for @addSourceRangePages.
  ///
  /// In en, this message translates to:
  /// **'Pages {start}–{end}'**
  String addSourceRangePages(int start, int end);

  /// No description provided for @addSourceRange.
  ///
  /// In en, this message translates to:
  /// **'{start}–{end}'**
  String addSourceRange(int start, int end);

  /// No description provided for @addSourceChunkPages.
  ///
  /// In en, this message translates to:
  /// **'Pages {start}–{end}'**
  String addSourceChunkPages(int start, int end);

  /// No description provided for @addSourceChunkMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes {start}–{end}'**
  String addSourceChunkMinutes(int start, int end);

  /// No description provided for @addSourceChunkQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions {start}–{end}'**
  String addSourceChunkQuestions(int start, int end);

  /// No description provided for @addSourceShort.
  ///
  /// In en, this message translates to:
  /// **'Short — merge with next?'**
  String get addSourceShort;

  /// No description provided for @addSourceLong.
  ///
  /// In en, this message translates to:
  /// **'Long — will be read over {count} sessions'**
  String addSourceLong(int count);

  /// No description provided for @addSourceSaveSurvey.
  ///
  /// In en, this message translates to:
  /// **'Save and survey'**
  String get addSourceSaveSurvey;

  /// No description provided for @addSourceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get addSourceSaveFailed;

  /// No description provided for @addSourcePdfMissing.
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF'**
  String get addSourcePdfMissing;

  /// No description provided for @addSourceTitleMissing.
  ///
  /// In en, this message translates to:
  /// **'Add a title'**
  String get addSourceTitleMissing;

  /// No description provided for @addSourceUnitsMissing.
  ///
  /// In en, this message translates to:
  /// **'Must be more than 0'**
  String get addSourceUnitsMissing;

  /// No description provided for @addSourceLinkMissing.
  ///
  /// In en, this message translates to:
  /// **'Add a link'**
  String get addSourceLinkMissing;

  /// No description provided for @unitAtPage.
  ///
  /// In en, this message translates to:
  /// **'page {unit}'**
  String unitAtPage(int unit);

  /// No description provided for @unitAtMinute.
  ///
  /// In en, this message translates to:
  /// **'{unit} min'**
  String unitAtMinute(int unit);

  /// No description provided for @unitAtQuestion.
  ///
  /// In en, this message translates to:
  /// **'Q{unit}'**
  String unitAtQuestion(int unit);

  /// No description provided for @chaptersSummary.
  ///
  /// In en, this message translates to:
  /// **'{chapters, plural, =1{1 chapter} other{{chapters} chapters}} · {tasks, plural, =1{1 task} other{{tasks} tasks}} · surveyed {surveyed} of {chapters}'**
  String chaptersSummary(int chapters, int tasks, int surveyed);

  /// No description provided for @chaptersEditSurvey.
  ///
  /// In en, this message translates to:
  /// **'Edit survey'**
  String get chaptersEditSurvey;

  /// No description provided for @chaptersCreateTasks.
  ///
  /// In en, this message translates to:
  /// **'Create {count, plural, =1{1 task} other{{count} tasks}}'**
  String chaptersCreateTasks(int count);

  /// No description provided for @chaptersCaptionSurvey.
  ///
  /// In en, this message translates to:
  /// **'Uses your survey answers. Unsurveyed chapters count as Medium.'**
  String get chaptersCaptionSurvey;

  /// No description provided for @chaptersCaptionNoSurvey.
  ///
  /// In en, this message translates to:
  /// **'Chapters count as Medium. A survey makes this sharper.'**
  String get chaptersCaptionNoSurvey;

  /// No description provided for @chaptersCaptionAll.
  ///
  /// In en, this message translates to:
  /// **'Every chapter has a task.'**
  String get chaptersCaptionAll;

  /// No description provided for @chaptersAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get chaptersAddTask;

  /// No description provided for @chaptersViewChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chaptersViewChapters;

  /// No description provided for @chaptersViewTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get chaptersViewTasks;

  /// No description provided for @chaptersNoTasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Add one with Add task.'**
  String get chaptersNoTasks;

  /// No description provided for @chaptersTaskIn.
  ///
  /// In en, this message translates to:
  /// **'in {chapters}'**
  String chaptersTaskIn(String chapters);

  /// No description provided for @chapterEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit chapter'**
  String get chapterEditTitle;

  /// No description provided for @chapterAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add chapter'**
  String get chapterAddTitle;

  /// No description provided for @chapterName.
  ///
  /// In en, this message translates to:
  /// **'Chapter name'**
  String get chapterName;

  /// No description provided for @chapterNameNeeded.
  ///
  /// In en, this message translates to:
  /// **'Give the chapter a name.'**
  String get chapterNameNeeded;

  /// No description provided for @chapterPagesInvalid.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =0{Check the numbers: From must be 1 or more, and not after To.} other{Check the numbers: from 1 to {total}, and From not after To.}}'**
  String chapterPagesInvalid(int total);

  /// No description provided for @chapterSwallows.
  ///
  /// In en, this message translates to:
  /// **'That would take in all of {chapter}. Change or delete it first.'**
  String chapterSwallows(String chapter);

  /// No description provided for @chapterTakes.
  ///
  /// In en, this message translates to:
  /// **'Takes {range} from {chapter}.'**
  String chapterTakes(String range, String chapter);

  /// No description provided for @chapterNameHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to name it by its pages'**
  String get chapterNameHint;

  /// No description provided for @chapterTasksKeepPages.
  ///
  /// In en, this message translates to:
  /// **'Its tasks keep their own pages.'**
  String get chapterTasksKeepPages;

  /// No description provided for @chapterEndsSource.
  ///
  /// In en, this message translates to:
  /// **'Last chapter: the source ends here'**
  String get chapterEndsSource;

  /// No description provided for @chapterEndOfSource.
  ///
  /// In en, this message translates to:
  /// **'End of source'**
  String get chapterEndOfSource;

  /// No description provided for @chapterOverlaps.
  ///
  /// In en, this message translates to:
  /// **'These overlap {chapter}.'**
  String chapterOverlaps(String chapter);

  /// No description provided for @chapterPagesFixed.
  ///
  /// In en, this message translates to:
  /// **'{range} · fixed while tasks cover it'**
  String chapterPagesFixed(String range);

  /// No description provided for @chapterAdd.
  ///
  /// In en, this message translates to:
  /// **'Add chapter'**
  String get chapterAdd;

  /// No description provided for @chapterAddButton.
  ///
  /// In en, this message translates to:
  /// **'+ Add chapter'**
  String get chapterAddButton;

  /// No description provided for @chapterDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete chapter'**
  String get chapterDelete;

  /// No description provided for @chapterDeleteHasTasks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task covers this chapter. Delete it first, then the chapter.} other{{count} tasks cover this chapter. Delete them first, then the chapter.}}'**
  String chapterDeleteHasTasks(int count);

  /// No description provided for @chapterDeleteLaterRead.
  ///
  /// In en, this message translates to:
  /// **'Chapters after this one are read already, so it stays.'**
  String get chapterDeleteLaterRead;

  /// No description provided for @chapterSaved.
  ///
  /// In en, this message translates to:
  /// **'Chapter saved'**
  String get chapterSaved;

  /// No description provided for @chapterAdded.
  ///
  /// In en, this message translates to:
  /// **'Chapter added'**
  String get chapterAdded;

  /// No description provided for @chapterDeleted.
  ///
  /// In en, this message translates to:
  /// **'Chapter deleted'**
  String get chapterDeleted;

  /// No description provided for @chapterEditSemantics.
  ///
  /// In en, this message translates to:
  /// **'Edit chapter {title}'**
  String chapterEditSemantics(String title);

  /// No description provided for @chaptersLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this source.'**
  String get chaptersLoadError;

  /// No description provided for @chaptersTasksCreated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task created} other{{count} tasks created}}'**
  String chaptersTasksCreated(int count);

  /// No description provided for @chapterRowSemantics.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}, {title}, {range}.'**
  String chapterRowSemantics(int number, String title, String range);

  /// No description provided for @chapterRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chapterRead;

  /// No description provided for @chapterReadPart.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} read'**
  String chapterReadPart(int done, int total);

  /// No description provided for @chapterOpenTask.
  ///
  /// In en, this message translates to:
  /// **'Open task {title}'**
  String chapterOpenTask(String title);

  /// No description provided for @readingExplored.
  ///
  /// In en, this message translates to:
  /// **'Explored {done} of {size}'**
  String readingExplored(int done, String size);

  /// No description provided for @readingTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'about {time} left'**
  String readingTimeLeft(String time);

  /// No description provided for @readingStart.
  ///
  /// In en, this message translates to:
  /// **'Start reading'**
  String get readingStart;

  /// No description provided for @readingFrom.
  ///
  /// In en, this message translates to:
  /// **'Read from {position}'**
  String readingFrom(String position);

  /// No description provided for @readingWatchFrom.
  ///
  /// In en, this message translates to:
  /// **'Watch from {position}'**
  String readingWatchFrom(String position);

  /// No description provided for @readingPartly.
  ///
  /// In en, this message translates to:
  /// **'{title} · {done} of {total} read'**
  String readingPartly(String title, int done, int total);

  /// No description provided for @readingSince.
  ///
  /// In en, this message translates to:
  /// **'Reading since {time}'**
  String readingSince(String time);

  /// No description provided for @readingFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get readingFinish;

  /// No description provided for @readingAllRead.
  ///
  /// In en, this message translates to:
  /// **'Read to the end · {time}'**
  String readingAllRead(String time);

  /// No description provided for @readingNotOpened.
  ///
  /// In en, this message translates to:
  /// **'Reading started. Read it anywhere, then tap Finish.'**
  String get readingNotOpened;

  /// No description provided for @readingOpenFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish your open reading first.'**
  String get readingOpenFirst;

  /// No description provided for @readingSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'How far did you get?'**
  String get readingSheetTitle;

  /// No description provided for @readingOverline.
  ///
  /// In en, this message translates to:
  /// **'{title} · from {position}'**
  String readingOverline(String title, String position);

  /// No description provided for @readingAway.
  ///
  /// In en, this message translates to:
  /// **'You were away {time}'**
  String readingAway(String time);

  /// No description provided for @readingTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time reading'**
  String get readingTimeLabel;

  /// No description provided for @readingUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to'**
  String get readingUpTo;

  /// No description provided for @readingChapterEnd.
  ///
  /// In en, this message translates to:
  /// **'End of {title} · {position}'**
  String readingChapterEnd(String title, String position);

  /// No description provided for @readingPreviewTask.
  ///
  /// In en, this message translates to:
  /// **'Creates task {title} ({range}).'**
  String readingPreviewTask(String title, String range);

  /// No description provided for @readingPreviewFirstRead.
  ///
  /// In en, this message translates to:
  /// **'First read for {title}.'**
  String readingPreviewFirstRead(String title);

  /// No description provided for @readingPreviewPartial.
  ///
  /// In en, this message translates to:
  /// **'{title}: {done} of {total} read.'**
  String readingPreviewPartial(String title, int done, int total);

  /// No description provided for @readingPreviewNothing.
  ///
  /// In en, this message translates to:
  /// **'Saves your place.'**
  String get readingPreviewNothing;

  /// No description provided for @readingMakeTaskNow.
  ///
  /// In en, this message translates to:
  /// **'Make {title} a task now'**
  String readingMakeTaskNow(String title);

  /// No description provided for @readingPreviewHeld.
  ///
  /// In en, this message translates to:
  /// **'Under {minutes} min, so {range} waits and joins your next part.'**
  String readingPreviewHeld(int minutes, String range);

  /// No description provided for @readingPreviewFinish.
  ///
  /// In en, this message translates to:
  /// **'Marks {title} done.'**
  String readingPreviewFinish(String title);

  /// No description provided for @readingPartNow.
  ///
  /// In en, this message translates to:
  /// **'Make it a task anyway'**
  String get readingPartNow;

  /// No description provided for @readingFinishSource.
  ///
  /// In en, this message translates to:
  /// **'That was the last part: I\'m done with this source'**
  String get readingFinishSource;

  /// No description provided for @readingSaveReadOn.
  ///
  /// In en, this message translates to:
  /// **'Save and read on'**
  String get readingSaveReadOn;

  /// No description provided for @readingSavedHeld.
  ///
  /// In en, this message translates to:
  /// **'Reading saved · {range} joins your next part'**
  String readingSavedHeld(String range);

  /// No description provided for @sourceFinish.
  ///
  /// In en, this message translates to:
  /// **'Done with this source'**
  String get sourceFinish;

  /// No description provided for @sourceReopen.
  ///
  /// In en, this message translates to:
  /// **'Read more of this source'**
  String get sourceReopen;

  /// No description provided for @sourceFinishedSnack.
  ///
  /// In en, this message translates to:
  /// **'{title} marked done'**
  String sourceFinishedSnack(String title);

  /// No description provided for @sourceReopenedSnack.
  ///
  /// In en, this message translates to:
  /// **'{title} reopened'**
  String sourceReopenedSnack(String title);

  /// No description provided for @sourceFinishedLine.
  ///
  /// In en, this message translates to:
  /// **'Done · {read} read'**
  String sourceFinishedLine(String read);

  /// No description provided for @readingDidntRead.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t read'**
  String get readingDidntRead;

  /// No description provided for @readingSaved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Reading saved} =1{Reading saved · 1 task created} other{Reading saved · {count} tasks created}}'**
  String readingSaved(int count);

  /// No description provided for @readingLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get readingLess;

  /// No description provided for @readingMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get readingMore;

  /// No description provided for @addTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get addTaskTitle;

  /// No description provided for @addTaskStartsAt.
  ///
  /// In en, this message translates to:
  /// **'Starts at'**
  String get addTaskStartsAt;

  /// No description provided for @addTaskEarlierChapter.
  ///
  /// In en, this message translates to:
  /// **'Earlier chapter'**
  String get addTaskEarlierChapter;

  /// No description provided for @addTaskLaterChapter.
  ///
  /// In en, this message translates to:
  /// **'Later chapter'**
  String get addTaskLaterChapter;

  /// No description provided for @addTaskChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get addTaskChapters;

  /// No description provided for @addTaskNextChapter.
  ///
  /// In en, this message translates to:
  /// **'+ next chapter'**
  String get addTaskNextChapter;

  /// No description provided for @addTaskName.
  ///
  /// In en, this message translates to:
  /// **'Task name'**
  String get addTaskName;

  /// No description provided for @addTaskAlreadyRead.
  ///
  /// In en, this message translates to:
  /// **'Already read it?'**
  String get addTaskAlreadyRead;

  /// No description provided for @addTaskNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get addTaskNotYet;

  /// No description provided for @addTaskYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get addTaskYes;

  /// No description provided for @addTaskYesHint.
  ///
  /// In en, this message translates to:
  /// **'Starts at White with its first review scheduled.'**
  String get addTaskYesHint;

  /// No description provided for @addTaskCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get addTaskCreate;

  /// No description provided for @addTaskAdded.
  ///
  /// In en, this message translates to:
  /// **'Task added'**
  String get addTaskAdded;

  /// No description provided for @sessionReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review session'**
  String get sessionReviewTitle;

  /// No description provided for @sessionFirstReadTitle.
  ///
  /// In en, this message translates to:
  /// **'First read'**
  String get sessionFirstReadTitle;

  /// No description provided for @sessionWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get sessionWelcomeBack;

  /// No description provided for @sessionWhereStop.
  ///
  /// In en, this message translates to:
  /// **'Where did you stop?'**
  String get sessionWhereStop;

  /// No description provided for @sessionFinishedRange.
  ///
  /// In en, this message translates to:
  /// **'Finished the whole range'**
  String get sessionFinishedRange;

  /// No description provided for @sessionLeftForNext.
  ///
  /// In en, this message translates to:
  /// **'{left} left for next time'**
  String sessionLeftForNext(String left);

  /// No description provided for @sessionOpenAgain.
  ///
  /// In en, this message translates to:
  /// **'Open the source again'**
  String get sessionOpenAgain;

  /// No description provided for @sessionHowWell.
  ///
  /// In en, this message translates to:
  /// **'How well could you recall it?'**
  String get sessionHowWell;

  /// No description provided for @rateForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot'**
  String get rateForgot;

  /// No description provided for @rateShaky.
  ///
  /// In en, this message translates to:
  /// **'Shaky'**
  String get rateShaky;

  /// No description provided for @rateSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get rateSolid;

  /// No description provided for @sessionBackTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Back tomorrow'**
  String get sessionBackTomorrow;

  /// No description provided for @sessionNextInDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Next tomorrow} other{Next in {days} days}}'**
  String sessionNextInDays(int days);

  /// No description provided for @sessionNoMoreReviews.
  ///
  /// In en, this message translates to:
  /// **'No more reviews planned'**
  String get sessionNoMoreReviews;

  /// No description provided for @sessionEarned.
  ///
  /// In en, this message translates to:
  /// **'{belt} earned'**
  String sessionEarned(String belt);

  /// No description provided for @sessionPromoted.
  ///
  /// In en, this message translates to:
  /// **'Promoted to {belt}'**
  String sessionPromoted(String belt);

  /// No description provided for @sessionStripeLost.
  ///
  /// In en, this message translates to:
  /// **'{belt}, one stripe lost'**
  String sessionStripeLost(String belt);

  /// No description provided for @sessionFading.
  ///
  /// In en, this message translates to:
  /// **'{belt} is fading'**
  String sessionFading(String belt);

  /// No description provided for @sessionXpAgainTomorrow.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · again tomorrow'**
  String sessionXpAgainTomorrow(int xp);

  /// No description provided for @sessionXpNext.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · next review in {days, plural, =1{1 day} other{{days} days}}'**
  String sessionXpNext(int xp, int days);

  /// No description provided for @sessionXpDone.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · all planned reviews done'**
  String sessionXpDone(int xp);

  /// No description provided for @sessionPickRating.
  ///
  /// In en, this message translates to:
  /// **'Pick a rating to finish'**
  String get sessionPickRating;

  /// No description provided for @sessionDone.
  ///
  /// In en, this message translates to:
  /// **'Done · back to Today'**
  String get sessionDone;

  /// No description provided for @sessionClosed.
  ///
  /// In en, this message translates to:
  /// **'This session is already closed.'**
  String get sessionClosed;

  /// No description provided for @sessionBackToToday.
  ///
  /// In en, this message translates to:
  /// **'Back to Today'**
  String get sessionBackToToday;

  /// No description provided for @sessionLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave without rating'**
  String get sessionLeave;

  /// No description provided for @sessionSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get sessionSaveFailed;

  /// No description provided for @sessionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this session.'**
  String get sessionLoadFailed;

  /// No description provided for @sessionOpenFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish your open session first.'**
  String get sessionOpenFirst;

  /// No description provided for @sessionNotOpened.
  ///
  /// In en, this message translates to:
  /// **'Session started. Study it anywhere, then come back to rate it.'**
  String get sessionNotOpened;

  /// No description provided for @sessionRatingSemantics.
  ///
  /// In en, this message translates to:
  /// **'{rating}, {next}'**
  String sessionRatingSemantics(String rating, String next);

  /// No description provided for @todayStreak.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{day streak} other{day streak}}'**
  String todayStreak(int days);

  /// No description provided for @todayStreakSemantics.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No streak yet} =1{1 day streak} other{{days} day streak}}'**
  String todayStreakSemantics(int days);

  /// No description provided for @todayExamLine.
  ///
  /// In en, this message translates to:
  /// **'{name} · {date}'**
  String todayExamLine(String name, String date);

  /// No description provided for @todayDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Exam day} =1{1 day to go} other{{days} days to go}}'**
  String todayDaysToGo(int days);

  /// No description provided for @todaySessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session · {time}} other{{count} sessions · {time}}}'**
  String todaySessions(int count, String time);

  /// No description provided for @todayKindReview.
  ///
  /// In en, this message translates to:
  /// **'REVIEW · {time}'**
  String todayKindReview(String time);

  /// No description provided for @todayKindOverdue.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{OVERDUE 1 DAY · {time}} other{OVERDUE {days} DAYS · {time}}}'**
  String todayKindOverdue(int days, String time);

  /// No description provided for @todayKindFirstRead.
  ///
  /// In en, this message translates to:
  /// **'FIRST READ · {time}'**
  String todayKindFirstRead(String time);

  /// No description provided for @todayKindReviewWord.
  ///
  /// In en, this message translates to:
  /// **'review'**
  String get todayKindReviewWord;

  /// No description provided for @todayKindFirstReadWord.
  ///
  /// In en, this message translates to:
  /// **'first read'**
  String get todayKindFirstReadWord;

  /// No description provided for @todayEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to train yet'**
  String get todayEmptyTitle;

  /// No description provided for @todayEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a PDF, book, video or link, then turn its chapters into tasks.'**
  String get todayEmptyBody;

  /// No description provided for @todayAddSource.
  ///
  /// In en, this message translates to:
  /// **'Add a source'**
  String get todayAddSource;

  /// No description provided for @todayDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get todayDoneTitle;

  /// No description provided for @todayDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing else is due. Any task can be reviewed early from its page.'**
  String get todayDoneBody;

  /// No description provided for @todayLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load today\'s training.'**
  String get todayLoadFailed;

  /// No description provided for @todayRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get todayRetry;

  /// No description provided for @todayDueCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No reviews due} =1{1 review due} other{{count} reviews due}}'**
  String todayDueCount(int count);

  /// No description provided for @todayFreshCount.
  ///
  /// In en, this message translates to:
  /// **'{count} not started'**
  String todayFreshCount(int count);

  /// No description provided for @todayPlannedReads.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 first read planned} other{{count} first reads planned}}'**
  String todayPlannedReads(int count);

  /// No description provided for @todayAbout.
  ///
  /// In en, this message translates to:
  /// **'about {time}'**
  String todayAbout(String time);

  /// No description provided for @todayBoxDue.
  ///
  /// In en, this message translates to:
  /// **'Reviews due'**
  String get todayBoxDue;

  /// No description provided for @todayBoxDueEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviews due. You\'re clear today.'**
  String get todayBoxDueEmpty;

  /// No description provided for @todayByDue.
  ///
  /// In en, this message translates to:
  /// **'By due date'**
  String get todayByDue;

  /// No description provided for @todayBySource.
  ///
  /// In en, this message translates to:
  /// **'By source'**
  String get todayBySource;

  /// No description provided for @todayNoSource.
  ///
  /// In en, this message translates to:
  /// **'Other tasks'**
  String get todayNoSource;

  /// No description provided for @todaySourceGroup.
  ///
  /// In en, this message translates to:
  /// **'{source}, {count, plural, =1{1 review} other{{count} reviews}}'**
  String todaySourceGroup(String source, int count);

  /// No description provided for @todayBoxFresh.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get todayBoxFresh;

  /// No description provided for @todayBoxFreshEmpty.
  ///
  /// In en, this message translates to:
  /// **'Every task has had its first read.'**
  String get todayBoxFreshEmpty;

  /// No description provided for @todayBoxAhead.
  ///
  /// In en, this message translates to:
  /// **'Reviews ahead'**
  String get todayBoxAhead;

  /// No description provided for @todayBoxAheadEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviews scheduled yet. They start after a first read.'**
  String get todayBoxAheadEmpty;

  /// No description provided for @todayShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {count}'**
  String todayShowAll(int count);

  /// No description provided for @todayShowFewer.
  ///
  /// In en, this message translates to:
  /// **'Show fewer'**
  String get todayShowFewer;

  /// No description provided for @todayPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned today · {kind}'**
  String todayPlanned(String kind);

  /// No description provided for @todayAheadTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow · {time}'**
  String todayAheadTomorrow(String time);

  /// No description provided for @todayAheadDays.
  ///
  /// In en, this message translates to:
  /// **'In {days} days · {time}'**
  String todayAheadDays(int days, String time);

  /// No description provided for @todayAheadDate.
  ///
  /// In en, this message translates to:
  /// **'In {days} days · {date}'**
  String todayAheadDate(int days, String date);

  /// No description provided for @todayUntasked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter without a task} other{{count} chapters without tasks}}'**
  String todayUntasked(int count);

  /// No description provided for @todayUntaskedHint.
  ///
  /// In en, this message translates to:
  /// **'Open it to add tasks'**
  String get todayUntaskedHint;

  /// No description provided for @taskOverline.
  ///
  /// In en, this message translates to:
  /// **'TASK'**
  String get taskOverline;

  /// No description provided for @taskImportanceLine.
  ///
  /// In en, this message translates to:
  /// **'{importance} importance · {exam}'**
  String taskImportanceLine(String importance, String exam);

  /// No description provided for @taskLevelLine.
  ///
  /// In en, this message translates to:
  /// **'Level {level} of 7'**
  String taskLevelLine(int level);

  /// No description provided for @taskSteps.
  ///
  /// In en, this message translates to:
  /// **'{done} of {planned} reviews done'**
  String taskSteps(int done, int planned);

  /// No description provided for @taskDueToday.
  ///
  /// In en, this message translates to:
  /// **'Review due today'**
  String get taskDueToday;

  /// No description provided for @taskOverdue.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Overdue 1 day · the belt is fading} other{Overdue {days} days · the belt is fading}}'**
  String taskOverdue(int days);

  /// No description provided for @taskNextOn.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Next review {date} · tomorrow} other{Next review {date} · in {days} days}}'**
  String taskNextOn(String date, int days);

  /// No description provided for @taskNotStartedLine.
  ///
  /// In en, this message translates to:
  /// **'Not started · first read about {time}'**
  String taskNotStartedLine(String time);

  /// No description provided for @taskAllDone.
  ///
  /// In en, this message translates to:
  /// **'All reviews done · review any time to keep it fresh'**
  String get taskAllDone;

  /// No description provided for @taskPausedSince.
  ///
  /// In en, this message translates to:
  /// **'Paused since {date}'**
  String taskPausedSince(String date);

  /// No description provided for @taskStartReview.
  ///
  /// In en, this message translates to:
  /// **'Start review'**
  String get taskStartReview;

  /// No description provided for @taskReviewEarly.
  ///
  /// In en, this message translates to:
  /// **'Review early'**
  String get taskReviewEarly;

  /// No description provided for @taskReviewEarlyHint.
  ///
  /// In en, this message translates to:
  /// **'Counts like any review.'**
  String get taskReviewEarlyHint;

  /// No description provided for @taskStartFirstRead.
  ///
  /// In en, this message translates to:
  /// **'Start first read'**
  String get taskStartFirstRead;

  /// No description provided for @taskCovers.
  ///
  /// In en, this message translates to:
  /// **'Covers'**
  String get taskCovers;

  /// No description provided for @taskHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get taskHistory;

  /// No description provided for @taskNoReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet. The first read earns White.'**
  String get taskNoReviews;

  /// No description provided for @taskKindFirstRead.
  ///
  /// In en, this message translates to:
  /// **'First read'**
  String get taskKindFirstRead;

  /// No description provided for @taskKindReview.
  ///
  /// In en, this message translates to:
  /// **'Review {n}'**
  String taskKindReview(int n);

  /// No description provided for @taskKindRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get taskKindRetry;

  /// No description provided for @taskPromotedTo.
  ///
  /// In en, this message translates to:
  /// **'→ {belt}'**
  String taskPromotedTo(String belt);

  /// No description provided for @taskPromotedSemantics.
  ///
  /// In en, this message translates to:
  /// **'promoted to {belt}'**
  String taskPromotedSemantics(String belt);

  /// No description provided for @taskHistorySemantics.
  ///
  /// In en, this message translates to:
  /// **'{date}, {kind}, rated {rating}, {time}'**
  String taskHistorySemantics(
    String date,
    String kind,
    String rating,
    String time,
  );

  /// No description provided for @taskShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {count}'**
  String taskShowAll(int count);

  /// No description provided for @taskRemoved.
  ///
  /// In en, this message translates to:
  /// **'This task was removed.'**
  String get taskRemoved;

  /// No description provided for @taskBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get taskBack;

  /// No description provided for @taskLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this task.'**
  String get taskLoadFailed;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s training is ready'**
  String get reminderTitle;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'A few minutes keeps your belts bright.'**
  String get reminderBody;

  /// No description provided for @reminderChannel.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get reminderChannel;

  /// No description provided for @todayKindFinalReview.
  ///
  /// In en, this message translates to:
  /// **'FINAL REVIEW · {time}'**
  String todayKindFinalReview(String time);

  /// No description provided for @todayKindExplore.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE READING · {time}'**
  String todayKindExplore(String time);

  /// No description provided for @todayKindExploreWord.
  ///
  /// In en, this message translates to:
  /// **'reading'**
  String get todayKindExploreWord;

  /// No description provided for @examDateLine.
  ///
  /// In en, this message translates to:
  /// **'{date} · {days, plural, =0{exam day} =1{1 day left} other{{days} days left}}'**
  String examDateLine(String date, int days);

  /// No description provided for @examBeltToday.
  ///
  /// In en, this message translates to:
  /// **'Exam belt today'**
  String get examBeltToday;

  /// No description provided for @examProjected.
  ///
  /// In en, this message translates to:
  /// **'Projected {belt} by exam day'**
  String examProjected(String belt);

  /// No description provided for @examReady.
  ///
  /// In en, this message translates to:
  /// **'ready'**
  String get examReady;

  /// No description provided for @examAtTarget.
  ///
  /// In en, this message translates to:
  /// **'at target'**
  String get examAtTarget;

  /// No description provided for @examToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get examToday;

  /// No description provided for @examBeltSemantics.
  ///
  /// In en, this message translates to:
  /// **'Exam belt today {belt}, projected {projected} by exam day'**
  String examBeltSemantics(String belt, String projected);

  /// No description provided for @examWeakLinks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 weak link} other{{count} weak links}}'**
  String examWeakLinks(int count);

  /// No description provided for @examWeakHint.
  ///
  /// In en, this message translates to:
  /// **'high importance, below Yellow'**
  String get examWeakHint;

  /// No description provided for @examWeakNotStarted.
  ///
  /// In en, this message translates to:
  /// **'not started · first read {when}'**
  String examWeakNotStarted(String when);

  /// No description provided for @examWeakNotPlanned.
  ///
  /// In en, this message translates to:
  /// **'not started'**
  String get examWeakNotPlanned;

  /// No description provided for @examWeakNext.
  ///
  /// In en, this message translates to:
  /// **'{belt} · review {when}'**
  String examWeakNext(String belt, String when);

  /// No description provided for @examWhenToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get examWhenToday;

  /// No description provided for @examWhenTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get examWhenTomorrow;

  /// No description provided for @examActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get examActivity;

  /// No description provided for @examActivityHint.
  ///
  /// In en, this message translates to:
  /// **'study minutes per day'**
  String get examActivityHint;

  /// No description provided for @examActivityLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get examActivityLess;

  /// No description provided for @examActivityMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get examActivityMore;

  /// No description provided for @examActivitySemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No study in the last {weeks} weeks} =1{Studied on 1 day in the last {weeks} weeks} other{Studied on {count} days in the last {weeks} weeks}}'**
  String examActivitySemantics(int count, int weeks);

  /// No description provided for @examPlanTight.
  ///
  /// In en, this message translates to:
  /// **'Not everything fits before the exam. Add study time each day to fit it all.'**
  String get examPlanTight;

  /// No description provided for @examsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No exam yet'**
  String get examsEmptyTitle;

  /// No description provided for @examsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add your exam to get a day-by-day plan.'**
  String get examsEmptyBody;

  /// No description provided for @examsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add exam'**
  String get examsAdd;

  /// No description provided for @examLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this exam.'**
  String get examLoadFailed;

  /// No description provided for @addExamTitle.
  ///
  /// In en, this message translates to:
  /// **'Add exam'**
  String get addExamTitle;

  /// No description provided for @addExamName.
  ///
  /// In en, this message translates to:
  /// **'Exam name'**
  String get addExamName;

  /// No description provided for @addExamDate.
  ///
  /// In en, this message translates to:
  /// **'Exam date'**
  String get addExamDate;

  /// No description provided for @addExamChooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get addExamChooseDate;

  /// No description provided for @addExamDaysFrom.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Tomorrow} other{{days} days from today}}'**
  String addExamDaysFrom(int days);

  /// No description provided for @addExamTime.
  ///
  /// In en, this message translates to:
  /// **'Time each day'**
  String get addExamTime;

  /// No description provided for @addExamTimeHint.
  ///
  /// In en, this message translates to:
  /// **'The same every day for now. Set each weekday on the exam screen.'**
  String get addExamTimeHint;

  /// No description provided for @addExamTasks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Tasks you add will count toward this exam.} =1{Your 1 task will count toward this exam as Medium. Set importance in each source\'s survey.} other{Your {count} tasks will count toward this exam as Medium. Set importance in each source\'s survey.}}'**
  String addExamTasks(int count);

  /// No description provided for @addExamNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Give the exam a name'**
  String get addExamNameMissing;

  /// No description provided for @addExamSave.
  ///
  /// In en, this message translates to:
  /// **'Add exam'**
  String get addExamSave;

  /// No description provided for @addExamFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get addExamFailed;

  /// No description provided for @addExamLess.
  ///
  /// In en, this message translates to:
  /// **'Less time'**
  String get addExamLess;

  /// No description provided for @addExamMore.
  ///
  /// In en, this message translates to:
  /// **'More time'**
  String get addExamMore;

  /// No description provided for @triageDroppedRow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Dropped by you · 1 task} other{Dropped by you · {count} tasks}}'**
  String triageDroppedRow(int count);

  /// No description provided for @triageRestoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore {title}'**
  String triageRestoreAction(String title);

  /// No description provided for @triageDropAction.
  ///
  /// In en, this message translates to:
  /// **'Drop {title}'**
  String triageDropAction(String title);

  /// No description provided for @triageNeedsTitle.
  ///
  /// In en, this message translates to:
  /// **'First reads don\'t fit'**
  String get triageNeedsTitle;

  /// No description provided for @triageNeedsFull.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} more minutes a day fits every first read before the exam. Every review is planned either way.'**
  String triageNeedsFull(int minutes);

  /// No description provided for @triageNeedsNoTime.
  ///
  /// In en, this message translates to:
  /// **'More time alone can\'t fit every first read. Drop some tasks, or go on and read what you can.'**
  String get triageNeedsNoTime;

  /// No description provided for @triageAddMinutes.
  ///
  /// In en, this message translates to:
  /// **'Add {minutes} min a day'**
  String triageAddMinutes(int minutes);

  /// No description provided for @triageDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop tasks'**
  String get triageDrop;

  /// No description provided for @triageDropTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop a task from the plan'**
  String get triageDropTitle;

  /// No description provided for @triageAccept.
  ///
  /// In en, this message translates to:
  /// **'Go on as it is'**
  String get triageAccept;

  /// No description provided for @triageAccepted.
  ///
  /// In en, this message translates to:
  /// **'Going on as it is. You can still add time or drop tasks.'**
  String get triageAccepted;

  /// No description provided for @examStudyTime.
  ///
  /// In en, this message translates to:
  /// **'Study time'**
  String get examStudyTime;

  /// No description provided for @weekEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day · {time}'**
  String weekEveryDay(String time);

  /// No description provided for @weekOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get weekOff;

  /// No description provided for @weekSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Study time each day'**
  String get weekSheetTitle;

  /// No description provided for @weekSheetHint.
  ///
  /// In en, this message translates to:
  /// **'The plan uses these from today. A day off is planned around.'**
  String get weekSheetHint;

  /// No description provided for @weekSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get weekSave;

  /// No description provided for @reviewGapsRow.
  ///
  /// In en, this message translates to:
  /// **'Review schedule'**
  String get reviewGapsRow;

  /// No description provided for @reviewGapsValue.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String reviewGapsValue(String days);

  /// No description provided for @reviewGapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review schedule'**
  String get reviewGapsTitle;

  /// No description provided for @reviewGapsHint.
  ///
  /// In en, this message translates to:
  /// **'Days before each review, counted from the one before. Every task gets at least {count} reviews before the exam: when they don\'t fit, the gaps are squeezed. After the last gap, reviews repeat at it.'**
  String reviewGapsHint(int count);

  /// No description provided for @reviewGapsReview.
  ///
  /// In en, this message translates to:
  /// **'Review {n}'**
  String reviewGapsReview(int n);

  /// No description provided for @reviewGapsDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String reviewGapsDays(int count);

  /// No description provided for @reviewGapsLess.
  ///
  /// In en, this message translates to:
  /// **'Shorter gap before review {n}'**
  String reviewGapsLess(int n);

  /// No description provided for @reviewGapsMore.
  ///
  /// In en, this message translates to:
  /// **'Longer gap before review {n}'**
  String reviewGapsMore(int n);

  /// No description provided for @reviewGapsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a review'**
  String get reviewGapsAdd;

  /// No description provided for @reviewGapsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the last'**
  String get reviewGapsRemove;

  /// No description provided for @reviewGapsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to {days}'**
  String reviewGapsReset(String days);

  /// No description provided for @reviewGapsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get reviewGapsSave;

  /// No description provided for @weekLess.
  ///
  /// In en, this message translates to:
  /// **'Less time on {day}'**
  String weekLess(String day);

  /// No description provided for @weekMore.
  ///
  /// In en, this message translates to:
  /// **'More time on {day}'**
  String weekMore(String day);

  /// No description provided for @todayReady.
  ///
  /// In en, this message translates to:
  /// **'{percent}% ready'**
  String todayReady(int percent);

  /// No description provided for @todayOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On track for {belt} by exam day'**
  String todayOnTrack(String belt);

  /// No description provided for @redefineTitle.
  ///
  /// In en, this message translates to:
  /// **'Redefine task'**
  String get redefineTitle;

  /// No description provided for @redefineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your progress and review history are never lost.'**
  String get redefineSubtitle;

  /// No description provided for @redefineEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get redefineEdit;

  /// No description provided for @redefineScope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get redefineScope;

  /// No description provided for @redefineSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get redefineSplit;

  /// No description provided for @redefinePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get redefinePause;

  /// No description provided for @redefineResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get redefineResume;

  /// No description provided for @redefineWhatHappens.
  ///
  /// In en, this message translates to:
  /// **'WHAT HAPPENS'**
  String get redefineWhatHappens;

  /// No description provided for @redefineCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get redefineCancel;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get editName;

  /// No description provided for @editImportance.
  ///
  /// In en, this message translates to:
  /// **'Importance for {exam}'**
  String editImportance(String exam);

  /// No description provided for @editImpactOrder.
  ///
  /// In en, this message translates to:
  /// **'{importance} importance sets its place in the day\'s order. The review schedule stays the same.'**
  String editImpactOrder(String importance);

  /// No description provided for @editNoChange.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes for your belt or reviews.'**
  String get editNoChange;

  /// No description provided for @editSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get editSave;

  /// No description provided for @scopeFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get scopeFrom;

  /// No description provided for @scopeTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get scopeTo;

  /// No description provided for @scopeShrink.
  ///
  /// In en, this message translates to:
  /// **'Keeps its belt and reviews.'**
  String get scopeShrink;

  /// No description provided for @scopeSame.
  ///
  /// In en, this message translates to:
  /// **'Change the range to see what happens.'**
  String get scopeSame;

  /// No description provided for @scopeAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {range}:'**
  String scopeAdded(String range);

  /// No description provided for @scopeGrowSplit.
  ///
  /// In en, this message translates to:
  /// **'Make it a new task'**
  String get scopeGrowSplit;

  /// No description provided for @scopeGrowKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep as one task'**
  String get scopeGrowKeep;

  /// No description provided for @scopeGrowSplitImpact.
  ///
  /// In en, this message translates to:
  /// **'The added pages start with a first read; this task keeps its belt.'**
  String get scopeGrowSplitImpact;

  /// No description provided for @scopeGrowKeepImpact.
  ///
  /// In en, this message translates to:
  /// **'The belt dims one step until the next Solid review.'**
  String get scopeGrowKeepImpact;

  /// No description provided for @scopeSave.
  ///
  /// In en, this message translates to:
  /// **'Save scope'**
  String get scopeSave;

  /// No description provided for @scopeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Scope works on a task with one chapter range.'**
  String get scopeUnavailable;

  /// No description provided for @splitDrag.
  ///
  /// In en, this message translates to:
  /// **'Drag to choose where to split'**
  String get splitDrag;

  /// No description provided for @splitAfter.
  ///
  /// In en, this message translates to:
  /// **'after {position}'**
  String splitAfter(String position);

  /// No description provided for @splitPart.
  ///
  /// In en, this message translates to:
  /// **'PART {letter} · {size}'**
  String splitPart(String letter, String size);

  /// No description provided for @splitPartName.
  ///
  /// In en, this message translates to:
  /// **'{title}, part {number}'**
  String splitPartName(String title, int number);

  /// No description provided for @splitKeep.
  ///
  /// In en, this message translates to:
  /// **'Both parts keep {belt}'**
  String splitKeep(String belt);

  /// No description provided for @splitStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Both parts start with a first read'**
  String get splitStartFresh;

  /// No description provided for @splitNext.
  ///
  /// In en, this message translates to:
  /// **'Next reviews {a} and {b}'**
  String splitNext(String a, String b);

  /// No description provided for @splitUndoHint.
  ///
  /// In en, this message translates to:
  /// **'Undo anytime from the task\'s page'**
  String get splitUndoHint;

  /// No description provided for @splitApply.
  ///
  /// In en, this message translates to:
  /// **'Split into 2 tasks'**
  String get splitApply;

  /// No description provided for @splitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Split needs a task with a page range of at least 2 pages.'**
  String get splitUnavailable;

  /// No description provided for @splitHandle.
  ///
  /// In en, this message translates to:
  /// **'Split after {position}'**
  String splitHandle(String position);

  /// No description provided for @pauseBody.
  ///
  /// In en, this message translates to:
  /// **'Pausing stops the belt from fading and takes the task out of the plan until you resume. Nothing is lost.'**
  String get pauseBody;

  /// No description provided for @pauseApply.
  ///
  /// In en, this message translates to:
  /// **'Pause task'**
  String get pauseApply;

  /// No description provided for @resumeBody.
  ///
  /// In en, this message translates to:
  /// **'Resuming puts the task back in the plan. Its reviews move later by the time it was paused.'**
  String get resumeBody;

  /// No description provided for @resumeApply.
  ///
  /// In en, this message translates to:
  /// **'Resume task'**
  String get resumeApply;

  /// No description provided for @redefineSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get redefineSaved;

  /// No description provided for @redefineSplitDone.
  ///
  /// In en, this message translates to:
  /// **'Split into 2 tasks'**
  String get redefineSplitDone;

  /// No description provided for @redefineUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get redefineUndo;

  /// No description provided for @redefineFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get redefineFailed;

  /// No description provided for @taskUndoLast.
  ///
  /// In en, this message translates to:
  /// **'Undo last change'**
  String get taskUndoLast;

  /// No description provided for @taskUndone.
  ///
  /// In en, this message translates to:
  /// **'Change undone'**
  String get taskUndone;

  /// No description provided for @taskMore.
  ///
  /// In en, this message translates to:
  /// **'Task options'**
  String get taskMore;

  /// No description provided for @taskEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get taskEdit;

  /// No description provided for @taskChangeScope.
  ///
  /// In en, this message translates to:
  /// **'Change pages'**
  String get taskChangeScope;

  /// No description provided for @taskSplit.
  ///
  /// In en, this message translates to:
  /// **'Split task'**
  String get taskSplit;

  /// No description provided for @taskPause.
  ///
  /// In en, this message translates to:
  /// **'Pause task'**
  String get taskPause;

  /// No description provided for @taskResume.
  ///
  /// In en, this message translates to:
  /// **'Resume task'**
  String get taskResume;

  /// No description provided for @taskDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get taskDelete;

  /// No description provided for @taskDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String taskDeleteTitle(String title);

  /// No description provided for @taskDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its belt, reviews and checklist go with it. You can undo this right after.'**
  String get taskDeleteBody;

  /// No description provided for @taskDeleted.
  ///
  /// In en, this message translates to:
  /// **'Task deleted'**
  String get taskDeleted;

  /// No description provided for @taskChecklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get taskChecklist;

  /// No description provided for @taskChecklistHint.
  ///
  /// In en, this message translates to:
  /// **'Your own list. Ticks don\'t change the belt.'**
  String get taskChecklistHint;

  /// No description provided for @taskChecklistAdd.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get taskChecklistAdd;

  /// No description provided for @taskChecklistAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get taskChecklistAddButton;

  /// No description provided for @taskChecklistRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {item}'**
  String taskChecklistRemove(String item);

  /// No description provided for @taskChecklistRemoved.
  ///
  /// In en, this message translates to:
  /// **'Item removed'**
  String get taskChecklistRemoved;

  /// No description provided for @taskPartOf.
  ///
  /// In en, this message translates to:
  /// **'Split from {title}'**
  String taskPartOf(String title);

  /// No description provided for @beltWithStripes.
  ///
  /// In en, this message translates to:
  /// **'{belt}, {stripes, plural, =0{no stripes} =1{1 stripe} other{{stripes} stripes}}'**
  String beltWithStripes(String belt, int stripes);

  /// No description provided for @beltWithFading.
  ///
  /// In en, this message translates to:
  /// **'{belt}, fading'**
  String beltWithFading(String belt);

  /// No description provided for @onboardTagline.
  ///
  /// In en, this message translates to:
  /// **'Exam prep, belt by belt.'**
  String get onboardTagline;

  /// No description provided for @onboardName.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onboardName;

  /// No description provided for @onboardNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardNameHint;

  /// No description provided for @onboardMinutes.
  ///
  /// In en, this message translates to:
  /// **'Time to study each day'**
  String get onboardMinutes;

  /// No description provided for @onboardMinutesHint.
  ///
  /// In en, this message translates to:
  /// **'You can set each weekday later on the exam screen.'**
  String get onboardMinutesHint;

  /// No description provided for @onboardContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardContinue;

  /// No description provided for @onboardReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'A nudge each evening?'**
  String get onboardReminderTitle;

  /// No description provided for @onboardReminderBody.
  ///
  /// In en, this message translates to:
  /// **'One reminder at 19:00 on days you haven\'t studied yet. Never more than one a day.'**
  String get onboardReminderBody;

  /// No description provided for @onboardReminderOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on reminder'**
  String get onboardReminderOn;

  /// No description provided for @onboardReminderOff.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get onboardReminderOff;

  /// No description provided for @onboardExamTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you preparing for?'**
  String get onboardExamTitle;

  /// No description provided for @onboardExamBody.
  ///
  /// In en, this message translates to:
  /// **'Add your exam to get a day-by-day plan. You can also start with your sources and add it later.'**
  String get onboardExamBody;

  /// No description provided for @onboardAddExam.
  ///
  /// In en, this message translates to:
  /// **'Add exam'**
  String get onboardAddExam;

  /// No description provided for @onboardSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get onboardSkip;

  /// No description provided for @onboardStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {steps}'**
  String onboardStep(int step, int steps);

  /// No description provided for @onboardFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Try again.'**
  String get onboardFailed;

  /// No description provided for @folderAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your PrepBelt folder'**
  String get folderAskTitle;

  /// No description provided for @folderAskBody.
  ///
  /// In en, this message translates to:
  /// **'Your PDFs live in a folder you choose, and a backup is saved there every day. Pick or create one, for example Documents/PrepBelt.'**
  String get folderAskBody;

  /// No description provided for @folderGoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Your PrepBelt folder isn\'t available'**
  String get folderGoneTitle;

  /// No description provided for @folderGoneBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been moved or deleted, or PrepBelt lost access to it. Choose it again, or choose a new one.'**
  String get folderGoneBody;

  /// No description provided for @folderChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get folderChoose;

  /// No description provided for @fileMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find {name}'**
  String fileMissingTitle(String name);

  /// No description provided for @fileMissingBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been moved, renamed or deleted from your PrepBelt folder.'**
  String get fileMissingBody;

  /// No description provided for @fileFind.
  ///
  /// In en, this message translates to:
  /// **'Find the file'**
  String get fileFind;

  /// No description provided for @fileDifferentTitle.
  ///
  /// In en, this message translates to:
  /// **'A different file'**
  String get fileDifferentTitle;

  /// No description provided for @fileDifferentBody.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t the same file as before. Its pages may differ; the chapters stay as they are. Use it anyway?'**
  String get fileDifferentBody;

  /// No description provided for @fileUseAnyway.
  ///
  /// In en, this message translates to:
  /// **'Use it'**
  String get fileUseAnyway;

  /// No description provided for @fileUsedBy.
  ///
  /// In en, this message translates to:
  /// **'This file is already the source {title}.'**
  String fileUsedBy(String title);

  /// No description provided for @fileRelinked.
  ///
  /// In en, this message translates to:
  /// **'Linked to {name}.'**
  String fileRelinked(String name);

  /// No description provided for @onboardFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Where should PrepBelt keep your files?'**
  String get onboardFolderTitle;

  /// No description provided for @onboardFolderBody.
  ///
  /// In en, this message translates to:
  /// **'Pick or create a folder, for example Documents/PrepBelt. Your PDFs live there, and a backup is saved there every day. If you reinstall PrepBelt, pick the same folder to get everything back.'**
  String get onboardFolderBody;

  /// No description provided for @onboardFolderBodyLocal.
  ///
  /// In en, this message translates to:
  /// **'Your PDFs and a daily backup are kept inside PrepBelt on this phone. To keep a copy elsewhere, export a backup from Settings.'**
  String get onboardFolderBodyLocal;

  /// No description provided for @onboardFolderNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get onboardFolderNotNow;

  /// No description provided for @settingsFolder.
  ///
  /// In en, this message translates to:
  /// **'PrepBelt folder'**
  String get settingsFolder;

  /// No description provided for @settingsFolderNone.
  ///
  /// In en, this message translates to:
  /// **'Not chosen: PDFs can\'t be added and nothing is backed up'**
  String get settingsFolderNone;

  /// No description provided for @settingsFolderGone.
  ///
  /// In en, this message translates to:
  /// **'Not available: choose it again'**
  String get settingsFolderGone;

  /// No description provided for @settingsFolderMoved.
  ///
  /// In en, this message translates to:
  /// **'Your PDFs are now in {folder}.'**
  String settingsFolderMoved(String folder);

  /// No description provided for @settingsAutoBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get settingsAutoBackup;

  /// No description provided for @settingsAutoBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Off: choose a folder first'**
  String get settingsAutoBackupOff;

  /// No description provided for @settingsAutoBackupLast.
  ///
  /// In en, this message translates to:
  /// **'{every} · last {when}'**
  String settingsAutoBackupLast(String every, String when);

  /// No description provided for @settingsAutoBackupNone.
  ///
  /// In en, this message translates to:
  /// **'{every} · none yet'**
  String settingsAutoBackupNone(String every);

  /// No description provided for @settingsAutoBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'{every} · last backup failed'**
  String settingsAutoBackupFailed(String every);

  /// No description provided for @backupEvery.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Every day} other{Every {days} days}}'**
  String backupEvery(int days);

  /// No description provided for @backupEveryWeek.
  ///
  /// In en, this message translates to:
  /// **'Every week'**
  String get backupEveryWeek;

  /// No description provided for @settingsBackupNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get settingsBackupNow;

  /// No description provided for @settingsBackupNowHint.
  ///
  /// In en, this message translates to:
  /// **'Saves your data to your PrepBelt folder'**
  String get settingsBackupNowHint;

  /// No description provided for @settingsBackupNowDone.
  ///
  /// In en, this message translates to:
  /// **'Backed up to your PrepBelt folder.'**
  String get settingsBackupNowDone;

  /// No description provided for @settingsBackupNowFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t back up. Check your PrepBelt folder.'**
  String get settingsBackupNowFailed;

  /// No description provided for @todayFolderCard.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder for your PDFs and backups.'**
  String get todayFolderCard;

  /// No description provided for @todayFolderChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get todayFolderChoose;

  /// No description provided for @sourceEditDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit details'**
  String get sourceEditDetails;

  /// No description provided for @sourceEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit source'**
  String get sourceEditTitle;

  /// No description provided for @sourceEditTotalMinutes.
  ///
  /// In en, this message translates to:
  /// **'Total minutes'**
  String get sourceEditTotalMinutes;

  /// No description provided for @sourceEditTotalTooSmall.
  ///
  /// In en, this message translates to:
  /// **'At least {n}: the last chapter ends there.'**
  String sourceEditTotalTooSmall(int n);

  /// No description provided for @sourceEditFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get sourceEditFile;

  /// No description provided for @sourceEditChangeFile.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get sourceEditChangeFile;

  /// No description provided for @sourceEditFileMissing.
  ///
  /// In en, this message translates to:
  /// **'Not found in your PrepBelt folder'**
  String get sourceEditFileMissing;

  /// No description provided for @sourceEdited.
  ///
  /// In en, this message translates to:
  /// **'Saved {title}'**
  String sourceEdited(String title);

  /// No description provided for @settingsStudy.
  ///
  /// In en, this message translates to:
  /// **'STUDY'**
  String get settingsStudy;

  /// No description provided for @settingsReminder.
  ///
  /// In en, this message translates to:
  /// **'REMINDER'**
  String get settingsReminder;

  /// No description provided for @settingsLook.
  ///
  /// In en, this message translates to:
  /// **'LOOK'**
  String get settingsLook;

  /// No description provided for @settingsData.
  ///
  /// In en, this message translates to:
  /// **'YOUR DATA'**
  String get settingsData;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get settingsAbout;

  /// No description provided for @settingsDebug.
  ///
  /// In en, this message translates to:
  /// **'DEBUG'**
  String get settingsDebug;

  /// No description provided for @settingsReminderOn.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get settingsReminderOn;

  /// No description provided for @settingsReminderOnHint.
  ///
  /// In en, this message translates to:
  /// **'One a day, only if you haven\'t studied yet'**
  String get settingsReminderOnHint;

  /// No description provided for @settingsReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get settingsReminderTime;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Belt theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeDojo.
  ///
  /// In en, this message translates to:
  /// **'Dojo'**
  String get settingsThemeDojo;

  /// No description provided for @settingsThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Gems arrives in a later version.'**
  String get settingsThemeHint;

  /// No description provided for @settingsExport.
  ///
  /// In en, this message translates to:
  /// **'Export a backup'**
  String get settingsExport;

  /// No description provided for @settingsExportHint.
  ///
  /// In en, this message translates to:
  /// **'One file with your data. Your PDFs stay in your folder'**
  String get settingsExportHint;

  /// No description provided for @settingsRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from a backup'**
  String get settingsRestore;

  /// No description provided for @settingsRestoreHint.
  ///
  /// In en, this message translates to:
  /// **'Replaces what is on this phone'**
  String get settingsRestoreHint;

  /// No description provided for @settingsDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Export diagnostics'**
  String get settingsDiagnostics;

  /// No description provided for @settingsDiagnosticsHint.
  ///
  /// In en, this message translates to:
  /// **'For testers: app version, recent changes, plan summary. No file contents'**
  String get settingsDiagnosticsHint;

  /// No description provided for @settingsAboutText.
  ///
  /// In en, this message translates to:
  /// **'PrepBelt {version} · Works offline. Nothing leaves your phone unless you export it.'**
  String settingsAboutText(String version);

  /// No description provided for @settingsOpen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsOpen;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSaved;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the backup.'**
  String get backupFailed;

  /// No description provided for @backupNotABackup.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a PrepBelt backup.'**
  String get backupNotABackup;

  /// No description provided for @backupTooNew.
  ///
  /// In en, this message translates to:
  /// **'This backup is from a newer PrepBelt. Update the app first.'**
  String get backupTooNew;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace everything?'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Replace everything on this phone with the backup from {date}? This can\'t be undone.'**
  String restoreConfirmBody(String date);

  /// No description provided for @restoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get restoreConfirm;

  /// No description provided for @restoreReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup ready'**
  String get restoreReadyTitle;

  /// No description provided for @restoreReadyAndroid.
  ///
  /// In en, this message translates to:
  /// **'Restart PrepBelt to finish restoring.'**
  String get restoreReadyAndroid;

  /// No description provided for @restoreReadyIos.
  ///
  /// In en, this message translates to:
  /// **'Close PrepBelt and open it again to finish restoring.'**
  String get restoreReadyIos;

  /// No description provided for @restoreRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart now'**
  String get restoreRestart;

  /// No description provided for @restoreLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get restoreLater;

  /// No description provided for @diagnosticsSaved.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics saved'**
  String get diagnosticsSaved;

  /// No description provided for @onboardRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore a backup'**
  String get onboardRestore;

  /// No description provided for @examMenu.
  ///
  /// In en, this message translates to:
  /// **'Exam options'**
  String get examMenu;

  /// No description provided for @examEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit exam'**
  String get examEdit;

  /// No description provided for @examMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get examMarkDone;

  /// No description provided for @examRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove exam'**
  String get examRemove;

  /// No description provided for @examRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String examRemoveTitle(String name);

  /// No description provided for @examRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'The exam and its plan go. Your sources, tasks and belts stay.'**
  String get examRemoveBody;

  /// No description provided for @examRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get examRemoveConfirm;

  /// No description provided for @examDoneSnack.
  ///
  /// In en, this message translates to:
  /// **'{name} marked as done'**
  String examDoneSnack(String name);

  /// No description provided for @examRemovedSnack.
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String examRemovedSnack(String name);

  /// No description provided for @examSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Exam saved'**
  String get examSavedSnack;

  /// No description provided for @examPassed.
  ///
  /// In en, this message translates to:
  /// **'{name} is over. Mark it as done to plan your next exam.'**
  String examPassed(String name);

  /// No description provided for @editExamTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit exam'**
  String get editExamTitle;

  /// No description provided for @editExamSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get editExamSave;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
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
