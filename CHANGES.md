# Penjelasan Perubahan v1.3.0

## 1. Izin centang aktivitas hari sebelumnya (lupa centang)
- `AppState.maxBackfillDays = 2`, `canBackfill(date)`, `backfillDays()` di `lib/data/app_state.dart`.
- Beranda (`_BackfillSection` di `lib/ui/home_page.dart`): kartu "Lupa centang?" hanya muncul kalau ada dari 2 hari terakhir yang belum lengkap. Tombol "Isi" membuka bottom sheet `_BackfillSheet` untuk mencentang 5 sholat + puasa hari itu. Semua perubahan otomatis menambah bintang/streak seperti biasa.

## 2. Fitur Al-Qur'an
- `lib/core/quran_data.dart`: 23 surat terpilih (Al-Fatihah, Yasin, Ar-Rahman, Al-Mulk, An-Naba, dst, sampai Juz 30 lengkap 105-114). Setiap surat punya cerita singkat untuk anak + ayat terpilih dengan teks Arab, latin, terjemahan. Sengaja subset, bukan mushaf 6236 ayat (ringan untuk anak).
- `lib/ui/quran_page.dart`: daftar surat, halaman detail (header, kartu cerita, ayat yang bisa "dicentang sudah dibaca" via sentuhan).
- Tab baru "Al-Qur'an" di tengah bottom bar (`lib/ui/app_shell.dart`), ikon `assets/icons/nav_quran.png` dibuat dengan `tool/make_extra_icons.py` (mushaf terbuka + bulan sabit, gaya kartun sama).

## 3. Test
- `test/backfill_quran_test.dart`: unit test canBackfill/bintang kemarin, widget test seksi backfill + sheet + tab Quran.
- `test/navigation_test.dart`: sekarang cek 5 tab.
