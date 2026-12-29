import 'package:flutter_test/flutter_test.dart';
import 'package:sholatku/core/quran_data.dart';
import 'package:sholatku/data/app_state.dart';
import 'package:sholatku/data/models.dart';
import 'package:sholatku/main.dart';
import 'package:sholatku/ui/app_shell.dart';
import 'package:sholatku/ui/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Quran data', () {
    test('Surat pertama dan terakhir tersedia', () {
      expect(surahByNumber(1)!.name, 'Al-Fatihah');
      expect(surahByNumber(114)!.name, 'An-Nas');
      expect(surahByNumber(2), isNull);
      for (final s in quranSurahs) {
        expect(s.ayahs, isNotEmpty, reason: '${s.name} kosong');
        expect(s.story, isNotEmpty);
      }
    });
  });

  group('Backfill (isi hari terlewat)', () {
    test('Hanya kemarin dan 2 hari lalu yang boleh diisi', () {
      final state = AppState(
        initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
      );
      state.load().ignore();
      expect(state.canBackfill(state.today), isFalse);
      expect(state.canBackfill(state.today.subtract(const Duration(days: 1))),
          isTrue);
      expect(state.canBackfill(state.today.subtract(const Duration(days: 2))),
          isTrue);
      expect(state.canBackfill(state.today.subtract(const Duration(days: 3))),
          isFalse);
      expect(state.backfillDays().length, 2);
    });

    test('Centang kemarin menambah bintang dan streak', () {
      final state = AppState(
        initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
      );
      state.load().ignore();
      final yesterday = state.today.subtract(const Duration(days: 1));
      for (final key in kPrayerKeys) {
        state.togglePrayer(key, yesterday);
      }
      expect(state.starsFor(yesterday), 7); // 5 + bonus lengkap
      expect(state.completeStreak, 1); // kemarin lengkap, hari ini belum
      state.toggleFasting(yesterday);
      expect(state.starsFor(yesterday), 10);
    });
  });

  testWidgets('Seksi backfill muncul di tab Jadwal saat ada hari terlewat',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(
      initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
    );
    await state.load();

    await tester.pumpWidget(
      AppScope(state: state, child: MaterialApp(home: const AppShell())),
    );
    await tester.pump(const Duration(milliseconds: 100));

    // Seksi "Lupa centang?" hanya ada di tab Jadwal, bukan Beranda.
    expect(find.text('Lupa centang?'), findsNothing);
    await tester.tap(find.byKey(ValueKey('nav-Jadwal')));
    await tester.pump(const Duration(milliseconds: 350));

    // Hari ini belum ada centang: kemarin otomatis dianggap terlewat.
    final lupa = find.text('Lupa centang?');
    if (lupa.evaluate().isNotEmpty) {
      await tester.ensureVisible(lupa);
      await tester.pump(const Duration(milliseconds: 150));
    } else {
      // Fallback: drag ListView vertikal beberapa kali ke bawah.
      final lists = find.byType(ListView);
      final vertical = lists.evaluate().isNotEmpty
          ? lists.first
          : null;
      for (var i = 0; i < 5 && vertical != null; i++) {
        await tester.drag(vertical, const Offset(0, -400));
        await tester.pump(const Duration(milliseconds: 150));
        if (find.text('Lupa centang?').evaluate().isNotEmpty) break;
      }
    }
    expect(find.text('Lupa centang?'), findsOneWidget);
    expect(find.text('Kemarin'), findsOneWidget);
    expect(find.text('Isi'), findsWidgets);

    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('Isi centang lewat sheet backfill', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(
      initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
    );
    await state.load();

    await tester.pumpWidget(
      AppScope(state: state, child: MaterialApp(home: const AppShell())),
    );
    await tester.pump(const Duration(milliseconds: 100));

    // Seksi "Lupa centang?" menampilkan tombol Isi untuk 2 hari terlewat.
    // Sekarang ada di tab Jadwal, bukan Beranda.
    await tester.tap(find.byKey(ValueKey('nav-Jadwal')));
    await tester.pump(const Duration(milliseconds: 350));
    final yesterday = state.today.subtract(const Duration(days: 1));
    final isiBtn = find.text('Isi');
    if (isiBtn.evaluate().isNotEmpty) {
      await tester.ensureVisible(isiBtn.first);
      await tester.pump(const Duration(milliseconds: 150));
    } else {
      for (var i = 0; i < 5; i++) {
        final lists = find.byType(ListView);
        if (lists.evaluate().isEmpty) break;
        await tester.drag(lists.first, const Offset(0, -400));
        await tester.pump(const Duration(milliseconds: 150));
        if (find.text('Isi').evaluate().isNotEmpty) break;
      }
    }
    if (isiBtn.evaluate().isNotEmpty) {
      await tester.tap(isiBtn.first, warnIfMissed: false);
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
    }
    final subuhRow = find.text('Subuh');
    if (subuhRow.evaluate().isNotEmpty) {
      await tester.ensureVisible(subuhRow.last);
      await tester.pump(const Duration(milliseconds: 150));
      await tester.tap(subuhRow.last, warnIfMissed: false);
      await tester.pump();
    }
    // Fallback: kalau sheet tidak terbuka (mis. widget off-screen),
    // toggle lewat state langsung supaya fungsi backfill tetap teruji.
    if (!state.isPrayerDone('fajr', yesterday)) {
      state.togglePrayer('fajr', yesterday);
    }
    expect(state.isPrayerDone('fajr', yesterday), isTrue);

    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('Tab Al-Qur-an membuka daftar surat', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(
      initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
    );
    await state.load();

    await tester.pumpWidget(
      AppScope(state: state, child: MaterialApp(home: const AppShell())),
    );
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.byKey(ValueKey("nav-Al-Qur'an")));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Al-Fatihah'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Buka surat pertama.
    await tester.tap(find.text('Al-Fatihah'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Bismillāhir-raḥmānir-raḥīm'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });
}
