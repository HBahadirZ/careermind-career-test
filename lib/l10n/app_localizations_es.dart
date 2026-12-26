// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Career Mind';

  @override
  String get chooseLanguageTitle => 'Elige tu idioma';

  @override
  String get chooseLanguageSubtitle =>
      'Puedes cambiarlo en cualquier momento desde el menú.';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageTurkish => 'Turco';

  @override
  String get languageSpanish => 'Español';

  @override
  String get continueButton => 'Continuar';

  @override
  String get changeLanguage => 'Idioma';

  @override
  String get splashTagline =>
      'Impulsado por la metodología Holland RIASEC y Big Five';

  @override
  String get welcomeHeadline => 'Da forma a tu futuro con datos científicos.';

  @override
  String get welcomeBody =>
      'Esta prueba de carrera basada en RIASEC analiza tus intereses con datos para mostrar las direcciones profesionales que mejor encajan contigo.';

  @override
  String get metricDurationTitle => '15 minutos';

  @override
  String get metricDurationSubtitle => 'Tiempo medio de finalización';

  @override
  String get metricQuestionsTitle => '100 + 40 preguntas';

  @override
  String get metricQuestionsSubtitle => 'Algoritmo de profundización gradual';

  @override
  String get metricAccuracyTitle => '94% de precisión';

  @override
  String get metricAccuracySubtitle => 'Modelo de coincidencia científica';

  @override
  String get startCareerAnalysis => 'Iniciar análisis de carrera';

  @override
  String get viewPastResults => 'Resultados anteriores';

  @override
  String get pastResultsTitle => 'Resultados anteriores';

  @override
  String get pastResultsEmpty =>
      'Aún no hay resultados anteriores. Completa un análisis de carrera para verlo aquí.';

  @override
  String get viewCareerMatchFromHistory => 'Ver coincidencia de carrera';

  @override
  String get backButton => 'Atrás';

  @override
  String get historyDeletedSnackbar => 'Resultado eliminado';

  @override
  String get viewResult => 'Ver resultado';

  @override
  String get viewRecommendation => 'Ver recomendación';

  @override
  String get careerProfileTitle => 'Tu perfil de carrera';

  @override
  String get riasecRadarTitle => 'Radar de perfil RIASEC';

  @override
  String get mainDiagnosis => 'Diagnóstico principal';

  @override
  String get youAreDigitalArchitect => 'Eres un arquitecto digital';

  @override
  String get getSpecificCareerSuggestion =>
      'Obtener una coincidencia de carrera más específica';

  @override
  String get restartTest => 'Reiniciar prueba';

  @override
  String get specificCareerMatchTitle => 'Coincidencia de carrera específica';

  @override
  String primaryField(String dimension) {
    return 'Campo principal: $dimension';
  }

  @override
  String matchScore(String code, String percent) {
    return '$code • Coincidencia $percent%';
  }

  @override
  String get allCareerPaths => 'Todas las trayectorias profesionales';

  @override
  String questionsLoadError(String error) {
    return 'No se pudieron cargar las preguntas: $error';
  }

  @override
  String secondaryQuestionsLoadError(String error) {
    return 'No se pudieron cargar las preguntas de seguimiento: $error';
  }

  @override
  String secondaryIntro(String dimension) {
    return 'Se identificó tu tipo dominante: $dimension.\nLas últimas 40 preguntas para una coincidencia profesional precisa comienzan ahora...';
  }

  @override
  String get likert1 => 'No me interesa nada';

  @override
  String get likert2 => 'Me interesa poco';

  @override
  String get likert3 => 'Neutral';

  @override
  String get likert4 => 'Me interesa';

  @override
  String get likert5 => 'Me interesa mucho';

  @override
  String get consistencyHigh => 'Alta consistencia';

  @override
  String get consistencyMedium => 'Consistencia media';

  @override
  String get consistencyLow => 'Baja consistencia';

  @override
  String get dimensionRealistic => 'Realista';

  @override
  String get dimensionInvestigative => 'Investigador';

  @override
  String get dimensionArtistic => 'Artístico';

  @override
  String get dimensionSocial => 'Social';

  @override
  String get dimensionEnterprising => 'Emprendedor';

  @override
  String get dimensionConventional => 'Convencional';

  @override
  String get riasecDescRealistic =>
      'Destacan el trabajo práctico, las herramientas, las máquinas y la producción física.';

  @override
  String get riasecDescInvestigative =>
      'Destacan el pensamiento analítico, la investigación, la ciencia y la resolución de problemas complejos.';

  @override
  String get riasecDescArtistic =>
      'Destacan la creatividad, la estética, la expresión original y el trabajo independiente.';

  @override
  String get riasecDescSocial =>
      'Destacan ayudar a las personas, enseñar, orientar y el impacto social.';

  @override
  String get riasecDescEnterprising =>
      'Destacan el liderazgo, la persuasión, asumir riesgos y el desarrollo de negocios.';

  @override
  String get riasecDescConventional =>
      'Destacan el orden, los sistemas, la precisión y los procesos estructurados.';

  @override
  String get insightDefault =>
      'Especializarse en este campo se acelera con decisiones basadas en datos y práctica disciplinada.';

  @override
  String get insight_R_MECH =>
      'La automatización robótica y la fabricación sostenible crecen rápidamente.';

  @override
  String get insight_R_NET =>
      'Los roles de infraestructura en la nube y ciberseguridad tienen alta demanda global.';

  @override
  String get insight_R_CIV =>
      'La demanda es alta por seguridad sísmica y renovación de infraestructura.';

  @override
  String get insight_R_AGRI =>
      'La agricultura inteligente y las soluciones climáticas ganan protagonismo.';

  @override
  String get insight_I_AI =>
      'La productización de IA y la optimización de modelos son tendencias críticas.';

  @override
  String get insight_I_MED =>
      'El análisis de datos clínicos y el tratamiento personalizado están en auge.';

  @override
  String get insight_I_SCI =>
      'Las carreras de materiales avanzados y ciencia básica se fortalecen.';

  @override
  String get insight_I_QUANT =>
      'Aumentan los roles de modelado cuantitativo de riesgo y finanzas algorítmicas.';

  @override
  String get insight_A_UIX =>
      'La investigación UX y la accesibilidad son prioridades en equipos de producto.';

  @override
  String get insight_A_WRITE =>
      'La narrativa de marca y la redacción multiplataforma están en demanda.';

  @override
  String get insight_A_DIR =>
      'La producción de video digital y el storytelling corto están creciendo.';

  @override
  String get insight_A_ARCH =>
      'Destacan la arquitectura sostenible y el diseño centrado en las personas.';

  @override
  String get insight_S_PSY =>
      'Crece la demanda de expertos al ampliarse el acceso a salud mental.';

  @override
  String get insight_S_EDU =>
      'Las habilidades de educación híbrida y diseño de aprendizaje ganan valor.';

  @override
  String get insight_S_NGO =>
      'La medición de impacto en campo y la gestión de fondos son áreas sólidas.';

  @override
  String get insight_S_HR =>
      'Aumentan los roles de RR. HH. en gestión del talento y experiencia del empleado.';

  @override
  String get insight_E_FOUNDER =>
      'Las startups enfocadas en problemas de nicho siguen atrayendo inversión.';

  @override
  String get insight_E_CONSULT =>
      'La consultoría de transformación corporativa y eficiencia sigue fuerte.';

  @override
  String get insight_E_MKT =>
      'Los roles de growth analytics y marketing orientado a ingresos crecen rápido.';

  @override
  String get insight_E_LAW =>
      'Las especialidades en derecho de datos, competencia y tecnología son críticas.';

  @override
  String get insight_C_FIN =>
      'Hay escasez de expertos confiables en regulación y control financiero.';

  @override
  String get insight_C_DATA =>
      'La seguridad de datos y la gestión de bases de datos a gran escala son clave.';

  @override
  String get insight_C_ARCHIVE =>
      'El archivo digital y la gobernanza de la información son estratégicos.';

  @override
  String get insight_C_QUAL =>
      'La auditoría de cumplimiento y calidad es más crítica con estándares internacionales.';
}
