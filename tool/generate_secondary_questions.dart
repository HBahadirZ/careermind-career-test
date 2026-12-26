// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

void main() {
  final dimensions = <Map<String, dynamic>>[];
  var globalId = 1;

  void addDimension(
    String dimension,
    List<Map<String, dynamic>> paths,
  ) {
    final pathBlocks = <Map<String, dynamic>>[];
    for (final path in paths) {
      final texts = path['questions'] as List<String>;
      final questions = <Map<String, dynamic>>[];
      for (final text in texts) {
        questions.add({'id': globalId++, 'text': text});
      }
      pathBlocks.add({
        'pathCode': path['pathCode'],
        'pathTitle': path['pathTitle'],
        'pathDescription': path['pathDescription'],
        'questions': questions,
      });
    }
    dimensions.add({'dimension': dimension, 'paths': pathBlocks});
  }

  addDimension('realistic', [
    {
      'pathCode': 'R-MECH',
      'pathTitle': 'Mekanik ve Mekatronik Mühendisliği',
      'pathDescription':
          'Makine tasarımı, otomasyon, robotik ve fiziksel sistemler.',
      'questions': [
        'Bir robotik kolun eklem mekanizmalarını tasarlamak ve tork hesaplamalarını yapmak ilgimi çeker.',
        'Motorların dişli sistemlerini, hidrolik ünitelerini ve şanzıman parçalarını fiziksel olarak söküp onarmak bana uygundur.',
        'Bilgisayar destekli üç boyutlu katı modelleme (CAD) programlarında motor parçası çizimleri yapmak hoşuma gider.',
        'Konveyör bant sistemleri, CNC tezgahları veya üretim hatlarındaki otomasyon arızalarını gidermek bana uygundur.',
        'Hibrit veya elektrikli araç batarya sistemlerinin ve elektrik motorlarının mekanik entegrasyonu üzerinde çalışmak isterim.',
        'Pnömatik (hava basınçlı) ve hidrolik sistemlerin şemalarını çizmek ve bu sistemleri kurmak ilgimi çeker.',
        'Bir otomobilin aerodinamik sürtünme katsayılarını rüzgar tüneli simülasyonlarıyla test etmek beni heyecanlandırır.',
        'Isıtma-soğutma (HVAC) tesisatlarının borulama ve akışkanlar mekaniği hesaplamalarını bilgisayarda yapmak isterim.',
        'Endüstriyel robotların kinematik hesaplamalarını ve hareket yörünge optimizasyonlarını yapmak bana uygundur.',
        'Termal kameralar kullanarak makine rulmanlarındaki aşırı ısınma ve aşınma problemlerini erken aşamada tespit etmek isterim.',
      ],
    },
    {
      'pathCode': 'R-NET',
      'pathTitle': 'Bulut, Ağ ve Altyapı Mühendisliği / DevOps',
      'pathDescription':
          'Sistem mimarisi, ağ sunucuları ve siber donanım altyapısı.',
      'questions': [
        'Sunucu odalarındaki fiziksel ağ anahtarlarını (switch) ve fiber optik kablolama sistemlerini yapılandırmak isterim.',
        'Büyük bir veri merkezinin (Data Center) kesintisiz güç kaynaklarını ve fiziksel soğutma altyapısını yönetmek ilgimi çeker.',
        'Kurumsal bir şirketin kablolu ve kablosuz ağ güvenliğini sağlamak için fiziksel firewall cihazlarını kurmak isterim.',
        'Bulut bilişim altyapısının (AWS/Azure donanımları gibi) fiziksel ve sistemsel optimizasyonunu koordine etmek isterim.',
        'Linux tabanlı fiziksel sunucuların kurulumunu, bakımını ve ağ geçidi (gateway) yapılandırmalarını yapmaktan keyif alırım.',
        'Fiber optik bağlantı kopukluklarını tespit etmek için OTDR gibi endüstriyel test cihazlarını kullanmak isterim.',
        'Şirketlerin ana omurga yönlendiricilerini (Cisco/Juniper router) konfigüre etmek ve IP bloklarını yönetmek isterim.',
        'Sunucuların yedekleme ünitelerini (SAN/NAS depolama donanımları) kurmak ve RAID yapılandırmalarını yönetmek bana göredir.',
        'Büyük ölçekli ağlarda siber saldırı veya yoğun trafik anında paket analizi (Wireshark ile) yapmaktan keyif alırım.',
        'DNS, DHCP ve e-posta sunucularının fiziksel ve sanal ağ topolojilerini sıfırdan inşa etmek bana göredir.',
      ],
    },
    {
      'pathCode': 'R-CIV',
      'pathTitle': 'İnşaat Mühendisliği ve Statik Yapı Uzmanlığı',
      'pathDescription':
          'Büyük şantiyeler, betonarme/çelik yapı tasarımı ve saha denetimi.',
      'questions': [
        'Bir gökdelenin veya köprünün depreme dayanıklılık (statik) hesaplamalarını yapmaktan keyif alırım.',
        'Şantiye sahasında iş güvenliği kurallarını denetlemek ve beton döküm kalitesini yerinde kontrol etmek isterim.',
        'Karayolları, barajlar veya tünel inşaatlarının zemin mekaniği ve zemin etüdü analizlerini yapmak ilgimi çeker.',
        'Hazır beton, demir-çelik mukavemet testleri gibi yapı malzemelerinin laboratuvar analizlerini yürütmek isterim.',
        'Tarihi binaların restorasyon projelerinde taşıyıcı duvarların güçlendirilmesi çalışmalarını sahada yönetmek bana göredir.',
        'Bir mimari projenin statik çizimlerini inceleyerek demir donatı miktarını ve maliyet hesaplarını çıkarmak bana uygundur.',
        'Prefabrik elemanların şantiyede montaj planlamasını ve vinç operasyonlarının koordinasyonunu yapmak bana uygundur.',
        'Çelik konstrüksiyon yapıların birleşim noktalarının (kaynak, bulon) mukavemet analizlerini yapmak isterim.',
        'Tünel açma makinelerinin (TBM) çalışma parametrelerini ve yeraltı kazı operasyonlarının güvenliğini denetlemek isterim.',
        'Liman, rıhtım veya dalgakıran gibi kıyı yapılarının hidrolik ve statik tasarımlarını yapmak ilgimi çeker.',
      ],
    },
    {
      'pathCode': 'R-AGRI',
      'pathTitle': 'Ziraat Mühendisliği, Çevre ve Akıllı Tarım Uzmanlığı',
      'pathDescription':
          'Tarım teknolojileri, ekolojik koruma ve biyosistem yönetimi.',
      'questions': [
        'Topraksız tarım otomasyonları ve akıllı sulama sistemleri üzerinde deneysel çalışmalar yapmak isterim.',
        'Tarım zararlılarıyla biyolojik mücadele yöntemleri geliştirmek ve ürün verimliliğini sahada analiz etmek bana göredir.',
        'Ormanlık alanların rehabilitasyonu ve erozyon kontrolü projelerinde aktif olarak sahada çalışmak isterim.',
        'Seralarda iklimlendirme kontrol cihazlarını programlamak ve bitki fizyolojisi üzerine araştırmalar yapmak ilgimi çeker.',
        'Coğrafi bilgi sistemleri (CBS/GIS) kullanarak tarım arazilerinin ve su kaynaklarının haritalandırılmasını yapmak isterim.',
        'Drone teknolojileri ile ekili tarım arazilerinin havadan görüntü analizini yaparak rekolte tahmini yapmak isterim.',
        'Atık su arıtma tesislerinin tasarımı ve çevre kirliliğini minimize edecek mühendislik çözümleri üretmek ilgimi çeker.',
        'Sürdürülebilir hayvancılık tesislerinin atık yönetim sistemlerini ve biyogaz üretim ünitelerini tasarlamak ilgimi çeker.',
        'Toprak tuzluluk oranını düşürecek drenaj projelerini tasarlamak ve sahada uygulamasını yapmak ilgimi çeker.',
        'Genetiği korunmuş yerel tohumların ıslahı ve hastalıklara dirençli yeni varyetelerin üretimi üzerine çalışmak isterim.',
      ],
    },
  ]);

  addDimension('investigative', [
    {
      'pathCode': 'I-AI',
      'pathTitle': 'Yapay Zeka, Makine Öğrenmesi ve Veri Bilimi',
      'pathDescription':
          'Algoritma tasarımı, tahmine dayalı modeller ve derin öğrenme.',
      'questions': [
        'Sinir ağları (Neural Networks) tasarlamak ve yapay zeka modellerinin hiperparametre optimizasyonlarını yapmak beni heyecanlandırır.',
        'Doğal Dil İşleme (NLP) algoritmaları geliştirerek bilgisayarların insan dilini anlamasını sağlamak ilgimi çeker.',
        'Büyük veri (Big Data) setleri içindeki kayıp veya gürültülü verileri temizlemek için Python/R dillerinde algoritmalar yazmak isterim.',
        'Bilgisayarlı görü (Computer Vision) algoritmaları geliştirerek otonom araçların çevreyi algılamasını sağlamak ilgimi çeker.',
        'Derin pekiştirmeli öğrenme (Reinforcement Learning) kullanarak otonom sistemlerin kendi kendine karar vermesini sağlamak isterim.',
        'Tavsiye sistemleri (Netflix veya Spotify algoritması gibi) tasarlayarak kullanıcı davranışlarını tahmin etmek ilgimi çeker.',
        'LLM (Büyük Dil Modelleri) eğitimi için veri kalitesini artıracak denetimsiz öğrenme (unsupervised learning) yöntemleri geliştirmek isterim.',
        'Üretken yapay zeka (Generative AI) modellerinin sanat eseri veya gerçekçi görüntüler üretme algoritmaları üzerinde çalışmak isterim.',
        'Bulut tabanlı yapay zeka modellerinin çıkarım (inference) hızlarını artırmak için model sıkıştırma teknikleri üzerinde çalışmak isterim.',
        'Nesne tespiti (YOLO vb.) algoritmalarının sınır bölgelerindeki güvenlik kameralarında hata payını sıfıra indirmek isterim.',
      ],
    },
    {
      'pathCode': 'I-MED',
      'pathTitle': 'Tıp Doktorluğu, Patoloji ve Klinik Araştırmalar',
      'pathDescription':
          'Hastalık tanıları, farmakoloji, cerrahi ve immünoloji.',
      'questions': [
        'Bir hastanın tahlil sonuçlarını ve biyokimyasal değerlerini analiz ederek hastalığının kök nedenini teşhis etmek isterim.',
        'Kanser hücrelerinin yayılma mekanizmasını (metastaz) moleküler düzeyde incelemek ve yeni tedavi protokolleri geliştirmek isterim.',
        'Tıbbi ameliyatlar sırasında cerrahi müdahalelerin anatomik ve fizyolojik etkilerini bilimsel olarak analiz etmek isterim.',
        'Salgın hastalıkların yayılma hızını matematiksel-epidemiolojik modeller kullanarak tahmin etmek ve önlemler geliştirmek isterim.',
        'Yeni ilaçların klinik deneme süreçlerini (Faz 1-2-3) tasarlamak ve yan etki istatistiklerini bilimsel rapor haline getirmek bana göredir.',
        'Nörolojik hastalıkların (Alzheimer, Parkinson) beyin görüntüleme (fMRI) verilerindeki izlerini ve anomalilerini incelemek isterim.',
        'Gen haritalama ve CRISPR gibi gen düzenleme teknolojilerinin kalıtsal hastalıklar üzerindeki tedavi edici etkilerini araştırmak ilgimi çeker.',
        'Kardiyovasküler sistemdeki kan akış dinamiklerini hemodinamik prensipler ve biyofiziksel modellerle incelemek ilgimi çeker.',
        'Bağışıklık sisteminin otoimmün hastalıklarda kendi sağlıklı dokularına saldırma nedenlerini hücresel düzeyde araştırmak isterim.',
        'Endokrin sistem hormonlarının metabolizma hızı ve obezite üzerindeki etkilerini deneysel araştırmalarla ortaya koymak isterim.',
      ],
    },
    {
      'pathCode': 'I-SCI',
      'pathTitle': 'Teorik ve Temel Bilimler Araştırmacısı',
      'pathDescription':
          'Laboratuvar deneyleri, kuantum fiziği ve moleküler kimya.',
      'questions': [
        'Kuantum dolanıklığı veya sicim teorisi gibi evrenin en temel fizik yasaları üzerine matematiksel ispatlar yapmak isterim.',
        'Kimyasal bileşiklerin moleküler yapılarını bilgisayarlı simülasyonlarla analiz edip yeni bir polimer malzeme sentezlemek ilgimi çeker.',
        'Parçacık hızlandırıcılardan (CERN gibi) elde edilen verileri analiz ederek yeni atom altı parçacıkların varlığını araştırmaktan keyif alırım.',
        'Yenilenebilir enerji teknolojilerinde kullanılmak üzere daha yüksek verimli güneş pili hücrelerinin kimyasal yapısını araştırmak isterim.',
        'Astrofizik gözlemlerinden elde edilen spektral verileri analiz ederek uzak galaksilerin kimyasal bileşimini belirlemek isterim.',
        'Nanoteknolojik malzemelerin atomik kuvvet mikroskobu (AFM) altındaki yüzey davranışlarını analiz etmek bana göredir.',
        'Süperiletken malzemelerin dirençsiz akım iletme özelliklerini çok düşük sıcaklık laboratuvarlarında test etmek isterim.',
        'Organik sentez reaksiyonlarının mekanizmalarını spektroskopik (NMR, IR) yöntemlerle adım adım aydınlatmak bana uygundur.',
        'Lazer fiziği laboratuvarlarında optik ışın demetlerinin doğrusal olmayan ortamlardaki kırılma davranışlarını ölçmek ilgimi çeker.',
        'Kozmik arka plan radyasyonunun haritalarını inceleyerek evrenin ilk oluşum anındaki yoğunluk dalgalanmalarını analiz etmek isterim.',
      ],
    },
    {
      'pathCode': 'I-QUANT',
      'pathTitle': 'Kantitatif Finans, Ekonometri ve Veri Analitiği',
      'pathDescription':
          'Finansal modelleme, risk simülasyonları ve istatistiksel analiz.',
      'questions': [
        'Hisse senedi veya kripto para piyasalarındaki fiyat dalgalanmalarını öngörmek için stokastik matematiksel modeller kurmak isterim.',
        'Ülke ekonomisindeki enflasyon, faiz ve büyüme oranları arasındaki ilişkileri ekonometrik modellerle test etmek bana göredir.',
        'Portföy optimizasyonu için Monte Carlo simülasyonları gibi ileri düzey istatistiksel yöntemleri kullanmak isterim.',
        'Bankaların kredi risk puanlama (credit scoring) sistemlerini makine öğrenimi modelleriyle daha doğru hale getirmek ilgimi çeker.',
        'Opsiyon ve türev finansal ürünlerin adil değerini hesaplamak için Black-Scholes gibi matematiksel formülleri uygulamak isterim.',
        'Algoritmik ticaret (algorithmic trading) robotları tasarlayarak milisaniyeler içinde piyasalarda işlem yapacak kodlar yazmak isterim.',
        'Makroekonomik krizlerin finansal piyasalar üzerindeki bulaşma etkisini (systemic risk) ağ teorisi yöntemleriyle modellemek isterim.',
        'Tüketici fiyat endeksleri (TÜFE) ve sepet ağırlıklarını optimize etmek için büyük ölçekli pazar verilerini analiz etmek isterim.',
        'Şirketlerin geleceğe yönelik nakit akış tahminlerini ve değerleme modellerini (DCF) finansal verilerle inşa etmek bana uygundur.',
        'Uluslararası döviz kurlarının parite hareketlerini etkileyen makro değişkenleri VAR (Vector Autoregression) analizi ile test etmek isterim.',
      ],
    },
  ]);

  // Continue in part 2 via append - artistic, social, enterprising, conventional
  _addArtistic(dimensions, addDimension);
  _addSocial(dimensions, addDimension);
  _addEnterprising(dimensions, addDimension);
  _addConventional(dimensions, addDimension);

  var totalQuestions = 0;
  for (final dim in dimensions) {
    for (final path in dim['paths'] as List) {
      totalQuestions += (path['questions'] as List).length;
    }
  }
  if (totalQuestions != 240) {
    stderr.writeln('Expected 240 questions, got $totalQuestions');
    exit(1);
  }

  final file = File('lib/data/secondary_questions.json');
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(dimensions));
  print('Generated $totalQuestions secondary questions -> ${file.path}');
}

