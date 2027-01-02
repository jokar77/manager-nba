import 'dart:math';

import 'package:drift/drift.dart';

import '../data/database/app_database.dart';
import 'camisetas_repository.dart';
import 'carrera_repository.dart';
import 'curva_estadisticas.dart';
import 'dorsales_repository.dart';
import 'equipo_personal_jugador_repository.dart';
import 'eventos_de_carrera.dart';
import 'hall_fama_repository.dart';
import 'liga_de_carrera.dart';
import 'posiciones.dart';
import 'progresion_de_carrera.dart';
import 'progresion_repository.dart';
import 'rutas_juveniles.dart';
import 'salarios.dart';
import 'seleccion_nacional.dart';
import 'tipo_premio.dart';

export 'eventos_de_carrera.dart'
    show
        Desenlace,
        EventoDeCarrera,
        OpcionDeEventoDeCarrera,
        RiesgoOpcion;
export 'liga_de_carrera.dart' show SituacionEquipo, RolPrevistoJugador, partidosPorTemporadaNba;
export 'progresion_de_carrera.dart' show GravedadLesion, LesionDeCarrera;
export 'rutas_juveniles.dart'
    show rutasJuveniles, ofertasJuvenilesIniciales, TipoOrganizacionJuvenil;
export 'seleccion_nacional.dart'
    show PuestoSeleccion, TorneoSeleccion, medallas, primaSeleccionJugador;
export 'tipo_premio.dart' show TipoPremio;

/// El Modo Carrera: controlas a un único jugador desde los 16 años hasta el
/// retiro, en vez de una franquicia entera. Ver `docs/plan.md` (sesión de
/// creación) para el porqué de cada decisión de alcance.
///
/// La fase NBA no simula las 30 plantillas: se juegan TUS partidos con el
/// motor real, y el resto de la liga se resuelve con un nivel por equipo
/// (`liga_de_carrera.dart`), que basta para que haya clasificación, playoffs
/// y campeón. Al acabar cada temporada eliges tú si te quedas o fichas por
/// una de dos ofertas (ver [OfertaDeEquipo] y [elegirEquipoTemporada]).
///
/// El techo del jugador (`potencial`) es SECRETO: ninguna pantalla de este
/// modo debe enseñarlo ni dar pistas de él.

/// Edad a la que se crea una carrera nueva.
const edadInicialCarrera = 16;

/// Edad de elegibilidad para el draft — mismo rango que usan los prospectos
/// generados por el draft real (`draft_repository.dart`: 19 + 0..2 años).
const edadDeDraft = 19;

/// Desde esta edad puedes retirarte cuando quieras.
const edadParaRetirarse = 33;

/// Tope de temporadas profesionales, sin contar la etapa juvenil.
const limiteTemporadasCarrera = 25;

/// En qué punto de la carrera está la partida.
enum FaseCarrera { juvenil, predraft, nba, retirado }

FaseCarrera _faseDesde(String clave) => FaseCarrera.values
    .firstWhere((f) => f.name == clave, orElse: () => FaseCarrera.juvenil);

/// La identidad elegida al crear la carrera.
class IdentidadCarrera {
  final String apellido;
  final int dorsal;
  final String posicion;
  final String nacionalidad;

  /// Cada cuántas temporadas se para a decidir — 1, 2 o 3. Por defecto 1
  /// (una decisión cada temporada, como hasta ahora) para no romper nada
  /// que ya construyera un `IdentidadCarrera` sin pensar en esto.
  final int cadenciaAnios;

  const IdentidadCarrera({
    required this.apellido,
    required this.dorsal,
    required this.posicion,
    required this.nacionalidad,
    this.cadenciaAnios = 1,
  });
}

/// Todo lo que hace falta para pintar la ficha de la carrera en un único
/// sitio: la fila de `PartidaCarrera`, y si ya hay fila en `Jugadores`
/// (fase nba/retirado), sus datos actuales — que son los que mandan, porque
/// desde el draft en adelante es esa tabla la que evoluciona.
class EstadoCarrera {
  final String apellido;
  final int dorsal;
  final String posicion;
  final String nacionalidad;
  final int edad;
  final FaseCarrera fase;
  final String? organizacionActual;
  final int media;
  final int potencial;
  final String? equipoNba;
  /// Último club profesional de una carrera ya retirada, leído del historial.
  final String? ultimoEquipo;
  final int? jugadorId;
  final int temporadaNba;

  /// Salario y años de contrato REALES, no la estimación de mercado — solo
  /// una vez que hay fila de `Jugadores` (fase NBA). `null` en fase
  /// juvenil/predraft, donde todavía no hay ningún contrato que enseñar.
  final int? salario;
  final int? aniosContrato;

  /// Cada cuántas temporadas se para a decidir — 1, 2 o 3. Ver
  /// `IdentidadCarrera.cadenciaAnios`.
  final int cadenciaAnios;

  /// Puesto en el draft (1-60), o null si todavía no ha pasado por él.
  final int? puestoDraft;

  bool get puedeRetirarse =>
      fase == FaseCarrera.nba && edad >= edadParaRetirarse;

  const EstadoCarrera({
    required this.apellido,
    required this.dorsal,
    required this.posicion,
    required this.nacionalidad,
    required this.edad,
    required this.fase,
    required this.organizacionActual,
    required this.media,
    required this.potencial,
    required this.equipoNba,
    required this.jugadorId,
    required this.temporadaNba,
    required this.cadenciaAnios,
    this.ultimoEquipo,
    this.salario,
    this.aniosContrato,
    this.puestoDraft,
  });
}

