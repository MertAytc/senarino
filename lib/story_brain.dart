import 'story.dart';

class StoryBrain {
  final List<Story> _storyData = [
    Story(
      choice1: 'Aldırma devam et aynı yoldan.',
      choice2: 'Farklı bir yoldan git.',
      storyText:
          'Sabah bir kalktın elini yüzünü yıkadın ve fırına doğru yola koyuldun ama normalde gittiğin yolda bir gariplik vardı. ',
    ), //0 1 2
    Story(
      storyText: "Fırına ulaştın ama kapısı kilitli açamıyorsun",
      choice1: 'Kapıyı zorla',
      choice2: 'İnsanlar sana bakıyor hırsız olduğunu düşünebilirler',
    ), // 1 3 4
    Story(
      storyText:
          "Yolu uzakttık üstüne birde köpek kovaladı sanki ısırdı gibide yerler hep kan olmuş",
      choice1: 'Hastaneye git',
      choice2: 'Köpeği yakala',
    ), // 2 5 6
    Story(
      storyText: 'Sorun sendeymiş fırındaki herkese rezil oldun .',
      choice1: 'Bir simit iki haşhalı poğaça al çık. ',
      choice2: 'Bu rezillikten sonra devam etme dışarı çık',
    ), //3 7 8
    Story(
      storyText: 'Kapı açılabiliyormuş kral ama rezil olduk karnımız da aç',
      choice1: 'Bir simit iki haşhalı poğaça al çık .',
      choice2: 'Bu rezillikten sonra devam etme ',
    ), // 4 7 8
    Story(
      storyText: 'Hastane yolundayız gidiyoruz bakalım kuduz olmasak iyi',
      choice1: 'Hastaneye gir',
      choice2: 'ne olacak köpek ısırığında bir eczaneye git',
    ), //5 9 10
    Story(
      storyText: 'Köpeği yakaldık da ne oldu sanki bu bizi ısırmamış gibi',
      choice1: 'Köpeği bırak hastaneye git',
      choice2: 'Şu kanayan yaraya dikkatlice bak',
    ), // 6 9 11
    Story(
      storyText:
          'Poğaça ile karnımızı doyurduk eve dönelim ama yerde kan var bizde akıyor gibi sanki ',
      choice1: 'Hastaneye git',
      choice2: 'Şu kanayan yaraya bak',
    ), // 7 9 11
    Story(
      storyText: 'Açlıktan öldün kral',
      choice1: "Yeniden Başla",
      choice2: "",
    ), // 8 end end
    Story(
      storyText:
          'Hastaneye girdik bize iki aşı vurup bir serum takıp bizi salladılar oradan kanama devam ediyor hala',
      choice1: 'Şu kanayan yaraya bak',
      choice2: 'Eve dön',
    ), //9 11 12
    Story(
      storyText:
          'Sana iki seçenek sundular mavi ve kırmız hap hangisini alıyorsun',
      choice1: 'Kırmızı hap',
      choice2: 'Mavi hap',
    ), //10 13 14
    Story(
      storyText:
          'Yaranın içinde sanki bir iz var yani birşey işaret ediyor ve sana tanıdık gelen bir işaret gibi',
      choice1: 'Eve dön ve araştırmaya başla ',
      choice2: 'Ne uğraşacaksın yat dinlen',
    ), //11 15 16
    Story(
      storyText: 'Çok fazla kan kaybettin o yüzden yolun sonu ...',
      choice1: 'Yeniden Başla',
      choice2: '',
    ), //12 end end
    Story(
      storyText: "Kırmızı hapı aldın ve gerçekliğe uyandın",
      choice1: "Yeniden Başla",
      choice2: "",
    ), //13 final 1
    Story(
      storyText:
          "mavi hapı aldın ve bu matrixin içinde takılıyorsun gerçek olan tek bir şey yok ama burada en azından illüzyon olan bir mutluluğu tadıyorsun . ",
      choice1: "Yeniden Başla",
      choice2: "",
    ), //14 final 2
    Story(
      storyText:
          "Araştırdın aile fotoğraflarında buna benzer küçük detaylar buldun ama bu iz bulunan tanıdıkların yaşamıyor. ",
      choice1: "Ulaşabildiğin sorabileceğin birilerine sor",
      choice2:
          "Bu ize sahip olanların yaşamıyor olmaması sana garip geldi bu durumu araştırmayı bırak",
    ), //15 17 16
    Story(
      storyText: 'Çok fazla kan kaybediyorsun',
      choice1: 'Eczaneye git',
      choice2: 'Yatınca geçer diyorsun',
    ), // 16 10 12
    Story(
      storyText:
          'Senin seçilmiş kişi olduğunu anladılar ve seni ziyarete gelecekler',
      choice1: 'Onları beklerken çay demle',
      choice2: 'Sanki bu bir tuzakmış gibi geliyor şehiri terket',
    ), // 17 18 19
    Story(
      storyText: 'Geldiler ellerinde silah var seni kıskıvrak yakaladılar',
      choice1: 'Savaş',
      choice2: 'Teslim ol',
    ), //18 21 20
    Story(
      storyText: 'Şehiri terk ettik çok iyiyiz ama kanama devam ediyor',
      choice1: 'Eczaneye gir',
      choice2: 'Bir otel bulup orada kalalım',
    ), // 19 10 22
    Story(
      storyText: 'Teslim oldun sana iki seçenek sundular kırmızı ve mavi hap',
      choice1: 'Kırmızı hap',
      choice2: 'Mavi hap',
    ), //20 13 14
    Story(
      storyText: 'Savaştın ama kazanamadın bu uğurda hayatını kaybettin',
      choice1: "Bitirdin , Yeniden Başla",
      choice2: "",
    ), //21 end end
    Story(
      storyText:
          "Keyfimiz gıcır ama kanama devam ediyor bir ağrı giriyor vücuduna sanki herşey sona eriyor bir sonun başlangıçı varmış onu seziyorsun ....",
      choice1: "Kaybettin ,Yeniden Başla",
      choice2: "",
    ), // 22 end end
  ];
  final Map<int, Map<int, int>> _storyRoutes = {
    0: {1: 1, 2: 2},
    1: {1: 3, 2: 4},
    2: {1: 5, 2: 6},
    3: {1: 7, 2: 8},
    4: {1: 7, 2: 8},
    5: {1: 9, 2: 10},
    6: {1: 9, 2: 11},
    7: {1: 9, 2: 11},
    8: {1: 0},
    9: {1: 11, 2: 12},
    10: {1: 13, 2: 14},
    11: {1: 15, 2: 16},
    12: {1: 0},
    13: {1: 0},
    14: {1: 0},
    15: {1: 17, 2: 16},
    16: {1: 10, 2: 12},
    17: {1: 18, 2: 19},
    18: {1: 21, 2: 20},
    19: {1: 10, 2: 22},
    20: {1: 13, 2: 14},
    21: {1: 0},
    22: {1: 0},
  };

  int _currentStoryIndex = 0;
  void nextStory(int choiceNumber) {
    if (_storyRoutes.containsKey(_currentStoryIndex)) {
      final choices = _storyRoutes[_currentStoryIndex];
      if (choices!.containsKey(choiceNumber)) {
        _currentStoryIndex = choices[choiceNumber]!;
      }
    }
  }

  String getStoryText() {
    return _storyData[_currentStoryIndex].storyText;
  }

  String getChoice1() {
    return _storyData[_currentStoryIndex].choice1;
  }

  String getChoice2() {
    return _storyData[_currentStoryIndex].choice2;
  }

  restart() {
    _currentStoryIndex = 0;
  }

  buttonShouldBeVisible() {
    if ([8, 12, 13, 14, 21, 22].contains(_currentStoryIndex)) {
      return false;
    } else {
      return true;
    }
  }
}
