import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../logros/logros_screen.dart';
import '../../domain/tutorial_repository.dart';
import '../tutorial/consejo_tutorial.dart';
import '../../data/database/app_database.dart';
import '../../data/importer/entrenadores_importer.dart';
import '../../data/importer/jugadores_importer.dart';
import '../../domain/entrenadores_repository.dart';
import '../../domain/entrenador_usuario_repository.dart';
import '../../domain/modo_entrenador_repository.dart';
import '../../domain/partida_entrenador.dart';
import '../../domain/verano_repository.dart';
import '../../domain/equipos_info.dart';
import '../../domain/franquicia_repository.dart';
import '../../domain/legado_historico_repository.dart';
import '../../domain/modo_carrera_repository.dart';
import '../../domain/playoffs_repository.dart';
import '../../domain/slots_repository.dart';
import '../../main.dart' show routeObserver;
import '../ajustes/ajustes_screen.dart';
import '../hub/home_hub_screen.dart';
import '../modo_carrera/crear_jugador_screen.dart';
import '../modo_carrera/logros_jugador_screen.dart';
import '../modo_carrera/modo_carrera_hub_screen.dart';
import '../modo_carrera/oferta_juvenil_screen.dart';
import '../modo_entrenador/crear_entrenador_screen.dart';
import '../modo_entrenador/ofertas_iniciales_entrenador_screen.dart';
import '../modo_entrenador/busqueda_entrenador_screen.dart';
import '../roster/roster_config_screen.dart';
import '../roster/team_selector_screen.dart';
import '../temporada/patrocinadores_screen.dart';
import '../tienda/aviso_version_completa.dart';
import '../../i18n/textos.dart';
import '../../shared/contraste.dart';
import '../../shared/estilo.dart';
import '../../shared/navegacion.dart';
import '../../shared/web_de_surtres.dart';

/// Qué tipo de partida se está empezando en una ranura vacía.
enum _ModoPartida { franquicia, carrera, entrenador }

/// Pantalla de arranque: las tres ranuras de guardado. Cada una es una
/// carrera independiente —su liga, su calendario, su palmarés—, así que
/// empezar una partida nueva ya no borra la que tenías a medias: se ocupa
/// otra ranura.
///
/// Una ranura ocupada enseña equipo, temporada, récord y anillos, y desde
/// ella se continúa o se borra. Una vacía solo ofrece empezar.
class StartMenuScreen extends StatefulWidget {
  const StartMenuScreen({super.key});

  @override
  State<StartMenuScreen> createState() => _StartMenuScreenState();
}

/// Qué se está enseñando: el menú corto, o la lista de ranuras (y para qué).
enum _Vista { menu, modos, progreso, empezar, cargar }

class _StartMenuScreenState extends State<StartMenuScreen> with RouteAware {
  late Future<List<ResumenSlot>> _slotsFuture;
  bool _procesando = false;
  _Vista _vista = _Vista.menu;

  /// Qué modo se está empezando cuando `_vista == _Vista.empezar`. Solo se
  /// usa para nueva partida — al continuar o borrar, el modo de la ranura
  /// ya está decidido por lo que haya dentro.
  _ModoPartida _modoParaEmpezar = _ModoPartida.franquicia;
  bool _conTutorial = false;

  @override
  void initState() {
    super.initState();
    _slotsFuture = leerResumenDeSlots();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute<void>) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  /// Al volver del menú principal hay que releer las ranuras: la partida
  /// que acabas de crear (o lo que hayas avanzado en ella) tiene que verse
  /// aquí sin reiniciar la app.
  @override
  void didPopNext() => _recargar();

  /// Vuelve a leer las ranuras. Con [volverAlMenu] a false se recarga sin
  /// moverte de donde estás, que es lo que quieres tras borrar una: seguir
  /// en la lista para poder tocar otra.
  void _recargar({bool volverAlMenu = true}) {
    setState(() {
      _procesando = false;
      if (volverAlMenu) _vista = _Vista.menu;
      _slotsFuture = leerResumenDeSlots();
    });
  }

  /// "Continuar": entra directo a la última partida jugada, sin pasar por la
  /// lista de ranuras.
  Future<void> _continuarUltima() async {
    if (_procesando) return;
    final slot = await ranuraParaContinuar();
    if (!mounted || slot == null) return;
    await _continuar(slot);
  }

