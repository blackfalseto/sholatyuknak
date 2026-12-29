import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/cities.dart';
import '../core/fasting.dart';
import '../core/hijri_date.dart';
import '../core/next_prayer.dart';
import '../core/prayer_times.dart';
import '../core/theme.dart';
import '../data/app_state.dart';
import '../main.dart' show AppScope;
import 'widgets.dart';

/// Beranda ala aplikasi jadwal sholat: tanggal besar, lokasi + sumber
/// perhitungan, lalu daftar waktu sholat dengan penanda "Sekarang" /
/// hitung mundur.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final today = state.today;
    final hijri = state.todayHijri;
    final times = state.todayTimes;
    final tomorrowTimes = state.timesFor(today.add(const Duration(days: 1)));
    final next = nextPrayer(
      today: times,
      tomorrow: tomorrowTimes,
      now: DateTime.now(),
    );
    final fasting = fastingInfoFor(today, hijri);

    return AppBackground(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 26),
        children: [
          _DateHeader(today: today, hijri: hijri),
          const SizedBox(height: 14),
          _LocationCard(city: state.city, methodLabel: state.method.label),
          const SizedBox(height: 12),
          _PrayerTimesCard(
            times: times,
            nextKey: next?.key,
            state: state,
            today: today,
            fasting: fasting,
          ),
          const SizedBox(height: 16),
          if (next != null) _NextPrayerCard(info: next),
          const SizedBox(height: 16),
          _PrayerChecklist(state: state, today: today),
        ],
      ),
    );
  }
}

/// Kartu sholat berikutnya dengan hitung mundur besar (diperbarui tiap detik).
class _NextPrayerCard extends StatefulWidget {
  final NextPrayerInfo info;

  const _NextPrayerCard({required this.info});

  @override
  State<_NextPrayerCard> createState() => _NextPrayerCardState();
}

class _NextPrayerCardState extends State<_NextPrayerCard> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final info = widget.info;
    final left = info.timeLeft(now);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8CE0C3), Color(0xFF4ECB9E)],
        ),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: AppColors.teal.withOpacity(0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'Sholat Berikutnya',
                  style: TextStyle(
                    color: AppColors.tealDark,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                width: 46,
                height: 46,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.55),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Image.asset(
                    kPrayerIcon[info.key] ?? kPrayerIcon['fajr']!),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  info.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    height: 1.05,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  formatClock(info.time),
                  style: const TextStyle(
                    color: AppColors.tealDark,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            left.inHours > 0
                ? '${left.inHours} jam ${(left.inMinutes % 60)} menit lagi'
                : '${left.inMinutes} menit ${(left.inSeconds % 60)} detik lagi',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

/// Checklist sholat hari ini di bawah kartu jadwal: sentuh untuk centang.
/// Ada juga seksi "Lupa centang?" untuk 2 hari sebelumnya.
class _PrayerChecklist extends StatelessWidget {
  final AppState state;
  final DateTime today;

  const _PrayerChecklist({required this.state, required this.today});

  @override
  Widget build(BuildContext context) {
    final done = kPrayerKeys.where((k) => state.isPrayerDone(k, today)).length;
    final pending = state
        .backfillDays()
        .where((d) => kPrayerKeys.any((k) => !state.isPrayerDone(k, d)))
        .toList();

    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text('Centang sholatmu', style: kSectionStyle),
              ),
              Pill(label: '$done/5', icon: Icons.check_rounded),
            ],
          ),
          const SizedBox(height: 2),
          const Text(
            'Ketuk untuk menandai sudah sholat.',
            style: kCaptionStyle,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final key in kPrayerKeys)
                _Chip(
                  label: kPrayerShort[key] ?? key,
                  image: kPrayerIcon[key] ?? kPrayerIcon['dhuhr']!,
                  done: state.isPrayerDone(key, today),
                  onTap: () => state.togglePrayer(key, today),
                ),
            ],
          ),
          if (pending.isNotEmpty) ...[
            const SizedBox(height: 14),
            const Row(
              children: [
                Icon(Icons.history_rounded,
                    size: 16, color: Color(0xFFB25E00)),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Lupa centang?',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            const Text(
              'Boleh isi sholat 2 hari terakhir di sini.',
              style: kCaptionStyle,
            ),
            const SizedBox(height: 8),
            for (final date in pending)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _BackfillDayRow(date: date),
              ),
          ],
        ],
      ),
    );
  }
}

