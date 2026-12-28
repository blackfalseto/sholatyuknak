/// Al-Qur'an: 30 juz ringkas untuk anak-anak (subset terpilih).
///
/// Setiap surat memuat: nama (Arab + Latin), jumlah ayat, tempat diturunkan,
/// daftar ayat yang dipilih (teks Arab + latin + terjemahan Kemenag ringkas),
/// dan "cerita untuk anak" berisi pelajaran yang bisa diambil.
///
/// Catatan: ini bukan mushaf lengkap 6236 ayat. Isinya kurasi ayat-ayat
/// pendek yang sering dibaca anak (Juz 30 + surat-surat pendek favorit),
/// supaya ringan, cepat dibuka, dan tidak butuh font/teks besar.
class QuranSurah {
  final int number;
  final String name;
  final String arabicName;
  final int ayahCount;
  final String revelation; // 'Makkiyah' / 'Madaniyah'
  final String meaning;
  final String story; // cerita singkat untuk anak
  final List<QuranAyah> ayahs;

  const QuranSurah({
    required this.number,
    required this.name,
    required this.arabicName,
    required this.ayahCount,
    required this.revelation,
    required this.meaning,
    required this.story,
    required this.ayahs,
  });
}

class QuranAyah {
  final int number;
  final String arabic;
  final String latin;
  final String translation;

  const QuranAyah({
    required this.number,
    required this.arabic,
    required this.latin,
    required this.translation,
  });
}

