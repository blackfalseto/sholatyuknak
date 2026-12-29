import 'package:flutter/material.dart';

import '../core/fasting.dart';
import '../core/hijri_date.dart';
import '../core/prayer_times.dart';
import '../core/theme.dart';
import '../data/app_state.dart';
import '../main.dart' show AppScope;
import 'city_picker.dart';
import 'widgets.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  int _offset = 0;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final today = state.today;
    final date = today.add(Duration(days: _offset));
    final times = state.timesFor(date);
    final hijri = state.hijriFor(date);
    final next = _offset == 0 ? _nextKey(times) : null;

    return AppBackground(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 26),
        children: [
          Row(
            children: [
              Image.asset('assets/icons/nav_schedule.png',
                  width: 40, height: 40),
              const SizedBox(width: 10),
              const Expanded(child: Text('Jadwal Sholat', style: kTitleStyle)),
              Pill(
                label: state.city.timezoneLabel,
                icon: Icons.public_rounded,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SoftCard(
            padding: const EdgeInsets.all(14),
            onTap: () async {
              final picked =
                  await showCityPicker(context, selectedId: state.city.id);
              if (picked != null && context.mounted) {
                await state.saveProfile(
                  name: state.data.name,
                  cityId: picked.id,
                  methodId: state.data.methodId,
                  hijriOffset: state.data.hijriOffset,
                );
              }
            },
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.mint,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.place_rounded,
                      color: AppColors.tealDark, size: 26),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${state.city.name}, ${state.city.province}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w900),
                      ),
                      Text(
                        '${state.method.label} · ${state.method.hint}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: kCaptionStyle,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded,
                    color: AppColors.inkSoft),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 82,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 7,
              itemBuilder: (context, index) {
                final dayOffset = index - 2;
                final day = today.add(Duration(days: dayOffset));
                final selected = dayOffset == _offset;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _offset = dayOffset),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 62,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.teal : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selected ? AppColors.teal : AppColors.border,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            dayOffset == 0
                                ? 'Hari ini'
                                : weekdayName(day).substring(0, 3),
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: selected
                                  ? Colors.white
                                  : AppColors.inkSoft,
                            ),
                          ),
                          Text(
                            '${day.day}',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                              color:
                                  selected ? Colors.white : AppColors.ink,
                            ),
                          ),
                          Text(
                            monthNames[day.month - 1].substring(0, 3),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: selected
                                  ? Colors.white
                                  : AppColors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  _offset == 0 ? 'Hari ini' : weekdayName(date),
                  style: kSectionStyle,
                ),
              ),
              Flexible(
                child: Text(
                  hijri.shortLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: kCaptionStyle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SoftCard(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Column(
              children: [
                for (final key in PrayerTimes.order)
                  if (times[key] != null)
                    _TimeRow(
                      labelKey: key,
                      label: PrayerTimes.labels[key] ?? key,
                      time: times[key]!,
                      highlight: next == key,
                      dim: key == 'imsak' || key == 'sunrise',
                    ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SoftCard(
            color: AppColors.skySoft,
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset('assets/icons/nav_stars.png'),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Waktu sholat dihitung dari koordinat kota. Selisih 1-2 menit '
                    'dengan jadwal masjid bisa terjadi. Imsak dan Terbit bukan '
                    'waktu sholat, hanya penanda.',
                    style: TextStyle(
                        fontSize: 12.5,
                        height: 1.5,
                        color: AppColors.inkSoft),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (_offset == 0) _TodayChecklist(today: today, state: state),
        ],
      ),
    );
  }

  String? _nextKey(Map<String, DateTime> times) {
    final now = DateTime.now();
    for (final key in ['fajr', 'dhuhr', 'asr', 'maghrib', 'isha']) {
      final time = times[key];
      if (time != null && time.isAfter(now)) return key;
    }
    return null;
  }
}

class _TimeRow extends StatelessWidget {
  final String labelKey;
  final String label;
  final DateTime time;
  final bool highlight;
  final bool dim;

  const _TimeRow({
    required this.labelKey,
    required this.label,
    required this.time,
    this.highlight = false,
    this.dim = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: highlight ? AppColors.mint : Colors.transparent,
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
                          highlight ? FontWeight.w900 : FontWeight.w700,
                      color: dim ? AppColors.inkSoft : AppColors.ink,
                    ),
                  ),
                  if (highlight) ...[
                    const SizedBox(width: 8),
                    const Pill(
                      label: 'Berikutnya',
                      background: AppColors.teal,
                      foreground: Colors.white,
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
}

class _TodayChecklist extends StatelessWidget {
  final DateTime today;
  final AppState state;

  const _TodayChecklist({required this.today, required this.state});

  @override
  Widget build(BuildContext context) {
    final pending = state
        .backfillDays()
        .where((d) => kPrayerKeys.any((k) => !state.isPrayerDone(k, d)))
        .toList();

    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Centang sholatmu', style: kSectionStyle),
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