  /// Abre la ranura y entra al menú principal. La base se cierra al salir:
  /// dos ranuras abiertas a la vez sobre ficheros distintos funcionarían,
  /// pero dejar una colgada impediría borrar su fichero después.
  Future<void> _continuar(int slot) async {
    if (_procesando) return;
    setState(() => _procesando = true);
    final db = abrirSlot(slot);
    final equipo = await leerEquipoFranquicia(db);
    if (!mounted) {
      await cerrarSlot(db);
      return;
    }
    if (equipo == null) {
      await _continuarCarrera(db, slot);
      return;
    }
    // Backfill silencioso: si esta partida se creó antes de que existiera
    // el legado real, lo consigue ahora mismo (no vuelve a hacer nada si ya
    // lo tenía).
    await importarLegadoHistoricoSiHaceFalta(db);
    // Y los jugadores que el dataset haya ganado desde que empezó esta
    // partida: `importarJugadoresSiHaceFalta` se sale en cuanto ve la tabla
    // con datos, así que sin esto una carrera en marcha no vería nunca a
    // los que se añadieron después (ver el porqué en el importador).
    await anadirJugadoresQueFaltenDelDataset(db);
    // Lo mismo con los entrenadores: una partida empezada antes de que
    // existieran se los encuentra aquí, y los banquillos que se hayan
    // quedado sin cubrir se rellenan.
    await importarEntrenadoresSiHaceFalta(db);
    final entrenadorUsuario = await leerEntrenadorUsuario(db);
    // Un puesto vacante durante la busqueda de empleo no es un hueco de
    // una partida antigua: debe seguir disponible al volver a abrirla.
    if (entrenadorUsuario?.equipo != null || entrenadorUsuario == null) {
      await asignarEntrenadoresQueFalten(db);
    }
    // Las partidas de la versión anterior tienen entrenador pero no
    // contrato: se les pone uno acorde a su nivel.
    await asignarContratosQueFalten(db);
    // Y lo que dejara a medias un cierre en mal momento.
    await repararPlayoffs(db);
    await asegurarRotacion(db, equipo);
    await marcarRanuraComoUsada(slot);
    if (!mounted) {
      await cerrarSlot(db);
      return;
    }

    if (entrenadorUsuario != null) {
      await _abrirCarreraEntrenador(db, entrenadorUsuario);
    } else {
      await Navigator.of(context).push(MaterialPageRoute<void>(
        settings: const RouteSettings(name: RutasPrincipales.hub),
        builder: (context) => HomeHubScreen(db: db, equipo: equipo),
      ));
    }
    await cerrarSlot(db);
    if (mounted) _recargar();
  }

