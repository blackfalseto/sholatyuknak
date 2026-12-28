import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/quran_data.dart';
import '../core/theme.dart';
import 'widgets.dart';

/// Halaman Al-Qur'an: daftar surat terpilih, baca ayat + latin +
/// terjemahan, dan cerita singkat untuk anak.
class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  int? _openSurah;
  final Set<int> _read = {};

  @override
  Widget build(BuildContext context) {
    final open = _openSurah == null ? null : surahByNumber(_openSurah!);

    return AppBackground(
      child: open == null
          ? _SurahList(onOpen: (n) => setState(() => _openSurah = n))
          : _SurahDetail(
              surah: open,
              read: _read,
              onBack: () => setState(() => _openSurah = null),
              onAyahRead: (n) {
                HapticFeedback.lightImpact();
                setState(() => _read.add(n));
              },
            ),
    );
  }
}

class _SurahList extends StatelessWidget {
  final ValueChanged<int> onOpen;

  const _SurahList({required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 26),
      children: [
        Row(
          children: [
            Image.asset('assets/icons/nav_quran.png', width: 40, height: 40),
            const SizedBox(width: 10),
            const Expanded(child: Text("Al-Qur'an", style: kTitleStyle)),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Baca surat pendek pilihan, lengkap dengan latin, terjemahan, '
          'dan cerita untukmu!',
          style: kBodyStyle,
        ),
        const SizedBox(height: 16),
        for (final surah in quranSurahs)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SoftCard(
              onTap: () => onOpen(surah.number),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Text(
                      '${surah.number}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.tealDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          surah.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '${surah.meaning} · ${surah.revelation} · '
                          '${surah.ayahCount} ayat',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: kCaptionStyle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    surah.arabicName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.tealDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _SurahDetail extends StatelessWidget {
  final QuranSurah surah;
  final Set<int> read;
  final VoidCallback onBack;
  final ValueChanged<int> onAyahRead;

  const _SurahDetail({
    required this.surah,
    required this.read,
    required this.onBack,
    required this.onAyahRead,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 26),
      children: [
        Row(
          children: [
            Material(
              color: Colors.white,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onBack,
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.arrow_back_rounded,
                      size: 22, color: AppColors.tealDark),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Surat ${surah.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kTitleStyle,
                  ),
                  Text(
                    '${surah.meaning} · ${surah.ayahCount} ayat · '
                    '${surah.revelation}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kCaptionStyle,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SoftCard(
          color: AppColors.amberSoft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/icons/nav_quran.png',
                width: 38,
                height: 38,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Untukmu, anak sholeh!',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Cerita Surat ${surah.name}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        color: AppColors.tealDark,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SoftCard(
          color: Colors.white,
          child: Text(
            surah.story,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.5,
              color: AppColors.ink,
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            Expanded(
              child: Text('Ayat & Terjemahan', style: kSectionStyle),
            ),
            Text(
              'Sentuh ayat yang sudah dibaca',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.inkSoft,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (final ayah in surah.ayahs)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _AyahCard(
              surahNumber: surah.number,
              ayah: ayah,
              read: read.contains(ayah.number),
              onTap: () => onAyahRead(ayah.number),
            ),
          ),
      ],
    );
  }
}

class _AyahCard extends StatelessWidget {
  final int surahNumber;
  final QuranAyah ayah;
  final bool read;
  final VoidCallback onTap;

  const _AyahCard({
    required this.surahNumber,
    required this.ayah,
    required this.read,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: read ? AppColors.mint : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: read ? AppColors.teal : AppColors.border,
            width: 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.tealDark.withOpacity(read ? 0.12 : 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: read ? Colors.white : AppColors.mint,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$surahNumber:${ayah.number}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      color: AppColors.tealDark,
                    ),
                  ),
                ),
                const Spacer(),
                if (read)
                  const Icon(Icons.check_circle_rounded,
                      size: 18, color: AppColors.teal)
                else
                  const Icon(Icons.radio_button_unchecked_rounded,
                      size: 18, color: AppColors.border),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              ayah.arabic,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 23,
                height: 1.9,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              ayah.latin,
              style: const TextStyle(
                fontSize: 12.5,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w600,
                color: AppColors.tealDark,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '"${ayah.translation}"',
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
