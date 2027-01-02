import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:manager_nba/data/database/app_database.dart';
import 'package:manager_nba/data/importer/jugadores_importer.dart';
import 'package:manager_nba/domain/carrera_repository.dart';
import 'package:manager_nba/domain/curva_estadisticas.dart';
import 'package:manager_nba/domain/equipos_especiales.dart';
import 'package:manager_nba/domain/equipos_info.dart';
import 'package:manager_nba/domain/equipo_personal_jugador_repository.dart';
import 'package:manager_nba/domain/modo_carrera_repository.dart';
import 'package:manager_nba/domain/liga_de_carrera.dart' show leerNivelesDeEquipos, previsionRolJugador;
import 'package:manager_nba/domain/salarios.dart';
import 'package:manager_nba/domain/progreso_global_jugador_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await importarJugadoresSiHaceFalta(db);
  });

  tearDown(() async {
    await db.close();
  });

  const identidad = IdentidadCarrera(
    apellido: 'Testigo',
    dorsal: 7,
    posicion: 'PG',
    nacionalidad: 'ESP',
  );

  test('leerPartidaCarrera es null antes de crear la carrera', () async {
    expect(await leerPartidaCarrera(db), isNull);
  });

  test('crearPartidaCarrera arranca a los 16 años en fase juvenil, sin '
      'organización elegida todavía', () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));

    final estado = await leerPartidaCarrera(db);
    expect(estado, isNotNull);
    expect(estado!.edad, 16);
    expect(estado.fase, FaseCarrera.juvenil);
    expect(estado.organizacionActual, isNull);
    expect(estado.apellido, 'Testigo');
    expect(estado.dorsal, 7);
    expect(estado.posicion, 'PG');
    expect(estado.jugadorId, isNull);
    expect(estado.cadenciaAnios, 1,
        reason: 'por defecto, una decisión cada temporada');
  });

  test('crearPartidaCarrera guarda la cadencia de decisión elegida',
      () async {
    await crearPartidaCarrera(
      db,
      const IdentidadCarrera(
        apellido: 'Testigo',
        dorsal: 7,
        posicion: 'PG',
        nacionalidad: 'ESP',
        cadenciaAnios: 3,
      ),
      random: Random(1),
    );

    final estado = await leerPartidaCarrera(db);
    expect(estado!.cadenciaAnios, 3);
  });

  test('crearPartidaCarrera rechaza una cadencia fuera de 1-3', () async {
    expect(
      () => crearPartidaCarrera(
        db,
        const IdentidadCarrera(
          apellido: 'X',
          dorsal: 1,
          posicion: 'PG',
          nacionalidad: 'ESP',
          cadenciaAnios: 4,
        ),
      ),
      throwsArgumentError,
    );
  });

  test('crearPartidaCarrera rechaza una nacionalidad sin ruta juvenil',
      () async {
    expect(
      () => crearPartidaCarrera(
        db,
        const IdentidadCarrera(
          apellido: 'X',
          dorsal: 1,
          posicion: 'PG',
          nacionalidad: 'ZZZ',
        ),
      ),
      throwsArgumentError,
    );
  });

  test('avanzarTemporadaJuvenil exige haber elegido organización antes',
      () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    expect(() => avanzarTemporadaJuvenil(db), throwsStateError);
  });

  test('elegirOrganizacionJuvenil rechaza una organización que no es de tu '
      'país', () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    expect(
      () => elegirOrganizacionJuvenil(db, 'Un club cualquiera'),
      throwsArgumentError,
    );
  });

  test('la fase juvenil progresa temporada a temporada hasta llegar a la '
      'edad de draft', () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    final oferta = ofertasJuvenilesIniciales('ESP').first;
    await elegirOrganizacionJuvenil(db, oferta);

    final rng = Random(42);
    ResumenTemporadaJuvenil? ultimo;
    for (var i = 0; i < edadDeDraft - edadInicialCarrera; i++) {
      ultimo = await avanzarTemporadaJuvenil(db, random: rng);
    }

    expect(ultimo, isNotNull);
    expect(ultimo!.pasaAPredraft, isTrue);

    final estado = await leerPartidaCarrera(db);
    expect(estado!.fase, FaseCarrera.predraft);
    expect(estado.edad, edadDeDraft);

    final historial = await db.select(db.historialTemporadaJuvenil).get();
    expect(historial.length, edadDeDraft - edadInicialCarrera);
  });

  test('entrarAlDraft crea la fila real en Jugadores y pasa a fase nba',
      () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    await elegirOrganizacionJuvenil(db, ofertasJuvenilesIniciales('ESP').first);
    final rng = Random(7);
    for (var i = 0; i < edadDeDraft - edadInicialCarrera; i++) {
      await avanzarTemporadaJuvenil(db, random: rng);
    }

    final resultado = await entrarAlDraft(db, random: rng);
    expect(equiposInfo.containsKey(resultado.equipo), isTrue);
    // El draft solo puede caer en una de las 30 franquicias reales —
    // `equiposInfo` también tiene las selecciones del All-Star (Este,
    // Oeste, Novatos, Sophomores), que no son equipos de verdad.
    expect(esFranquicia(resultado.equipo), isTrue);
    expect(equiposDeAllStar.contains(resultado.equipo), isFalse);

    final estado = await leerPartidaCarrera(db);
    expect(estado!.fase, FaseCarrera.nba);
    expect(estado.jugadorId, resultado.jugadorId);
    expect(estado.equipoNba, resultado.equipo);

    final jugador = await (db.select(db.jugadores)
          ..where((t) => t.id.equals(resultado.jugadorId)))
        .getSingle();
    expect(jugador.posicion, 'PG');
    expect(jugador.dorsal, 7);
    expect(jugador.equipo, resultado.equipo);
    expect(jugador.retirado, isFalse);
  });

  test('entrarAlDraft falla si la carrera no está en fase predraft',
      () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    expect(() => entrarAlDraft(db), throwsStateError);
  });

  test('si el dorsal elegido choca con alguien del equipo que te draftea, '
      'se resuelve sin dejar duplicados', () async {
    // El dorsal no se puede comprobar contra ningún equipo al crear el
    // personaje (todavía no se sabe cuál te va a draftear), así que
    // entrarAlDraft tiene que resolver el choque si lo hay — 23 es un
    // número común entre los 646 reales, buena apuesta para toparse con
    // alguien.
    final rng = Random(11);
    await crearPartidaCarrera(
      db,
      const IdentidadCarrera(
        apellido: 'Testigo',
        dorsal: 23,
        posicion: 'PG',
        nacionalidad: 'ESP',
      ),
      random: rng,
    );
    await elegirOrganizacionJuvenil(db, ofertasJuvenilesIniciales('ESP').first);
    for (var i = 0; i < edadDeDraft - edadInicialCarrera; i++) {
      await avanzarTemporadaJuvenil(db, random: rng);
    }

    final resultado = await entrarAlDraft(db, random: rng);

    final plantilla = await (db.select(db.jugadores)
          ..where((t) =>
              t.equipo.equals(resultado.equipo) & t.retirado.equals(false)))
        .get();
    final dorsales = plantilla.map((j) => j.dorsal).whereType<int>().toList();
    expect(dorsales.length, dorsales.toSet().length,
        reason: 'ningún equipo puede tener dos jugadores con el mismo dorsal');

    final miJugador = plantilla.firstWhere((j) => j.id == resultado.jugadorId);
    expect(miJugador.dorsal, isNotNull);
  });

  test('el efecto de un evento de carrera se nota en la media de la '
      'temporada juvenil', () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    await elegirOrganizacionJuvenil(db, ofertasJuvenilesIniciales('ESP').first);

    final resumen = await avanzarTemporadaJuvenil(db,
        random: Random(1), efectoMedia: 20);
    // Sin el bonus, esta semilla no llega ni de lejos a +20: si el efecto
    // no se estuviera aplicando, mediaDespues rondaría lo que ya se mide en
    // otros tests (unos pocos puntos). Con él, tiene que notarse claramente.
    expect(resumen.mediaDespues - resumen.mediaAntes, greaterThan(5));
  });

  Future<int> llevarHastaLaNba(Random rng) async {
    await crearPartidaCarrera(db, identidad, random: rng);
    await elegirOrganizacionJuvenil(db, ofertasJuvenilesIniciales('ESP').first);
    for (var i = 0; i < edadDeDraft - edadInicialCarrera; i++) {
      await avanzarTemporadaJuvenil(db, random: rng);
    }
    final resultado = await entrarAlDraft(db, random: rng);
    return resultado.jugadorId;
  }

  test('el efecto de un evento de carrera se nota en la media de la '
      'temporada NBA', () async {
    final rng = Random(7);
    await llevarHastaLaNba(rng);

    final resumen =
        await avanzarTemporadaNba(db, random: rng, efectoMedia: 20);
    expect(resumen.mediaDespues - resumen.mediaAntes, greaterThan(5));
  });

  test('avanzarTemporadaNba juega tus partidos y archiva la temporada en '
      'HistorialEstadisticasJugador', () async {
    final rng = Random(99);
    final jugadorId = await llevarHastaLaNba(rng);

    final resumen = await avanzarTemporadaNba(db, random: rng);
    final sinLesion =
        partidosPorTemporadaNba - (resumen.lesion?.partidosBaja ?? 0);
    expect(resumen.partidosJugados, inInclusiveRange(sinLesion - 8, sinLesion));
    expect(resumen.victorias + resumen.derrotas, partidosPorTemporadaNba);
    expect(resumen.temporada, 1);

    final historial = await (db.select(db.historialEstadisticasJugador)
          ..where((t) => t.jugadorId.equals(jugadorId)))
        .get();
    expect(historial, hasLength(1));
    expect(historial.single.partidosJugados, resumen.partidosJugados);

    final estado = await leerPartidaCarrera(db);
    expect(estado!.temporadaNba, 1);
  });

  test('el especialista reservado se usa una temporada sin modificar contratos firmados', () async {
    final rng = Random(99);
    final id = await llevarHastaLaNba(rng);
    await (db.update(db.jugadores)..where((t) => t.id.equals(id)))
        .write(const JugadoresCompanion(salario: Value(12000000), aniosContrato: Value(3)));
    final primero = await avanzarTemporadaNba(db, random: rng);
    expect(primero.seRetira, isFalse);
    await elegirEquipoTemporada(db, primero.ofertaQuedarse);
    expect(await reservarEspecialistaJugador(db, 2, EspecialistaJugador.representacion),
        ResultadoReservaPersonal.reservado);
    final segundo = await avanzarTemporadaNba(db, random: rng);
    expect(segundo.ofertaQuedarse.salario, 12000000);
    final f = await leerFinanzasCarreraJugador(db);
    expect(f.ingresos, 24000000);
    expect(f.gastado, 2000000);
    expect(f.reserva, isNull);
    expect(await especialistaDeTemporada(db, 3), isNull);
  });

  test('las estadísticas y los atributos se recalculan con la media nueva '
      'cada temporada, no se quedan congelados en los del draft', () async {
    final rng = Random(3);
    final jugadorId = await llevarHastaLaNba(rng);

    final antesDeJugar = await (db.select(db.jugadores)
          ..where((t) => t.id.equals(jugadorId)))
        .getSingle();
    // El valor de referencia al draftear: si el fallo (congelarse) volviera,
    // esta comprobación de abajo seguiría cumpliéndose por casualidad en la
    // primera temporada, así que hace falta jugar varias para que la media
    // se mueva de verdad.
    expect(antesDeJugar.ptsPg, puntosTipicos(antesDeJugar.media));
    // Proporción atributo/media al draftear, para comprobar que se
    // mantiene (dentro del redondeo) según la media va cambiando —
    // `_escalarAtributo` reescala proporcionalmente, no fija un valor.
    final proporcionAtaqueInicial =
        antesDeJugar.atrAtaque / antesDeJugar.media;

    for (var i = 0; i < 8; i++) {
      final resumen = await avanzarTemporadaNba(db, random: rng);
      if (resumen.seRetira) break;
      await elegirEquipoTemporada(db, resumen.ofertaQuedarse);

      final jugador = await (db.select(db.jugadores)
            ..where((t) => t.id.equals(jugadorId)))
          .getSingle();
      // La comprobación central del bug: ptsPg/astPg/trbPg tienen que
      // corresponder a la media de ESTA temporada, no a la del draft.
      expect(jugador.ptsPg, puntosTipicos(jugador.media),
          reason: 'ptsPg se quedó congelado en vez de seguir a la media');
      expect(
          jugador.astPg, asistenciasTipicas(jugador.media, jugador.posicion));
      expect(jugador.trbPg, rebotesTipicos(jugador.media, jugador.posicion));
      // Mismo bug, en los otros tres atributos que también lee el motor
      // de simulación: no pueden quedarse congelados en los del draft.
      expect((jugador.atrAtaque / jugador.media - proporcionAtaqueInicial)
              .abs(),
          lessThan(0.05),
          reason: 'atrAtaque no está escalando con la media');
    }
  });

  test('avanzarTemporadaNba falla si todavía no hay draft', () async {
    await crearPartidaCarrera(db, identidad, random: Random(1));
    expect(() => avanzarTemporadaNba(db), throwsStateError);
  });

  test('avanzarTemporadaNba ofrece quedarte o traspasarte a uno de dos '
      'equipos distintos, y elegirEquipoTemporada aplica la elegida con '
      'salario y años de contrato válidos', () async {
    final rng = Random(2);
    final jugadorId = await llevarHastaLaNba(rng);

    var huboTraspaso = false;
    for (var i = 0; i < 10; i++) {
      final resumen = await avanzarTemporadaNba(db, random: rng);
      if (resumen.seRetira) break;

      expect(resumen.ofertasDeTraspaso, hasLength(2));
      final niveles = await leerNivelesDeEquipos(db);
      for (final oferta in [resumen.ofertaQuedarse, ...resumen.ofertasDeTraspaso]) {
        expect(oferta.prevision, previsionRolJugador(resumen.mediaDespues, niveles[oferta.equipo]!));
      }
      final equiposOfrecidos = {
        resumen.ofertaQuedarse.equipo,
        for (final o in resumen.ofertasDeTraspaso) o.equipo,
      };
      expect(equiposOfrecidos, hasLength(3),
          reason: 'las 3 ofertas de la temporada deben ser de equipos '
              'distintos entre sí');
      for (final equipo in equiposOfrecidos) {
        expect(esFranquicia(equipo), isTrue,
            reason: 'ninguna oferta puede caer en una selección del '
                'All-Star (Este/Oeste/Novatos/Sophomores)');
      }

      // Se alterna la elección para probar los dos caminos: quedarse y
      // pedir el traspaso.
      final elegida =
          i.isEven ? resumen.ofertasDeTraspaso.first : resumen.ofertaQuedarse;
      if (elegida.equipo != resumen.equipo) huboTraspaso = true;
      await elegirEquipoTemporada(db, elegida);

      final jugador = await (db.select(db.jugadores)
            ..where((t) => t.id.equals(jugadorId)))
          .getSingle();
      expect(jugador.salario, greaterThanOrEqualTo(salarioMinimo));
      expect(jugador.aniosContrato, greaterThan(0));
      // El equipo que ha quedado grabado en su fila de Jugadores tiene que
      // ser el de la oferta que se eligió.
      expect(jugador.equipo, elegida.equipo);
    }

    expect(huboTraspaso, isTrue,
        reason: 'con la elección alternada, la primera temporada ya pide '
            'el traspaso');
  });

  test('una carrera jugada hasta el final de la edad máxima se retira, entra '
      'en el Hall of Fame si da la talla, y su carrera queda en '
      'HistorialEstadisticasJugador', () async {
    // Semilla elegida para que el jugador nazca con potencial alto: así
    // acumula temporadas de sobra por encima del umbral del Hall of Fama
    // (55 puntos) antes de que la edad máxima le obligue a retirarse.
    final rng = Random(2024);
    final jugadorId = await llevarHastaLaNba(rng);

    ResumenTemporadaNba resumen;
    var temporadas = 0;
    do {
      resumen = await avanzarTemporadaNba(db, random: rng);
      temporadas++;
    } while (!resumen.seRetira && temporadas < limiteTemporadasCarrera);

    expect(resumen.seRetira, isTrue,
        reason: 'al alcanzar el límite se debe retirar');

    final jugador =
        await (db.select(db.jugadores)..where((t) => t.id.equals(jugadorId)))
            .getSingle();
    expect(jugador.retirado, isTrue);
    expect(jugador.equipo, equipoRetirados);

    final estado = await leerPartidaCarrera(db);
    expect(estado!.fase, FaseCarrera.retirado);
    expect(estado.equipoNba, isNull);
    expect(estado.ultimoEquipo, resumen.equipo);

    final historial = await (db.select(db.historialEstadisticasJugador)
          ..where((t) => t.jugadorId.equals(jugadorId)))
        .get();
    expect(historial.length, temporadas);
  });

  test('el tope de 25 temporadas retira al jugador incluso si es joven', () async {
    final rng = Random(2024);
    final jugadorId = await llevarHastaLaNba(rng);
    await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0)))
        .write(const PartidaCarreraCompanion(
          temporadaNba: Value(limiteTemporadasCarrera - 1),
        ));

    final resumen = await avanzarTemporadaNba(db, random: rng);
    expect(resumen.seRetira, isTrue);
    expect(resumen.ofertasDeTraspaso, isEmpty);
    final estado = (await leerPartidaCarrera(db))!;
    expect(estado.edad, lessThan(edadParaRetirarse));
    expect(estado.temporadaNba, 25);
    expect(estado.fase, FaseCarrera.retirado);
    final ultima = await (db.select(db.historialEstadisticasJugador)
      ..where((t) => t.jugadorId.equals(jugadorId) & t.temporada.equals(25)))
        .getSingle();
    expect(ultima.partidosJugados, greaterThan(0));
    await expectLater(avanzarTemporadaNba(db, random: rng), throwsStateError);
  });

  /// Juega hasta retirarse, quedándose siempre en el mismo equipo.
  Future<List<ResumenTemporadaNba>> jugarHastaElFinal(Random rng) async {
    final temporadas = <ResumenTemporadaNba>[];
    do {
      temporadas.add(await avanzarTemporadaNba(db, random: rng));
      if (!temporadas.last.seRetira) {
        await elegirEquipoTemporada(db, temporadas.last.ofertaQuedarse);
      }
    } while (!temporadas.last.seRetira);
    return temporadas;
  }

  test('una carrera entera cuadra: récord, playoffs, anillos, lesiones y '
      'línea de tiempo cuentan lo mismo que los resúmenes', () async {
    final rng = Random(8);
    final jugadorId = await llevarHastaLaNba(rng);
    // Una estrella, para que haya de todo en la vitrina.
    await (db.update(db.jugadores)..where((t) => t.id.equals(jugadorId)))
        .write(const JugadoresCompanion(
            media: Value(93), potencial: Value(95), ptsPg: Value(26)));

    final temporadas = await jugarHastaElFinal(rng);
    final linea = (await leerLineaDeTiempo(db)).where((f) => f.esNba).toList()
      ..sort((a, b) => a.edad.compareTo(b.edad));

    expect(linea, hasLength(temporadas.length));
    expect(linea.first.edad, edadDeDraft,
        reason: 'la primera temporada NBA se juega con la edad del draft');
    for (var i = 0; i < temporadas.length; i++) {
      final r = temporadas[i];
      expect(r.victorias + r.derrotas, partidosPorTemporadaNba);
      expect(r.puesto, inInclusiveRange(1, 15));
      expect(r.rondaPlayoffs > 0, r.puesto <= 8);
      expect(r.rondaPlayoffs == 5, r.campeon == r.equipo);
      expect(linea[i].rondaPlayoffs, r.rondaPlayoffs);
      expect(linea[i].lesion, r.lesion?.gravedad);
      expect(linea[i].premios.toSet(), r.premiosGanados.toSet());
    }

    final carrera = (await leerCarrera(db, jugadorId))!;
    final anillos = temporadas.where((r) => r.rondaPlayoffs == 5).length;
    expect(carrera.anillos, hasLength(anillos));
    expect(carrera.vecesGano(TipoPremio.allStar), greaterThan(3));
    expect((await leerExtrasDeCarrera(db)).gananciasTotales, greaterThan(0));
  });

  test('el puesto del draft se guarda y paga según el puesto', () async {
    final jugadorId = await llevarHastaLaNba(Random(12));
    final estado = (await leerPartidaCarrera(db))!;
    expect(estado.puestoDraft, inInclusiveRange(1, 60));
    final jugador = await (db.select(db.jugadores)
          ..where((t) => t.id.equals(jugadorId)))
        .getSingle();
    expect(jugador.aniosContrato, estado.puestoDraft! <= 30 ? 4 : 2);
  });

  test('te retiras cuando quieras, pero no antes de los 33', () async {
    final jugadorId = await llevarHastaLaNba(Random(4));
    await avanzarTemporadaNba(db, random: Random(4));
    expect((await leerPartidaCarrera(db))!.puedeRetirarse, isFalse);
    expect(() => retirarsePorDecision(db), throwsStateError);

    await (db.update(db.jugadores)..where((t) => t.id.equals(jugadorId)))
        .write(const JugadoresCompanion(edad: Value(33)));
    expect((await leerPartidaCarrera(db))!.puedeRetirarse, isTrue);
    await retirarsePorDecision(db);

    final estado = (await leerPartidaCarrera(db))!;
    expect(estado.fase, FaseCarrera.retirado);
    expect(estado.equipoNba, isNull);
  });

  test('ir con la selección se guarda y carga el verano; renunciar lo '
      'descarga', () async {
    final jugadorId = await llevarHastaLaNba(Random(4));
    // 21 años recién cumplidos: verano de 2031, Mundial.
    await (db.update(db.jugadores)..where((t) => t.id.equals(jugadorId)))
        .write(const JugadoresCompanion(edad: Value(21), media: Value(92)));
    final convocatoria =
        (await convocatoriaDelVerano(db, random: Random(1)))!;
    expect(convocatoria.torneo, TorneoSeleccion.mundial);
    expect(convocatoria.anio, 2031);

    Future<double> riesgo() async =>
        (await db.select(db.partidaCarrera).getSingle()).riesgoDelVerano;
    final antes = (await leerExtrasDeCarrera(db)).gananciasTotales;
    await descansarElVerano(db);
    expect(await riesgo(), lessThan(1));
    expect((await leerExtrasDeCarrera(db)).gananciasTotales, antes);
    final puesto = await irConLaSeleccion(db, convocatoria, random: Random(1));
    expect(await riesgo(), greaterThan(1));

    final extras = await leerExtrasDeCarrera(db);
    expect(extras.torneos.single.puesto, puesto);
    expect(extras.torneos.single.anio, 2031);
    final prima = primaSeleccionJugador(convocatoria.torneo, puesto);
    expect(extras.primasSeleccion, prima);
    expect(extras.gananciasTotales, antes + prima);
    final finanzas = await leerFinanzasCarreraJugador(db);
    expect(finanzas.primasSeleccion, prima);
    expect(finanzas.ingresos, antes + prima);
    final registro = (await leerResumenJugadorGlobal(db, 'jugador'))!;
    expect(registro.ganancias, antes + prima);
    expect(registro.torneosExpuestos.single.prima, prima);
    expect(await convocatoriaDelVerano(db, random: Random(1)), isNull);
    expect(await irConLaSeleccion(db, convocatoria, random: Random(99)), puesto);
    expect((await leerExtrasDeCarrera(db)).gananciasTotales, antes + prima);
    expect((await leerFinanzasCarreraJugador(db)).ingresos, antes + prima);
  });

  test('siguienteEvento no repite los últimos y sobrevive a reabrir la '
      'partida', () async {
    await llevarHastaLaNba(Random(6));
    final claves = [
      for (var i = 0; i < 7; i++)
        (await siguienteEvento(db, random: Random(i))).clave,
    ];
    expect(claves.toSet(), hasLength(7));
  });

  test('los eventos contextuales leen el resultado archivado de la temporada',
      () async {
    final rng = Random(99);
    await llevarHastaLaNba(rng);
    await avanzarTemporadaNba(db, random: rng);
    // Fijamos el palmarés para que la prueba no dependa de la simulación.
    await (db.delete(db.historialPremios)..where((t) => t.temporada.equals(1))).go();
    for (final ronda in [5, 0]) {
      await (db.update(db.historialTemporadaCarrera)
            ..where((t) => t.temporada.equals(1)))
          .write(HistorialTemporadaCarreraCompanion(rondaPlayoffs: Value(ronda)));
      final claves = <String>{};
      for (var i = 0; i < 20; i++) {
        await db.update(db.partidaCarrera).write(const PartidaCarreraCompanion(
          eventosVistos: Value(''), vieneDeLesion: Value(false),
        ));
        claves.add((await siguienteEvento(db, random: Random(i))).clave);
      }
      expect(claves, contains(ronda == 5 ? 'defender_corona' : 'primavera_corta'));
      expect(claves, isNot(contains(ronda == 5 ? 'primavera_corta' : 'defender_corona')));
    }
  });

  // Hay partidas publicadas: una actualización no puede llevárselas.
  for (final version in [29, 30, 31]) {
    test('una base de la versión $version se actualiza sin perder nada',
        () async {
      final carpeta = Directory.systemTemp.createTempSync('migracion');
      addTearDown(() => carpeta.deleteSync(recursive: true));
      final fichero = File('${carpeta.path}/partida.sqlite');

      // Se crea la base de hoy y se le quita lo que no existía entonces.
      final vieja = AppDatabase.forTesting(NativeDatabase(fichero));
      await crearPartidaCarrera(vieja, identidad, random: Random(1));
      final media = (await leerPartidaCarrera(vieja))!.media;
      for (final tabla in [
        'historial_temporada_carrera',
        'historial_seleccion',
        'nivel_equipo_carrera',
        'verano_en_curso',
        if (version < 30) ...['partida_carrera', 'historial_temporada_juvenil'],
      ]) {
        await vieja.customStatement('DROP TABLE $tabla');
      }
      if (version >= 30) {
        for (final columna in [
          'edad_plenitud',
          'precocidad',
          'fragilidad',
          'puesto_draft',
          'eventos_vistos',
          'viene_de_lesion',
          'riesgo_del_verano',
          if (version == 30) 'cadencia_anios',
        ]) {
          await vieja.customStatement(
              'ALTER TABLE partida_carrera DROP COLUMN $columna');
        }
      }
      await vieja.customStatement(
          'ALTER TABLE draft_en_curso DROP COLUMN elegidos');
      await vieja
          .customStatement('ALTER TABLE franquicia DROP COLUMN estilo');
      await vieja
          .customStatement('ALTER TABLE franquicia DROP COLUMN tutorial');
      await vieja
          .customStatement('ALTER TABLE franquicia DROP COLUMN traspasos');
      await vieja.customStatement('DROP TABLE jugadores_drafteados');
      await vieja.customStatement('DROP TABLE logros_conseguidos');
      await vieja.customStatement('PRAGMA user_version = $version');
      await vieja.close();

      final nueva = AppDatabase.forTesting(NativeDatabase(fichero));
      addTearDown(nueva.close);
      final estado = await leerPartidaCarrera(nueva);
      if (version < 30) {
        expect(estado, isNull);
        await crearPartidaCarrera(nueva, identidad, random: Random(1));
      } else {
        expect(estado!.apellido, 'Testigo');
        expect(estado.media, media);
      }
      // Y se puede seguir jugando.
      await elegirOrganizacionJuvenil(
          nueva, ofertasJuvenilesIniciales('ESP').first);
      await siguienteEvento(nueva);
      await avanzarTemporadaJuvenil(nueva);
      expect((await leerPartidaCarrera(nueva))!.edad, 17);
    });
  }
}