  /// La otra mitad de [_continuar]: la ranura no tiene franquicia, así que
  /// se comprueba si tiene una carrera en marcha. Si la identidad ya está
  /// creada pero todavía no se eligió organización juvenil (se salió a
  /// medias la vez anterior), retoma justo ahí en vez de perder lo hecho.
  Future<void> _continuarCarrera(AppDatabase db, int slot) async {
    final estado = await leerPartidaCarrera(db);
    if (!mounted || estado == null) {
      await cerrarSlot(db);
      if (mounted) _recargar();
      return;
    }
    // Igual que al continuar una franquicia: los jugadores que el dataset
    // haya ganado desde que empezó esta carrera se añaden ahora.
    await anadirJugadoresQueFaltenDelDataset(db);
    if (!mounted) {
      await cerrarSlot(db);
      return;
    }
    await marcarRanuraComoUsada(slot);
    if (!mounted) {
      await cerrarSlot(db);
      return;
    }

    if (estado.fase == FaseCarrera.juvenil && estado.organizacionActual == null) {
      await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (context) => OfertaJuvenilScreen(
          db: db,
          estado: estado,
          onElegida: (estado2) => Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              settings: const RouteSettings(name: RutasPrincipales.hub),
              builder: (context) =>
                  ModoCarreraHubScreen(db: db, estadoInicial: estado2,
                      registroCompartido: abrirAjustes()),
            ),
          ),
        ),
      ));
    } else {
      await Navigator.of(context).push(MaterialPageRoute<void>(
        settings: const RouteSettings(name: RutasPrincipales.hub),
        builder: (context) => ModoCarreraHubScreen(db: db, estadoInicial: estado,
            registroCompartido: abrirAjustes()),
      ));
    }
    await cerrarSlot(db);
    if (mounted) _recargar();
  }

  /// A qué ranura se pide empezar, según el modo elegido en
  /// [_elegirModoNuevaPartida].
  Future<void> _empezarSegunModo(int slot) => switch (_modoParaEmpezar) {
        _ModoPartida.carrera => _empezarCarreraEn(slot),
        _ModoPartida.franquicia => _empezarEn(slot),
        _ModoPartida.entrenador => _empezarEntrenadorEn(slot),
      };

  /// Tras elegir Nueva partida y un modo, se muestran las ranuras.
  void _elegirModoNuevaPartida(_ModoPartida modo, {bool conTutorial = false}) {
    setState(() {
      _modoParaEmpezar = modo;
      _conTutorial = conTutorial;
      _vista = _Vista.empezar;
    });
  }

  /// La primera partida de todas: se pregunta si se quiere tutorial. Quien
  /// ya tiene alguna lo encuentra en el menú, sin que se le pregunte.
  Future<void> _primeraFranquicia() async {
    final quiere = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t(context).tutorialPregunta),
        content: Text(t(context).tutorialPreguntaDetalle),
        actions: [
          BotonDialogoSecundario(
            texto: t(context).tutorialNo,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          BotonDialogoPrincipal(
            texto: t(context).tutorialSi,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (quiere == null || !mounted) return;
    _elegirModoNuevaPartida(_ModoPartida.franquicia, conTutorial: quiere);
  }

  /// El estreno del Modo Carrera: crear identidad, elegir organización
  /// juvenil y entrar al hub — mismo patrón de `Completer` que [_empezarEn]
  /// para no cerrar la base de datos mientras el usuario sigue dentro de la
  /// cadena de pantallas.
  Future<bool> _archivarAntesDeEmpezar(AppDatabase db) async {
    try {
      await archivarJugadorDeRanura(db);
      return true;
    } catch (error) {
      await cerrarSlot(db);
      if (mounted) {
        setState(() => _procesando = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(t(context).noSePudoCargarResumen(error.toString())),
        ));
      }
      return false;
    }
  }

  Future<void> _empezarCarreraEn(int slot) async {
    if (_procesando) return;

    final resumenes = await _slotsFuture;
    if (!mounted) return;
    final ocupada = resumenes.firstWhere((r) => r.numero == slot).ocupada;
    if (ocupada) {
      final confirmar = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(t(context).sobrescribirLaPartidaN(slot)),
          content: Text(t(context).sePerderaEnteraAviso),
          actions: [
            BotonDialogoSecundario(
              texto: t(context).cancelar,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            BotonDialogoPrincipal(
              texto: t(context).sobrescribirBtn,
              color: Estilo.de(context).mal,
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        ),
      );
      if (confirmar != true || !mounted) return;
    }

    setState(() => _procesando = true);

    final db = abrirSlot(slot);
    // Fuera lo que hubiera en la ranura, sea franquicia u otra carrera.
    if (!await _archivarAntesDeEmpezar(db)) return;
    await nuevaFranquicia(db);
    // El Modo Carrera necesita los 676 jugadores reales de la liga: son
    // los rivales para el draft (qué equipo te ficha) y, más adelante,
    // contrato y traspasos. Forzado igual que al estrenar una franquicia:
    // una ranura reutilizada tiene que arrancar con el dataset original.
    await importarJugadoresSiHaceFalta(db, forzar: true);
    await marcarRanuraComoUsada(slot);
    if (!mounted) {
      await cerrarSlot(db);
      return;
    }

    final sesionTerminada = Completer<void>();
    var jugadorCreado = false;
    var clubElegido = false;

    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (context) => CrearJugadorScreen(
        db: db,
        onCreado: (estado) {
          jugadorCreado = true;
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) => OfertaJuvenilScreen(
              db: db,
              estado: estado,
              onElegida: (estado2) {
                clubElegido = true;
                Navigator.of(context)
                    .pushAndRemoveUntil(
                      MaterialPageRoute(
                        settings:
                            const RouteSettings(name: RutasPrincipales.hub),
                        builder: (context) => ModoCarreraHubScreen(
                            db: db, estadoInicial: estado2,
                            registroCompartido: abrirAjustes()),
                      ),
                      (route) => route.isFirst,
                    )
                    .then((_) => sesionTerminada.complete());
              },
            ),
          )).then((_) {
            // Atrás sin elegir club: la carrera se queda guardada y se
            // retoma con Continuar.
            if (!clubElegido) sesionTerminada.complete();
          });
        },
      ),
    )).then((_) {
      if (!jugadorCreado) sesionTerminada.complete();
    });

    await sesionTerminada.future;
    await cerrarSlot(db);
    if (mounted) _recargar();
  }

  Future<void> _abrirCarreraEntrenador(
    AppDatabase db,
    EstadoEntrenadorUsuario estado,
  ) async {
    var actual = estado;
    if (actual.equipo == null && await leerVeranoPendiente(db) == null) {
      if (!mounted) return;
      final contratado = await Navigator.of(context).push<EstadoEntrenadorUsuario>(
        MaterialPageRoute(
          builder: (context) => BusquedaEntrenadorScreen(db: db, estado: actual),
        ),
      );
      if (!mounted || contratado == null) return;
      actual = contratado;
    }
    final equipo = actual.equipo ?? await leerEquipoFranquicia(db);
    if (!mounted || equipo == null) return;
    await Navigator.of(context).push(MaterialPageRoute<void>(
      settings: const RouteSettings(name: RutasPrincipales.hub),
      builder: (context) => HomeHubScreen(
        db: db, equipo: equipo, esEntrenador: true,
      ),
    ));
  }

  Future<void> _empezarEntrenadorEn(int slot) async {
    if (_procesando) return;
    final resumenes = await _slotsFuture;
    if (!mounted) return;
    final configuracion = await Navigator.of(context).push<ConfiguracionEntrenador>(
      MaterialPageRoute(builder: (context) => const CrearEntrenadorScreen()),
    );
    if (!mounted || configuracion == null) return;
    if (resumenes.firstWhere((r) => r.numero == slot).ocupada) {
      final confirmar = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(t(context).sobrescribirLaPartidaN(slot)),
          content: Text(t(context).sePerderaEnteraAviso),
          actions: [
            BotonDialogoSecundario(
              texto: t(context).cancelar,
              onPressed: () => Navigator.pop(context, false),
            ),
            BotonDialogoPrincipal(
              texto: t(context).sobrescribirBtn,
              color: Estilo.de(context).mal,
              onPressed: () => Navigator.pop(context, true),
            ),
          ],
        ),
      );
      if (confirmar != true || !mounted) return;
    }

    setState(() => _procesando = true);
    final db = abrirSlot(slot);
    if (!await _archivarAntesDeEmpezar(db)) return;
    try {
      await nuevaFranquicia(db);
      await importarJugadoresSiHaceFalta(db, forzar: true);
      await importarEntrenadoresSiHaceFalta(db, forzar: true);
      await importarLegadoHistoricoSiHaceFalta(db);
      if (!mounted) return;

      String? equipo;
      if (configuracion.inicio != InicioEntrenador.emergencia) {
        final medias = await mediasFranquiciasParaEntrenador(db);
        if (!mounted) return;
        equipo = await Navigator.of(context).push<String>(MaterialPageRoute(
          builder: (context) => OfertasInicialesEntrenadorScreen(
            ofertas: ofertasIniciales(medias, configuracion.inicio),
          ),
        ));
        if (!mounted || equipo == null) return;
      }
      final estado = await crearCarreraEntrenador(
        db,
        nombre: configuracion.nombre,
        inicio: configuracion.inicio,
        habilidades: configuracion.habilidades,
        equipo: equipo,
      );
      await marcarRanuraComoUsada(slot);
      if (mounted) await _abrirCarreraEntrenador(db, estado);
    } finally {
      await cerrarSlot(db);
      if (mounted) _recargar();
    }
  }

  Future<void> _empezarEn(int slot) async {
    if (_procesando) return;

    // Estrenar una ranura que ya tiene partida se lleva por delante esa
    // carrera: eso se pregunta antes, no después.
    final resumenes = await _slotsFuture;
    if (!mounted) return;
    final ocupada = resumenes.firstWhere((r) => r.numero == slot).ocupada;
    if (ocupada) {
      final confirmar = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(t(context).sobrescribirLaPartidaN(slot)),
          content: Text(t(context).sePerderaEnteraAviso),
          actions: [
            BotonDialogoSecundario(
              texto: t(context).cancelar,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            BotonDialogoPrincipal(
              texto: t(context).sobrescribirBtn,
              color: Estilo.de(context).mal,
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        ),
      );
      if (confirmar != true || !mounted) return;
    }

    setState(() => _procesando = true);

    final db = abrirSlot(slot);
    if (!await _archivarAntesDeEmpezar(db)) return;
    // Una ranura recién estrenada (o reutilizada tras una carrera larga)
    // tiene que arrancar con el dataset original, no con una liga
    // envejecida: la importación se fuerza siempre al empezar.
    await importarJugadoresSiHaceFalta(db, forzar: true);
    // Los entrenadores también vuelven a su sitio de partida: los de la
    // carrera anterior están envejecidos, retirados y repartidos por otros
    // equipos.
    await importarEntrenadoresSiHaceFalta(db, forzar: true);
    await nuevaFranquicia(db);
    // Las camisetas y el Hall of Fame reales sobreviven a "nueva partida"
    // (son hechos del mundo real, no logros de esta partida en concreto);
    // esto solo hace falta la primerísima vez que se estrena la ranura.
    await importarLegadoHistoricoSiHaceFalta(db);
    await marcarRanuraComoUsada(slot);
    if (!mounted) {
      await cerrarSlot(db);
      return;
    }

    // El estreno encadena tres pantallas (elegir equipo -> alineación ->
    // hub) con pushReplacement/pushAndRemoveUntil por el camino: esas
    // sustituciones resuelven el `push` de la pantalla que sustituyen antes
    // de tiempo, así que esperar solo al primer `push` para saber cuándo
    // cerrar la base de datos la cerraría con el usuario todavía dentro de
    // la siguiente pantalla. Un único Completer, que solo se resuelve en
    // el punto real de vuelta al menú (se seleccionó equipo o no, se
    // guardó la alineación o no), evita eso.
    final sesionTerminada = Completer<void>();
    var equipoElegido = false;
    var haEntradoAlHub = false;
    var selectorCerrado = false;
    var conTutorial = _conTutorial;

    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (context) => TeamSelectorScreen(
        db: db,
        titulo: t(context).eligeTuEquipoTitulo,
        onSeleccionado: (equipo) async {
          // Un doble toque creaba la franquicia dos veces y dejaba la
          // alineación cargando para siempre.
          if (equipoElegido) return;
          equipoElegido = true;
          await crearFranquicia(db, equipo);
          if (conTutorial) await empezarTutorial(db);
          if (!context.mounted) return;
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) => ConsejoTutorial(
              db: db,
              paso: PasoTutorial.alineacion,
              child: RosterConfigScreen(
                db: db,
                equipo: equipo,
                esConfiguracionInicial: true,
                esPresidente: true,
                onGuardado: () {
                  // Los patrocinadores se eligen también el primer año, antes
                  // de entrar al menú: es la misma decisión de pretemporada
                  // que se repite cada cambio de temporada (ver
                  // cambio_de_temporada.dart), solo que aquí no hay cierre de
                  // año del que colgarse.
                  Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (context) => ConsejoTutorial(
                      db: db,
                      paso: PasoTutorial.patrocinadores,
                      child: PatrocinadoresScreen(
                        db: db,
                        equipoUsuario: equipo,
                        onContinuar: () {
                          if (haEntradoAlHub) return;
                          haEntradoAlHub = true;
                          Navigator.of(context)
                              .pushAndRemoveUntil(
                                MaterialPageRoute(
                                  settings: const RouteSettings(
                                      name: RutasPrincipales.hub),
                                  builder: (context) =>
                                      HomeHubScreen(db: db, equipo: equipo),
                                ),
                                (route) => route.isFirst,
                              )
                              .then((_) => sesionTerminada.complete());
                        },
                      ),
                    ),
                  ));
                },
              ),
            ),
          )).then((_) {
            if (haEntradoAlHub) return;
            // Atrás desde la alineación: vuelve a la lista de equipos, que
            // sigue usando esta base. Se cierra al salir de ella.
            equipoElegido = false;
            if (selectorCerrado) sesionTerminada.complete();
          });
        },
      ),
    )).then((_) {
      selectorCerrado = true;
      if (!equipoElegido) sesionTerminada.complete();
    });

    // Todavía no hay partida donde apuntar este consejo, así que va suelto.
    if (conTutorial && mounted) {
      conTutorial = await mostrarConsejo(context, PasoTutorial.elegirEquipo);
    }

    await sesionTerminada.future;
    await cerrarSlot(db);
    if (mounted) _recargar();
  }

  Future<void> _borrar(ResumenSlot resumen) async {
    if (_procesando) return;
    final nombre = resumen.entrenadorUsuario?.nombre ?? (resumen.carrera != null
        ? resumen.carrera!.apellido
        : infoDe(resumen.equipo ?? '').nombreCompleto);
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t(context).borrarLaPartidaN(resumen.numero)),
        content: Text(t(context).sePierdeCarreraDeAviso(nombre)),
        actions: [
          BotonDialogoSecundario(
            texto: t(context).cancelar,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          BotonDialogoPrincipal(
            texto: t(context).borrarBtn,
            color: Estilo.de(context).mal,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    if (confirmar != true) return;
    setState(() => _procesando = true);
    try {
      await borrarSlot(resumen.numero);
    } catch (error) {
      if (!mounted) return;
      setState(() => _procesando = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(t(context).noSePudoCargarResumen(error.toString())),
      ));
      return;
    }
    if (mounted) _recargar(volverAlMenu: false);
  }

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);

    return Scaffold(
      backgroundColor: e.fondo,
      body: Stack(
        children: [
          // El balón, enorme y casi transparente, saliéndose por la esquina.
          // Es lo único decorativo de la pantalla: el resto es menú.
          Positioned(
            right: -70,
            bottom: -60,
            child: IgnorePointer(
              child: Icon(Icons.sports_basketball,
                  size: 360, color: e.marca.withValues(alpha: 0.07)),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: FutureBuilder<List<ResumenSlot>>(
                  future: _slotsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(t(context).noSePudoCargarResumen(
                              snapshot.error.toString())),
                          TextButton(
                            onPressed: () => _recargar(),
                            child: Text(t(context).continuar),
                          ),
                        ],
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final slots = snapshot.data!;
                    final hayPartidas = slots.any((s) => s.ocupada);
                    // Una ranura bloqueada no es un hueco: está ahí, pero
                    // no se puede empezar nada en ella.
                    final hayHueco =
                        slots.any((s) => !s.ocupada && !s.bloqueada);

                    return ListView(
                      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                      children: [
                        // Alineado a la izquierda y no centrado: es un menú
                        // de juego, no una portada.
                        Container(width: 46, height: 4, color: e.marca),
                        const SizedBox(height: 16),
                        Text('AMERICAN BASKET MANAGER',
                            style: TextStyle(
                                fontFamily: familiaTitular,
                                fontSize: 40,
                                fontWeight: FontWeight.w800,
                                height: 1,
                                letterSpacing: -0.5,
                                color: e.texto)),
                        const SizedBox(height: 8),
                        Text(_subtitulo(context, hayPartidas),
                            style:
                                TextStyle(fontSize: 14, color: e.textoTenue)),
                        const SizedBox(height: 26),
                        if (_procesando)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: LinearProgressIndicator(
                                color: e.marca, backgroundColor: e.panel),
                          ),
                        ...switch (_vista) {
                          _Vista.menu => _opcionesDelMenu(hayPartidas: hayPartidas),
                          _Vista.modos => _opcionesDeModo(hayPartidas: hayPartidas),
                          _Vista.progreso => _opcionesDeProgreso(),
                          _Vista.empezar || _Vista.cargar =>
                            _listaDeRanuras(slots, hayHueco: hayHueco),
                        },
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _subtitulo(BuildContext context, bool hayPartidas) =>
      switch (_vista) {
        _Vista.menu => hayPartidas
            ? t(context).sigueDondeLoDejaste
            : t(context).empiezaTuCarrera,
        _Vista.modos => t(context).elegirModoPartida,
        _Vista.progreso => t(context).logrosYLegadoJugador,
        _Vista.empezar => t(context).enQueRanuraQuieresEmpezar,
        _Vista.cargar => t(context).eligeLaPartidaQueQuieresCargar,
      };

  /// Las acciones frecuentes quedan arriba; los modos y el legado tienen
  /// su propio menú para no llenar la portada de botones.
  List<Widget> _opcionesDelMenu({required bool hayPartidas}) {
    final e = Estilo.de(context);
    final textos = t(context);
    void nuevaPartida() => setState(() => _vista = _Vista.modos);
    return [
      if (hayPartidas) ...[
        BotonPrincipal(
          texto: textos.continuar,
          icono: Icons.play_arrow,
          color: e.marca,
          onTap: _procesando ? null : _continuarUltima,
        ),
        const SizedBox(height: 12),
        BotonPerfilado(
          texto: textos.nuevaPartidaBtn,
          icono: Icons.add,
          color: e.texto,
          onTap: _procesando ? null : nuevaPartida,
        ),
        const SizedBox(height: 12),
        BotonPerfilado(
          texto: textos.cargarPartidaBtn,
          icono: Icons.folder_open,
          color: e.texto,
          onTap: _procesando
              ? null
              : () => setState(() => _vista = _Vista.cargar),
        ),
      ] else
        BotonPrincipal(
          texto: textos.nuevaPartidaBtn,
          icono: Icons.add,
          color: e.marca,
          onTap: _procesando ? null : nuevaPartida,
        ),
      const SizedBox(height: 12),
      BotonPerfilado(
        texto: textos.logrosYLegadoJugador,
        icono: Icons.workspace_premium,
        color: e.texto,
        onTap: _procesando
            ? null
            : () => setState(() => _vista = _Vista.progreso),
      ),
      const SizedBox(height: 24),
      Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 4,
        children: [
          TextButton.icon(
            icon: const Icon(Icons.school_outlined),
            label: Text(textos.tutorial),
            onPressed: _procesando ? null : () =>
                _elegirModoNuevaPartida(_ModoPartida.franquicia, conTutorial: true),
          ),
          TextButton.icon(
            icon: const Icon(Icons.settings_outlined),
            label: Text(textos.ajustes),
            onPressed: _procesando ? null : () =>
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const AjustesScreen(),
                )),
          ),
          if (paginaDeSurtres() != null)
            TextButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: Text(textos.volverASurtres),
              onPressed: _procesando ? null : volverASurtres,
            ),
        ],
      ),
    ];
  }

  List<Widget> _opcionesDeModo({required bool hayPartidas}) {
    final textos = t(context);
    final e = Estilo.de(context);
    return [
      if (hayPartidas)
        BotonPerfilado(
          texto: textos.modoFranquiciaOpcion,
          icono: Icons.business,
          color: e.texto,
          onTap: _procesando ? null : () =>
              _elegirModoNuevaPartida(_ModoPartida.franquicia),
        )
      else
        BotonPrincipal(
          texto: textos.modoFranquiciaOpcion,
          icono: Icons.business,
          color: e.marca,
          onTap: _procesando ? null : _primeraFranquicia,
        ),
      const SizedBox(height: 12),
      BotonPerfilado(
        texto: textos.modoEntrenadorOpcion,
        icono: Icons.sports,
        color: e.texto,
        onTap: _procesando ? null : () =>
            _elegirModoNuevaPartida(_ModoPartida.entrenador),
      ),
      const SizedBox(height: 12),
      BotonPerfilado(
        texto: textos.modoCarreraOpcion,
        icono: Icons.person,
        color: colorLegibleComoTexto(colorModoCarrera, context),
        onTap: _procesando ? null : () =>
            _elegirModoNuevaPartida(_ModoPartida.carrera),
      ),
      const SizedBox(height: 20),
      _volverDelSubmenu(),
    ];
  }

  List<Widget> _opcionesDeProgreso() {
    final textos = t(context);
    final e = Estilo.de(context);
    return [
      BotonPerfilado(
        texto: textos.logrosGestion,
        icono: Icons.emoji_events_outlined,
        color: e.texto,
        onTap: _procesando ? null : () => Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const LogrosScreen())),
      ),
      const SizedBox(height: 12),
      BotonPerfilado(
        texto: textos.logrosModoJugador,
        icono: Icons.workspace_premium,
        color: colorLegibleComoTexto(colorModoCarrera, context),
        onTap: _procesando ? null : () => Navigator.of(context).push(
          MaterialPageRoute(builder: (context) =>
              LogrosJugadorScreen(db: abrirAjustes()))),
      ),
      const SizedBox(height: 20),
      _volverDelSubmenu(),
    ];
  }

  Widget _volverDelSubmenu() => BotonPerfilado(
    texto: t(context).volver,
    icono: Icons.arrow_back,
    color: Estilo.de(context).textoTenue,
    alto: 44,
    onTap: _procesando ? null : () => setState(() => _vista = _Vista.menu),
  );

  /// Las tres ranuras. Al venir de "Nueva partida" solo se puede estrenar; al
  /// venir de "Cargar partida", solo entrar en las que ya tienen algo.
  List<Widget> _listaDeRanuras(List<ResumenSlot> slots,
      {required bool hayHueco}) {
    final empezando = _vista == _Vista.empezar;
    return [
      if (empezando && !hayHueco)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            t(context).lasTresRanurasOcupadasAviso,
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).colorScheme.outline),
          ),
        ),
      for (final slot in slots) ...[
        _FichaDeSlot(
          resumen: slot,
          deshabilitado: _procesando,
          modoEmpezar: empezando,
          onContinuar: () => _continuar(slot.numero),
          onEmpezar: () => _empezarSegunModo(slot.numero),
          onBorrar: () => _borrar(slot),
        ),
        const SizedBox(height: 12),
      ],
      const SizedBox(height: 8),
      BotonPerfilado(
        texto: t(context).volver,
        icono: Icons.arrow_back,
        color: Estilo.de(context).textoTenue,
        alto: 44,
        onTap:
            _procesando ? null : () => setState(() => _vista = _Vista.menu),
      ),
    ];
  }
}