/// La partida de carrera de esta ranura, o null si no hay ninguna (ranura
/// vacía o de franquicia).
Future<EstadoCarrera?> leerPartidaCarrera(AppDatabase db) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingleOrNull();
  if (fila == null) return null;

  if (fila.jugadorId != null) {
    final jugador = await (db.select(db.jugadores)
          ..where((t) => t.id.equals(fila.jugadorId!)))
        .getSingleOrNull();
    if (jugador != null) {
      final ultima = jugador.retirado
          ? await (db.select(db.historialEstadisticasJugador)
              ..where((t) => t.jugadorId.equals(jugador.id))
              ..orderBy([(t) => OrderingTerm.desc(t.temporada)])
              ..limit(1)).getSingleOrNull()
          : null;
      return EstadoCarrera(
        apellido: fila.apellido,
        dorsal: jugador.dorsal ?? fila.dorsal,
        posicion: jugador.posicion,
        nacionalidad: fila.nacionalidad,
        edad: jugador.edad,
        fase: _faseDesde(fila.fase),
        organizacionActual: fila.organizacionJuvenilActual,
        media: jugador.media,
        potencial: jugador.potencial,
        equipoNba: jugador.retirado ? null : jugador.equipo,
        ultimoEquipo: ultima?.equipo,
        jugadorId: jugador.id,
        temporadaNba: fila.temporadaNba,
        cadenciaAnios: fila.cadenciaAnios,
        salario: jugador.salario,
        aniosContrato: jugador.aniosContrato,
        puestoDraft: fila.puestoDraft,
      );
    }
  }

  return EstadoCarrera(
    apellido: fila.apellido,
    dorsal: fila.dorsal,
    posicion: fila.posicion,
    nacionalidad: fila.nacionalidad,
    edad: fila.edad,
    fase: _faseDesde(fila.fase),
    organizacionActual: fila.organizacionJuvenilActual,
    media: fila.media,
    potencial: fila.potencial,
    equipoNba: null,
    jugadorId: null,
    temporadaNba: fila.temporadaNba,
    cadenciaAnios: fila.cadenciaAnios,
  );
}

/// Una fila de la línea de tiempo de la carrera: una temporada, la edad que
/// tenías y dónde jugaste. Junta las dos fuentes de datos que ya existen
/// (`HistorialTemporadaJuvenil` para la fase juvenil,
/// `HistorialEstadisticasJugador` para la NBA) en una sola lista ordenada,
/// para pintar el resumen temporada a temporada que ya enseña Copero.
class FilaLineaDeTiempo {
  final int edad;
  final String lugar;
  final int media;
  final double ptsPg;
  final double astPg;
  final double trbPg;
  final int partidos;

  /// Lo destacado de esa temporada, solo en la NBA.
  final int rondaPlayoffs;
  final GravedadLesion? lesion;
  final List<TipoPremio> premios;

  /// El torneo con la selección del verano siguiente, si lo hubo.
  final TorneoSeleccion? torneo;
  final PuestoSeleccion? puestoSeleccion;

  bool get esNba => partidos > 0;
  bool get campeon => rondaPlayoffs == 5;

  const FilaLineaDeTiempo({
    required this.edad,
    required this.lugar,
    required this.media,
    required this.ptsPg,
    required this.astPg,
    required this.trbPg,
    required this.partidos,
    this.rondaPlayoffs = 0,
    this.lesion,
    this.premios = const [],
    this.torneo,
    this.puestoSeleccion,
  });
}

/// La línea de tiempo completa de la partida en curso, de más reciente a
/// más antigua.
Future<List<FilaLineaDeTiempo>> leerLineaDeTiempo(AppDatabase db) async {
  final filas = <FilaLineaDeTiempo>[];

  final juveniles = await db.select(db.historialTemporadaJuvenil).get();
  for (final t in juveniles) {
    filas.add(FilaLineaDeTiempo(
      edad: t.edad,
      lugar: t.organizacion,
      media: t.media,
      ptsPg: t.ptsPg,
      astPg: t.astPg,
      trbPg: t.trbPg,
      partidos: 0,
    ));
  }

  final estado = await leerPartidaCarrera(db);
  if (estado?.jugadorId != null) {
    final temporadas = await (db.select(db.historialEstadisticasJugador)
          ..where((t) => t.jugadorId.equals(estado!.jugadorId!)))
        .get();
    final extras = {
      for (final x in await db.select(db.historialTemporadaCarrera).get())
        x.temporada: x,
    };
    final premios = <int, List<TipoPremio>>{};
    for (final p in await (db.select(db.historialPremios)
          ..where((t) => t.jugadorId.equals(estado!.jugadorId!)))
        .get()) {
      premios
          .putIfAbsent(p.temporada, () => [])
          .add(TipoPremio.desdeNombre(p.tipo));
    }
    final torneos = {
      for (final x in await db.select(db.historialSeleccion).get()) x.edad: x,
    };
    for (final t in temporadas) {
      // La temporada 1 se juega con la edad del draft.
      final edad = edadDeDraft + t.temporada - 1;
      final extra = extras[t.temporada];
      final torneo = torneos[edad + 1];
      filas.add(FilaLineaDeTiempo(
        edad: edad,
        rondaPlayoffs: extra?.rondaPlayoffs ?? 0,
        lesion: extra?.lesion == null
            ? null
            : GravedadLesion.values.byName(extra!.lesion!),
        premios: premios[t.temporada] ?? const [],
        torneo: torneo == null
            ? null
            : TorneoSeleccion.values.byName(torneo.torneo),
        puestoSeleccion: torneo == null
            ? null
            : PuestoSeleccion.values.byName(torneo.puesto),
        lugar: t.equipo,
        media: t.media,
        ptsPg: t.partidosJugados == 0 ? 0 : t.puntosTotales / t.partidosJugados,
        astPg: t.partidosJugados == 0
            ? 0
            : t.asistenciasTotales / t.partidosJugados,
        trbPg: t.partidosJugados == 0
            ? 0
            : t.rebotesTotales / t.partidosJugados,
        partidos: t.partidosJugados,
      ));
    }
  }

  filas.sort((a, b) => b.edad.compareTo(a.edad));
  return filas;
}

int _atributoInicial(int media, Random rng) =>
    (media + rng.nextInt(9) - 4).clamp(20, 60);