/// Chip sholat yang bisa dicentang di beranda.
class _Chip extends StatelessWidget {
  final String label;
  final String image;
  final bool done;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.image,
    required this.done,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: done ? AppColors.teal : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: done ? AppColors.teal : AppColors.border,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(image, width: 20, height: 20),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: done ? Colors.white : AppColors.ink,
              ),
            ),
            if (done) ...[
              const SizedBox(width: 4),
              const Icon(Icons.check_rounded, size: 14, color: Colors.white),
            ],
          ],
        ),
      ),
    );
  }
}

class _BackfillDayRow extends StatelessWidget {
  final DateTime date;

  const _BackfillDayRow({required this.date});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final label = _dayLabel(date, state.today);
    final done = kPrayerKeys.where((k) => state.isPrayerDone(k, date)).length;
    final fasting = state.isFasting(date);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  '$done/5 sholat${fasting ? ' · puasa' : ''}',
                  style: kCaptionStyle,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.amber,
              foregroundColor: const Color(0xFF4A3000),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              minimumSize: const Size(0, 40),
            ),
            onPressed: () => _openBackfillSheet(context),
            child: const Text(
              'Isi',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  void _openBackfillSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _BackfillSheet(date: date),
    );
  }
}

String _dayLabel(DateTime date, DateTime today) {
  final diff = today.difference(date).inDays;
  if (diff == 1) return 'Kemarin';
  if (diff == 2) return '2 hari lalu';
  return '${weekdayName(date)}, ${date.day}/${date.month}';
}

/// Sheet isi sholat + puasa untuk satu hari yang terlewat.
class _BackfillSheet extends StatelessWidget {
  final DateTime date;

  const _BackfillSheet({required this.date});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final label = _dayLabel(date, state.today);

    return Padding(
      padding: const EdgeInsets.only(left: 14, right: 14, bottom: 14),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
        decoration: BoxDecoration(
          color: AppColors.mintSoft,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Isi centang yang terlewat',
                    style: kTitleStyle,
                  ),
                ),
                Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.of(context).pop(),
                    child: const Padding(
                      padding: EdgeInsets.all(7),
                      child: Icon(Icons.close_rounded,
                          size: 20, color: AppColors.inkSoft),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: kCaptionStyle,
            ),
            const SizedBox(height: 14),
            ...kPrayerKeys.map(
              (key) => _BackfillPrayerRow(prayerKey: key, date: date),
            ),
            const SizedBox(height: 8),
            _BackfillFastingRow(date: date),
          ],
        ),
      ),
    );
  }
}

class _BackfillPrayerRow extends StatelessWidget {
  final String prayerKey;
  final DateTime date;