/// La ficha de una ranura: con partida enseña de un vistazo por dónde vas;
/// vacía, solo invita a empezar.
class _FichaDeSlot extends StatelessWidget {
  final ResumenSlot resumen;
  final bool deshabilitado;

  /// true si se está eligiendo dónde empezar una partida nueva: entonces una
  /// ranura ocupada ofrece "Sobrescribir" (avisando de lo que se pierde) en
  /// vez de "Continuar".
  final bool modoEmpezar;
  final VoidCallback onContinuar;
  final VoidCallback onEmpezar;
  final VoidCallback onBorrar;

  const _FichaDeSlot({
    required this.resumen,
    required this.deshabilitado,
    required this.modoEmpezar,
    required this.onContinuar,
    required this.onEmpezar,
    required this.onBorrar,
  });

  @override
  Widget build(BuildContext context) {
    if (resumen.bloqueada) return _bloqueada(context);
    if (!resumen.ocupada) return _vacia(context);
    if (resumen.carrera != null) return _deCarrera(context, resumen.carrera!);

    final e = Estilo.de(context);
    final equipo = resumen.equipo!;
    final info = infoDe(equipo);
    final sobre = textoSobre(info.colorPrimario);
    final secundario = textoSecundarioSobre(info.colorPrimario);
    final acento = acentoDeEquipo(info.colorPrimario, info.colorSecundario);
    final textos = t(context);

    return PanelCortado(
      fondo: e.panel,
      corte: 14,
      borde: Border.all(color: e.linea),
      child: Column(
        children: [
          // La franja de identidad, en el color del club.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [info.colorPrimario, const Color(0xFF05070B)],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -4,
                  right: -4,
                  child: MonogramaFantasma(texto: equipo, tamano: 86),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      PlacaEquipo(
                        codigo: equipo,
                        primario: info.colorPrimario,
                        secundario: info.colorSecundario,
                        tamano: 42,
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(mayus(textos.partidaNumero(resumen.numero)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.8,
                                    color: acento)),
                            const SizedBox(height: 2),
                            // El nombre completo y no solo el apodo: aquí
                            // estás eligiendo entre carreras distintas, y la
                            // ciudad es la mitad de la identidad del club.
                            Text(mayus(resumen.entrenadorUsuario?.nombre ?? info.nombreCompleto),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontFamily: familiaTitular,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    height: 1,
                                    color: sobre)),
                            const SizedBox(height: 3),
                            if (resumen.entrenadorUsuario != null)
                              Text(resumen.entrenadorUsuario!.equipo == null
                                  ? textos.busquedaEntrenador
                                  : '${textos.modoEntrenadorOpcion} · ${info.nombreCompleto}',
                                  maxLines: 1, overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 11, color: secundario)),
                            Text(resumen.etiquetaTemporada,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 11.5, color: secundario)),
                          ],
                        ),
                      ),
                      if (resumen.titulos > 0) ...[
                        const SizedBox(width: 8),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.emoji_events,
                                size: 18, color: Color(0xFFFFC94D)),
                            Text('${resumen.titulos}',
                                style: TextStyle(
                                    fontFamily: familiaTitular,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: sobre)),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Y debajo, en el suelo de la app, el récord y qué se puede hacer.
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(mayus(textos.record), style: rotulo(e, tamano: 9)),
                      Text('${resumen.victorias}-${resumen.derrotas}',
                          style: cifra(e, tamano: 21)),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: textos.borrarEstaPartidaTooltip,
                  onPressed: deshabilitado ? null : onBorrar,
                  icon: const Icon(Icons.delete_outline, size: 20),
                  color: e.textoRotulo,
                ),
                const SizedBox(width: 4),
                if (modoEmpezar)
                  BotonPerfilado(
                    texto: textos.sobrescribirBtn,
                    color: e.mal,
                    alto: 42,
                    onTap: deshabilitado ? null : onEmpezar,
                  )
                else
                  BotonPrincipal(
                    texto: textos.continuar,
                    color: acentoDeEquipo(
                        info.colorPrimario, info.colorSecundario),
                    alto: 42,
                    onTap: deshabilitado ? null : onContinuar,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Una ranura de Modo Carrera: mismo hueco que la de franquicia, pero sin
  /// colores de equipo (todavía puede que no tenga ni equipo, en fase
  /// juvenil) — panel neutro con la identidad del jugador y en qué fase va.
  Widget _deCarrera(BuildContext context, EstadoCarrera carrera) {
    final e = Estilo.de(context);
    final textos = t(context);
    final retirada = carrera.fase == FaseCarrera.retirado;
    final dondeVa = retirada
        ? textos.carreraRetiradaTitulo
        : carrera.equipoNba != null
            ? infoDe(carrera.equipoNba!).nombreCompleto
            : carrera.organizacionActual ?? textos.crearJugadorTitulo;

    return PanelCortado(
      fondo: e.panel,
      corte: 14,
      borde: Border.all(color: e.linea),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(mayus(textos.partidaNumero(resumen.numero)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: rotulo(e, tamano: 9)),
                  const SizedBox(height: 2),
                  Text('${carrera.apellido} #${carrera.dorsal}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: titular(e, tamano: 18)),
                  const SizedBox(height: 2),
                  Text(dondeVa,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: e.textoTenue)),
                  if (retirada && carrera.ultimoEquipo != null)
                    Text(infoDe(carrera.ultimoEquipo!).nombreCompleto,
                      maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: e.textoTenue)),
                ],
              ),
            ),
            PlacaMedia(media: carrera.media, tamano: 40),
            const SizedBox(width: 8),
            IconButton(
              tooltip: textos.borrarEstaPartidaTooltip,
              onPressed: deshabilitado ? null : onBorrar,
              icon: const Icon(Icons.delete_outline, size: 20),
              color: e.textoRotulo,
            ),
            const SizedBox(width: 4),
            if (modoEmpezar)
              BotonPerfilado(
                texto: textos.sobrescribirBtn,
                color: e.mal,
                alto: 42,
                onTap: deshabilitado ? null : onEmpezar,
              )
            else
              BotonPrincipal(
                texto: textos.continuar,
                color: colorModoCarrera,
                alto: 42,
                onTap: deshabilitado ? null : onContinuar,
              ),
          ],
        ),
      ),
    );
  }

  /// La ranura que solo trae la versión completa: mismo hueco, con candado
  /// y sin botón. Se enseña en vez de esconderse para que se vea que las
  /// tres carreras en paralelo existen — es justo lo que se vende.
  Widget _bloqueada(BuildContext context) {
    final e = Estilo.de(context);
    final textos = t(context);
    return PanelCortado(
      fondo: e.panelApagado,
      corte: 14,
      borde: Border.all(color: e.linea),
      child: InkWell(
        onTap: () => mostrarAvisoVersionCompleta(
          context,
          mensaje: textos.avisoRanuraBloqueadaMensaje,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            children: [
              Icon(Icons.lock_outline, color: e.textoRotulo),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(mayus(textos.partidaNumero(resumen.numero)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: rotulo(e, tamano: 9)),
                    const SizedBox(height: 2),
                    Text(textos.ranuraDeVersionCompleta,
                        maxLines: 2,
                        style: TextStyle(fontSize: 14, color: e.textoTenue)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: e.textoRotulo),
            ],
          ),
        ),
      ),
    );
  }

  Widget _vacia(BuildContext context) {
    final e = Estilo.de(context);
    final textos = t(context);
    return PanelCortado(
      fondo: e.panelApagado,
      corte: 14,
      borde: Border.all(color: e.linea),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
        child: Row(
          children: [
            Icon(Icons.add_circle_outline, color: e.textoRotulo),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(mayus(textos.partidaNumero(resumen.numero)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: rotulo(e, tamano: 9)),
                  const SizedBox(height: 2),
                  Text(textos.ranuraVaciaLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, color: e.textoTenue)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Cargando partida no hay nada que cargar en una ranura vacía:
            // el botón se queda a la vista pero apagado, para que se entienda
            // que la ranura existe y está libre.
            BotonPerfilado(
              texto: textos.empezarBtn,
              color: e.marca,
              alto: 42,
              onTap: deshabilitado || !modoEmpezar ? null : onEmpezar,
            ),
          ],
        ),
      ),
    );
  }
}