/// Crea la carrera a los 16 años, sin organización juvenil todavía (hace
/// falta [elegirOrganizacionJuvenil] para eso). Solo puede haber una
/// carrera por ranura, igual que una franquicia — llamarla dos veces
/// reemplaza la identidad de la primera.
Future<void> crearPartidaCarrera(
  AppDatabase db,
  IdentidadCarrera identidad, {
  Random? random,
}) async {
  if (!rutasJuveniles.containsKey(identidad.nacionalidad)) {
    throw ArgumentError(
        'Nacionalidad sin ruta juvenil: ${identidad.nacionalidad}');
  }
  if (!posicionesEquipo.contains(identidad.posicion)) {
    throw ArgumentError('Posición desconocida: ${identidad.posicion}');
  }
  if (identidad.cadenciaAnios < 1 || identidad.cadenciaAnios > 3) {
    throw ArgumentError(
        'Cadencia fuera de rango (1-3): ${identidad.cadenciaAnios}');
  }
  final rng = random ?? Random();

  // Un chaval de 16 años: muy por debajo de nivel NBA. Hasta dónde puede
  // llegar se sortea aquí y no se le dice a nadie.
  final media = 38 + rng.nextInt(8);
  final talento = sortearTalento(rng);

  await db.transaction(() async {
    await db.customStatement('DELETE FROM equipo_personal_jugador');
    await db.into(db.partidaCarrera).insertOnConflictUpdate(
          PartidaCarreraCompanion.insert(
            id: const Value(0),
            apellido: identidad.apellido,
            dorsal: identidad.dorsal,
            posicion: identidad.posicion,
            nacionalidad: identidad.nacionalidad,
            edad: const Value(edadInicialCarrera),
            fase: const Value('juvenil'),
            media: Value(media),
            potencial: Value(talento.techo),
            edadPlenitud: Value(talento.edadPlenitud),
            precocidad: Value(talento.precocidad),
            fragilidad: Value(talento.fragilidad),
            atrTiro3: Value(_atributoInicial(media, rng)),
            atrAtaque: Value(_atributoInicial(media, rng)),
            atrDefensa: Value(_atributoInicial(media, rng)),
            cadenciaAnios: Value(identidad.cadenciaAnios),
          ),
        );
  });
}

/// Elige [organizacion] (una de las de `rutasJuveniles[nacionalidad]`) como
/// destino juvenil. Hace falta antes de la primera [avanzarTemporadaJuvenil].
Future<void> elegirOrganizacionJuvenil(
  AppDatabase db,
  String organizacion,
) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  final ruta = rutasJuveniles[fila.nacionalidad]!;
  if (!ruta.organizaciones.contains(organizacion)) {
    throw ArgumentError(
        '$organizacion no es una oferta válida para ${fila.nacionalidad}');
  }
  await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0))).write(
    PartidaCarreraCompanion(organizacionJuvenilActual: Value(organizacion)),
  );
}

bool _esSeria(LesionDeCarrera? lesion) =>
    lesion != null && lesion.gravedad != GravedadLesion.leve;

int _escalarAtributo(int valor, double factor) =>
    (valor * factor).round().clamp(1, 99);

/// Cuántos eventos se recuerdan para no repetirlos.
const _memoriaDeEventos = 7;

/// El evento de la temporada que empieza, según el momento de la carrera, y
/// lo apunta como visto.
Future<EventoDeCarrera> siguienteEvento(AppDatabase db,
    {Random? random}) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  final estado = (await leerPartidaCarrera(db))!;
  final contextos = <ContextoEventoJugador>{};
  if (estado.fase == FaseCarrera.nba &&
      fila.temporadaNba > 0 &&
      estado.jugadorId != null) {
    final anterior = await (db.select(db.historialTemporadaCarrera)
          ..where((t) => t.temporada.equals(fila.temporadaNba)))
        .getSingleOrNull();
    if (anterior?.rondaPlayoffs == 5) {
      contextos.add(ContextoEventoJugador.campeon);
    }
    if (anterior?.rondaPlayoffs == 0) {
      contextos.add(ContextoEventoJugador.sinPlayoffs);
    }
    final estadisticas = await (db.select(db.historialEstadisticasJugador)
          ..where((t) => t.jugadorId.equals(estado.jugadorId!) &
              t.temporada.equals(fila.temporadaNba)))
        .getSingleOrNull();
    if (estadisticas != null &&
        estado.equipoNba != null &&
        estadisticas.equipo != estado.equipoNba) {
      contextos.add(ContextoEventoJugador.cambioEquipo);
    }
    final premios = await (db.select(db.historialPremios)
          ..where((t) => t.jugadorId.equals(estado.jugadorId!) &
              t.temporada.equals(fila.temporadaNba) &
              t.tipo.equals(TipoPremio.mvp.name)))
        .get();
    if (premios.isNotEmpty) {
      contextos.add(ContextoEventoJugador.mvp);
    }
  }
  final vistos = fila.eventosVistos.split(',').where((c) => c.isNotEmpty);
  final evento = elegirEventoDeCarrera(
    random ?? Random(),
    MomentoDeCarrera(
      enLaNba: estado.fase == FaseCarrera.nba,
      edad: estado.edad,
      media: estado.media,
      vieneDeLesion: fila.vieneDeLesion,
      contextos: contextos,
    ),
    recientes: vistos,
  );
  final memoria = [evento.clave, ...vistos.where((c) => c != evento.clave)]
      .take(_memoriaDeEventos);
  await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0)))
      .write(PartidaCarreraCompanion(eventosVistos: Value(memoria.join(','))));
  return evento;
}

/// Lo que ha pasado en una temporada juvenil, para poder contarlo.
class ResumenTemporadaJuvenil {
  final int edad;
  final int mediaAntes;
  final int mediaDespues;
  final double ptsPg;
  final double astPg;
  final double trbPg;
  final bool pasaAPredraft;
  final LesionDeCarrera? lesion;

  const ResumenTemporadaJuvenil({
    required this.edad,
    required this.mediaAntes,
    required this.mediaDespues,
    required this.ptsPg,
    required this.astPg,
    required this.trbPg,
    required this.pasaAPredraft,
    this.lesion,
  });
}

/// Avanza un año de la fase juvenil: progresión (ver
/// `mediaTrasUnAnoDeCarrera`) y una temporada de referencia
/// archivada en `HistorialTemporadaJuvenil`. Al llegar a [edadDeDraft] pasa
/// a fase `predraft`.
///
/// [efectoMedia] es el bonus (o penalización) de la decisión de un evento
/// de carrera que el jugador haya elegido para esta temporada — ver
/// `eventos_de_carrera.dart`. Se suma DESPUÉS de la progresión normal, así
/// que nunca sustituye el crecimiento natural, solo lo empuja un poco.
/// [efectoTecho] mueve el techo secreto y [riesgoLesion] es la probabilidad
/// añadida de hacerte daño de verdad.
Future<ResumenTemporadaJuvenil> avanzarTemporadaJuvenil(
  AppDatabase db, {
  Random? random,
  int efectoMedia = 0,
  int efectoTecho = 0,
  double riesgoLesion = 0,
}) =>
    db.transaction(() => _avanzarTemporadaJuvenil(db,
        random: random,
        efectoMedia: efectoMedia,
        efectoTecho: efectoTecho,
        riesgoLesion: riesgoLesion));

