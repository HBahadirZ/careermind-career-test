// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

void main() {
  final questions = <Map<String, dynamic>>[];
  var id = 1;

  void addAll(String dimension, List<String> texts) {
    for (final text in texts) {
      questions.add({'id': id++, 'dimension': dimension, 'text': text});
    }
  }

  addAll('realistic', [
    'Bir otomobilin mekanik veya motor arızasını tespit edip tamir etmek.',
    'Ahşap, metal veya plastik malzemeler kullanarak mobilya ya da işlevsel araçlar üretmek.',
    'Arızalı elektrikli ev aletlerinin iç mekanizmalarını veya devrelerini onarmak.',
    'Gün boyu kapalı ofislerde oturmak yerine, açık havada veya sahada fiziksel güç gerektiren işlerde çalışmak.',
    'Endüstriyel üretim makinelerini, torna tezgahlarını veya büyük mekanik cihazları kullanmak.',
    'İnşaat, restorasyon, marangozluk veya yapı montaj işlerinde aktif rol oynamak.',
    'Isıtma, havalandırma, klima veya sıhhi tesisat sistemlerinin kurulumunu yapmak.',
    'Tarım ürünleri, bitkiler veya ağaçlar yetiştirmek; toprak ve doğa işleriyle uğraşmak.',
    'Ağır vasıtalar, iş makineleri, kamyonlar veya lojistik araçları kullanmak.',
    'Teknik çizimlere, mavi planlara (blueprints) bakarak fiziksel bir yapıyı parçadan bütüne monte etmek.',
    'Hassas ölçüm cihazları, kalibrasyon aletleri veya laboratuvar donanımları işletmek.',
    'Kampçılık, dağcılık gibi aktivitelerde bulunmak veya açık hava saha operasyonlarını yönetmek.',
    'Bilgisayar donanım parçalarını (anakart, işlemci, ekran kartı) fiziksel olarak bir araya getirmek ve montajlamak.',
    'Üretim tesislerinde veya fabrikalarda operasyonel süreçleri ve bant hatlarını fiziksel olarak izlemek.',
    'Harita kadastro, arazi ölçümü veya jeodezik cihazlarla sahada veri toplamak.',
    'Çiftlik hayvanlarının bakımı, veterinerlik saha operasyonları veya arıcılık gibi işlerle ilgilenmek.',
    'El aletleri (matkap, kaynak makinesi, lazer kesici) kullanarak hassas şekillendirme işleri yapmak.',
  ]);

  addAll('investigative', [
    'Karmaşık ve büyük veri setleri arasındaki gizli örüntüleri, korelasyonları istatistiksel olarak incelemek.',
    'Kronik hastalıkların veya biyolojik anomalilerin nedenlerini laboratuvar ortamında mikroskobik düzeyde araştırmak.',
    'İleri düzey matematiksel denklemleri, algoritmaları veya soyut teoremleri çözmek.',
    'Kuantum fiziği, astronomi veya evrenin yapısı üzerine yazılmış akademik makaleleri okumak.',
    'Bir yazılım kodundaki derin mantık hatalarını (bug) bulmak için satırlarca kodu saatlerce analiz etmek.',
    'Kimyasal bileşenleri test ederek yeni ilaç formülleri, kozmetik ürünler veya endüstriyel malzemeler geliştirmek.',
    'İnsan davranışlarının psikolojik, nörolojik ve evrimsel kökenlerini deneysel yöntemlerle araştırmak.',
    'Makroekonomik verileri ve piyasa trendlerini tahmin etmek için ekonometrik modeller kurmak.',
    'Arkeolojik kazılardan elde edilen bulguları karbon testleri ve bilimsel yöntemlerle incelemek.',
    'Yapay zeka, derin öğrenme ve nöral ağların matematiksel arka planı üzerine çalışmak.',
    'fMRI, ultrason veya röntgen gibi tıbbi görüntüleme verilerini dijital sinyal işleme yöntemleriyle analiz etmek.',
    'Felsefi teorileri, epistemolojiyi (bilgi felsefesi) ve mantık yürütme kurallarını derinlemesine tartışmak.',
    'İklim değişikliği, karbon emisyonu veya çevre kirliliği verilerini bilgisayar simülasyonları ile modellemek.',
    'Kriptografi (şifreleme bilimi), veri güvenliği ve siber istihbarat teorileri üzerine kafa yormak.',
    'Adli tıp kanıtlarını, DNA örneklerini ve suç mahalli bulgularını laboratuvarda incelemek.',
    'Sosyolojik ve toplumsal değişimleri anlamak için anket verilerini SPSS, R veya Python ile analiz etmek.',
    'Yeni bir teknolojik sistemin veya motorun prototipini yapmadan önce teorik çalışma prensiplerini simüle etmek.',
  ]);

  addAll('artistic', [
    'Bir marka veya konsept için tamamen özgün, daha önce yapılmamış bir görsel kimlik ve logo tasarlamak.',
    'Bir sinema filmi, tiyatro oyunu, reklam senaryosu veya kurgusal hikaye kaleme almak.',
    'Dijital çizim tabletleri veya geleneksel boyalar kullanarak illüstrasyon, konsept tasarımlar üretmek.',
    'Fotoğraflar üzerinde ileri düzey ışık, renk, kompozisyon manipülasyonları ve mimari retuşlar yapmak.',
    'Bir müzik enstrümanı çalmak, özgün besteler üretmek veya ses prodüksiyon yazılımlarıyla uğraşmak.',
    'Bir binanın veya odanın iç mekan estetiğini, renk paletini ve mobilya konseptini (iç mimari) sıfırdan kurgulamak.',
    'Tiyatro, sinema veya performans sanatlarında dramatik bir karakteri sahnede canlandırmak.',
    'Moda, tekstil veya giyim ürünleri için özgün kreasyonlar ve kumaş tasarımları geliştirmek.',
    'Edebi değeri olan şiirler, denemeler, eleştiri yazıları veya roman bölümleri yazmak.',
    'Modern dans, bale veya koreografi süreçleriyle müzik ile hareketi birleştiren şovlar üretmek.',
    'Mobil uygulamaların veya web sitelerinin kullanıcı arayüzü (UI) estetiğini ve görsel akışını kurgulamak.',
    'Bir video oyununun dünyasını, çevre tasarımlarını (environment design) ve karakter konseptlerini çizmek.',
    'Önceden belirlenmiş katı kurallara ve kurumsal prosedürlere bağlı kalmadan, tamamen esnek saatlerle çalışmak.',
    'Sanat sergileri, müzeler veya galeriler için konseptler belirleyerek küratörlük yapmak.',
    'Reklam pazarlama kampanyaları için dikkat çekici, yaratıcı ve metaforik sloganlar üretmek.',
    'Tipografi (yazı sanatı), kaligrafi ve font tasarımlarıyla oynayarak görsel mesajlar kurgulamak.',
  ]);

  addAll('social', [
    'Duygusal veya psikolojik zorluklar yaşayan bireylere profesyonel terapi, psikolojik danışmanlık desteği vermek.',
    'Bir sınıftaki öğrencilere karmaşık, anlaşılması zor bir konuyu basitleştirerek ve sabırla öğretmek.',
    'Sosyal dezavantajlı grupların (evsizler, mülteciler, yetimler) yaşam koşullarını iyileştirmek için sivil toplumda çalışmak.',
    'Hastanelerde veya bakım evlerinde hastaların tıbbi, fiziksel ve moral süreçleriyle yakından ilgilenmek.',
    'Çocukların, gençlerin veya öğrencilerin kişisel ve kariyer gelişimlerine uzun vadeli mentorluk yapmak.',
    'İki taraf arasında çıkan şiddetli anlaşmazlıklarda arabuluculuk yaparak ortak bir uzlaşı zemini yaratmak.',
    'Kurumlara yeni katılan çalışanların adaptasyon, oryantasyon ve sosyalleşme süreçlerine rehberlik etmek.',
    'Yaşlı veya engelli bireylerin toplumsal hayata katılımını artıracak sosyal hizmet projelerini yürütmek.',
    'İnsan hakları ihlalleri, çocuk hakları veya kadın hakları savunuculuğu yapan platformlarda aktif görev almak.',
    'Bir topluluğun veya ekibin içsel motivasyonunu artırmak için konuşmalar, seminerler ve etkinlikler düzenlemek.',
    'Aile içi iletişim krizlerini, çiftler arasındaki bağ problemlerini çözmek adına rehberlik sunmak.',
    'Müşteri memnuniyetsizliklerini derin bir empatiyle dinleyip, onları sakinleştirerek yapıcı çözümler sunmak.',
    'Fiziksel yaralanma veya felç geçiren kişilerin rehabilitasyon ve fizik tedavi süreçlerinde onlara destek olmak.',
    'Uluslararası değişim programlarında yabancı öğrencilere rehberlik etmek ve adaptasyonlarına yardım etmek.',
    'Takım üyelerinin veya iş arkadaşlarının tükenmişlik (burnout) hissettiğini fark edip onlara duygusal destek sağlamak.',
    'Halk sağlığı, obeziteyle mücadele veya bağımlılık karşıtı kampanyalar organize ederek toplumu eğitmek.',
    'Gençlik kamplarında, izcilik kulüplerinde veya eğitim kamplarında çocukların güvenliğini ve koordinasyonunu sağlamak.',
  ]);

  addAll('enterprising', [
    'Kendi işini, startup\'ını veya şirketini kurarak tüm finansal ve operasyonel riskleri üstlenmek.',
    'Zorlu veya kararsız müşterileri bir ürünü ya da hizmeti satın almaları için ikna teknikleriyle yönlendirmek.',
    'Yüksek bütçeli, çok ortaklı projelerin tepe yönetimini üstlenmek, ekiplere görev dağıtımı yapmak.',
    'Bir markanın pazar payını artırmak amacıyla büyük bütçeli, agresif pazarlama stratejileri planlamak.',
    'Yatırımcıların ve fon yöneticilerinin karşısına geçerek bir iş fikrini sermaye almaları için sunmak (Pitching).',
    'Şirketin mali çıkarlarını korumak veya maliyetleri düşürmek adına ticari anlaşmalarda sert pazarlıklar yapmak.',
    'Bir kurumun, şirketin veya büyük bir departmanın genel müdürü (CEO) ya da yöneticisi olarak sorumluluk almak.',
    'Rekabetin çok yoğun olduğu bir piyasada rakipleri geride bırakacak stratejik hamleler geliştirmek.',
    'Siyasi kampanyaları planlamak, bir adayın seçim stratejisini yönetmek veya kitleleri bir fikre ikna etmek.',
    'Emlak, lüks araç, şirket hissesi gibi yüksek değerli varlıkların alım-satım ve ticaret süreçlerini yönetmek.',
    'Beklenmedik kriz anlarında (finansal şoklar, operasyonel çökmeler) hızlı ve radikal kararlar alarak gemiyi kurtarmak.',
    'Başarılı bir iş modelini franchise (bayilik) sistemiyle ulusal veya uluslararası düzeyde büyüterek şubeler açmak.',
    'İş dünyasında üst düzey yöneticilerle, yatırımcılarla ve bürokratlarla güçlü bir network (bağlantı ağı) kurmak.',
    'Mahkeme salonlarında yasal davaları savunmak, jüriyi veya hakimi ikna edecek hitabet stratejileri geliştirmek.',
    'Profesyonel sporcuların, sanatçıların ya da influencer\'ların kariyer ve sözleşme menajerliğini üstlenmek.',
    'Hisse senedi, kripto paralar veya emtia piyasalarında yüksek risk içeren ancak yüksek getiri vadeden yatırımlar yapmak.',
    'Bir şirketin operasyonel verimliliğini artırarak çeyrek dönem sonu kârlılık grafiklerini yukarı taşımak.',
  ]);

  addAll('conventional', [
    'Bir şirketin tüm gelir, gider, fatura ve vergi kayıtlarını tutarak muhasebe defterlerini kuruşu kuruşuna incelemek.',
    'Resmi yazışmaları, yasal evrakları ve kurumsal arşivleri belirli bir indeksleme sistemiyle hatasız düzenlemek.',
    'Büyük veri tabanlarındaki (database) bilgilerin doğruluğunu kontrol etmek, eksik verileri sisteme titizlikle girmek.',
    'Şirketlerin vergi beyannamelerini hazırlamak ve tüm mali süreçlerin güncel yasal mevzuatlara uygunluğunu denetlemek.',
    'Karmaşık bütçe planlama tablolarını (Excel, Google Sheets) ileri düzey formüller kullanarak organize etmek.',
    'Üretim bandından çıkan ürünlerin, belirlenmiş kalite standartlarına ve milimetrik ölçülere uygunluğunu test etmek.',
    'Bankacılık işlemlerinde kredi risk analizleri yapmak, kredi onay süreçlerinin yasal prosedürlerini işletmek.',
    'Tıbbi sekreterlik süreçlerini, hasta dosyalarını ve hastane faturalandırma/kodlama (ICD kodları) sistemini yönetmek.',
    'Sözleşmelerin, gizlilik anlaşmalarının ve şirket içi resmi kararların dijital/fiziksel kopyalarını arşivlemek.',
    'Kütüphaneler, müzeler veya büyük dijital veri bankaları için sistematik kataloglama ve indeksleme sistemleri kurmak.',
    'Sigorta poliçelerinin detaylı şartlarını incelemek, hasar dosyalarının yasal kurallara uygunluğunu denetlemek.',
    'Depolardaki stok takibini, envanter sayımlarını ve lojistik girdi-çıktı kayıtlarının doğruluğunu kontrol etmek.',
    'Önceden net olarak tanımlanmış kurumsal el kitaplarına, iş akış kılavuzlarına ve operasyonel prosedürlere harfiyen uymak.',
    'Gümrük belgelerini, ithalat-ihracat izin formlarını ve uluslararası nakliye evraklarını eksiksiz şekilde hazırlamak.',
    'Bir yazılımın, cihazın veya endüstriyel sistemin kullanıcı ve teknik dökümantasyonunu (kılavuzunu) düzenlemek.',
    'Şirket çalışanlarının maaş bordrolarını, mesai saatlerini, izin günlerini ve İK özlük dosyalarını sisteme hatasız işlemek.',
  ]);

  if (questions.length != 100) {
    stderr.writeln('Expected 100 questions, got ${questions.length}');
    exit(1);
  }

  final file = File('lib/data/questions.json');
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(questions),
  );
  print('Generated ${questions.length} questions -> ${file.path}');
}
