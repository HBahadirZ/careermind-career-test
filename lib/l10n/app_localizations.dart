import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_tr.dart';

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
    Locale('es'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Career Mind'**
  String get appTitle;

  /// No description provided for @chooseLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguageTitle;

  /// No description provided for @chooseLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime from the menu.'**
  String get chooseLanguageSubtitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTurkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get languageTurkish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageSpanish;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get changeLanguage;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Powered by Holland RIASEC & Big Five methodology'**
  String get splashTagline;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Shape your future with scientific data.'**
  String get welcomeHeadline;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'This RIASEC-based career test analyzes your interests with data-driven insights to surface the career directions that fit you best.'**
  String get welcomeBody;

  /// No description provided for @metricDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'15 Minutes'**
  String get metricDurationTitle;

  /// No description provided for @metricDurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Average completion time'**
  String get metricDurationSubtitle;

  /// No description provided for @metricQuestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'100 + 40 Questions'**
  String get metricQuestionsTitle;

  /// No description provided for @metricQuestionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gradual depth algorithm'**
  String get metricQuestionsSubtitle;

  /// No description provided for @metricAccuracyTitle.
  ///
  /// In en, this message translates to:
  /// **'94% Accuracy'**
  String get metricAccuracyTitle;

  /// No description provided for @metricAccuracySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scientific matching model'**
  String get metricAccuracySubtitle;

  /// No description provided for @startCareerAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Start Career Analysis'**
  String get startCareerAnalysis;

  /// No description provided for @viewPastResults.
  ///
  /// In en, this message translates to:
  /// **'Past Results'**
  String get viewPastResults;

  /// No description provided for @pastResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Past Results'**
  String get pastResultsTitle;

  /// No description provided for @pastResultsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No past results yet. Complete a career analysis to see it here.'**
  String get pastResultsEmpty;

  /// No description provided for @viewCareerMatchFromHistory.
  ///
  /// In en, this message translates to:
  /// **'View Career Match'**
  String get viewCareerMatchFromHistory;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// No description provided for @historyDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Result removed'**
  String get historyDeletedSnackbar;

  /// No description provided for @viewResult.
  ///
  /// In en, this message translates to:
  /// **'View Result'**
  String get viewResult;

  /// No description provided for @viewRecommendation.
  ///
  /// In en, this message translates to:
  /// **'View Recommendation'**
  String get viewRecommendation;

  /// No description provided for @careerProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Career Profile'**
  String get careerProfileTitle;

  /// No description provided for @riasecRadarTitle.
  ///
  /// In en, this message translates to:
  /// **'RIASEC Profile Radar'**
  String get riasecRadarTitle;

  /// No description provided for @mainDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'Main Insight'**
  String get mainDiagnosis;

  /// No description provided for @youAreDigitalArchitect.
  ///
  /// In en, this message translates to:
  /// **'You are a Digital Architect'**
  String get youAreDigitalArchitect;

  /// No description provided for @getSpecificCareerSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Get a More Specific Career Match'**
  String get getSpecificCareerSuggestion;

  /// No description provided for @restartTest.
  ///
  /// In en, this message translates to:
  /// **'Restart Test'**
  String get restartTest;

  /// No description provided for @specificCareerMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Specific Career Match'**
  String get specificCareerMatchTitle;

  /// No description provided for @primaryField.
  ///
  /// In en, this message translates to:
  /// **'Primary field: {dimension}'**
  String primaryField(String dimension);

  /// No description provided for @matchScore.
  ///
  /// In en, this message translates to:
  /// **'{code} • Match {percent}%'**
  String matchScore(String code, String percent);

  /// No description provided for @allCareerPaths.
  ///
  /// In en, this message translates to:
  /// **'All career paths'**
  String get allCareerPaths;

  /// No description provided for @questionsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load questions: {error}'**
  String questionsLoadError(String error);

  /// No description provided for @secondaryQuestionsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load follow-up questions: {error}'**
  String secondaryQuestionsLoadError(String error);

  /// No description provided for @secondaryIntro.
  ///
  /// In en, this message translates to:
  /// **'Your dominant type was identified: {dimension}.\nThe final 40 questions for pinpoint career matching are starting now...'**
  String secondaryIntro(String dimension);

  /// No description provided for @likert1.
  ///
  /// In en, this message translates to:
  /// **'Not interested at all'**
  String get likert1;

  /// No description provided for @likert2.
  ///
  /// In en, this message translates to:
  /// **'Slightly interested'**
  String get likert2;

  /// No description provided for @likert3.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get likert3;

  /// No description provided for @likert4.
  ///
  /// In en, this message translates to:
  /// **'Interested'**
  String get likert4;

  /// No description provided for @likert5.
  ///
  /// In en, this message translates to:
  /// **'Very interested'**
  String get likert5;

  /// No description provided for @consistencyHigh.
  ///
  /// In en, this message translates to:
  /// **'High consistency'**
  String get consistencyHigh;

  /// No description provided for @consistencyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium consistency'**
  String get consistencyMedium;

  /// No description provided for @consistencyLow.
  ///
  /// In en, this message translates to:
  /// **'Low consistency'**
  String get consistencyLow;

  /// No description provided for @dimensionRealistic.
  ///
  /// In en, this message translates to:
  /// **'Realistic'**
  String get dimensionRealistic;

  /// No description provided for @dimensionInvestigative.
  ///
  /// In en, this message translates to:
  /// **'Investigative'**
  String get dimensionInvestigative;

  /// No description provided for @dimensionArtistic.
  ///
  /// In en, this message translates to:
  /// **'Artistic'**
  String get dimensionArtistic;

  /// No description provided for @dimensionSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get dimensionSocial;

  /// No description provided for @dimensionEnterprising.
  ///
  /// In en, this message translates to:
  /// **'Enterprising'**
  String get dimensionEnterprising;

  /// No description provided for @dimensionConventional.
  ///
  /// In en, this message translates to:
  /// **'Conventional'**
  String get dimensionConventional;

  /// No description provided for @riasecDescRealistic.
  ///
  /// In en, this message translates to:
  /// **'Hands-on work, tools, machines, and physical production stand out for you.'**
  String get riasecDescRealistic;

  /// No description provided for @riasecDescInvestigative.
  ///
  /// In en, this message translates to:
  /// **'Analytical thinking, research, science, and complex problem solving stand out for you.'**
  String get riasecDescInvestigative;

  /// No description provided for @riasecDescArtistic.
  ///
  /// In en, this message translates to:
  /// **'Creativity, aesthetics, original expression, and independent work stand out for you.'**
  String get riasecDescArtistic;

  /// No description provided for @riasecDescSocial.
  ///
  /// In en, this message translates to:
  /// **'Helping people, teaching, guidance, and social impact stand out for you.'**
  String get riasecDescSocial;

  /// No description provided for @riasecDescEnterprising.
  ///
  /// In en, this message translates to:
  /// **'Leadership, persuasion, risk taking, and business development stand out for you.'**
  String get riasecDescEnterprising;

  /// No description provided for @riasecDescConventional.
  ///
  /// In en, this message translates to:
  /// **'Order, systems, accuracy, and structured processes stand out for you.'**
  String get riasecDescConventional;

  /// No description provided for @insightDefault.
  ///
  /// In en, this message translates to:
  /// **'Specializing in this field accelerates with data-driven decisions and disciplined practice.'**
  String get insightDefault;

  /// No description provided for @insight_R_MECH.
  ///
  /// In en, this message translates to:
  /// **'Robotic automation and sustainable manufacturing are growing rapidly.'**
  String get insight_R_MECH;

  /// No description provided for @insight_R_NET.
  ///
  /// In en, this message translates to:
  /// **'Cloud infrastructure and cybersecurity roles are in high global demand.'**
  String get insight_R_NET;

  /// No description provided for @insight_R_CIV.
  ///
  /// In en, this message translates to:
  /// **'Demand is high due to seismic safety and infrastructure renewal.'**
  String get insight_R_CIV;

  /// No description provided for @insight_R_AGRI.
  ///
  /// In en, this message translates to:
  /// **'Smart agriculture and climate-focused solutions are gaining prominence.'**
  String get insight_R_AGRI;

  /// No description provided for @insight_I_AI.
  ///
  /// In en, this message translates to:
  /// **'AI productization and model optimization are critical trends.'**
  String get insight_I_AI;

  /// No description provided for @insight_I_MED.
  ///
  /// In en, this message translates to:
  /// **'Clinical data analytics and personalized treatment are rising.'**
  String get insight_I_MED;

  /// No description provided for @insight_I_SCI.
  ///
  /// In en, this message translates to:
  /// **'Advanced materials and fundamental science lab careers are strengthening.'**
  String get insight_I_SCI;

  /// No description provided for @insight_I_QUANT.
  ///
  /// In en, this message translates to:
  /// **'Quantitative risk modeling and algorithmic finance roles are increasing.'**
  String get insight_I_QUANT;

  /// No description provided for @insight_A_UIX.
  ///
  /// In en, this message translates to:
  /// **'UX research and accessibility are priorities on product teams.'**
  String get insight_A_UIX;

  /// No description provided for @insight_A_WRITE.
  ///
  /// In en, this message translates to:
  /// **'Brand storytelling and multi-platform content writing are in demand.'**
  String get insight_A_WRITE;

  /// No description provided for @insight_A_DIR.
  ///
  /// In en, this message translates to:
  /// **'Digital video production and short-form storytelling are growing.'**
  String get insight_A_DIR;

  /// No description provided for @insight_A_ARCH.
  ///
  /// In en, this message translates to:
  /// **'Sustainable architecture and human-centered product design stand out.'**
  String get insight_A_ARCH;

  /// No description provided for @insight_S_PSY.
  ///
  /// In en, this message translates to:
  /// **'Expert demand grows as access to mental health services expands.'**
  String get insight_S_PSY;

  /// No description provided for @insight_S_EDU.
  ///
  /// In en, this message translates to:
  /// **'Hybrid education and learning design skills are gaining value.'**
  String get insight_S_EDU;

  /// No description provided for @insight_S_NGO.
  ///
  /// In en, this message translates to:
  /// **'Field impact measurement and grant management are strong career areas.'**
  String get insight_S_NGO;

  /// No description provided for @insight_S_HR.
  ///
  /// In en, this message translates to:
  /// **'Talent management and employee experience HR roles are rising.'**
  String get insight_S_HR;

  /// No description provided for @insight_E_FOUNDER.
  ///
  /// In en, this message translates to:
  /// **'Startups focused on niche problems continue to attract investment.'**
  String get insight_E_FOUNDER;

  /// No description provided for @insight_E_CONSULT.
  ///
  /// In en, this message translates to:
  /// **'Corporate transformation and efficiency consulting remain strong.'**
  String get insight_E_CONSULT;

  /// No description provided for @insight_E_MKT.
  ///
  /// In en, this message translates to:
  /// **'Growth analytics and revenue-focused marketing roles are expanding fast.'**
  String get insight_E_MKT;

  /// No description provided for @insight_E_LAW.
  ///
  /// In en, this message translates to:
  /// **'Data, competition, and technology law specialties are becoming critical.'**
  String get insight_E_LAW;

  /// No description provided for @insight_C_FIN.
  ///
  /// In en, this message translates to:
  /// **'There is a shortage of trusted experts in regulation and financial control.'**
  String get insight_C_FIN;

  /// No description provided for @insight_C_DATA.
  ///
  /// In en, this message translates to:
  /// **'Data security and large-scale database management are front and center.'**
  String get insight_C_DATA;

  /// No description provided for @insight_C_ARCHIVE.
  ///
  /// In en, this message translates to:
  /// **'Digital archiving and information governance are strategic for organizations.'**
  String get insight_C_ARCHIVE;

  /// No description provided for @insight_C_QUAL.
  ///
  /// In en, this message translates to:
  /// **'Compliance and quality auditing are more critical with international standards.'**
  String get insight_C_QUAL;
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
      <String>['en', 'es', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