Future<ResumenTemporadaJuvenil> _avanzarTemporadaJuvenil(
  AppDatabase db, {
  Random? random,
  int efectoMedia = 0,
  int efectoTecho = 0,
  double riesgoLesion = 0,
}) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  if (_faseDesde(fila.fase) != FaseCarrera.juvenil) {
    throw StateError('La carrera no está en fase juvenil');
  }
  if (fila.organizacionJuvenilActual == null) {
    throw StateError('Todavía no se ha elegido organización juvenil');
  }
  final rng = random ?? Random();

  final nuevaEdad = fila.edad + 1;
  final lesion = sortearLesion(
    rng: rng,
    edad: fila.edad,
    fragilidad: fila.fragilidad,
    riesgoExtra: riesgoLesion,
  );
  final techo = techoTrasEfecto(fila.potencial, efectoTecho, rng) -
      (lesion?.perdidaTecho ?? 0);
  final nuevaMedia = mediaTrasUnAnoDeCarrera(
        media: fila.media,
        techo: techo,
        nuevaEdad: nuevaEdad,
        edadPlenitud: fila.edadPlenitud,
        precocidad: fila.precocidad,
        factorLongevidad: 1.0,
        rng: rng,
        efectoMedia: efectoMedia,
      ) -
      (lesion?.perdidaMedia ?? 0);
  final factor = fila.media == 0 ? 1.0 : nuevaMedia / fila.media;

  final ptsPg = puntosTipicos(nuevaMedia);
  final astPg = asistenciasTipicas(nuevaMedia, fila.posicion);
  final trbPg = rebotesTipicos(nuevaMedia, fila.posicion);

  await db.into(db.historialTemporadaJuvenil).insert(
        HistorialTemporadaJuvenilCompanion.insert(
          edad: fila.edad,
          organizacion: fila.organizacionJuvenilActual!,
          media: nuevaMedia,
          ptsPg: ptsPg,
          astPg: astPg,
          trbPg: trbPg,
        ),
      );

  final pasaAPredraft = nuevaEdad >= edadDeDraft;
  await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0))).write(
    PartidaCarreraCompanion(
      edad: Value(nuevaEdad),
      media: Value(nuevaMedia),
      potencial: Value(max(techo, nuevaMedia)),
      vieneDeLesion: Value(_esSeria(lesion)),
      atrAtaque: Value(_escalarAtributo(fila.atrAtaque, factor)),
      atrDefensa: Value(_escalarAtributo(fila.atrDefensa, factor)),
      atrTiro3: Value(_escalarAtributo(fila.atrTiro3, factor)),
      fase: Value(pasaAPredraft ? 'predraft' : 'juvenil'),
    ),
  );

  return ResumenTemporadaJuvenil(
    edad: fila.edad,
    mediaAntes: fila.media,
    mediaDespues: nuevaMedia,
    ptsPg: ptsPg,
    astPg: astPg,
    trbPg: trbPg,
    pasaAPredraft: pasaAPredraft,
    lesion: lesion,
  );
}

/// En qué puesto te eligen: manda lo que se ve a los 19 años, no tu techo,
/// así que un número 1 puede quedarse en nada y un segunda ronda explotar.
/// Siempre te elige alguien.
int _puestoDeDraft(int media, Random rng) {
  final visto = media + (rng.nextDouble() + rng.nextDouble() - 1) * 4;
  final caida = ((79 - visto) / 17).clamp(0.0, 1.0);
  return (1 + pow(caida, 1.3) * 59).round();
}

/// El resultado de entrar al draft.
class ResultadoDraft {
  final String equipo;
  final int jugadorId;
  final int puesto;

  const ResultadoDraft({
    required this.equipo,
    required this.jugadorId,
    required this.puesto,
  });
}

/// Entra al draft: sale tu puesto (1-60) y, con él, el equipo — cuanto
/// antes te eligen, peor suele ser, como en el draft real. El equipo
/// que "te draftea" crea tu fila real en `Jugadores` — a partir de aquí el
/// resto del juego (progresión, Hall of Fama, camiseta retirada...) te trata
/// exactamente igual que a cualquier otro jugador.
Future<ResultadoDraft> entrarAlDraft(AppDatabase db, {Random? random}) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  if (_faseDesde(fila.fase) != FaseCarrera.predraft) {
    throw StateError('La carrera no está lista para el draft');
  }
  final rng = random ?? Random();

  final puesto = _puestoDeDraft(fila.media, rng);
  final niveles = await leerNivelesDeEquipos(db);
  // Orden del draft: de peor a mejor, con algo de lotería.
  final sorteo = {
    for (final n in niveles.entries) n.key: n.value + rng.nextDouble() * 2.5,
  };
  final orden = sorteo.keys.toList()
    ..sort((a, b) => sorteo[a]!.compareTo(sorteo[b]!));
  final equipo = orden[(puesto - 1) % orden.length];
  final primeraRonda = puesto <= orden.length;

  final jugadorId = await db.into(db.jugadores).insert(
        JugadoresCompanion.insert(
          nombreFicticio: fila.apellido,
          nombreReal: '',
          posicion: fila.posicion,
          equipo: equipo,
          edad: fila.edad,
          media: fila.media,
          potencial: fila.potencial,
          atrTiro3: fila.atrTiro3,
          atrAtaque: fila.atrAtaque,
          atrDefensa: fila.atrDefensa,
          ptsPg: puntosTipicos(fila.media),
          astPg: asistenciasTipicas(fila.media, fila.posicion),
          trbPg: rebotesTipicos(fila.media, fila.posicion),
          factorLongevidad: 0.9 + rng.nextDouble() * 0.25,
          edadRetiro: 35 + rng.nextInt(6),
          dorsal: Value(fila.dorsal),
          salario: Value(primeraRonda
              ? salarioDeRookiePrimeraRonda((puesto - 1) / (orden.length - 1))
              : salarioMinimo),
          aniosContrato: Value(primeraRonda ? 4 : 2),
        ),
      );
  // El dorsal elegido en la creación del personaje puede coincidir con el
  // de alguien que ya esté en ese equipo (no se comprobó contra ningún
  // equipo en concreto porque en ese momento todavía no se sabía cuál te
  // draftearía). Mismo mecanismo que ya usa el draft real para sus
  // rookies: si hay choque, se queda con el número quien tenga mejor
  // media y al otro se le asigna uno libre.
  await asignarDorsalesQueFalten(db, random: rng);

  await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0))).write(
    PartidaCarreraCompanion(
      fase: const Value('nba'),
      jugadorId: Value(jugadorId),
      puestoDraft: Value(puesto),
    ),
  );

  return ResultadoDraft(
      equipo: equipo, jugadorId: jugadorId, puesto: puesto);
}

