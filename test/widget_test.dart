import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampusku/app_routes.dart';
import 'package:kampusku/main.dart';

void main() {
  testWidgets('beranda menampilkan daftar matkul dan membuka detail IF-027', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    expect(find.text('Mata Kuliah'), findsOneWidget);
    expect(find.text('Pemrograman Mobile II'), findsOneWidget);
    expect(find.text('Basis Data Lanjut'), findsOneWidget);
    expect(find.text('Rekayasa Perangkat Lunak'), findsOneWidget);

    await tester.tap(find.text('Rekayasa Perangkat Lunak'));
    await tester.pumpAndSettle();

    expect(find.text('IF-027'), findsOneWidget);
    expect(find.text('Agus Hermawan, M.T.'), findsOneWidget);
    expect(find.text('2 SKS'), findsOneWidget);
    expect(
      find.text('Belum ada tugas untuk mata kuliah ini.'),
      findsOneWidget,
    );
  });

  testWidgets('menambah tugas Diagram Use Case dan abaikan judul kosong', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.text('Rekayasa Perangkat Lunak'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-027'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-027'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Diagram Use Case');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Diagram Use Case'), findsOneWidget);
    expect(find.text('Tugas "Diagram Use Case" ditambahkan'), findsOneWidget);
  });

  testWidgets('popscope menguji form kosong serta tombol Batal dan Buang', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.text('Rekayasa Perangkat Lunak'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Buang perubahan?'), findsNothing);

    await tester.tap(find.widgetWithText(FloatingActionButton, 'Tugas'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Review SRS');
    await tester.pump();

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Buang perubahan?'), findsOneWidget);

    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas IF-027'), findsOneWidget);
    expect(find.text('Review SRS'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buang'));
    await tester.pumpAndSettle();

    expect(find.text('IF-027'), findsOneWidget);
    expect(find.text('Review SRS'), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('rute salah dan argumen tidak valid tampilkan halaman error', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KampusKuApp());

    await tester.tap(find.byTooltip('Uji rute salah'));
    await tester.pumpAndSettle();

    expect(find.text('Terjadi kesalahan'), findsOneWidget);
    expect(find.text('Halaman /salah tidak ditemukan'), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRoutes.generate,
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.detail,
              arguments: 123,
            ),
            child: const Text('Buka'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Buka'));
    await tester.pumpAndSettle();

    expect(find.text('Terjadi kesalahan'), findsOneWidget);
    expect(find.textContaining('harus Matkul'), findsOneWidget);
  });
}
