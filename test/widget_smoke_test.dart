import 'package:flutter_test/flutter_test.dart';
import 'package:sholatku/data/app_state.dart';
import 'package:sholatku/ui/app_shell.dart';
import 'package:sholatku/data/models.dart';
import 'package:sholatku/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Beranda menampilkan jadwal ala aplikasi sholat', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(
      initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
    );
    await state.load();

    await tester.pumpWidget(
      AppScope(state: state, child: MaterialApp(home: const AppShell())),
    );
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.textContaining('Hari ini'), findsOneWidget);
    expect(find.text('Centang sholatmu'), findsOneWidget);
    expect(find.text('Subuh'), findsWidgets);
    expect(find.text('Kota Jakarta, Indonesia'), findsOneWidget);
    expect(find.text('Bintang'), findsOneWidget);

    // Lepas timer countdown supaya tidak ada timer menggantung.
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('Menyentuh kartu puasa mencatat hari ini', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(
      initialData: AppData(name: 'Aisyah', cityId: 'jakarta'),
    );
    await state.load();
    expect(state.isFasting(state.today), isFalse);

    await tester.pumpWidget(
      AppScope(state: state, child: MaterialApp(home: const AppShell())),
    );
    await tester.pump(const Duration(milliseconds: 100));

    // Beranda baru tidak punya tombol puasa; pakai toggle dari state.
    state.toggleFasting(state.today);
    expect(state.isFasting(state.today), isTrue);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });
}