/// Una oferta de equipo de fin de temporada: quedarte donde estás o fichar
/// por uno de los dos que se te ofrecen (ver [avanzarTemporadaNba]).
class OfertaDeEquipo {
  final String equipo;
  final int salario;
  final int aniosContrato;

  /// Qué puedes esperar de ese equipo la temporada que viene.
  final SituacionEquipo situacion;
  final ({RolPrevistoJugador rol, int minutos})? prevision;

  const OfertaDeEquipo({
    required this.equipo,
    required this.salario,
    required this.aniosContrato,
    required this.situacion,
    this.prevision,
  });
}

/// Lo que ha pasado en una temporada NBA.
class ResumenTemporadaNba {
  final int temporada;
  final int edad;
  final int partidosJugados;
  final int puntosTotales;
  final int asistenciasTotales;
  final int rebotesTotales;
  final int victorias;
  final int derrotas;
  final int mediaAntes;
  final int mediaDespues;
  final String equipo;
  final bool seRetira;

  /// La decisión de fin de temporada: quedarte (misma plaza, con el salario
  /// que toque) o fichar por una de las dos ofertas de [ofertasDeTraspaso].
  /// [ofertasDeTraspaso] va vacía si [seRetira] es verdad — ya no hay
  /// equipo que elegir.
  final OfertaDeEquipo ofertaQuedarse;
  final List<OfertaDeEquipo> ofertasDeTraspaso;

  /// Los premios de esta temporada (puede ir vacía). Ver la nota de alcance
  /// sobre cómo se deciden en [avanzarTemporadaNba].
  final List<TipoPremio> premiosGanados;

  /// Puesto en tu conferencia, y hasta dónde llegó el equipo: 0 sin
  /// playoffs, 1-3 eliminado en esa ronda, 4 finalista, 5 campeón.
  final int puesto;
  final int rondaPlayoffs;
  final String campeon;
  final double ptsPgPlayoffs;
  final LesionDeCarrera? lesion;

  const ResumenTemporadaNba({
    required this.temporada,
    required this.edad,
    required this.partidosJugados,
    required this.puntosTotales,
    required this.asistenciasTotales,
    required this.rebotesTotales,
    required this.victorias,
    required this.derrotas,
    required this.mediaAntes,
    required this.mediaDespues,
    required this.equipo,
    required this.seRetira,
    required this.ofertaQuedarse,
    this.ofertasDeTraspaso = const [],
    this.premiosGanados = const [],
    required this.puesto,
    required this.rondaPlayoffs,
    required this.campeon,
    required this.ptsPgPlayoffs,
    this.lesion,
  });

  double get ptsPg => partidosJugados == 0 ? 0 : puntosTotales / partidosJugados;
  double get astPg =>
      partidosJugados == 0 ? 0 : asistenciasTotales / partidosJugados;
  double get trbPg => partidosJugados == 0 ? 0 : rebotesTotales / partidosJugados;
}

/// Avanza una temporada NBA completa: lesiones, los
/// [partidosPorTemporadaNba] partidos, playoffs, premios, progresión y
/// comprobación del retiro. Si te retiras, evalúa Hall of Fame y camiseta
/// retirada en el mismo paso.
///
/// Si sigues activo, NO decide equipo/contrato por su cuenta: deja en el
/// resumen la oferta de quedarte y dos de traspaso, y hay que llamar a
/// [elegirEquipoTemporada] con la elegida para que se aplique.
///
/// [efectoMedia], [efectoTecho] y [riesgoLesion] salen del desenlace del
/// evento de esta temporada — ver `eventos_de_carrera.dart`.
///
/// Va entera en una transacción: cerrar el juego a media temporada no puede
/// dejar los partidos archivados y al jugador sin envejecer.
Future<ResumenTemporadaNba> avanzarTemporadaNba(
  AppDatabase db, {
  Random? random,
  int efectoMedia = 0,
  int efectoTecho = 0,
  double riesgoLesion = 0,
}) =>
    db.transaction(() => _avanzarTemporadaNba(
          db,
          rng: random ?? Random(),
          efectoMedia: efectoMedia,
          efectoTecho: efectoTecho,
          riesgoLesion: riesgoLesion,
        ));