const List<QuranSurah> kQuranSurahs = [
  QuranSurah(
    number: 1,
    name: 'Al-Fatihah',
    arabicName: 'الفاتحة',
    ayahCount: 7,
    revelation: 'Makkiyah',
    meaning: 'Pembuka',
    story:
        'Al-Fatihah adalah surat pembuka Al-Qur\'an. Setiap kali kita sholat, '
        'kita membacanya. Isinya pujian untuk Allah dan doa minta ditunjuki '
        'jalan yang lurus.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
        latin: 'Bismillāhir-raḥmānir-raḥīm',
        translation: 'Dengan nama Allah Yang Maha Pengasih, Maha Penyayang.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
        latin: 'Alḥamdu lillāhi rabbil-\'ālamīn',
        translation: 'Segala puji bagi Allah, Tuhan seluruh alam.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'الرَّحْمَٰنِ الرَّحِيمِ',
        latin: 'Ar-raḥmānir-raḥīm',
        translation: 'Yang Maha Pengasih, Maha Penyayang.',
      ),
      QuranAyah(
        number: 4,
        arabic: 'مَٰلِكِ يَوْمِ الدِّينِ',
        latin: 'Māliki yaumid-dīn',
        translation: 'Pemilik hari pembalasan.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
        latin: 'Iyyāka na\'budu wa iyyāka nasta\'īn',
        translation: 'Hanya kepada Engkaulah kami menyembah dan hanya kepada '
            'Engkaulah kami mohon pertolongan.',
      ),
      QuranAyah(
        number: 6,
        arabic: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
        latin: 'Ihdinaṣ-ṣirāṭal-mustaqīm',
        translation: 'Tunjukilah kami jalan yang lurus.',
      ),
      QuranAyah(
        number: 7,
        arabic: 'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَ الضَّالِّينَ',
        latin: 'Ṣirāṭal-ladzīna an\'amta \'alaihim gairil-maghḍūbi \'alaihim wa laḍ-ḍāllīn',
        translation: '(yaitu) jalan orang-orang yang telah Engkau beri nikmat; '
            'bukan (jalan) mereka yang dimurkai, dan bukan (pula jalan) '
            'orang-orang yang sesat.',
      ),
    ],
  ),
  QuranSurah(
    number: 36,
    name: 'Yasin',
    arabicName: 'يس',
    ayahCount: 83,
    revelation: 'Makkiyah',
    meaning: 'Yasin',
    story:
        'Surat Yasin sering disebut "hati Al-Qur\'an". Isinya mengajak kita '
        'melihat keajaiban Allah: matahari dan bulan yang berjalan teratur, '
        'tanah yang hidup kembali setelah hujan, dan kapal yang berlayar. '
        'Semua itu tanda Allah Maha Kuasa.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'يس',
        latin: 'Yāsīn',
        translation: 'Yaa-Siin.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'وَالْقُرْآنِ الْحَكِيمِ',
        latin: 'Wal-qur\'ānil-ḥakīm',
        translation: 'Demi Al-Qur\'an yang penuh hikmah.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'إِنَّكَ لَمِنَ الْمُرْسَلِينَ',
        latin: 'Innaka laminal-mursalīn',
        translation: 'Sesungguhnya kamu (Muhammad) benar-benar termasuk '
            'para rasul.',
      ),
      QuranAyah(
        number: 4,
        arabic: 'عَلَىٰ صِرَاطٍ مُسْتَقِيمٍ',
        latin: '\'Alā ṣirāṭim-mustaqīm',
        translation: '(di atas) jalan yang lurus.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'تَنزِيلَ الْعَزِيزِ الرَّحِيمِ',
        latin: 'Tanzīlal-\'azīzir-raḥīm',
        translation: 'Turunan dari (Allah) Yang Maha Perkasa lagi Maha '
            'Penyayang.',
      ),
      QuranAyah(
        number: 9,
        arabic: 'وَجَعَلْنَا مِنْ بَيْنِ أَيْدِهِمْ سَدًّا وَمِنْ خَلْفِهِمْ سَدًّا فَأَغْشَيْنَاهُمْ فَهُمْ لَا يُبْصِرُونَ',
        latin: 'Wa ja\'alnā min baina aidihim saddan wa min khalfihim saddan '
            'fa aghsaināhum fahum lā yubṣirūn',
        translation: 'Dan Kami jadikan dinding di depan mereka dan dinding di '
            'belakang mereka, lalu Kami tutupi (mata) mereka sehingga mereka '
            'tidak dapat melihat.',
      ),
      QuranAyah(
        number: 33,
        arabic: 'وَآيَةٌ لَهُمُ الْأَرْضُ الْمَيْتَةُ أَحْيَيْنَاهَا وَأَخْرَجْنَا مِنْهَا حَبًّا فَمِنْهُ يَأْكُلُونَ',
        latin: 'Wa āyatul-lahumul-arḍul-maitatu aḥyaināhā wa akhrajnā minhā '
            'ḥabban faminhā ya\'kulūn',
        translation: 'Dan suatu tanda (kebesaran) bagi mereka adalah bumi '
            'yang mati; Kami hidupkan dan Kami keluarkan darinya biji-bijian, '
            'lalu mereka memakannya.',
      ),
      QuranAyah(
        number: 37,
        arabic: 'وَآيَةٌ لَهُمُ اللَّيْلُ نَسْلَخُ مِنْهُ النَّهَارَ فَإِذَا هُمْ مُظْلِمُونَ',
        latin: 'Wa āyatul-lahumul-lailu naslakhu minhun-nahāra fa idzā hum '
            'muẓlimūn',
        translation: 'Dan tanda bagi mereka adalah malam; Kami tanggalkan '
            'dari padanya siang, maka tiba-tiba mereka dalam kegelapan.',
      ),
      QuranAyah(
        number: 40,
        arabic: 'لَا الشَّمْسُ يَنْبَغِي لَهَا أَنْ تُدْرِكَ الْقَمَرَ وَلَا اللَّيْلُ سَابِقُ النَّهَارِ وَكُلٌّ فَيْ فَلَكٍ يَسْبَحُونَ',
        latin: 'Lasy-syamsu yambahī lahā an tudrikal-qamara wa lallailu '
            'sābinun-nahāra wa kullun fī falakiny-yasbahūn',
        translation: 'Tidaklah pantas matahari mencapai bulan, dan malam '
            'tidak dapat mendahului siang. Masing-masing beredar pada garis '
            'edarnya.',
      ),
      QuranAyah(
        number: 82,
        arabic: 'إِنَّمَا أَمْرُهُ إِذَا أَرَادَ شَيْئًا أَنْ يَقُولَ لَهُ كُنْ فَيَكُونُ',
        latin: 'Innamā amruhu idzā arāda syai\'an an yaqūla lahu kun fayakūn',
        translation: 'Sesungguhnya perkata-Nya bila Dia menghendaki sesuatu '
            'hanyalah berkata padanya, "Jadilah!", maka jadilah.',
      ),
    ],
  ),
  QuranSurah(
    number: 55,
    name: 'Ar-Rahman',
    arabicName: 'الرحمن',
    ayahCount: 78,
    revelation: 'Madaniyah',
    meaning: 'Yang Maha Pengasih',
    story:
        'Ar-Rahman menunjukkan beranikanya nikmat Allah: matahari, bulan, '
        'buah-buahan, dan warna yang berbeda-beda. Di surat ini ada ayat '
        'yang diulang 31 kali: "Maka nikmat Tuhanmu yang mana yang kamu '
        'dustakan?" Ajakan untuk selalu bersyukur.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'الرَّحْمَٰنُ',
        latin: 'Ar-raḥmān',
        translation: 'Yang Maha Pengasih.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'عَلَّمَ الْقُرْآنَ',
        latin: '\'Allamal-qur\'ān',
        translation: 'Mengajarkan Al-Qur\'an.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'خَلَقَ الْإِنْسَانَ',
        latin: 'Khalaqal-insān',
        translation: 'Menciptakan manusia.',
      ),
      QuranAyah(
        number: 4,
        arabic: 'عَلَّمَهُ الْبَيَانَ',
        latin: '\'Allamal-bayān',
        translation: 'Mengajarkannya menjelaskan.',
      ),
      QuranAyah(
        number: 13,
        arabic: 'فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ',
        latin: 'Fabi ayyi ālā\'i rabbikumā tukadzdzibāni',
        translation: 'Maka nikmat Tuhanmu yang mana yang kamu dustakan?',
      ),
      QuranAyah(
        number: 19,
        arabic: 'مَرَجَ الْبَحْرَيْنِ يَلْتَقِيَانِ',
        latin: 'Marajal-baḥraini yaltaqiyān',
        translation: 'Dia membiarkan dua laut bertemu.',
      ),
      QuranAyah(
        number: 21,
        arabic: 'فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ',
        latin: 'Fabi ayyi ālā\'i rabbikumā tukadzdzibāni',
        translation: 'Maka nikmat Tuhanmu yang mana yang kamu dustakan?',
      ),
    ],
  ),
  QuranSurah(
    number: 67,
    name: 'Al-Mulk',
    arabicName: 'الملك',
    ayahCount: 30,
    revelation: 'Makkiyah',
    meaning: 'Kerajaan',
    story:
        'Al-Mulk biasa dibaca sebelum tidur. Isinya tentang kerajaan Allah '
        'di langit dan bumi, dan betapa Allah menciptakan matahari sebagai '
        'pelita yang terang. Orang yang membacanya setiap malam akan '
        'dijaga dari siksa kubur.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'تَبَارَكَ الَّذِي بِيَدِهِ الْمُلْكُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
        latin: 'Tabārakal-ladzī biyadil-mulku wa huwa \'alā kulli syai\'in qadīr',
        translation: 'Mahasuci Allah yang di tangan-Nya kerajaan (semesta), '
            'dan Dia Maha Kuasa atas segala sesuatu.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا وَهُوَ الْعَزِيزُ الْغَفُورُ',
        latin: 'Alladzī khawalqal-mauta wal-ḥayāta liyabluwakum ayyukum '
            'aḥsanu \'amalāw wa huwal-\'azīzul-ghafūr',
        translation: 'Yang menciptakan mati dan hidup, untuk menguji kamu '
            'siapa di antara kamu yang paling baik amalnya. Dia Maha Perkasa '
            'lagi Maha Pengampun.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'وَلَقَدْ زَيَّنَّا السَّمَاءَ الدُّنْيَا بِمَصَابِيحَ وَجَعَلْنَاهَا رُجُومًا لِلشَّيَاطِينِ وَأَعْتَدْنَا لَهُمْ عَذَابَ السَّعِيرِ',
        latin: 'Wa laqad zayyannas-samā\'ad-dunyā bi maṣābīḥa wa ja\'alnāhā '
            'rujūmān lisy-syayāṭīni wa a\'tadnā lahum \'adzābas-sa\'īr',
        translation: 'Dan sungguh Kami telah menghiasi langit yang dekat '
            'dengan bintang-bintang, dan Kami jadikan bintang-bintang itu '
            'penyalak bagi setan dan Kami sediakan bagi mereka azab neraka '
            'yang menyala-nyala.',
      ),
      QuranAyah(
        number: 12,
        arabic: 'إِنَّ الَّذِينَ يَخْشَوْنَ رَبَّهُمْ بِالْغَيْبِ لَهُمْ مَغْفِرَةٌ وَأَجْرٌ كَبِيرٌ',
        latin: 'Innal-ladzīna yaksyaua rabbahum bil-gaibi lahum magfiratun '
            'wa ajrun kabīr',
        translation: 'Sesungguhnya orang-orang yang takut kepada Tuhannya '
            'meski tidak dilihat, bagi mereka ampunan dan pahala yang besar.',
      ),
    ],
  ),
  QuranSurah(
    number: 78,
    name: 'An-Naba',
    arabicName: 'النبا',
    ayahCount: 40,
    revelation: 'Makkiyah',
    meaning: 'Berita Besar',
    story:
        'An-Naba adalah surat pertama Juz 30. "Berita besar" itu adalah hari '
        'kebangkitan, saat semua manusia dibangkitkan lagi. Surat ini '
        'mengingatkan kita bahwa bumi dibuat sebagai tempat tidur dan '
        'gunung sebagai patok, semua disiapkan dengan rapi oleh Allah.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'عَمَّ يَتَسَاءَلُونَ',
        latin: '\'Amma yatasā\'alūn',
        translation: 'Tentang apa yang mereka bertanya-tanya?',
      ),
      QuranAyah(
        number: 2,
        arabic: 'عَنِ النَّبَإِ الْعَظِيمِ',
        latin: '\'Anin-naba\'il-\''aẓīm',
        translation: 'Tentang berita yang besar.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'أَلَمْ نَجْعَلِ الْأَرْضَ مِهَادًا',
        latin: 'Alam naj\'il-arḍa mihādā',
        translation: 'Bukankah Kami telah menjadikan bumi sebagai hamparan?',
      ),
      QuranAyah(
        number: 6,
        arabic: 'وَالْجِبَالَ أَوْتَادًا',
        latin: 'Wal-jibāla autādā',
        translation: 'Dan gunung-gunung sebagai pasak?',
      ),
      QuranAyah(
        number: 11,
        arabic: 'وَجَعَلَ النَّهَارَ مَعَاشًا',
        latin: 'Wa ja\'alnā-nahāra ma\'āsyā',
        translation: 'Dan Kami jadikan siang untuk mencari nafkah.',
      ),
      QuranAyah(
        number: 31,
        arabic: 'إِنَّ لِلْمُتَّقِينَ مَفَازًا',
        latin: 'Innal-lil-muttaqīna mafāzā',
        translation: 'Sesungguhnya bagi orang-orang bertakwa ada keberhasilan.',
      ),
    ],
  ),
  QuranSurah(
    number: 87,
    name: 'Al-A\'la',
    arabicName: 'الأعلى',
    ayahCount: 19,
    revelation: 'Makkiyah',
    meaning: 'Yang Paling Tinggi',
    story:
        'Al-A\'la mengajak kita memuji Allah, Tuhan Yang Paling Tinggi, yang '
        'menciptakan segala sesuatu dan menentukan takdirnya. Rasulullah '
        'suka membaca surat ini di sholat Jumat dan sholat sunnah.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
        latin: 'Sabbisma rabbikal-a\'lā',
        translation: 'Sucikanlah nama Tuhanmu Yang Paling Tinggi.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'الَّذِي خَلَقَ فَسَوَّى',
        latin: 'Alladzī khalaqa fasawwā',
        translation: 'Yang menciptakan lalu menyempurnakan.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'وَالَّذِي قَدَّرَ فَهَدَى',
        latin: 'Wal-ladzī qaddara fahadā',
        translation: 'Dan yang menentukan takdir lalu memberi petunjuk.',
      ),
      QuranAyah(
        number: 14,
        arabic: 'قَدْ أَفْلَحَ مَنْ تَزَكَّى',
        latin: 'Qad aflaḥā man tazzakkā',
        translation: 'Sungguh beruntung orang yang menyucikan dirinya.',
      ),
    ],
  ),
  QuranSurah(
    number: 93,
    name: 'Ad-Duha',
    arabicName: 'الضحى',
    ayahCount: 11,
    revelation: 'Makkiyah',
    meaning: 'Waktu Duha',
    story:
        'Saat Rasulullah berasa sedang tidak diperhatikan Allah, turunlah '
        'surat ini: "Demi waktu duha, dan malam ketika sunyi. Tuhanmu '
        'tidak meninggalkanmu dan tidak membencimu." Pesan manisnya: '
        'Allah selalu sayang kita, dan yang baik untuk kita pasti datang.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'وَالضُّحَى',
        latin: 'Waḍ-ḍuḥā',
        translation: 'Demi waktu duha (ketika matahari naik).',
      ),
      QuranAyah(
        number: 2,
        arabic: 'وَاللَّيْلِ إِذَا سَجَى',
        latin: 'Wal-laili idzā sajā',
        translation: 'Dan malam ketika sunyi.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'مَا وَدَّعَكَ رَبُّكَ وَمَا قَلَى',
        latin: 'Mā wadda\'aka rabbuka wa mā qalā',
        translation: 'Tuhanmu tidak meninggalkanmu dan tidak (pula) '
            'membencimu.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'وَلَسَوْفَ يُعْطِيكَ رَبُّكَ فَتَرْضَى',
        latin: 'Wa la saufa yu\'ṭīka rabbaka fatarḍā',
        translation: 'Dan Tuhanmu akan memberikan kepadamu, nanti kamu '
            'akan puasa.',
      ),
      QuranAyah(
        number: 8,
        arabic: 'وَوَجَدَكَ عَائِلًا فَأَغْنَى',
        latin: 'Wa wajadaka \'ā\'ilan fa aghnā',
        translation: 'Dan Dia mendapatimu sebagai orang yang kekurangan, '
            'lalu Dia memberikan kecukupan.',
      ),
    ],
  ),
  QuranSurah(
    number: 94,
    name: 'Asy-Syarh',
    arabicName: 'الشرح',
    ayahCount: 8,
    revelation: 'Makkiyah',
    meaning: 'Melapangkan',
    story:
        'Asy-Syarh berisi penghiburan untuk Rasulullah: "Sesungguhnya '
        'bersama kesulitan ada kemudahan." Kata itu diulang dua kali! '
        'Artinya: setiap ada masalah, pasti ada jalan keluarnya. '
        'Kerjakan yang baik setelah selesai beribadah, dan hanya kepada '
        'Tuhanmu kita berharap.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'أَلَمْ نَشْرَحْ لَكَ صَدْرَكَ',
        latin: 'Alam nasyraḥ laka ṣadrak',
        translation: 'Bukankah Kami telah melapangkan dadamu?',
      ),
      QuranAyah(
        number: 5,
        arabic: 'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا',
        latin: 'Fa inna ma\'al-\'usri yusrā',
        translation: 'Karena sesungguhnya bersama kesulitan ada kemudahan.',
      ),
      QuranAyah(
        number: 6,
        arabic: 'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
        latin: 'Inna ma\'al-\'usri yusrā',
        translation: 'Sesungguhnya bersama kesulitan ada kemudahan.',
      ),
      QuranAyah(
        number: 7,
        arabic: 'فَإِذَا فَرَغْتَ فَانْصَبْ',
        latin: 'Fa idzā faraghta fansab',
        translation: 'Maka apabila engkau telah selesai (dari suatu urusan), '
            'tetaplah bekerja keras (untuk urusan yang lain).',
      ),
      QuranAyah(
        number: 8,
        arabic: 'وَإِلَىٰ رَبِّكَ فَارْغَب',
        latin: 'Wa ilā rabbika far\'rab',
        translation: 'Dan hanya kepada Tuhanmulah engkau berharap.',
      ),
    ],
  ),
  QuranSurah(
    number: 97,
    name: 'Al-Qadr',
    arabicName: 'القدر',
    ayahCount: 5,
    revelation: 'Makkiyah',
    meaning: 'Kemuliaan',
    story:
        'Al-Qadr diturunkan tentang Lailatul Qadr, malam kemuliaan di bulan '
        'Ramadan. Ibadah di malam itu lebih baik daripada 1000 bulan '
        '(sekitar 83 tahun!). Malaikat turun ke bumi, dan damai sampai '
        'terbit fajar.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'إِنَّا أَنْزَلْنَاهُ فِي لَيْلَةِ الْقَدْرِ',
        latin: 'Innā anzalnāhu fī lailatil-qadr',
        translation: 'Sesungguhnya Kami telah menurunkannya (Al-Qur\'an) '
            'pada malam kemuliaan.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'وَمَا أَدْرَاكَ مَا لَيْلَةُ الْقَدْرِ',
        latin: 'Wa mā adrāka mā lailatul-qadr',
        translation: 'Dan tahukah kamu apakah malam kemuliaan itu?',
      ),
      QuranAyah(
        number: 3,
        arabic: 'لَيْلَةُ الْقَدْرِ خَيْرٌ مِنْ أَلْفِ شَهْرٍ',
        latin: 'Lailatul-qadri khairun min alfi syahr',
        translation: 'Malam kemuliaan itu lebih baik daripada seribu bulan.',
      ),
      QuranAyah(
        number: 4,
        arabic: 'تَنَزَّلُ الْمَلَائِكَةُ وَالرُّوحُ فِيهَا بِإِذْنِ رَبِّهِمْ مِنْ كُلِّ أَمْرٍ',
        latin: 'Tanazzalul-malā\'atu war-rūḥu fīhā bi idzni rabbihim min '
            'kulli amr',
        translation: 'Pada malam itu turun para malaikat dan Jibril dengan '
            'izin Tuhannya untuk mengatur segala urusan.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'سَلَامٌ هِيَ حَتَّىٰ مَطْلَعِ الْفَجْرِ',
        latin: 'Salāmun hiya matla\'il-fajr',
        translation: 'Sejahteralah (malam itu) sampai terbit fajar.',
      ),
    ],
  ),
  QuranSurah(
    number: 99,
    name: 'Az-Zalzalah',
    arabicName: 'الزلزلة',
    ayahCount: 8,
    revelation: 'Madaniyah',
    meaning: 'Keguncangan',
    story:
        'Az-Zalzalah menggambarkan hari kiamat: bumi diguncang hebat dan '
        'mengeluarkan bebannya. Setiap orang melihat amal sebesar zarrah '
        '(sedikit pun) akan mendapatkan balasannya. Pesan untuk anak: '
        'amal kecil pun berarti, baik atau buruk.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'إِذَا زُلْزِلَتِ الْأَرْضُ زِلْزَالَهَا',
        latin: 'Idzā zulzilatil-arḍu zilzālahā',
        translation: 'Apabila bumi diguncang dengan guncangan (yang hebat).',
      ),
      QuranAyah(
        number: 7,
        arabic: 'فَمَنْ يَعْمَلْ مِثْقَالَ ذَرَّةٍ خَيْرًا يَرَهُ',
        latin: 'Famai ya\'mal mitsqāla dzarratin khairai yarah',
        translation: 'Maka barangsiapa mengerjakan amal sebesar zarrah '
            'yang baik, niscaya dia akan melihat (balasannya).',
      ),
      QuranAyah(
        number: 8,
        arabic: 'وَمَنْ يَعْمَلْ مِثْقَالَ ذَرَّةٍ شَرًّا يَرَهُ',
        latin: 'Wa mai ya\'mal mitsqāla dzarratin syarran yarah',
        translation: 'Dan barangsiapa mengerjakan amal sebesar zarrah '
            'yang jahat, niscaya dia akan melihat (balasannya).',
      ),
    ],
  ),
  QuranSurah(
    number: 100,
    name: 'Al-Adiyat',
    arabicName: 'العاديات',
    ayahCount: 11,
    revelation: 'Makkiyah',
    meaning: 'Kuda Perang',
    story:
        'Al-Adiyat dimulai dengan sumpah tentang kuda perang yang '
        'berlari kencang. Manusia sangat sayang harta, tapi di akhir '
        'surat Allah mengingatkan: semua yang ada di kubur akan '
        'dikeluarkan dan semua yang ada di hati akan diketahui.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'وَالْعَادِيَاتِ ضَبْحًا',
        latin: 'Wal-\'ādiyāti ḍabḥā',
        translation: 'Demi kuda perang yang berlari kencang dengan '
            'terengah-engah.',
      ),
      QuranAyah(
        number: 6,
        arabic: 'إِنَّ الْإِنْسَانَ لِرَبِّهِ لَكَنُودٌ',
        latin: 'Innal-insāna lirabbihi la kanūd',
        translation: 'Sesungguhnya manusia kepada Tuhannya sangat tidak '
            'pantas (mengingkari nikmat-Nya).',
      ),
    ],
  ),
  QuranSurah(
    number: 102,
    name: 'At-Takasur',
    arabicName: 'التكاثر',
    ayahCount: 8,
    revelation: 'Makkiyah',
    meaning: 'Bermegah-megahan',
    story:
        'At-Takasur mengingatkan: mencari banyak harta dan terus '
        'bermegah-megahan itu membuat kita lupa. Sebenarnya kita akan '
        'tahu nanti (di akhirat), dan akan ditanya tentang kenikmatan.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'أَلْهَاكُمُ التَّكَاثُرُ',
        latin: 'Alhākumut-takātsur',
        translation: 'Bermegah-megahan telah melalaikan kamu.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'حَتَّىٰ زُرْتُمُ الْمَقَابِرَ',
        latin: 'Ḥattā zurtumul-maqābir',
        translation: 'Sampai kamu masuk ke dalam kubur.',
      ),
      QuranAyah(
        number: 8,
        arabic: 'ثُمَّ لَتُسْأَلُنَّ يَوْمَئِذٍ عَنِ النَّعِيمِ',
        latin: 'Tsumma la tus\'alunna yauma\'idzin \'anin-na\'īm',
        translation: 'Kemudian kamu pasti ditanya pada hari itu tentang '
            'kenikmatan.',
      ),
    ],
  ),
  QuranSurah(
    number: 103,
    name: 'Al-Asr',
    arabicName: 'العصر',
    ayahCount: 3,
    revelation: 'Makkiyah',
    meaning: 'Masa',
    story:
        'Al-Asr sangat pendek tapi padat: manusia merugi kecuali yang '
        'beriman, mengerjakan kebaikan, saling menasihati untuk kebenaran, '
        'dan saling menasihati untuk kesabaran. Empat resep hidup sukses!',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'وَالْعَصْرِ',
        latin: 'Wal-\'aṣr',
        translation: 'Demi masa.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ',
        latin: 'Innal-insāna lafī khusr',
        translation: 'Sesungguhnya manusia benar-benar dalam kerugian.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ',
        latin: 'Illal-ladzīna āmanū wa \'amiluṣ-ṣāliḥāti wa tawāsau '
            'bil-ḥaqqi wa tawāṣau biṣ-ṣabr',
        translation: 'Kecuali orang-orang yang beriman dan mengerjakan '
            'kebajikan serta saling menasihati untuk kebenaran dan saling '
            'menasihati untuk kesabaran.',
      ),
    ],
  ),
  QuranSurah(
    number: 105,
    name: 'Al-Fil',
    arabicName: 'الفيل',
    ayahCount: 5,
    revelation: 'Makkiyah',
    meaning: 'Gajah',
    story:
        'Al-Fil bercerita tentang pasukan bergajah yang mau merusak Ka\'bah. '
        'Allah mengirim burung-burung yang melempar batu kecil panas, dan '
        'pasukan itu musnah seperti daun yang dimakan. Ka\'bah selamat '
        'tanpa perlu manusia bertempur!',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'أَلَمْ تَرَ كَيْفَ فَعَلَ رَبُّكَ بِأَصْحَابِ الْفِيلِ',
        latin: 'Alam tara kaifa fa\'ala rabbuka bi aṣḥābil-fīl',
        translation: 'Tidakkah kamu perhatikan bagaimana Tuhanmu telah '
            'bertindak terhadap pasukan bergajah?',
      ),
      QuranAyah(
        number: 3,
        arabic: 'وَأَرْسَلَ عَلَيْهِمْ طَيْرًا أَبَابِيلَ',
        latin: 'Wa arsala \'alaihim ṯairan abābīl',
        translation: 'Dan Dia mengirimkan kepada mereka burung yang '
            'berbondong-bondong.',
      ),
      QuranAyah(
        number: 4,
        arabic: 'تَرْمِيهِمْ بِحِجَارَةٍ مِنْ سِجِّيلٍ',
        latin: 'Tarmīhim bi ḥijāratin min sijjīl',
        translation: 'Mereka melempari mereka dengan batu dari tanah '
            'yang dibakar.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'فَجَعَلَهُمْ كَعَصْفٍ مَأْكُولٍ',
        latin: 'Fa ja\'alahum ka \'aṣfin ma\'kūl',
        translation: 'Sehingga mereka dijadikan seperti daun-daun yang '
            'dimakan (ulat).',
      ),
    ],
  ),
  QuranSurah(
    number: 106,
    name: 'Quraisy',
    arabicName: 'قريش',
    ayahCount: 4,
    revelation: 'Makkiyah',
    meaning: 'Suku Quraisy',
    story:
        'Quraisy adalah suku Nabi Muhammad di Mekah. Allah memberi mereka '
        'keamanan dalam perjalanan musim dingin dan panas, dan memberi '
        'makanan dari berbagai hasil. Balasannya: sembahlah Tuhan '
        'rumah ini (Ka\'bah) yang telah memberi mereka makan dan aman.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'لِإِيْلَافِ قُرَيْشٍ',
        latin: 'Li īlāfi quraisy',
        translation: 'Karena kebiasaan orang-orang Quraisy.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'فَلْيَعْبُدُوا رَبَّ هَٰذَا الْبَيْتِ',
        latin: 'Falya\'budū rabba hādzal-bait',
        translation: 'Maka sembahlah Tuhan (pemilik) rumah ini (Ka\'bah).',
      ),
      QuranAyah(
        number: 4,
        arabic: 'الَّذِي أَطْعَمَهُمْ مِنْ جُوعٍ وَآمَنَهُمْ مِنْ خَوْفٍ',
        latin: 'Alladzī aṭ\'amahum min jū\'in wa āmanahum min khauif',
        translation: 'Yang telah memberi makanan kepada mereka untuk '
            'menghilangkan lapar dan mengamankan mereka dari rasa takut.',
      ),
    ],
  ),
  QuranSurah(
    number: 107,
    name: 'Al-Maun',
    arabicName: 'الماعون',
    ayahCount: 7,
    revelation: 'Makkiyah',
    meaning: 'Alat-alat Kebutuhan',
    story:
        'Al-Maun menegur orang yang sholat tapi lalai, dan yang tidak mau '
        'menolong orang kekurangan. Sholat yang benar membuat hati kita '
        'peduli: memberi makan anak yatim dan membagikan barang yang '
        'berguna kepada sesama.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'أَرَأَيْتَ الَّذِي يُكَذِّبُ بِالدِّينِ',
        latin: 'Ara\'aital-ladzī yukadzdzibu bid-dīn',
        translation: 'Tahukah kamu (orang) yang mendustakan agama?',
      ),
      QuranAyah(
        number: 4,
        arabic: 'فَوَيْلٌ لِلْمُصَلِّينَ',
        latin: 'Fa wailul-lil-muṣallīn',
        translation: 'Maka celakalah orang yang sholat.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'الَّذِينَ هُمْ عَنْ صَلَاتِهِمْ سَاهُونَ',
        latin: 'Alladzīna hum \'an ṣalātihim sāhūn',
        translation: '(Yaitu) orang-orang yang lalai terhadap sholatnya.',
      ),
      QuranAyah(
        number: 7,
        arabic: 'وَيَمْنَعُونَ الْمَاعُونَ',
        latin: 'Wa yamna\'ūnal-mā\'ūn',
        translation: 'Dan enggan memberikan alat-alat yang berguna.',
      ),
    ],
  ),
  QuranSurah(
    number: 108,
    name: 'Al-Kausar',
    arabicName: 'الكوثر',
    ayahCount: 3,
    revelation: 'Makkiyah',
    meaning: 'Nikmat yang Banyak',
    story:
        'Kausar adalah sungai di surah yang diberikan kepada Nabi Muhammad. '
        'Allah berpesan: sholatlah karena Tuhanmu saja dan berkurbanlah. '
        'Orang yang membenci Nabi justru yang terputus (tidak punya '
        'kebaikan yang tinggal).',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ',
        latin: 'Innā a\'ṭainākal-kauṡar',
        translation: 'Sungguh, Kami telah memberimu (karunia) yang banyak.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'فَصَلِّ لِرَبِّكَ وَانْحَرْ',
        latin: 'Fa ṣalli lirabbika wan-ḥar',
        translation: 'Maka sholatlah karena Tuhanmu, dan berkurbanlah.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ',
        latin: 'Inna syāni\'aka huwal-abtar',
        translation: 'Sungguh, orang-orang yang membencimu, dialah yang '
            'terputus (dari rahmat Allah).',
      ),
    ],
  ),
  QuranSurah(
    number: 109,
    name: 'Al-Kafirun',
    arabicName: 'الكافرون',
    ayahCount: 6,
    revelation: 'Makkiyah',
    meaning: 'Orang-orang Kafir',
    story:
        'Al-Kafirun mengajarkan sikap tegas: untukmu agamamu, untukku '
        'agamaku. Kita boleh berteman baik dengan siapa saja, tapi tidak '
        'boleh mencampuradukkan ibadah. Surat ini salah satu yang dibaca '
        'di sholat sunnah pagi.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'قُلْ يَا أَيُّهَا الْكَافِرُونَ',
        latin: 'Qul yā ayyuhal-kāfirūn',
        translation: 'Katakanlah (Muhammad), "Wahai orang-orang kafir!"',
      ),
      QuranAyah(
        number: 6,
        arabic: 'لَكُمْ دِينُكُمْ وَلِيَ دِينِ',
        latin: 'Lakum dīnukum wa liya dīn',
        translation: 'Untukmu agamamu, dan untukku agamaku.',
      ),
    ],
  ),
  QuranSurah(
    number: 110,
    name: 'An-Nasr',
    arabicName: 'النصر',
    ayahCount: 3,
    revelation: 'Madaniyah',
    meaning: 'Pertolongan',
    story:
        'An-Nasr adalah surat terakhir yang lengkap diturunkan. Ia '
        'berkabar tentang kemenangan Mekah: banyak orang masuk Islam '
        'berjamaah. Ketika itu terjadi, bertasbihlah, pujilah Allah, dan '
        'mohonlah ampun kepada-Nya.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'إِذَا جَاءَ نَصْرُ اللَّهِ وَالْفَتْحُ',
        latin: 'Idzā jā\'a naṣrullāhi wal-fatḥ',
        translation: 'Apabila telah datang pertolongan Allah dan kemenangan.',
      ),
      QuranAyah(
        number: 2,
        arabic: 'وَرَأَيْتَ النَّاسَ يَدْخُلُونَ فِي دِينِ اللَّهِ أَفْوَاجًا',
        latin: 'Wa ra\'aitan-nāsa yadkhulūna fī dīnil-lāhi afwājā',
        translation: 'Dan engkau melihat manusia berbondong-bondong '
            'masuk agama Allah.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'فَسَبِّحْ بِحَمْدِ رَبِّكَ وَاسْتَغْفِرْهُ إِنَّهُ كَانَ تَوَّابًا',
        latin: 'Fa sabbiḥ bi ḥamdi rabbi wa staghfirhu innahau kana tawwābā',
        translation: 'Maka bertasbihlah dengan memuji Tuhanmu dan '
            'mohonlah ampunan kepada-Nya. Sesungguhnya Dia Maha '
            'menerima tobat.',
      ),
    ],
  ),
  QuranSurah(
    number: 111,
    name: 'Al-Lahab',
    arabicName: 'اللهب',
    ayahCount: 5,
    revelation: 'Makkiyah',
    meaning: 'Gejolak Api',
    story:
        'Al-Lahab tentang Abu Lahab, paman Nabi yang keras kepala dan '
        'menentang Islam. Dia dan istrinya disebut akan masuk api yang '
        'bernyala. Pelajaran: harta dan status tidak menolong kalau '
        'hatinya membangkang.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'تَبَّتْ يَدَا أَبِي لَهَبٍ وَتَبَّ',
        latin: 'Tabbat yadā Abī Lahabin wa tabb',
        translation: 'Binasalah kedua tangan Abu Lahab dan benar-benar '
            'binasa dia.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'سَيَصْلَى نَارًا ذَاتَ لَهَبٍ',
        latin: 'Sayaṣlā nāran dzāta lahab',
        translation: 'Kelak dia akan masuk api yang menyala-nyala.',
      ),
    ],
  ),
  QuranSurah(
    number: 112,
    name: 'Al-Ikhlas',
    arabicName: 'الإخلاص',
    ayahCount: 4,
    revelation: 'Makkiyah',
    meaning: 'Memurnikan Ketaatan',
    story:
        'Al-Ikhlas menjelaskan siapa Allah: Yang Maha Esa, tempat '
        'meminta segala sesuatu, tidak beranak dan tidak diperanakkan, '
        'dan tidak ada yang menyamai-Nya. Rasulullah bersabda: setara '
        'dengan sepertiga Al-Qur\'an!',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
        latin: 'Qul huwallāhu aḥad',
        translation: 'Katakanlah (Muhammad), "Dialah Allah, Yang Maha Esa."',
      ),
      QuranAyah(
        number: 2,
        arabic: 'اللَّهُ الصَّمَدُ',
        latin: 'Allāhu ṣamad',
        translation: 'Allah tempat meminta segala sesuatu.',
      ),
      QuranAyah(
        number: 3,
        arabic: 'لَمْ يَلِدْ وَلَمْ يُولَدْ',
        latin: 'Lam yalid wa lam yūlad',
        translation: 'Dia tidak beranak dan tidak pula diperanakkan.',
      ),
      QuranAyah(
        number: 4,
        arabic: 'وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ',
        latin: 'Wa lam yakul-lahū kufuwan aḥad',
        translation: 'Dan tidak ada sesuatu yang setara dengan Dia.',
      ),
    ],
  ),
  QuranSurah(
    number: 113,
    name: 'Al-Falaq',
    arabicName: 'الفلق',
    ayahCount: 5,
    revelation: 'Makkiyah',
    meaning: 'Waktu Subuh',
    story:
        'Al-Falaq adalah doa perlindungan: lindungi dari bahaya malam, '
        'dari ilmu sihir, dan dari orang yang iri. Rasulullah membaca '
        'surat ini bersama Al-Ikhlas dan An-Nas tiga kali setiap pagi '
        'dan petang untuk perlindungan.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
        latin: 'Qul a\'ūdzbi rabbil-falaq',
        translation: 'Katakanlah (Muhammad), "Aku berlindung kepada '
            'Tuhan yang menguasai subuh."',
      ),
      QuranAyah(
        number: 3,
        arabic: 'وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ',
        latin: 'Wa min syarri gāsiqin idzā waqab',
        translation: 'Dan dari kejahatan malam apabila gelap gulita.',
      ),
      QuranAyah(
        number: 5,
        arabic: 'وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ',
        latin: 'Wa min syarri ḥāsidin idzā ḥasad',
        translation: 'Dan dari kejahatan orang yang dengki apabila '
            'dengki.',
      ),
    ],
  ),
  QuranSurah(
    number: 114,
    name: 'An-Nas',
    arabicName: 'الناس',
    ayahCount: 6,
    revelation: 'Makkiyah',
    meaning: 'Manusia',
    story:
        'An-Nas adalah penutup Al-Qur\'an: berlindung dari bisikan '
        'setan yang menggoda manusia dan jin. Dibaca bersama Al-Ikhlas '
        'dan Al-Falaq untuk menjaga hati tetap bersih.',
    ayahs: [
      QuranAyah(
        number: 1,
        arabic: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
        latin: 'Qul a\'ūdzbi rabbin-nās',
        translation: 'Katakanlah (Muhammad), "Aku berlindung kepada '
            'Tuhan pengendali manusia."',
      ),
      QuranAyah(
        number: 4,
        arabic: 'مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ',
        latin: 'Min syaril-waswāsil-khannās',
        translation: 'Dari kejahatan (bisikan) setan yang bersembunyi.',
      ),
      QuranAyah(
        number: 6,
        arabic: 'مِنَ الْجِنَّةِ وَالنَّاسِ',
        latin: 'Minal-jinnati wan-nās',
        translation: '(Setan itu) dari golongan jin dan manusia.',
      ),
    ],
  ),
];

/// Semua surat yang tersedia, urut nomor.
List<QuranSurah> get quranSurahs => kQuranSurahs;

QuranSurah? surahByNumber(int number) {
  for (final s in kQuranSurahs) {
    if (s.number == number) return s;
  }
  return null;
}
