import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager_nba/data/database/app_database.dart';
import 'package:manager_nba/domain/patrimonio_jugador_repository.dart';
import 'package:manager_nba/domain/progreso_global_jugador.dart';
import 'package:manager_nba/domain/seleccion_nacional.dart' show PuestoSeleccion;
import 'package:manager_nba/domain/progreso_global_jugador_repository.dart';
import 'package:manager_nba/features/modo_carrera/museo_jugador_panel.dart';
import 'package:manager_nba/features/modo_carrera/museo_vitrina_jugador.dart';
import 'package:material_ui/material_ui.dart';

const jugador = ResumenJugadorGlobal(
  id: 'museo', apellido: 'Torres', posicion: 'PG', nacionalidad: 'ESP',
  edad: 38, dorsal: 7, retirado: true, puntos: 35000, anillos: 1,
  ganancias: 3500000000, hallDeLaFama: true,
  vitrinaTemporadas: [
    TemporadaMuseoJugador(numero: 5, equipo: 'BOS', puntos: 2000,
        asistencias: 700, rebotes: 400, partidos: 82, anillo: true),
  ],
  vitrinaMedallas: [MedallaMuseoJugador('mundial', 'oro', 2030)],
  vitrinaTorneos: [
    TorneoMuseoJugador('mundial', 'oro', 2030, prima: 16000000),
    TorneoMuseoJugador('juegos', 'grupos', 2032, prima: 2000000),
  ],
);