Future<ResumenTemporadaNba> _avanzarTemporadaNba(
  AppDatabase db, {
  required Random rng,
  required int efectoMedia,
  required int efectoTecho,
  required double riesgoLesion,
}) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  if (_faseDesde(fila.fase) != FaseCarrera.nba || fila.jugadorId == null) {
    throw StateError('La carrera no está en fase NBA');
  }
  final jugador = await (db.select(db.jugadores)
        ..where((t) => t.id.equals(fila.jugadorId!)))
      .getSingle();
  if (fila.temporadaNba >= limiteTemporadasCarrera) {
    throw StateError('Se ha alcanzado el límite de temporadas de carrera');
  }
  final temporada = fila.temporadaNba + 1;
  final especialista = await especialistaDeTemporada(db, temporada);

  // 1) ¿Te lesionas? Y la temporada del equipo, contigo o sin ti.
  final lesion = sortearLesion(
    rng: rng,
    edad: jugador.edad,
    fragilidad: fila.fragilidad * fila.riesgoDelVerano *
        (especialista?.factorFragilidad ?? 1.0),
    riesgoExtra: riesgoLesion,
  );
  final niveles = await leerNivelesDeEquipos(db);
  final equipo = jugarTemporadaDeLiga(
    protagonista: jugador,
    niveles: niveles,
    rng: rng,
    partidosBaja: lesion?.partidosBaja ?? 0,
    descansos: descansosDeLaTemporada(rng: rng, edad: jugador.edad),
    bajaEnPlayoffs: lesion?.gravedad == GravedadLesion.grave,
  );
  final numeros = equipo.regular;

  final anteriores = await (db.select(db.historialEstadisticasJugador)
        ..where((t) => t.jugadorId.equals(jugador.id))
        ..orderBy([(t) => OrderingTerm.desc(t.temporada)])
        ..limit(1))
      .get();
  await db.into(db.historialEstadisticasJugador).insert(
        HistorialEstadisticasJugadorCompanion.insert(
          temporada: temporada,
          jugadorId: jugador.id,
          equipo: jugador.equipo,
          media: jugador.media,
          partidosJugados: numeros.partidos,
          puntosTotales: numeros.puntos,
          asistenciasTotales: numeros.asistencias,
          rebotesTotales: numeros.rebotes,
        ),
      );
  await db.into(db.historialTemporadaCarrera).insert(
        HistorialTemporadaCarreraCompanion.insert(
          temporada: Value(temporada),
          victorias: equipo.victorias,
          derrotas: partidosPorTemporadaNba - equipo.victorias,
          puesto: equipo.puesto,
          rondaPlayoffs: equipo.rondaPlayoffs,
          lesion: Value(lesion?.gravedad.name),
          partidosBaja: Value(lesion?.partidosBaja ?? 0),
          salario: jugador.salario,
        ),
      );
  if (equipo.esCampeon) {
    // Solo en la base de esta ranura: el registro compartido alimenta los
    // trofeos del selector de Franquicia, y este anillo no es de ese modo.
    await db.into(db.historialCampeones).insert(
          HistorialCampeonesCompanion.insert(
            equipo: jugador.equipo,
            tipo: 'nba',
            fecha: DateTime.now(),
            temporada: Value(temporada),
            logradoPorUsuario: const Value(true),
          ),
        );
  }

  // 2) Premios.
  final premiosGanados = _premiosDeLaTemporada(
    jugador: jugador,
    temporada: temporada,
    equipo: equipo,
    mediaAnterior: anteriores.firstOrNull?.media,
    rng: rng,
  );
  for (final premio in premiosGanados) {
    await db.into(db.historialPremios).insert(
          HistorialPremiosCompanion.insert(
            temporada: temporada,
            tipo: premio.name,
            jugadorId: jugador.id,
            nombreJugador: jugador.nombreFicticio,
            equipo: jugador.equipo,
          ),
        );
  }

  // 3) Progresión, y lo que se haya llevado la lesión.
  final nuevaEdad = jugador.edad + 1;
  final techo = techoTrasEfecto(jugador.potencial, efectoTecho, rng) -
      (lesion?.perdidaTecho ?? 0);
  final nuevaMedia = mediaTrasUnAnoDeCarrera(
        media: jugador.media,
        techo: techo,
        nuevaEdad: nuevaEdad,
        edadPlenitud: fila.edadPlenitud,
        precocidad: fila.precocidad,
        factorLongevidad: jugador.factorLongevidad,
        rng: rng,
        efectoMedia: efectoMedia + (especialista?.efectoMedia ?? 0),
      ) -
      (lesion?.perdidaMedia ?? 0);

  // Las estadísticas y los atributos siguen a la media: son lo que lee el
  // motor para decidir tus números en cada partido. Los puntos, asistencias
  // y rebotes van POR LA CURVA conservando el "estilo", igual que en
  // `envejecerLiga`.
  final factor = jugador.media == 0 ? 1.0 : nuevaMedia / jugador.media;
  double porLaCurva(double valor, double antes, double despues) =>
      despues * estiloRespectoASuNivel(valor, antes);
  final evolucion = JugadoresCompanion(
    edad: Value(nuevaEdad),
    media: Value(nuevaMedia),
    potencial: Value(max(techo, nuevaMedia)),
    ptsPg: Value(porLaCurva(jugador.ptsPg, puntosTipicos(jugador.media),
            puntosTipicos(nuevaMedia))
        .clamp(0.0, maxPuntosPorPartido)),
    astPg: Value(porLaCurva(
        jugador.astPg,
        asistenciasTipicas(jugador.media, jugador.posicion),
        asistenciasTipicas(nuevaMedia, jugador.posicion))),
    trbPg: Value(porLaCurva(
        jugador.trbPg,
        rebotesTipicos(jugador.media, jugador.posicion),
        rebotesTipicos(nuevaMedia, jugador.posicion))),
    atrAtaque: Value(_escalarAtributo(jugador.atrAtaque, factor)),
    atrDefensa: Value(_escalarAtributo(jugador.atrDefensa, factor)),
    atrTiro3: Value(_escalarAtributo(jugador.atrTiro3, factor)),
  );
  await (db.update(db.jugadores)..where((t) => t.id.equals(jugador.id)))
      .write(evolucion);
  await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0))).write(
    PartidaCarreraCompanion(
      edad: Value(nuevaEdad),
      temporadaNba: Value(temporada),
      vieneDeLesion: Value(_esSeria(lesion)),
      riesgoDelVerano: const Value(1.0),
    ),
  );

  // 4) ¿Se acabó? O te lo dice el cuerpo, o la liga ya no tiene sitio para
  // tu nivel, o llegas al tope de edad o de temporadas.
  final porEdad = nuevaEdad > jugador.edadRetiro &&
      nuevaMedia < mediaQueAguantaElRetiro;
  final sinSitio = nuevaEdad > edadParaRetirarse && nuevaMedia < 66;
  final seRetira = porEdad ||
      sinSitio ||
      nuevaEdad > edadMaximaEnActivo ||
      temporada >= limiteTemporadasCarrera;

  // 5) El verano: la liga se mueve y llegan las ofertas.
  final nivelesNuevos = await moverNivelesDeEquipos(db, niveles, rng);
  final aniosRestantes = jugador.aniosContrato - 1;
  final renueva = aniosRestantes <= 0;
  final valorBase = salarioEstimado(media: nuevaMedia, edad: nuevaEdad);
  final valorDeMercado = (especialista?.mejorarOferta(valorBase) ?? valorBase)
      .clamp(salarioMinimo, salarioMaximo);
  final ofertaQuedarse = OfertaDeEquipo(
    equipo: jugador.equipo,
    salario: renueva ? valorDeMercado : jugador.salario,
    aniosContrato:
        renueva ? aniosContratoEstimados(edad: nuevaEdad) : aniosRestantes,
    situacion: situacionDe(jugador.equipo, nivelesNuevos),
    prevision: previsionRolJugador(nuevaMedia, nivelesNuevos[jugador.equipo] ?? nivelMedioDeLiga),
  );

  if (seRetira) {
    await _retirar(db, jugadorId: jugador.id, temporada: temporada);
  }

  return ResumenTemporadaNba(
    temporada: temporada,
    edad: nuevaEdad,
    partidosJugados: numeros.partidos,
    puntosTotales: numeros.puntos,
    asistenciasTotales: numeros.asistencias,
    rebotesTotales: numeros.rebotes,
    victorias: equipo.victorias,
    derrotas: partidosPorTemporadaNba - equipo.victorias,
    mediaAntes: jugador.media,
    mediaDespues: nuevaMedia,
    equipo: jugador.equipo,
    seRetira: seRetira,
    ofertaQuedarse: ofertaQuedarse,
    ofertasDeTraspaso: seRetira
        ? const []
        : _ofertasDeTraspaso(
            miEquipo: jugador.equipo,
            niveles: nivelesNuevos,
            media: nuevaMedia,
            edad: nuevaEdad,
            valorDeMercado: valorDeMercado,
            rng: rng,
          ),
    premiosGanados: premiosGanados,
    puesto: equipo.puesto,
    rondaPlayoffs: equipo.rondaPlayoffs,
    campeon: equipo.campeon,
    ptsPgPlayoffs: equipo.playoffs.ptsPg,
    lesion: lesion,
  );
}