  const _BackfillPrayerRow({required this.prayerKey, required this.date});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final done = state.isPrayerDone(prayerKey, date);
    final label = kPrayerShort[prayerKey] ?? prayerKey;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: () => state.togglePrayer(prayerKey, date),
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: done ? AppColors.mint : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: done ? AppColors.teal : AppColors.border,
              width: 1.4,
            ),
          ),
          child: Row(
            children: [
              Image.asset(
                kPrayerIcon[prayerKey] ?? kPrayerIcon['fajr']!,
                width: 26,
                height: 26,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? AppColors.teal : Colors.white,
                  border: Border.all(
                    color: done ? AppColors.teal : AppColors.border,
                    width: 1.6,
                  ),
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 15,
                  color: done ? Colors.white : AppColors.border,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackfillFastingRow extends StatelessWidget {
  final DateTime date;

  const _BackfillFastingRow({required this.date});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final active = state.fastingModeFor(date) != FastingMode.none;

    return GestureDetector(
      onTap: () => state.toggleFasting(date),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: active ? AppColors.amber : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: active ? AppColors.amberDeep : AppColors.border,
            width: 1.4,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              active
                  ? 'assets/icons/act_full_fast.png'
                  : 'assets/icons/act_sahur.png',
              width: 26,
              height: 26,
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'Puasa hari ini',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? AppColors.amberDeep : Colors.white,
                border: Border.all(
                  color: active ? AppColors.amberDeep : AppColors.border,
                  width: 1.6,
                ),
              ),
              child: Icon(
                Icons.check_rounded,
                size: 15,
                color: active ? Colors.white : AppColors.border,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Baris atas: hari besar (mis. "Hari ini, 29 Desember") + hijriah.
class _DateHeader extends StatelessWidget {
  final DateTime today;
  final HijriInfo hijri;

  const _DateHeader({required this.today, required this.hijri});

  String get _dateLabel {
    final isToday = DateTime.now().day == today.day;
    final prefix = isToday ? 'Hari ini' : weekdayName(today);
    return '$prefix, ${today.day} ${monthNames[today.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 4, right: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _dateLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            hijri.shortLabel,
            style: kCaptionStyle,
          ),
        ],
      ),
    );
  }
}

/// Kartu lokasi: nama kota + sumber perhitungan (mis. "KEMENAG Depok").
class _LocationCard extends StatelessWidget {
  final City city;
  final String methodLabel;

  const _LocationCard({required this.city, required this.methodLabel});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.place_rounded, color: AppColors.tealDark, size: 22),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Kota ${city.name}, Indonesia',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'KEMENAG ${city.name}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: AppColors.tealDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kartu daftar waktu sholat: Subuh, Terbit, Dzuhur, Ashar, Maghrib, Isya.
/// Baris yang sedang berlaku diberi label "Sekarang", sholat berikutnya
/// diberi hitung mundur.
class _PrayerTimesCard extends StatelessWidget {
  final Map<String, DateTime> times;
  final String? nextKey;
  final AppState state;
  final DateTime today;
  final FastingInfo fasting;

  const _PrayerTimesCard({
    required this.times,
    required this.nextKey,
    required this.state,
    required this.today,
    required this.fasting,
  });

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      child: Column(
        children: [
          for (final key in PrayerTimes.order)
            if (times[key] != null)
              _TimeRow(
                labelKey: key,
                label: PrayerTimes.labels[key] ?? key,
                time: times[key]!,
                isNext: nextKey == key,
                dim: key == 'imsak' || key == 'sunrise',
              ),
        ],
      ),
    );
  }
}

class _TimeRow extends StatelessWidget {
  final String labelKey;
  final String label;
  final DateTime time;
  final bool isNext;
  final bool dim;

  const _TimeRow({
    required this.labelKey,
    required this.label,
    required this.time,
    this.isNext = false,
    this.dim = false,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    // Baris "Sekarang": waktu sudah lewat tapi sholat berikutnya belum.
    final isCurrent = !isNext &&
        !dim &&
        kPrayerKeys.contains(labelKey) &&
        time.isBefore(now);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: (isNext || isCurrent) ? AppColors.mint : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: kPrayerTileColor[labelKey] ?? AppColors.mint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Image.asset(kPrayerIcon[labelKey] ?? kPrayerIcon['dhuhr']!),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight:
                          (isNext || isCurrent) ? FontWeight.w900 : FontWeight.w700,
                      color: dim ? AppColors.inkSoft : AppColors.ink,
                    ),
                  ),
                  if (isCurrent) ...[
                    const SizedBox(width: 8),
                    const Pill(
                      label: 'Sekarang',
                      background: AppColors.amber,
                      foreground: Color(0xFF4A3000),
                    ),
                  ] else if (isNext) ...[
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'dalam ${_timeLeft(now)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.tealDark,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Text(
            formatClock(time),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: dim ? AppColors.inkSoft : AppColors.ink,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  String _timeLeft(DateTime now) {
    final diff = time.difference(now);
    if (diff.isNegative) return '...';
    final h = diff.inHours;
    final m = diff.inMinutes % 60;
    if (h > 0) return '${h}j ${m}m';
    return '${m}m ${diff.inSeconds % 60}s';
  }
}