void _addArtistic(
  List<Map<String, dynamic>> dimensions,
  void Function(String, List<Map<String, dynamic>>) addDimension,
) {
  addDimension('artistic', [
    {
      'pathCode': 'A-UIX',
      'pathTitle': 'Kullanıcı Deneyimi / UI-UX ve Dijital Sanat',
      'pathDescription':
          'Arayüz tasarımı, kullanıcı akışları, dijital çizim ve animasyon.',
      'questions': [
        'Mobil bir uygulamanın buton yerleşimlerini, renk paletini ve kullanıcının ekranlar arasındaki geçiş akışlarını tasarlamak isterim.',
        'Web sitelerinin ana sayfa tasarımlarında kullanıcıyı sıkmadan bilgiyi sunacak görsel hiyerarşiyi (Figma ile) oluşturmak bana uygundur.',
        'Dijital çizim tabletleri kullanarak oyun karakterleri ve fantastik evren çizimleri (Concept Art) yapmaktan keyif alırım.',
        'Mobil uygulamalardaki mikro etkileşimleri (örneğin beğeni butonuna basınca çıkan animasyonu) tasarlamak ilgimi çeker.',
        'Kullanıcıların bir e-ticaret sitesinde ödeme yaparken yaşadıkları zorlukları (pain points) kullanıcı testleriyle tespit edip çözmek isterim.',
        '2D ve 3D animasyon yazılımları kullanarak dijital karakterlere gerçekçi hareketler kazandırmak ilgimi çeker.',
        'Web sitelerinin renk teorisine ve erişilebilirlik (W3C) standartlarına uygun şekilde estetik tasarımlarını yapmaktan keyif alırım.',
        'Mobil oyunların kullanıcıyı oyunun içinde tutan arayüzlerini ve HUD (Heads-Up Display) panellerini tasarlamak isterim.',
        'Markaların dijital dünyadaki görsel dillerini (styleguide) belirlemek ve tasarım şablonları oluşturmak bana göredir.',
        'Kullanıcı araştırma anketleri ve ısı haritaları (hotjar) analizleri yaparak web arayüz tasarımlarını sürekli optimize etmek isterim.',
      ],
    },
    {
      'pathCode': 'A-WRITE',
      'pathTitle': 'Yaratıcı Yazarlık, Metin Yazarlığı ve Senaryo',
      'pathDescription':
          'Roman, reklam senaryosu, yaratıcı içerik ve edebiyat.',
      'questions': [
        'Bir karakterin içsel çatışmalarını ve diyaloglarını etkileyici bir film senaryosu olarak kaleme almak ilgimi çeker.',
        'Bir markanın dijital reklam kampanyası için hedef kitleyi duygusal olarak yakalayacak yaratıcı sloganlar yazmak isterim.',
        'Okuyucuyu ilk sayfadan itibaren içine çekecek sürükleyici bir polisiye veya bilimkurgu romanı yazmak isterim.',
        'Dergi ve dijital platformlar için derinliği olan röportajlar, felsefi incelemeler veya edebi deneme yazıları üretmek isterim.',
        'Sosyal medya platformlarında viral olabilecek hikaye anlatıcılığı (storytelling) odaklı video metinleri hazırlamak ilgimi çeker.',
        'Tiyatro oyunları veya kısa filmler için akıcı, gerçekçi ve alt metni güçlü diyaloglar yazmak konusunda iddialıyım.',
        'Bir markanın kurumsal hikayesini anlatan, duygusal bağı güçlü "manifesto" metinleri kaleme almak bana göredir.',
        'Dijital oyunların hikaye evrenini (lore), görev tasarımlarını ve oyun içi karakter geçmişlerini (backstory) yazmak bana uygundur.',
        'Çocuk kitapları yazmak, masal kurguları oluşturmak ve çocukların hayal gücünü besleyecek hikayeler üretmek isterim.',
        'Bir teknoloji şirketi için karmaşık teknik kavramları eğlenceli ve anlaşılır blog yazılarına dönüştürmek bana göredir.',
      ],
    },
    {
      'pathCode': 'A-DIR',
      'pathTitle': 'Sinema Yönetmenliği, Sahne Tasarımı ve Tiyatro',
      'pathDescription':
          'Kamera açıları, dramatik kurgu, sahne yönetimi ve oyunculuk yönetimi.',
      'questions': [
        'Bir film sahnesinde ışığın, dekorun ve oyuncuların konumunun yaratacağı dramatik etkiyi (kadrajı) belirlemek isterim.',
        'Tiyatro oyuncularının sahnedeki jest ve mimiklerini yönetmek, onlara karakterin duygusunu aktarmak ilgimi çeker.',
        'Bir belgesel projesinin kurgu (kurgu odası) aşamasında, sahnelerin ritmini ve müzik uyumunu belirlemek bana uygundur.',
        'Bir müzik klibinde şarkının ritmine ve sözlerine uygun görsel metaforlar içeren sanatsal bir konsept kurgulamak isterim.',
        'Bir reklam filminde izleyicinin 5 saniye içinde dikkatini çekecek şok edici görsel sekanslar tasarlamak bana uygundur.',
        'Sahne dekorlarının (scenography) oyunun geçtiği dönemin ruhunu birebir yansıtacak şekilde sanatsal koordinasyonunu üstlenmek isterim.',
        'Oyuncuların performansını en üst düzeye çıkarmak için sahne öncesinde onlarla karakter analizleri yapmak ilgimi çeker.',
        'Bir bağımsız filmin görüntü yönetmenliğini üstlenerek hangi lens ve kamera açısının kullanılacağına karar vermek isterim.',
        'Bir sinema filminde ses efektlerinin ve müziklerin sahneler üzerindeki psikolojik etkisini yönetmek ilgimi çeker.',
        'Kamera hareketlerini (pan, tilt, şaryo) kullanarak sahnedeki gerilim veya coşku duygusunu izleyiciye hissettirmek isterim.',
      ],
    },
    {
      'pathCode': 'A-ARCH',
      'pathTitle': 'Mimarlık ve Endüstriyel Ürün Tasarımı',
      'pathDescription':
          'Bina estetiği, mobilya tasarımı, kentsel doku ve ergonomik ürünler.',
      'questions': [
        'Bir şehrin siluetini değiştirecek, çevreyle uyumlu ve estetik bir müze binası tasarlamak en büyük hayalimdir.',
        'Akıllı telefonların veya giyilebilir teknolojilerin hem ergonomik hem de şık görünmesini sağlayacak dış kasa tasarımları yapmak isterim.',
        'Bir ofis alanını, çalışanların verimliliğini ve enerjisini artıracak renk, ışık ve mobilya konseptleriyle (iç mimari) tasarlamak isterim.',
        'Geleceğin minimalist elektrikli otomobillerinin iç kabin ergonomisini ve gösterge paneli estetiğini tasarlamak bana göredir.',
        'Tarihi bir meydanın kentsel tasarım projesinde, yayaların hareket alanlarını ve sosyal alan estetiğini planlamak isterim.',
        'Yenilikçi ve çevre dostu yapı malzemeleri (biyokompozitler) kullanarak doğayla entegre villa projeleri çizmek isterim.',
        'Sandalye, masa veya aydınlatma armatürleri gibi günlük nesnelerin ikonik ve zamansız tasarımlarını çizmek isterim.',
        'Sürdürülebilir mimari kapsamında, kendi enerjisini üreten pasif ev projelerinin teknik ve estetik detaylarını çizmek ilgimi çeker.',
        'Eski bir fabrikayı sanatsal ve kültürel bir merkeze dönüştürecek yeniden işlevlendirme mimari projeleri tasarlamak isterim.',
        'Modüler mobilya tasarımları yaparak küçük evlerde (tiny house) maksimum alan verimliliği sağlayacak estetik çözümler üretmek isterim.',
      ],
    },
  ]);
}