/// Dos ofertas que obligan a elegir: un equipo de la mitad alta que paga
/// algo menos, y uno de la mitad baja que paga algo más. Cuanto mejor eres,
/// mejores son los que llaman de arriba.
List<OfertaDeEquipo> _ofertasDeTraspaso({
  required String miEquipo,
  required Map<String, double> niveles,
  required int media,
  required int edad,
  required int valorDeMercado,
  required Random rng,
}) {
  final orden = equiposPorNivel(niveles)..remove(miEquipo);
  final corte = orden.length ~/ 2;
  final arriba = orden.sublist(0, media >= 85 ? 8 : corte);
  final abajo = orden.sublist(corte);

  OfertaDeEquipo oferta(List<String> donde, double factor) {
    final equipo = donde[rng.nextInt(donde.length)];
    final bruto = (valorDeMercado * factor).round();
    return OfertaDeEquipo(
      equipo: equipo,
      salario: (bruto ~/ 100000 * 100000).clamp(salarioMinimo, salarioMaximo),
      aniosContrato: aniosContratoEstimados(edad: edad),
      situacion: situacionDe(equipo, niveles),
      prevision: previsionRolJugador(media, niveles[equipo] ?? nivelMedioDeLiga),
    );
  }

  return [
    oferta(arriba, 0.75 + rng.nextDouble() * 0.2),
    oferta(abajo, 1.05 + rng.nextDouble() * 0.2),
  ];
}

/// Más alto que el de Franquicia. Allí el listón mide a cientos de jugadores
/// que casi nunca llegan a quince temporadas enteras de titular; tú sí, y
/// solo por acumular años entraba una de cada tres carreras.
const _umbralHallDeCarrera = 75.0;

/// Los premios de la temporada. Sin 450 rivales de verdad con los que
/// comparar, cada uno es un umbral de tu nivel con algo de azar, puesto
/// donde lo pondría la liga del dataset: hay 24 plazas de All-Star y 21
/// jugadores de 90 o más, y solo 7 pasan de 94. Para los
/// grandes hace falta además haber jugado casi todo el curso, y para el MVP
/// que el equipo gane.
List<TipoPremio> _premiosDeLaTemporada({
  required Jugador jugador,
  required int temporada,
  required TemporadaDeEquipo equipo,
  required int? mediaAnterior,
  required Random rng,
}) {
  bool cae(double probabilidad) => rng.nextDouble() < probabilidad;
  final media = jugador.media;
  final jugoBastante = equipo.regular.partidos >= 58;
  final premios = <TipoPremio>[];

  if (equipo.regular.partidos >= 45 &&
      cae(((media - 84) / 7).clamp(0.0, 0.95))) {
    premios.add(TipoPremio.allStar);
  }
  if (jugoBastante) {
    if (cae(((media - 90) / 7).clamp(0.0, 0.9))) {
      premios.add(TipoPremio.primerQuinteto);
    } else if (cae(((media - 88) / 7).clamp(0.0, 0.7))) {
      premios.add(TipoPremio.segundoQuinteto);
    }
    if (equipo.victorias >= 44 &&
        cae(((media - 90) / 16).clamp(0.0, 0.45))) {
      premios.add(TipoPremio.mvp);
    }
    if (jugador.atrDefensa >= 92 && cae(0.15)) {
      premios.add(TipoPremio.mejorDefensor);
    }
    if (temporada == 1 && cae(((media - 66) / 14).clamp(0.0, 0.8))) {
      premios.add(TipoPremio.rookieDelAno);
    }
    if (mediaAnterior != null &&
        media >= 76 &&
        media - mediaAnterior >= 5 &&
        cae(0.35)) {
      premios.add(TipoPremio.masMejorado);
    }
  }
  if (equipo.esCampeon &&
      equipo.playoffs.partidos > 0 &&
      cae(((media - 82) / 13).clamp(0.02, 0.9))) {
    premios.add(TipoPremio.mvpFinales);
  }
  return premios;
}

/// Cuelgas las botas porque quieres. Solo desde [edadParaRetirarse].
Future<void> retirarsePorDecision(AppDatabase db) => db.transaction(() async {
      final estado = await leerPartidaCarrera(db);
      if (estado == null || !estado.puedeRetirarse) {
        throw StateError('Todavía no te puedes retirar');
      }
      await _retirar(db,
          jugadorId: estado.jugadorId!, temporada: estado.temporadaNba);
    });

Future<void> _retirar(
  AppDatabase db, {
  required int jugadorId,
  required int temporada,
}) async {
  await (db.update(db.jugadores)..where((t) => t.id.equals(jugadorId)))
      .write(const JugadoresCompanion(
    retirado: Value(true),
    equipo: Value(equipoRetirados),
  ));
  await (db.update(db.partidaCarrera)..where((t) => t.id.equals(0)))
      .write(const PartidaCarreraCompanion(fase: Value('retirado')));
  await _cerrarCarreraAlRetirarse(db,
      jugadorId: jugadorId, temporada: temporada);
}

/// Aplica la oferta de fin de temporada que ha elegido el jugador (quedarse
/// o una de las dos de traspaso de [avanzarTemporadaNba]): equipo, salario
/// y años de contrato pasan a la fila real en `Jugadores`.
Future<void> elegirEquipoTemporada(
    AppDatabase db, OfertaDeEquipo elegida) async {
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  if (fila.jugadorId == null) {
    throw StateError('La carrera todavía no tiene jugador en la NBA');
  }
  await (db.update(db.jugadores)..where((t) => t.id.equals(fila.jugadorId!)))
      .write(JugadoresCompanion(
    equipo: Value(elegida.equipo),
    salario: Value(elegida.salario),
    aniosContrato: Value(elegida.aniosContrato),
  ));
}

