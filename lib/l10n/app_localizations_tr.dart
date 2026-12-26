// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Career Mind';

  @override
  String get chooseLanguageTitle => 'Dilinizi seçin';

  @override
  String get chooseLanguageSubtitle =>
      'Bunu istediğiniz zaman menüden değiştirebilirsiniz.';

  @override
  String get languageEnglish => 'İngilizce';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageSpanish => 'İspanyolca';

  @override
  String get continueButton => 'Devam Et';

  @override
  String get changeLanguage => 'Dil';

  @override
  String get splashTagline =>
      'Holland RIASEC & Big Five metodolojisi ile desteklenmektedir';

  @override
  String get welcomeHeadline => 'Geleceğini Bilimsel Verilerle Şekillendir.';

  @override
  String get welcomeBody =>
      'RIASEC tabanlı kariyer testi, ilgi alanlarını veri odaklı analiz ederek senin için en uygun meslek yönlerini çıkarır.';

  @override
  String get metricDurationTitle => '15 Dakika';

  @override
  String get metricDurationSubtitle => 'Ortalama tamamlama süresi';

  @override
  String get metricQuestionsTitle => '100 + 40 Soru';

  @override
  String get metricQuestionsSubtitle => 'Kademeli derinleşme algoritması';

  @override
  String get metricAccuracyTitle => '%94 Doğruluk';

  @override
  String get metricAccuracySubtitle => 'Bilimsel eşleşme modeli';

  @override
  String get startCareerAnalysis => 'Kariyer Analizini Başlat';

  @override
  String get viewPastResults => 'Geçmiş Sonuçlar';

  @override
  String get pastResultsTitle => 'Geçmiş Sonuçlar';

  @override
  String get pastResultsEmpty =>
      'Henüz geçmiş sonuç yok. Burada görmek için bir kariyer analizi tamamlayın.';

  @override
  String get viewCareerMatchFromHistory => 'Kariyer Eşleşmesini Gör';

  @override
  String get backButton => 'Geri';

  @override
  String get historyDeletedSnackbar => 'Sonuç silindi';

  @override
  String get viewResult => 'Sonucu Gör';

  @override
  String get viewRecommendation => 'Öneriyi Gör';

  @override
  String get careerProfileTitle => 'Kariyer Profilin';

  @override
  String get riasecRadarTitle => 'RIASEC Profil Radar';

  @override
  String get mainDiagnosis => 'Ana Teşhis';

  @override
  String get youAreDigitalArchitect => 'Siz bir Dijital Mimar';

  @override
  String get getSpecificCareerSuggestion => 'Daha Spesifik Kariyer Önerisi Al';

  @override
  String get restartTest => 'Testi Yeniden Başlat';

  @override
  String get specificCareerMatchTitle => 'Spesifik Kariyer Eşleşmesi';

  @override
  String primaryField(String dimension) {
    return 'Ana alan: $dimension';
  }

  @override
  String matchScore(String code, String percent) {
    return '$code • Eşleşme $percent%';
  }

  @override
  String get allCareerPaths => 'Tüm kariyer yolları';

  @override
  String questionsLoadError(String error) {
    return 'Sorular yüklenemedi: $error';
  }

  @override
  String secondaryQuestionsLoadError(String error) {
    return 'Detay soruları yüklenemedi: $error';
  }

  @override
  String secondaryIntro(String dimension) {
    return 'Baskın yönünüz keşfedildi: $dimension.\nŞimdi nokta atışı meslek eşleşmesi için son 40 soru başlıyor...';
  }

  @override
  String get likert1 => 'Hiç ilgilenmiyorum';

  @override
  String get likert2 => 'Az ilgileniyorum';

  @override
  String get likert3 => 'Kararsızım';

  @override
  String get likert4 => 'İlgileniyorum';

  @override
  String get likert5 => 'Çok ilgileniyorum';

  @override
  String get consistencyHigh => 'Yüksek tutarlılık';

  @override
  String get consistencyMedium => 'Orta tutarlılık';

  @override
  String get consistencyLow => 'Düşük tutarlılık';

  @override
  String get dimensionRealistic => 'Gerçekçi';

  @override
  String get dimensionInvestigative => 'Araştırmacı';

  @override
  String get dimensionArtistic => 'Sanatçı';

  @override
  String get dimensionSocial => 'Sosyal';

  @override
  String get dimensionEnterprising => 'Girişimci';

  @override
  String get dimensionConventional => 'Geleneksel';

  @override
  String get riasecDescRealistic =>
      'Somut işler, aletler, makineler ve fiziksel üretim odaklı alanlar sizin için öne çıkıyor.';

  @override
  String get riasecDescInvestigative =>
      'Analitik düşünme, araştırma, bilim ve karmaşık problem çözme sizin için öne çıkıyor.';

  @override
  String get riasecDescArtistic =>
      'Yaratıcılık, estetik, özgün ifade ve bağımsız üretim sizin için öne çıkıyor.';

  @override
  String get riasecDescSocial =>
      'İnsanlara yardım etme, öğretme, rehberlik ve toplumsal fayda sizin için öne çıkıyor.';

  @override
  String get riasecDescEnterprising =>
      'Liderlik, ikna, risk alma ve iş geliştirme sizin için öne çıkıyor.';

  @override
  String get riasecDescConventional =>
      'Düzen, sistem, doğruluk ve yapılandırılmış süreçler sizin için öne çıkıyor.';

  @override
  String get insightDefault =>
      'Bu alanda uzmanlaşma, veri odaklı karar ve disiplinli uygulama ile hızlanır.';

  @override
  String get insight_R_MECH =>
      'Robotik otomasyon ve sürdürülebilir üretim alanı hızla büyüyor.';

  @override
  String get insight_R_NET =>
      'Bulut altyapı ve siber güvenlik rolleri globalde yüksek talepte.';

  @override
  String get insight_R_CIV =>
      'Deprem güvenliği ve altyapı yenilemeleri nedeniyle talep yüksek.';

  @override
  String get insight_R_AGRI =>
      'Akıllı tarım teknolojileri ve iklim odaklı çözümler öne çıkıyor.';

  @override
  String get insight_I_AI =>
      'Yapay zeka ürünleştirme ve model optimizasyonu kritik trend.';

  @override
  String get insight_I_MED =>
      'Klinik veri analitiği ve kişiselleştirilmiş tedavi yükselişte.';

  @override
  String get insight_I_SCI =>
      'İleri malzeme ve temel bilim laboratuvar kariyerleri güçleniyor.';

  @override
  String get insight_I_QUANT =>
      'Kantitatif risk modelleme ve algoritmik finans rolleri artıyor.';

  @override
  String get insight_A_UIX =>
      'Ürün ekiplerinde UX araştırma ve erişilebilirlik öncelikli hale geldi.';

  @override
  String get insight_A_WRITE =>
      'Marka hikayesi ve çoklu platform içerik yazarlığı talep görüyor.';

  @override
  String get insight_A_DIR =>
      'Dijital video prodüksiyon ve kısa format anlatı güçleniyor.';

  @override
  String get insight_A_ARCH =>
      'Sürdürülebilir mimari ve insan odaklı ürün tasarımı öne çıkıyor.';

  @override
  String get insight_S_PSY =>
      'Ruh sağlığı hizmetlerine erişim arttıkça uzman talebi büyüyor.';

  @override
  String get insight_S_EDU =>
      'Hibrit eğitim ve öğrenme tasarımı becerileri değer kazanıyor.';

  @override
  String get insight_S_NGO =>
      'Saha etkisi ölçümü ve fon yönetimi güçlü kariyer alanları.';

  @override
  String get insight_S_HR =>
      'Yetenek yönetimi ve çalışan deneyimi odaklı İK rolleri yükselişte.';

  @override
  String get insight_E_FOUNDER =>
      'Niş problemlere odaklı startup\'lar yatırım çekmeye devam ediyor.';

  @override
  String get insight_E_CONSULT =>
      'Kurumsal dönüşüm ve verimlilik danışmanlığı güçlü kalıyor.';

  @override
  String get insight_E_MKT =>
      'Growth analitiği ve gelir odaklı pazarlama rolleri hızla büyüyor.';

  @override
  String get insight_E_LAW =>
      'Veri, rekabet ve teknoloji hukuku uzmanlıkları kritikleşiyor.';

  @override
  String get insight_C_FIN =>
      'Regülasyon ve finansal kontrol rollerinde güvenilir uzman açığı var.';

  @override
  String get insight_C_DATA =>
      'Veri güvenliği ve yüksek ölçekli veritabanı yönetimi ön planda.';

  @override
  String get insight_C_ARCHIVE =>
      'Dijital arşivleme ve bilgi yönetişimi kurumlar için stratejikleşiyor.';

  @override
  String get insight_C_QUAL =>
      'Uyum ve kalite denetimi uluslararası standartlarla daha kritik.';
}