void _addSocial(
  List<Map<String, dynamic>> dimensions,
  void Function(String, List<Map<String, dynamic>>) addDimension,
) {
  addDimension('social', [
    {
      'pathCode': 'S-PSY',
      'pathTitle': 'Klinik Psikoloji ve Ruh Sağlığı',
      'pathDescription':
          'Bireysel terapi, psikoterapi, kaygı ve travma yönetimi.',
      'questions': [
        'Panik atak, kaygı bozukluğu veya depresyon yaşayan bireylerle klinik görüşmeler yaparak onlara terapi desteği sağlamak isterim.',
        'Bilişsel Davranışçı Terapi (BDT) gibi bilimsel terapi yöntemlerini uygulayarak insanların düşünce kalıplarını iyileştirmek isterim.',
        'Yas veya travma sonrası stres bozukluğu yaşayan danışanlarıma duygusal olarak güvenli bir terapi alanı sunmak bana göredir.',
        'Ergenlik dönemindeki gençlerin kimlik arayışları ve akran zorbalığı gibi sorunlarıyla baş etmelerine yardımcı olmak isterim.',
        'Aile danışmanlığı kapsamında eşler arasındaki iletişim tıkanıklıklarını çözmek ve sağlıklı sınırların çizilmesine rehberlik etmek isterim.',
        'Şiddet mağduru bireylerin sığınma evlerindeki psikolojik rehabilitasyon süreçlerini planlamak ve yönetmek ilgimi çeker.',
        'Obsesif Kompulsif Bozukluk (OKB) hastalarının kaygılarıyla baş etmelerinde kabul ve kararlılık terapisi (ACT) uygulamak ilgimi çeker.',
        'Nöropsikoloji testleri uygulayarak danışanların hafıza, dikkat ve algı gibi bilişsel işlevlerindeki hasarları teşhis etmek isterim.',
        'Kişilik bozuklukları (Sınırda/Borderline kişilik gibi) olan danışanlarla derinlemesine psikodinamik psikoterapi süreçleri yürütmek isterim.',
        'Bağımlılık (alkol, madde, kumar) tedavisi gören hastaların grup terapilerini yönetmek ve sosyal hayata uyumlarını desteklemek bana uygundur.',
      ],
    },
    {
      'pathCode': 'S-EDU',
      'pathTitle': 'Eğitim, Öğretmenlik ve Akademik Mentorluk',
      'pathDescription':
          'Pedagoji, ders tasarımları, öğretim teknolojileri ve rehberlik.',
      'questions': [
        'Lise veya üniversiteye hazırlanan gençlerin öğrenme stillerini analiz ederek onlara özel çalışma programları hazırlamak ilgimi çeker.',
        'Matematik, fen veya edebiyat gibi zor dersleri, eğlenceli dijital eğitim araçlarıyla (Gamification) zenginleştirerek anlatmak isterim.',
        'Sınıf içi pedagojik yaklaşımlarla öğrencilerin özgüvenini ve empati yeteneğini geliştirecek grup aktiviteleri kurgulamak isterim.',
        'Müfredat geliştirme uzmanı olarak, geleceğin eğitim teknolojilerine uygun modern okul müfredatları tasarlamak ilgimi çeker.',
        'Özel öğrenme güçlüğü (Disleksi, DEHB) olan çocukların eğitim süreçlerini kolaylaştıracak bireyselleştirilmiş eğitim planları (BEP) hazırlamak isterim.',
        'Sınıf yönetiminde ödül-ceza sistemleri yerine pozitif disiplin yöntemlerini kullanarak öğrencilerin motivasyonunu artırmak isterim.',
        'Eğitimde fırsat eşitliği sağlamak amacıyla köy okullarındaki öğretmenlere materyal desteği götüren gönüllü ağları kurmak isterim.',
        'Eğitmenlerin pedagojik formasyon kalitesini artırmak için onlara akran değerlendirmesi ve sınıf içi iletişim eğitimleri vermek ilgimi çeker.',
        'Hibrit eğitim modellerinde (Flipped Classroom) öğrencilerin çevrimiçi ve yüz yüze eğitim dengesini optimize eden tasarımlar yapmak isterim.',
        'Eğitim kurumlarındaki rehberlik ve psikolojik danışmanlık (PDR) servislerini koordine ederek öğrencilerin kariyer kaygılarını azaltmak isterim.',
      ],
    },
    {
      'pathCode': 'S-NGO',
      'pathTitle': 'Sivil Toplum ve Sosyal Gelişim',
      'pathDescription':
          'Sosyal sorumluluk, insan hakları savunuculuğu ve toplumsal projeler.',
      'questions': [
        'Dezavantajlı grupların (evsizler, mülteciler, yetimler) yaşam koşullarını iyileştirmek için sivil toplumda çalışmak isterim.',
        'Kadına yönelik şiddet veya çocuk işçiliği gibi toplumsal sorunları çözmek için farkındalık kampanyaları organize etmek ilgimi çeker.',
        'Doğal afet bölgelerindeki insanlara psikososyal destek sağlamak ve insani yardım lojistiğini organize etmek ilgimi çeker.',
        'Evsiz bireylerin topluma yeniden kazandırılması, barınma ve iş bulma süreçlerinin yasal takibini sosyal hizmet uzmanı olarak yönetmek isterim.',
        'Çevre koruma ve iklim adaleti için lobicilik faaliyetleri yürütmek, yasa yapıcı kurumlara raporlar sunmak bana göredir.',
        'Birleşmiş Milletler Sürdürülebilir Kalkınma Amaçları doğrultusunda açlıkla mücadele projelerinde küresel koordinatörlük yapmak isterim.',
        'Savaş mağduru mülteci çocukların entegrasyonu için oyun terapisi çadırları kurmak ve bu operasyonu sahada yönetmek isterim.',
        'Kırsal kesimdeki kadınların ekonomik özgürlüklerini kazanması için kooperatifleşme projeleri kurgulamak bana göredir.',
        'Temiz suya erişimi olmayan bölgelerde kuyu açılması projelerinin fon yönetimini ve bağışçı ilişkilerini yönetmek ilgimi çeker.',
        'Hayvan haklarını korumaya yönelik yasal reform çağrıları yapan ve barınak koşullarını denetleyen STK koalisyonları kurmak ilgimi çeker.',
      ],
    },
    {
      'pathCode': 'S-HR',
      'pathTitle': 'İK Yetenek Yönetimi ve Kurumsal Koçluk',
      'pathDescription':
          'Yetenek kazanımı, liderlik koçluğu, çalışan bağlılığı ve gelişim.',
      'questions': [
        'Şirket çalışanlarının kariyer hedeflerini belirlemelerine yardımcı olmak ve onlara bireysel liderlik koçluğu yapmak bana uygundur.',
        'Kurum içi çatışmaları çözmek ve departmanlar arasındaki iletişimi güçlendirecek takım çalışması etkinlikleri tasarlamak isterim.',
        'Şirketlerin işe alım mülakatlarında adayların sadece teknik becerilerini değil, kurumsal kültüre uyumunu ve duygusal zekasını ölçmek isterim.',
        'Çalışanların tükenmişlik (burnout) yaşamalarını engellemek için kurumsal esenlik (wellness) ve ruh sağlığı destek programları kurgulamak bana uygundur.',
        'Şirket liderlerinin çalışanlarına daha empatik yaklaşmasını sağlamak amacıyla kurumsal empati ve geri bildirim eğitimleri düzenlemek isterim.',
        'Performans değerlendirme süreçlerini tamamen şeffaf ve adil bir yapıya kavuşturarak çalışan memnuniyetini artıracak İK politikaları yazmak bana göredir.',
        'Şirket içi eğitim akademileri kurarak çalışanların sürekli öğrenmesini ve dijital dönüşüme ayak uydurmasını sağlamak bana uygundur.',
        'Şirketlerin "Yetenek Yönetimi" stratejilerini oluşturarak yüksek potansiyelli çalışanları (HiPo) keşfetmek ve geleceğe hazırlamak isterim.',
        'İşten ayrılma mülakatlarını (Exit Interview) analiz ederek şirketteki toksik yönetim alanlarını belirlemek ve çözüm önerileri sunmak isterim.',
        'Kurumsal çeşitlilik, eşitlik ve kapsayıcılık (DEI) programları tasarlayarak her kökenden çalışanın şirkette adil temsilini sağlamak isterim.',
      ],
    },
  ]);
}