/// Al retirarte: Salón de la Fama (misma evaluación que cualquier otro
/// jugador) y, si la mayoría de tu carrera fue en un mismo equipo y entraste
/// al Salón, la camiseta retirada allí. Un criterio deliberadamente simple
/// —no hay aquí nada de la "grandeza" que mide `legado_historico_repository`
/// para leyendas reales, porque tu jugador no tiene carrera real con la que
/// compararlo.
Future<void> _cerrarCarreraAlRetirarse(
  AppDatabase db, {
  required int jugadorId,
  required int temporada,
}) async {
  final nuevosEnElHall = await evaluarIngresosHallDeLaFama(
    db,
    jugadorIdsRetirados: [jugadorId],
    temporada: temporada,
    umbral: _umbralHallDeCarrera,
  );
  if (nuevosEnElHall.isEmpty) return;

  final carrera = await leerCarrera(db, jugadorId);
  if (carrera == null || carrera.etapas.isEmpty) return;

  final etapaMasLarga = carrera.etapas
      .reduce((a, b) => a.temporadas >= b.temporadas ? a : b);
  await retirarCamiseta(
    db,
    equipo: etapaMasLarga.equipo,
    jugadorId: jugadorId,
    temporada: temporada,
  );
}

/// Una llamada de la selección para el verano que empieza.
class Convocatoria {
  final TorneoSeleccion torneo;
  final int anio;

  const Convocatoria({required this.torneo, required this.anio});
}

/// ¿Te llama tu selección este verano? Se pregunta tras cada temporada NBA.
/// Null si no hay torneo, no das el nivel o vienes de una lesión seria.
Future<Convocatoria?> convocatoriaDelVerano(AppDatabase db,
    {Random? random}) async {
  final estado = await leerPartidaCarrera(db);
  if (estado == null || estado.fase != FaseCarrera.nba) return null;
  final fila = await (db.select(db.partidaCarrera)
        ..where((t) => t.id.equals(0)))
      .getSingle();
  if (fila.vieneDeLesion) return null;

  final anio = anioDeVerano(estado.edad);
  final disputado = await (db.select(db.historialSeleccion)
      ..where((t) => t.anio.equals(anio))).getSingleOrNull();
  if (disputado != null) return null;
  final torneo = torneoDelVerano(anio, estado.nacionalidad);
  if (torneo == null) return null;
  final teLlaman = teConvocan(
    pais: estado.nacionalidad,
    media: estado.media,
    torneo: torneo,
    rng: random ?? Random(),
  );
  return teLlaman ? Convocatoria(torneo: torneo, anio: anio) : null;
}

/// Vas con la selección: se juega el torneo y se guarda. A cambio llegas
/// más cargado a la temporada siguiente.
Future<PuestoSeleccion> irConLaSeleccion(
    AppDatabase db, Convocatoria convocatoria,
    {Random? random}) => db.transaction(() async {
  final anterior = await (db.select(db.historialSeleccion)
    ..where((t) => t.anio.equals(convocatoria.anio))).getSingleOrNull();
  // Una relectura o doble pulsación no repite el torneo ni su premio.
  if (anterior != null) return PuestoSeleccion.values.byName(anterior.puesto);
  final estado = (await leerPartidaCarrera(db))!;
  final puesto = jugarTorneoDeSeleccion(
    pais: estado.nacionalidad,
    media: estado.media,
    torneo: convocatoria.torneo,
    rng: random ?? Random(),
  );
  await db.into(db.historialSeleccion).insert(
        HistorialSeleccionCompanion.insert(
          anio: Value(convocatoria.anio),
          edad: estado.edad,
          torneo: convocatoria.torneo.name,
          puesto: puesto.name,
        ),
      );
  await _guardarRiesgoDelVerano(db, 1.3);
  return puesto;
});

/// Renuncias y descansas: menos riesgo de lesión la temporada que viene.
Future<void> descansarElVerano(AppDatabase db) =>
    _guardarRiesgoDelVerano(db, 0.7);

Future<void> _guardarRiesgoDelVerano(AppDatabase db, double riesgo) =>
    (db.update(db.partidaCarrera)..where((t) => t.id.equals(0)))
        .write(PartidaCarreraCompanion(riesgoDelVerano: Value(riesgo)));

/// En qué quedó tu carrera, en una palabra.
enum VeredictoDeCarrera { leyenda, estrella, titular, rotacion, fondoDeArmario }

VeredictoDeCarrera veredictoDe(CarreraJugador c, {required bool enElHall}) {
  final mvps = c.vecesGano(TipoPremio.mvp);
  if (enElHall && (mvps > 0 || c.anillos.length >= 3 || c.mejorMedia >= 95)) {
    return VeredictoDeCarrera.leyenda;
  }
  if (enElHall || c.mejorMedia >= 88 || c.vecesGano(TipoPremio.allStar) >= 3) {
    return VeredictoDeCarrera.estrella;
  }
  if (c.mejorMedia >= 82) return VeredictoDeCarrera.titular;
  if (c.mejorMedia >= 76) return VeredictoDeCarrera.rotacion;
  return VeredictoDeCarrera.fondoDeArmario;
}

/// Lo del palmarés que no cabe en `CarreraJugador`.
class ExtrasDeCarrera {
  final int gananciasTotales;
  final List<({TorneoSeleccion torneo, PuestoSeleccion puesto, int anio})>
      torneos;

  const ExtrasDeCarrera({
    required this.gananciasTotales,
    required this.torneos,
  });

  int get primasSeleccion => torneos.fold(0, (n, t) =>
      n + primaSeleccionJugador(t.torneo, t.puesto));

  /// Solo oro, plata y bronce.
  Iterable<({TorneoSeleccion torneo, PuestoSeleccion puesto, int anio})>
      get medallero => torneos.where((t) => medallas.contains(t.puesto));
}

Future<ExtrasDeCarrera> leerExtrasDeCarrera(AppDatabase db) async {
  final temporadas = await db.select(db.historialTemporadaCarrera).get();
  final torneos = await (db.select(db.historialSeleccion)
        ..orderBy([(t) => OrderingTerm.asc(t.anio)]))
      .get();
  return ExtrasDeCarrera(
    gananciasTotales: temporadas.fold<int>(0, (a, t) => a + t.salario) +
        torneos.fold<int>(0, (n, t) => n + primaSeleccionJugador(
          TorneoSeleccion.values.byName(t.torneo),
          PuestoSeleccion.values.byName(t.puesto),
        )),
    torneos: [
      for (final x in torneos)
        (
          torneo: TorneoSeleccion.values.byName(x.torneo),
          puesto: PuestoSeleccion.values.byName(x.puesto),
          anio: x.anio,
        ),
    ],
  );
}
