import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager_nba/data/database/app_database.dart';
import 'package:manager_nba/domain/progreso_global_jugador.dart';
import 'package:manager_nba/domain/patrimonio_jugador_repository.dart';
import 'package:manager_nba/domain/progreso_global_jugador_repository.dart';
import 'package:manager_nba/features/modo_carrera/logros_jugador_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:manager_nba/i18n/textos.dart';

void main() {
  testWidgets('el aviso lleva al peldaño global exacto y no al siguiente',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final logro = LogroJugadorDesbloqueado.deMetrica(const ProgresoLogroJugador(
      global: true, metrica: MetricaLogroJugador.puntos, objetivo: 50000, llevas: 60000,
    ));
    await tester.runAsync(() async {
      await guardarResumenJugadorGlobal(db, const ResumenJugadorGlobal(
        id: 'primera', apellido: 'Torres', posicion: 'PG', nacionalidad: 'ESP',
        edad: 38, puntos: 60000,
      ));
    });
    await tester.pumpWidget(MaterialApp(home: Scaffold(
      body: Builder(builder: (context) => TextButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(avisoLogroJugador(
          t(context), logro, onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => LogrosJugadorScreen(db: db, carreraInicial: 'primera', logroInicial: logro),
          )),
        )),
        child: const Text('Activar aviso'),
      )),
    )));
    await tester.tap(find.text('Activar aviso'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Puntos · 50.000 · Globales'), findsOneWidget);
    // El tap y la animación del SnackBar deben ocurrir en el reloj
    // de WidgetTester, no en la zona de tiempo real de runAsync.
    await tester.tap(find.text('Ver logro'));
    await tester.pump();
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('60.000 / 50.000'), findsOneWidget);
    expect(find.text('Elegir carrera'), findsNothing);
    expect(find.text('¡Logro conseguido!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('los avisos de logro con acción desaparecen sin pulsarlos', (tester) async {
    final logro = LogroJugadorDesbloqueado.deMetrica(const ProgresoLogroJugador(
      global: true, metrica: MetricaLogroJugador.puntos, objetivo: 50000, llevas: 60000,
    ));
    for (final varios in [false, true]) {
      await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: Builder(builder: (context) => TextButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(varios
              ? avisoVariosLogrosJugador(t(context), [logro, logro], onPressed: () {})
              : avisoLogroJugador(t(context), logro, onPressed: () {})),
          child: const Text('Activar aviso'),
        )),
      )));
      await tester.tap(find.text('Activar aviso'));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsOneWidget);
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsNothing);
    }
  });

  testWidgets('la hazaña de carrera se abre expandida en su apartado', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.runAsync(() async {
      await guardarResumenJugadorGlobal(db, const ResumenJugadorGlobal(
        id: 'primera', apellido: 'Torres', posicion: 'PG', nacionalidad: 'ESP',
        edad: 40, temporadas: 15, retirado: true,
      ));
      await tester.pumpWidget(MaterialApp(home: LogrosJugadorScreen(
        db: db, carreraInicial: 'primera',
        logroInicial: const LogroJugadorDesbloqueado.deHazana(
          global: false, hazana: HazanaJugador.longevidad, objetivo: 1,
        ),
      )));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('Elegir carrera'), findsOneWidget);
    expect(find.text(const TextosEs().hazanaJugador(HazanaJugador.longevidad).titulo), findsOneWidget);
    expect(find.text('¡Logro conseguido!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('los peldaños y la galería caben en un móvil de 390 px',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.runAsync(() async {
      await guardarResumenJugadorGlobal(
        db,
        const ResumenJugadorGlobal(
          id: 'primera',
          apellido: 'Torres',
          posicion: 'PG',
          nacionalidad: 'ESP',
          edad: 38,
          puntos: 60000,
          ganancias: 2000000000,
          retirado: true,
          hallDeLaFama: true,
        ),
      );
      await tester.pumpWidget(MaterialApp(
        home: LogrosJugadorScreen(db: db),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('60.000 / 100.000'), findsOneWidget);
    expect(find.text('250.000'), findsWidgets);
    expect(find.byType(LinearProgressIndicator), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Hazañas'));
    await tester.pumpAndSettle();
    expect(find.text('Robo del draft'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Hazañas'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Por carrera'));
    await tester.pumpAndSettle();
    expect(find.text('Elegir carrera'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('Galería de leyendas'));
    await tester.runAsync(() async {
      await tester.tap(find.text('Galería de leyendas'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('Torres'), findsOneWidget);
    expect(find.text('Galería básica'), findsOneWidget);
    expect(find.text('Galería completa'), findsOneWidget);
    expect(find.text('Hall of Fame'), findsNothing);
    expect(find.text('60.000'), findsNothing);
    await tester.tap(find.textContaining('Inaugurar'));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(find.text('Aceptar'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('Galería básica'), findsNothing);
    expect(find.text('60.000'), findsOneWidget);
    await tester.runAsync(() async {
      final patrimonio = await leerPatrimonioJugador(db);
      expect(patrimonio.galeriaCompleta, isTrue);
      expect(patrimonio.disponible, 1000000000);
      expect(await comprarGaleriaCompletaJugador(db), ResultadoCompraLegado.yaComprado);
    });
    expect(tester.takeException(), isNull);
  });
}