void _addEnterprising(
  List<Map<String, dynamic>> dimensions,
  void Function(String, List<Map<String, dynamic>>) addDimension,
) {
  addDimension('enterprising', [
    {
      'pathCode': 'E-FOUNDER',
      'pathTitle': 'Teknoloji Girişimciliği ve Startup Kuruculuğu',
      'pathDescription':
          'Risk alma, ürün-pazar uyumu, yatırım süreçleri ve ölçeklenme.',
      'questions': [
        'Henüz keşfedilmemiş bir pazar açığı bulup, bu açığı kapatacak bir teknoloji girişimi (SaaS) kurarak risk almak isterim.',
        'Risk sermayesi (VC) yatırımcılarına sunum (pitching) yaparak şirketim için milyon dolarlık tohum yatırımlar almaktan keyif alırım.',
        'Minimum Viable Product (MVP) mantığıyla hızlıca bir ürün çıkarıp pazarın tepkisini ölçmek tam bana göredir.',
        'Girişimimin büyüme aşamasında (Series A/B) organizasyon şemasını kurmak ve hızlı büyümeyi (hypergrowth) yönetmek beni heyecanlandırır.',
        'Başarısız olmaktan korkmadan, yılda birkaç farklı iş modeli deneyerek pazarın nabzını tutmak tam bana uygundur.',
        'Girişimim için doğru kurucu ortakları (Co-founder) seçmek ve hisse paylaşım modellerini (vesting) adil şekilde kurgulamak ilgimi çeker.',
        'Bir mobil uygulama fikrinin pazar doğrulaması (validation) için iniş sayfaları (landing page) hazırlayıp ön talep toplamak ilgimi çeker.',
        'Startup\'ımı küresel bir teknoloji şirketine satma (Exit) süreçlerini ve şirket değerleme pazarlıklarını bizzat yürütmek isterim.',
        'Yapay zeka destekli donanım ürünleri üreten bir startup kurup, donanım tedarik zincirini ve prototip aşamalarını yönetmek bana uygundur.',
        'Girişimimin kârlılığa geçiş (break-even) noktasını hesaplamak ve finansal yakma hızını (burn rate) kontrol altında tutmak ilgimi çeker.',
      ],
    },
    {
      'pathCode': 'E-CONSULT',
      'pathTitle': 'Yönetim Danışmanlığı ve Kurumsal Strateji',
      'pathDescription':
          'Şirket kurtarma, büyüme analizi, birleşmeler ve satın almalar.',
      'questions': [
        'Finansal darboğazda olan dev bir holdingi analiz ederek, onu tekrar kârlı hale getirecek radikal küçülme ve büyüme raporları sunmak isterim.',
        'Büyük şirketlerin operasyonel süreçlerini inceleyerek verimsiz departmanları nasıl kapatacaklarını veya birleştireceklerini danışman olarak söylemek bana uygundur.',
        'Bir şirketin CEO\'suna geleceğe yönelik 5 yıllık dijital dönüşüm ve pazarda konumlanma yol haritasını sunmak isterim.',
        'Şirketlerin halka arz (IPO) süreçlerinde finansal yapılarını denetleyip pazar değerlerini artıracak stratejik adımları planlamak isterim.',
        'Küresel şirketlerin tedarik zinciri krizlerini çözmek için operasyonel risk analiz raporları hazırlamak isterim.',
        'Yönetim danışmanlığında McKinsey/BCG gibi firmaların analitik "vaka analizleri" (case study) metodolojileri ile kurumsal sorunları çözmek isterim.',
        'Bir otomotiv devinin elektrikli araç üretimine geçiş sürecinde organizasyonel değişim yönetimini (Change Management) koordine etmek isterim.',
        'Şirketlerin "Sıfır Karbon" emisyonu hedeflerine ulaşmaları için yeşil kurumsal stratejiler ve ESG kriterleri raporları hazırlamak ilgimi çeker.',
        'Aile şirketlerinin kurumsallaşması ve sonraki nesillere sancısız devredilmesi için "Aile Anayasası" danışmanlığı yapmak ilgimi çeker.',
        'Şirketlerin iş süreçlerini yapay zeka entegrasyonuyla otomatize ederek iş gücü maliyetlerini düşürecek stratejik çözümler sunmak isterim.',
      ],
    },
    {
      'pathCode': 'E-MKT',
      'pathTitle': 'Growth Marketing ve Global Satış Liderliği',
      'pathDescription':
          'Dijital pazarlama, küresel pazar analizi ve agresif satış kapatma.',
      'questions': [
        'Bir markanın dijital reklam harcamalarının geri dönüşünü (ROAS) optimize ederek web trafiğini ve satışlarını katlamak ilgimi çeker.',
        'Yabancı bir pazara girmek isteyen bir e-ticaret markasının global Google Ads ve Meta reklam stratejisini yönetmek isterim.',
        'B2B (şirketler arası) satış süreçlerinde, büyük bütçeli anlaşmaları kapatmak için satın alma direktörleriyle masaya oturup pazarlık yapmak isterim.',
        'Bir mobil oyunun indirme başına maliyetini (CPI) düşürürken, kullanıcı başına getirisini (LTV) artıracak büyüme (growth) hunileri kurmak isterim.',
        'Bir markanın rakip analizini yaparak, rakiplerin müşteri tabanını kendi markamıza çekecek gerilla pazarlama taktikleri kurgulamak isterim.',
        'Influencer iş birlikleri ve içerik ortaklıkları üzerinden markaların organik bilinirliğini ve satış hacmini yönetmek bana uygundur.',
        'Satış hunisinin (Sales Funnel) her aşamasındaki dönüşüm oranlarını (conversion rate) inceleyerek tıkanıklıkları veriyle çözmek isterim.',
        'Virall sosyal medya trendlerini yakından takip ederek bunları hızlıca markanın satış diline çevirecek kreatif satış kampanyaları tasarlamak isterim.',
        'Bir SaaS girişiminin aylık tekrarlayan gelirini (MRR) artırmak için abonelik fiyatlandırma modellerini A/B testleriyle denemek isterim.',
        'Global e-ihracat süreçlerinde, yerel gümrük vergilerini ve lojistik maliyetlerini hesaba katarak karlılık odaklı fiyatlandırma yapmak isterim.',
      ],
    },
    {
      'pathCode': 'E-LAW',
      'pathTitle': 'Kurumsal Hukuk ve Uluslararası Tahkim Avukatlığı',
      'pathDescription':
          'Ticari sözleşmeler, şirket hakları ve hukuki savunma stratejileri.',
      'questions': [
        'Büyük ölçekli şirket birleşmelerinde (M&A) tarafların haklarını koruyacak karmaşık uluslararası hisse devri sözleşmelerini hazırlamak isterim.',
        'Şirketler arasındaki patent ihlali davalarında, müvekkilimin fikri mülkiyet haklarını mahkemede agresif şekilde savunmak ilgimi çeker.',
        'Uluslararası ticari uyuşmazlıklarda, Londra veya Cenevre Tahkim Mahkemelerinde şirketi savunacak hukuk stratejileri geliştirmek bana uygundur.',
        'Şirket içi yolsuzlukları veya yasal usulsüzlükleri tespit etmek amacıyla derinlemesine kurumsal hukuk denetimleri (due diligence) yapmak ilgimi çeker.',
        'Rekabet hukuku (Anti-Trust) davalarında, tekelleşme suçlamasıyla karşı karşıya kalan küresel bir teknoloji devini savunmak bana göredir.',
        'Şirketlerin veri ihlali durumlarında (KVKK/GDPR kapsamında) karşılaşabilecekleri devasa tazminat risklerini önleyecek hukuki altyapıyı kurmak isterim.',
        'Uluslararası franchise (bayilik) sözleşmelerinde marka haklarını koruyacak ve telif ödemelerini garanti altına alacak yasal çerçeveyi hazırlamak bana göredir.',
        'Şirket hisselerinin çalışanlara teşvik olarak verilmesi (Stock Options) süreçlerinin hukuki prosedürlerini ve vergi boyutunu kurgulamak isterim.',
        'Çevre kirliliğine neden olan fabrikalara karşı açılan tazminat davalarında yerel halkı ve çevre derneklerini mahkemede temsil etmek bana uygundur.',
        'İflasın ertelenmesi veya şirket tasfiyesi süreçlerinde alacaklıların haklarını savunmak ve tasfiye masasını yasal olarak yönetmek bana uygundur.',
      ],
    },
  ]);
}