void main() {
  test('el JSON conserva las piezas y acepta fotos de una versión anterior', () {
    final copia = ResumenJugadorGlobal.fromJson(jugador.toJson());
    expect(copia.dorsal, 7);
    expect(copia.vitrinaTemporadas.single.equipo, 'BOS');
    expect(copia.vitrinaTemporadas.single.anillo, isTrue);
    expect(copia.vitrinaMedallas.single.anio, 2030);
    expect(copia.torneosExpuestos.last.prima, 2000000);
    final soloMedallas = ResumenJugadorGlobal.fromJson(jugador.toJson()..remove('vitrinaTorneos'));
    expect(soloMedallas.torneosExpuestos.single.puesto, 'oro');
    expect(soloMedallas.torneosExpuestos.single.prima, isNull);
    final antiguo = jugador.toJson()
      ..remove('dorsal')..remove('vitrinaTemporadas')..remove('vitrinaMedallas')..remove('vitrinaTorneos');
    final previa = ResumenJugadorGlobal.fromJson(antiguo);
    expect(previa.anillos, 1);
    expect(previa.vitrinaTemporadas, isEmpty);
    expect(previa.dorsal, isNull);
  });

  testWidgets('el Salón de la Fama exige abrir la sala antes de exponer miembros',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    Future<void> mostrar() async {
      await tester.runAsync(() async {
        await tester.pumpWidget(MaterialApp(home: Scaffold(
          body: MuseoJugadorPanel(db: db, registro: RegistroJugadores([jugador])),
        )));
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpAndSettle();
      final sala = find.text('Salón de la Fama');
      await tester.ensureVisible(sala);
      await tester.tap(sala);
      await tester.pumpAndSettle();
    }

    await tester.runAsync(() => guardarResumenJugadorGlobal(db, jugador));
    await mostrar();
    expect(find.text('Torres'), findsNothing);
    expect(find.text('Vitrina de bronce'), findsOneWidget);
    expect(find.textContaining('1.000.000.000'), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() async {
      expect(await ampliarSalaMuseoJugador(db, SalaMuseoJugador.fama, 1),
          ResultadoCompraLegado.comprado);
      expect((await leerPatrimonioJugador(db)).disponible, 2500000000);
    });
    await mostrar();
    expect(find.text('Torres'), findsOneWidget);
    expect(find.textContaining('35.000'), findsWidgets);
    expect(find.text('Vitrina de bronce'), findsOneWidget);
    expect(find.text('Exposición iluminada'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('la sala internacional expone medallas, diplomas y primas reales',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.runAsync(() async {
      await guardarResumenJugadorGlobal(db, jugador);
      expect(await ampliarSalaMuseoJugador(db, SalaMuseoJugador.internacional, 1),
          ResultadoCompraLegado.comprado);
      await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: MuseoJugadorPanel(db: db, registro: RegistroJugadores([jugador])),
      )));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    final sala = find.text('Sala internacional');
    await tester.scrollUntilVisible(sala, 320, scrollable: find.byType(Scrollable).first);
    await tester.tap(sala);
    await tester.pumpAndSettle();
    expect(find.text('Primas de selección'), findsOneWidget);
    expect(find.textContaining('18.000.000'), findsOneWidget);
    expect(find.textContaining('16.000.000'), findsOneWidget);
    expect(find.textContaining('Eliminados en la fase de grupos'), findsOneWidget);
    expect(find.byWidgetPredicate((w) =>
        w is VitrinaMuseoJugador && w.puestoSeleccion == PuestoSeleccion.oro),
        findsOneWidget);
    expect(find.byWidgetPredicate((w) =>
        w is VitrinaMuseoJugador && w.puestoSeleccion == PuestoSeleccion.grupos),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('la sala internacional con 53 piezas abre una galería ligera y conserva el patrimonio',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final coleccion = ResumenJugadorGlobal.fromJson(jugador.toJson()
      ..['vitrinaTorneos'] = [
        for (var i = 0; i < 53; i++)
          TorneoMuseoJugador('mundial', 'grupos', 2000 + i,
            prima: 2000000).toJson(),
      ]);
    await tester.runAsync(() async {
      await guardarResumenJugadorGlobal(db, coleccion);
      for (var nivel = 1; nivel <= 3; nivel++) {
        expect(await ampliarSalaMuseoJugador(db, SalaMuseoJugador.internacional, nivel),
            ResultadoCompraLegado.comprado);
      }
      await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: MuseoJugadorPanel(db: db, registro: RegistroJugadores([coleccion])),
      )));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    final listaMuseo = find.byType(Scrollable).first;
    final sala = find.text('Sala internacional');
    await tester.scrollUntilVisible(sala, 320, scrollable: listaMuseo);
    await tester.tap(sala);
    await tester.pumpAndSettle();
    final vitrinas = find.byKey(const ValueKey('vitrina-internacional-3'));
    expect(vitrinas, findsNWidgets(10));
    final boton = find.text('Piezas expuestas · 53');
    await tester.scrollUntilVisible(boton.hitTestable(), 160, scrollable: listaMuseo);
    await tester.pumpAndSettle();
    await tester.tap(boton);
    await tester.pumpAndSettle();
    final galeria = find.byKey(const ValueKey('galeria-museo-internacional'));
    expect(galeria, findsOneWidget);
    expect(find.textContaining('2052'), findsOneWidget);
    expect(vitrinas.evaluate().length, lessThan(53));
    final scroll = find.descendant(of: galeria, matching: find.byType(Scrollable));
    await tester.scrollUntilVisible(find.textContaining('2000').hitTestable(), 400,
      scrollable: scroll, maxScrolls: 80);
    expect(find.textContaining('2000'), findsOneWidget);
    expect(vitrinas.evaluate().length, lessThan(53));
    expect(tester.takeException(), isNull);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(galeria, findsNothing);
    await tester.runAsync(() async {
      final patrimonio = await leerPatrimonioJugador(db);
      expect(patrimonio.nivelSala(SalaMuseoJugador.internacional), 3);
      expect(patrimonio.disponible, 1250000000);
      expect((await leerRegistroJugadores(db)).leyendas.single.torneosExpuestos.length, 53);
    });
  });

  testWidgets('las 24 vitrinas tienen tamaños de nivel distintos sin desbordamientos',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    for (final sala in SalaMuseoJugador.values) {
      await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: Center(child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var nivel = 1; nivel <= 3; nivel++)
              VitrinaMuseoJugador(sala: sala, nivel: nivel, dorsal: '7'),
          ],
        )),
      )));
      await tester.pumpAndSettle();
      final anchos = [
        for (var nivel = 1; nivel <= 3; nivel++)
          tester.getSize(find.byKey(ValueKey('vitrina-${sala.name}-$nivel'))).width,
      ];
      expect(anchos, [76, 94, 110]);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('la sala comprada muestra una pieza auténtica a 390 px', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.runAsync(() async {
      await guardarResumenJugadorGlobal(db, jugador);
      for (var nivel = 1; nivel <= 3; nivel++) {
        expect(await ampliarSalaMuseoJugador(db, SalaMuseoJugador.campeones, nivel),
            ResultadoCompraLegado.comprado);
      }
      expect((await leerPatrimonioJugador(db)).disponible, 1250000000);
      await tester.pumpWidget(MaterialApp(home: Scaffold(
        body: MuseoJugadorPanel(db: db, registro: RegistroJugadores([jugador])),
      )));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('Saldo disponible'), findsOneWidget);
    expect(find.text('Sala de campeones'), findsOneWidget);
    await tester.tap(find.text('Sala de campeones'));
    await tester.pumpAndSettle();
    expect(find.text('Torres'), findsOneWidget);
    expect(find.textContaining('BOS'), findsOneWidget);
    expect(find.text('Exposición monumental'), findsOneWidget);
    expect(find.byKey(const ValueKey('vitrina-campeones-3')), findsOneWidget);
    expect(find.text('Nivel máximo'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
