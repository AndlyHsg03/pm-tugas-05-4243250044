import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:menu_umkm/main.dart';

void main() {
  testWidgets('Tombol favorit mengubah ikon dan menampilkan SnackBar',
      (tester) async {
    // Layar uji dibuat tinggi agar seluruh menu terlihat.
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MenuUmkmApp());

    // Awalnya semua menu belum difavoritkan.
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(daftarMenu.length));
    expect(find.byIcon(Icons.favorite), findsNothing);

    // Tekan tombol favorit pada menu pertama (Soto Medan).
    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();

    // Satu ikon berubah menjadi hati penuh, sisanya tetap.
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.byIcon(Icons.favorite_border),
      findsNWidgets(daftarMenu.length - 1),
    );
    expect(find.text('Soto Medan ditambahkan ke favorit'), findsOneWidget);

    // Tekan lagi: kembali seperti semula.
    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(daftarMenu.length));
  });
}