void _addConventional(
  List<Map<String, dynamic>> dimensions,
  void Function(String, List<Map<String, dynamic>>) addDimension,
) {
  addDimension('conventional', [
    {
      'pathCode': 'C-FIN',
      'pathTitle': 'Mali Müşavirlik, Bağımsız Denetim ve Finansal Kontrolörlük',
      'pathDescription':
          'Vergi yasaları, bilanço analizi, bütçe denetimi ve finansal raporlama.',
      'questions': [
        'Şirketlerin yıl sonu gelir tablosu, bilanço ve nakit akış tablolarını uluslararası finansal raporlama standartlarına (UFRS) göre denetlemek isterim.',
        'Şirketin vergi beyannamelerini hazırlamak ve yasal vergi avantajlarından maksimum düzeyde yararlanmasını sağlayacak mali planlamalar yapmak bana göredir.',
        'Bir yatırım projesinin bütçe gerçekleşme oranlarını (Varyans Analizi) aylık olarak takip edip sapmaları yönetime raporlamak isterim.',
        'Maliyet muhasebesi alanında çalışarak, üretilen her bir ürünün birim maliyetini kuruşu kuruşuna hesaplamak ve raporlamak isterim.',
        'Bağımsız dış denetçi olarak, şirketlerin finansal kayıtlarında hile, usulsüzlük veya kasıtlı hata olup olmadığını kanıtlarıyla ortaya çıkarmak isterim.',
        'Şirket içi transfer fiyatlandırması raporlarını hazırlayarak, ilişkili şirketler arasındaki ticaretin vergi kanunlarına uygunluğunu denetlemek isterim.',
        'Şirketin yıllık bütçe hedefleri ile gerçekleşen harcamalarını karşılaştırarak departmanların bütçe aşımlarını engellemek isterim.',
        'Şirketlerin satın alma süreçlerindeki fatura onay zincirlerini ve harcama yetki limitlerini kontrol eden kurumsal onay sistemlerini denetlemek isterim.',
        'İflas veya konkordato sürecindeki şirketlerin varlıklarını, borçlarını ve alacaklı listelerini yasal ve finansal olarak netleştirmek isterim.',
        'Şirket çalışanlarının bordro hesaplamalarını, sosyal güvenlik prim kesintilerini ve gelir vergisi stopaj işlemlerini hatasız yürütmek isterim.',
      ],
    },
    {
      'pathCode': 'C-DATA',
      'pathTitle': 'Veri Tabanı Mimarlığı ve Veri Güvenliği Denetçiliği',
      'pathDescription':
          'SQL, veri şemaları tasarımı, bilgi güvenliği standartları ve kurumsal veri yönetimi.',
      'questions': [
        'Milyonlarca satırdan oluşan veritabanlarının (PostgreSQL/Oracle) sorgu performansını optimize etmek ve veri indeksleme şemaları yazmak isterim.',
        'Şirket içindeki hassas verilere kimlerin erişebileceğini belirleyen rol tabanlı erişim kontrolü (RBAC) yetkilendirme yapılarını kurmak isterim.',
        'Veritabanlarında veri kaybını önlemek amacıyla otomatik yedekleme (backup) ve felaket kurtarma (disaster recovery) senaryoları tasarlamak ilgimi çeker.',
        'SQL sorguları yazarak karmaşık veritabanlarından hızlı ve tutarlı raporlar çekmek, veri tiplerini (data types) normalize etmek bana göredir.',
        'Büyük veri tabanlarının farklı sunucular üzerinde senkronize çalışmasını sağlayan replikasyon (replication) yapılarını kurgulamak ilgimi çeker.',
        'NoSQL veritabanları (MongoDB, Redis) tasarlayarak ilişkisel olmayan dinamik verilerin tutarlı şekilde saklanmasını koordine etmek ilgimi çeker.',
        'Kişisel verilerin korunması (KVKK/GDPR) kapsamında veri tabanlarında tutulan müşteri telefon ve T.C. kimlik numaralarını maskelemek/şifrelemek isterim.',
        'Veri tabanı sunucularının CPU, bellek ve disk kullanımı performans metriklerini sürekli izlemek (monitoring) ve olası çökmeleri önlemek bana göredir.',
        'Büyük ölçekli e-ticaret sitelerinin sepet ve ödeme veritabanlarındaki işlem (transaction) tutarlılığını (ACID kurallarını) denetlemek isterim.',
        'Kurumsal ERP sistemlerindeki mali modül entegrasyonlarının veri tutarlılığını ve sorgu performansını denetlemek isterim.',
      ],
    },
    {
      'pathCode': 'C-ARCHIVE',
      'pathTitle': 'Dijital Arşiv ve Bilgi-Belge Yönetim Uzmanlığı',
      'pathDescription':
          'Kütüphanecilik, dijital arşivleme, metadata indeksleme ve kurumsal hafıza sistemleri.',
      'questions': [
        'Tarihi belgeleri, el yazmalarını veya resmi devlet evraklarını dijital tarayıcılarla tarayıp metadata standartlarına göre arşivlemek ilgimi çeker.',
        'Bir üniversite kütüphanesinin tüm basılı ve dijital kaynaklarını Dewey Onlu Sınıflama Sistemi\'ne göre kataloglamak ve sistem kurmak bana uygundur.',
        'Şirketlerin yönetim kurulu kararlarını, resmi yazışmalarını ve yasal dökümanlarını dijital bir döküman yönetim sisteminde (DYS) arşivlemek isterim.',
        'Büyük tıp fakültesi arşivlerindeki hasta anamnez dosyalarının dijital ortama aktarılması ve ICD-10 kodlama standartlarıyla etiketlenmesini yönetmek isterim.',
        'Bir müzenin dijital envanter sistemini tasarlayarak tarihi eserlerin konum, dönem, malzeme ve kondisyon bilgilerini dijital karta işlemek isterim.',
        'Şirketlerin kurumsal hafızasını korumak amacıyla geçmişe yönelik fiziki yazışmaları tasnif etmek ve asitsiz koruyucu kutularda arşivlemek isterim.',
        'Yayıncılık sektöründe basılan tüm kitapların yasal telif, ISBN kayıt süreçlerini ve zorunlu arşiv kopyalarının resmi kurumlara teslimini yönetmek isterim.',
        'Hukuk bürolarındaki dava dosyalarının, mahkeme tutanaklarının ve delil klasörlerinin yasal saklama sürelerine uygun olarak arşiv takibini yapmak isterim.',
        'Ulusal kütüphanelerin nadir eserler dairesinde, yıpranmış kitapların restorasyon ve dijital ortama aktarım metadata planlarını hazırlamak ilgimi çeker.',
        'Dijital belge yönetiminde arama indekslerinin güncelliğini ve erişim loglarının denetimini yürütmek isterim.',
      ],
    },
    {
      'pathCode': 'C-QUAL',
      'pathTitle': 'Kalite Kontrol Mühendisliği ve Regülasyon Standartları Denetçiliği',
      'pathDescription':
          'ISO standartları, süreç denetimleri, kalite güvence ve mevzuat uyumluluğu (compliance).',
      'questions': [
        'Bir fabrikanın üretim süreçlerinin ISO 9001 Kalite Yönetim Sistemi standartlarına uygunluğunu yerinde denetlemek ve raporlamak isterim.',
        'İlaç veya gıda üretim tesislerinin hijyen ve sterilizasyon süreçlerinin Sağlık Bakanlığı regülasyonlarına uygunluğunu periyodik denetlemek isterim.',
        'Finansal kurumlarda para aklama veya dolandırıcılık şüphelerini tespit etmek için mevzuat uyumluluk (AML Compliance) denetimleri yapmak bana uygundur.',
        'Havacılık sektöründe parça üretim süreçlerinin uluslararası havacılık standartlarına (AS9100) uygunluğunu milimetrik testlerle denetlemek ilgimi çeker.',
        'Otomotiv fabrikasında montaj hattından çıkan her aracın boya kalınlığı, kapı aralığı ve sızdırmazlık testlerini kalite kontrol standartlarına göre yapmak bana uygundur.',
        'Kozmetik ürünlerin ambalaj etiketlerindeki içerik bilgilerinin Avrupa Birliği (EC) regülasyonlarına tam uygunluğunu kontrol etmek bana göredir.',
        'Çevre Yönetim Sistemi (ISO 14001) denetimleri kapsamında, fabrikaların karbon emisyonu ve kimyasal atık bertaraf kayıtlarını yasal olarak incelemek ilgimi çeker.',
        'Tekstil üretiminde kumaşların kopma, yırtılma ve renk haslığı testlerinin uluslararası laboratuvar standartlarına göre yapılmasını denetlemek isterim.',
        'İş sağlığı ve güvenliği (ISO 45001) kapsamında iş kazası risk analiz raporlarını incelemek ve fabrikadaki fiziksel önlemleri denetlemek bana uygundur.',
        'Üretim süreçlerinde kalite kontrol numunelerinin istatistiksel örnekleme standartlarına uygunluğunu denetlemek isterim.',
      ],
    },
  ]);
}
