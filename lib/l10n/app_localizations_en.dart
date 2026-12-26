// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Career Mind';

  @override
  String get chooseLanguageTitle => 'Choose your language';

  @override
  String get chooseLanguageSubtitle =>
      'You can change this anytime from the menu.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Turkish';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get continueButton => 'Continue';

  @override
  String get changeLanguage => 'Language';

  @override
  String get splashTagline =>
      'Powered by Holland RIASEC & Big Five methodology';

  @override
  String get welcomeHeadline => 'Shape your future with scientific data.';

  @override
  String get welcomeBody =>
      'This RIASEC-based career test analyzes your interests with data-driven insights to surface the career directions that fit you best.';

  @override
  String get metricDurationTitle => '15 Minutes';

  @override
  String get metricDurationSubtitle => 'Average completion time';

  @override
  String get metricQuestionsTitle => '100 + 40 Questions';

  @override
  String get metricQuestionsSubtitle => 'Gradual depth algorithm';

  @override
  String get metricAccuracyTitle => '94% Accuracy';

  @override
  String get metricAccuracySubtitle => 'Scientific matching model';

  @override
  String get startCareerAnalysis => 'Start Career Analysis';

  @override
  String get viewPastResults => 'Past Results';

  @override
  String get pastResultsTitle => 'Past Results';

  @override
  String get pastResultsEmpty =>
      'No past results yet. Complete a career analysis to see it here.';

  @override
  String get viewCareerMatchFromHistory => 'View Career Match';

  @override
  String get backButton => 'Back';

  @override
  String get historyDeletedSnackbar => 'Result removed';

  @override
  String get viewResult => 'View Result';

  @override
  String get viewRecommendation => 'View Recommendation';

  @override
  String get careerProfileTitle => 'Your Career Profile';

  @override
  String get riasecRadarTitle => 'RIASEC Profile Radar';

  @override
  String get mainDiagnosis => 'Main Insight';

  @override
  String get youAreDigitalArchitect => 'You are a Digital Architect';

  @override
  String get getSpecificCareerSuggestion => 'Get a More Specific Career Match';

  @override
  String get restartTest => 'Restart Test';

  @override
  String get specificCareerMatchTitle => 'Specific Career Match';

  @override
  String primaryField(String dimension) {
    return 'Primary field: $dimension';
  }

  @override
  String matchScore(String code, String percent) {
    return '$code • Match $percent%';
  }

  @override
  String get allCareerPaths => 'All career paths';

  @override
  String questionsLoadError(String error) {
    return 'Could not load questions: $error';
  }

  @override
  String secondaryQuestionsLoadError(String error) {
    return 'Could not load follow-up questions: $error';
  }

  @override
  String secondaryIntro(String dimension) {
    return 'Your dominant type was identified: $dimension.\nThe final 40 questions for pinpoint career matching are starting now...';
  }

  @override
  String get likert1 => 'Not interested at all';

  @override
  String get likert2 => 'Slightly interested';

  @override
  String get likert3 => 'Neutral';

  @override
  String get likert4 => 'Interested';

  @override
  String get likert5 => 'Very interested';

  @override
  String get consistencyHigh => 'High consistency';

  @override
  String get consistencyMedium => 'Medium consistency';

  @override
  String get consistencyLow => 'Low consistency';

  @override
  String get dimensionRealistic => 'Realistic';

  @override
  String get dimensionInvestigative => 'Investigative';

  @override
  String get dimensionArtistic => 'Artistic';

  @override
  String get dimensionSocial => 'Social';

  @override
  String get dimensionEnterprising => 'Enterprising';

  @override
  String get dimensionConventional => 'Conventional';

  @override
  String get riasecDescRealistic =>
      'Hands-on work, tools, machines, and physical production stand out for you.';

  @override
  String get riasecDescInvestigative =>
      'Analytical thinking, research, science, and complex problem solving stand out for you.';

  @override
  String get riasecDescArtistic =>
      'Creativity, aesthetics, original expression, and independent work stand out for you.';

  @override
  String get riasecDescSocial =>
      'Helping people, teaching, guidance, and social impact stand out for you.';

  @override
  String get riasecDescEnterprising =>
      'Leadership, persuasion, risk taking, and business development stand out for you.';

  @override
  String get riasecDescConventional =>
      'Order, systems, accuracy, and structured processes stand out for you.';

  @override
  String get insightDefault =>
      'Specializing in this field accelerates with data-driven decisions and disciplined practice.';

  @override
  String get insight_R_MECH =>
      'Robotic automation and sustainable manufacturing are growing rapidly.';

  @override
  String get insight_R_NET =>
      'Cloud infrastructure and cybersecurity roles are in high global demand.';

  @override
  String get insight_R_CIV =>
      'Demand is high due to seismic safety and infrastructure renewal.';

  @override
  String get insight_R_AGRI =>
      'Smart agriculture and climate-focused solutions are gaining prominence.';

  @override
  String get insight_I_AI =>
      'AI productization and model optimization are critical trends.';

  @override
  String get insight_I_MED =>
      'Clinical data analytics and personalized treatment are rising.';

  @override
  String get insight_I_SCI =>
      'Advanced materials and fundamental science lab careers are strengthening.';

  @override
  String get insight_I_QUANT =>
      'Quantitative risk modeling and algorithmic finance roles are increasing.';

  @override
  String get insight_A_UIX =>
      'UX research and accessibility are priorities on product teams.';

  @override
  String get insight_A_WRITE =>
      'Brand storytelling and multi-platform content writing are in demand.';

  @override
  String get insight_A_DIR =>
      'Digital video production and short-form storytelling are growing.';

  @override
  String get insight_A_ARCH =>
      'Sustainable architecture and human-centered product design stand out.';

  @override
  String get insight_S_PSY =>
      'Expert demand grows as access to mental health services expands.';

  @override
  String get insight_S_EDU =>
      'Hybrid education and learning design skills are gaining value.';

  @override
  String get insight_S_NGO =>
      'Field impact measurement and grant management are strong career areas.';

  @override
  String get insight_S_HR =>
      'Talent management and employee experience HR roles are rising.';

  @override
  String get insight_E_FOUNDER =>
      'Startups focused on niche problems continue to attract investment.';

  @override
  String get insight_E_CONSULT =>
      'Corporate transformation and efficiency consulting remain strong.';

  @override
  String get insight_E_MKT =>
      'Growth analytics and revenue-focused marketing roles are expanding fast.';

  @override
  String get insight_E_LAW =>
      'Data, competition, and technology law specialties are becoming critical.';

  @override
  String get insight_C_FIN =>
      'There is a shortage of trusted experts in regulation and financial control.';

  @override
  String get insight_C_DATA =>
      'Data security and large-scale database management are front and center.';

  @override
  String get insight_C_ARCHIVE =>
      'Digital archiving and information governance are strategic for organizations.';

  @override
  String get insight_C_QUAL =>
      'Compliance and quality auditing are more critical with international standards.';
}
