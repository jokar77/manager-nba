import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../domain/carrera_repository.dart';
import '../../domain/entrenadores_repository.dart' show formatearMillones;
import '../../domain/equipos_info.dart';
import '../../domain/equipo_personal_jugador_repository.dart';
import '../../domain/lideres_historicos_repository.dart';
import '../../domain/modo_carrera_repository.dart';
import '../../domain/progreso_global_jugador_repository.dart';
import '../../domain/progreso_global_jugador.dart';
import '../../domain/salarios.dart';
import '../../i18n/textos.dart';
import '../../shared/momento_dialog.dart';
import '../../shared/equipo_logo.dart';
import '../../shared/estilo.dart';
import '../../shared/numeros.dart';
import 'logros_jugador_screen.dart';
import 'equipo_personal_jugador_screen.dart';

/// El hub del Modo Carrera: una única pantalla que cambia de contenido y de
/// botón según la fase de la partida (juvenil, predraft, nba, retirado), en
/// vez de una pantalla por fase — con lo poco que hay que enseñar en cada
/// una, es más sencillo de navegar que encadenar cuatro pantallas casi
/// vacías.
class ModoCarreraHubScreen extends StatefulWidget {
  final AppDatabase db;
  final EstadoCarrera estadoInicial;
  // La aplicación lo pasa explícitamente; las pruebas aisladas pueden
  // construir la pantalla sin abrir un fichero de ajustes en el disco.
  final AppDatabase? registroCompartido;

  const ModoCarreraHubScreen({
    super.key,
    required this.db,
    required this.estadoInicial,
    this.registroCompartido,
  });

  @override
  State<ModoCarreraHubScreen> createState() => _ModoCarreraHubScreenState();
}

class _ModoCarreraHubScreenState extends State<ModoCarreraHubScreen> {
  late EstadoCarrera _estado = widget.estadoInicial;
  bool _avanzando = false;
  final _logrosNuevos = <LogroJugadorDesbloqueado>[];
  // Este mensajero vive solo en la carrera, no en el menú ni otros modos.
  final _avisosCarrera = GlobalKey<ScaffoldMessengerState>();
  final _rng = Random();
  late Future<List<FilaLineaDeTiempo>> _lineaDeTiempo =
      leerLineaDeTiempo(widget.db);
  late Future<(CarreraJugador?, ExtrasDeCarrera)> _carrera = _cargarCarrera();

  Future<(CarreraJugador?, ExtrasDeCarrera)> _cargarCarrera() async {
    final jugadorId = _estado.jugadorId;
    return (
      jugadorId == null
          ? null
          : await leerCarreraParaFicha(widget.db, jugadorId),
      await leerExtrasDeCarrera(widget.db),
    );
  }

  void _refrescarLineaDeTiempo() {
    _lineaDeTiempo = leerLineaDeTiempo(widget.db);
    _carrera = _cargarCarrera();
  }

  /// Una acción del botón principal: bloquea la pantalla mientras dura,
  /// diálogos incluidos, y la deja siempre desbloqueada al terminar.
  Future<void> _accionar(Future<void> Function() accion) async {
    if (_avanzando) return;
    setState(() => _avanzando = true);
    try {
      await accion();
    } finally {
      if (mounted) {
        setState(() => _avanzando = false);
        if (_logrosNuevos.isNotEmpty) {
          final textos = t(context);
          final nuevos = List<LogroJugadorDesbloqueado>.of(_logrosNuevos);
          final aviso = nuevos.length == 1
              ? avisoLogroJugador(textos, nuevos.single,
                  onPressed: () => _accionar(() => _abrirLogrosJugador(logro: nuevos.single)))
              : avisoVariosLogrosJugador(textos, nuevos,
                  onPressed: () => _accionar(() => _elegirLogroNuevo(nuevos)));
          if (ModalRoute.of(context)?.isCurrent ?? true) {
            _avisosCarrera.currentState
              ?..clearSnackBars()
              ..showSnackBar(aviso);
          }
        }
      }
      _logrosNuevos.clear();
    }
  }

  Future<void> _elegirLogroNuevo(List<LogroJugadorDesbloqueado> logros) async {
    final textos = t(context);
    final elegido = await showDialog<LogroJugadorDesbloqueado>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(textos.logroConseguido(logros.length)),
        children: [
          for (final logro in logros)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, logro),
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(tituloLogroJugador(textos, logro)),
                subtitle: Text(logro.global ? textos.logrosGlobalesJugador : textos.logrosPorCarreraJugador),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
        ],
      ),
    );
    if (elegido != null && mounted) await _abrirLogrosJugador(logro: elegido);
  }

  Future<void> _abrirLogrosJugador({LogroJugadorDesbloqueado? logro}) async {
    final compartido = widget.registroCompartido;
    if (compartido == null) return;
    try {
      final resumen = await sincronizarProgresoJugador(widget.db, compartido);
      if (!mounted) return;
      await Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => LogrosJugadorScreen(
          db: compartido, carreraInicial: resumen?.id, logroInicial: logro,
        ),
      ));
    } catch (error) {
      if (mounted) {
        _avisosCarrera.currentState?.showSnackBar(SnackBar(
          content: Text(t(context).noSePudoCargarResumen(error.toString())),
        ));
      }
    }
  }

  /// Relee la partida y repinta. Devuelve false si ya no hay pantalla.
  Future<bool> _releer() async {
    final nuevoEstado = await leerPartidaCarrera(widget.db);
    if (nuevoEstado == null) return false;
    if (mounted) {
      setState(() {
        _estado = nuevoEstado;
        _refrescarLineaDeTiempo();
      });
    }
    final compartido = widget.registroCompartido;
    if (compartido != null) {
      // Cada temporada de la tanda pasa por aquí, se enseñe el resumen o no.
      // No repetir el cierre deportivo si falla el registro compartido:
      // sigue guardado en la ranura y el menú volverá a intentar rescatarlo.
      try {
        _logrosNuevos.addAll(await sincronizarYObtenerLogrosJugador(widget.db, compartido));
      } catch (error) {
        if (mounted) {
          _avisosCarrera.currentState?.showSnackBar(SnackBar(
            content: Text(t(context).noSePudoCargarResumen(error.toString())),
          ));
        }
      }
    }
    return mounted;
  }

  /// El evento de la temporada y lo que sale de él. Con [preguntar] a false
  /// (los años de en medio de una tanda) se toma la opción más prudente.
  Future<Desenlace?> _resolverEvento({required bool preguntar}) async {
    final evento = await siguienteEvento(widget.db);
    if (!mounted) return null;
    final opcion =
        preguntar ? await _elegirEvento(evento) : evento.opcionPorDefecto;
    if (!mounted) return null;
    final desenlace = opcion.resolver(_rng);
    final traduccion = t(context).eventosContextoJugador[evento.clave];
    if (traduccion == null) return desenlace;
    final indiceOpcion = evento.opciones.indexOf(opcion);
    final indiceDesenlace = opcion.desenlaces.indexOf(desenlace);
    return Desenlace(
      desenlace.peso,
      traduccion.desenlaces[indiceOpcion][indiceDesenlace],
      media: desenlace.media,
      techo: desenlace.techo,
      lesion: desenlace.lesion,
    );
  }

  /// Avanza [EstadoCarrera.cadenciaAnios] temporadas de una tacada: en las
  /// primeras (si la cadencia es de 2 o 3 años) no se enseña ningún diálogo
  /// — solo la última temporada de la tanda para a preguntar y enseña su
  /// resumen, igual que con cadencia de un año.
  Future<void> _avanzarJuvenil() async {
    final cadencia = _estado.cadenciaAnios;
    for (var i = 0; i < cadencia; i++) {
      final esUltima = i == cadencia - 1;
      final desenlace = await _resolverEvento(preguntar: esUltima);
      if (desenlace == null) return;

      final resumen = await avanzarTemporadaJuvenil(
        widget.db,
        efectoMedia: desenlace.media,
        efectoTecho: desenlace.techo,
        riesgoLesion: desenlace.lesion,
      );
      if (!await _releer()) return;

      // Al llegar a la edad de draft la tanda se corta aquí.
      if (esUltima || resumen.pasaAPredraft) {
        // Si no se le ha preguntado nada, tampoco se le cuenta el resultado
        // de una decisión que no ha visto.
        await _mostrarResumenJuvenil(
            resumen, esUltima ? desenlace.mensaje : null);
        return;
      }
    }
  }

  Future<void> _entrarAlDraft() async {
    final resultado = await entrarAlDraft(widget.db);
    if (!await _releer() || !mounted) return;
    await mostrarMomento(
      context,
      equipo: resultado.equipo,
      titulo: t(context).eleccionNumero(resultado.puesto),
      texto: t(context).draftPuestoMensaje(
          resultado.puesto, infoDe(resultado.equipo).nombreCompleto),
    );
  }

  /// Igual que [_avanzarJuvenil] pero en fase NBA: en los años de en medio
  /// te quedas en tu equipo y, si te llama la selección, vas. El retiro
  /// siempre se enseña, caiga donde caiga.
  Future<void> _avanzarNba() async {
    // Las partidas de antes del tope pueden estar todavía en activo tras
    // completar 25 temporadas. Se cierran sin simular otra ni perder datos.
    if (_estado.temporadaNba >= limiteTemporadasCarrera) {
      await retirarsePorDecision(widget.db);
      if (await _releer() && mounted) await _mostrarRetiro();
      return;
    }
    final cadencia = _estado.cadenciaAnios;
    for (var i = 0; i < cadencia; i++) {
      final esUltima = i == cadencia - 1;
      final desenlace = await _resolverEvento(preguntar: esUltima);
      if (desenlace == null) return;

      final resumen = await avanzarTemporadaNba(
        widget.db,
        efectoMedia: desenlace.media,
        efectoTecho: desenlace.techo,
        riesgoLesion: desenlace.lesion,
      );
      if (!await _releer()) return;

      if (esUltima || resumen.seRetira) {
        await _mostrarResumenNba(resumen, esUltima ? desenlace.mensaje : null);
        if (!mounted) return;
      }
      if (resumen.seRetira) {
        await _mostrarRetiro();
        return;
      }

      final elegida = esUltima
          ? await _elegirEquipoTemporada(resumen)
          : resumen.ofertaQuedarse;
      await elegirEquipoTemporada(widget.db, elegida);
      if (!await _releer() || !mounted) return;
      if (elegida.equipo != resumen.equipo) {
        await _dialogoConEquipo(
          titulo: t(context).decisionDeEquipoTitulo,
          equipo: elegida.equipo,
          mensaje: t(context).cambioDeEquipoMensaje(
              infoDe(elegida.equipo).nombreCompleto),
        );
        if (!mounted) return;
      }

      await _veranoConLaSeleccion(preguntar: esUltima);
      if (!mounted) return;
    }
  }

  Future<void> _veranoConLaSeleccion({required bool preguntar}) async {
    final convocatoria = await convocatoriaDelVerano(widget.db);
    if (convocatoria == null || !mounted) return;
    final textos = t(context);
    final torneo = textos.nombreDeTorneo(convocatoria.torneo);

    if (preguntar) {
      final va = await _confirmar(
        titulo: textos.convocatoriaTitulo,
        mensaje: [
          textos.convocatoriaMensaje(torneo, convocatoria.anio),
          '',
          textos.primasSeleccionJugador,
          for (final puesto in PuestoSeleccion.values.reversed)
            '${textos.nombreDePuesto(puesto)}: \$${conSeparadores(primaSeleccionJugador(convocatoria.torneo, puesto))}',
        ].join('\n'),
        si: textos.irConLaSeleccionBtn,
        no: textos.descansarVeranoBtn,
      );
      if (!va) {
        await descansarElVerano(widget.db);
        return;
      }
    }
    final puesto = await irConLaSeleccion(widget.db, convocatoria);
    if (!await _releer() || !mounted || !preguntar) return;
    final medalla = _emojiDeMedalla(puesto);
    final resultado = [
      rutasJuveniles[_estado.nacionalidad]?.bandera ?? '',
      medalla,
      textos.nombreDePuesto(puesto),
    ].where((x) => x.isNotEmpty).join(' ');
    await _dialogoSimple(
      titulo: '${_mayusInicial(torneo)} ${convocatoria.anio}',
      mensaje: '$resultado\n\n${textos.primaCobradaSeleccionJugador}: '
          '\$${conSeparadores(primaSeleccionJugador(convocatoria.torneo, puesto))}',
    );
  }

  Future<void> _retirarse() async {
    final textos = t(context);
    final seguro = await _confirmar(
      titulo: textos.retirarmeBtn,
      mensaje: textos.retirarmeConfirmacion,
      si: textos.retirarmeBtn,
      no: textos.seguirJugandoBtn,
    );
    if (!seguro) return;
    await retirarsePorDecision(widget.db);
    if (!await _releer() || !mounted) return;
    await _mostrarRetiro();
  }

  /// Un diálogo de sí o no, que no se puede cerrar sin contestar.
  Future<bool> _confirmar({
    required String titulo,
    required String mensaje,
    required String si,
    required String no,
  }) async {
    final respuesta = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          BotonDialogoSecundario(
              texto: no, onPressed: () => Navigator.of(context).pop(false)),
          BotonDialogoPrincipal(
              texto: si, onPressed: () => Navigator.of(context).pop(true)),
        ],
      ),
    );
    return respuesta ?? false;
  }

  /// El aviso de fin de temporada, estilo Copero: quedarte donde estás o
  /// fichar por una de las dos ofertas de traspaso. No se puede cerrar sin
  /// elegir — la carrera no sigue sin que decidas.
  Future<OfertaDeEquipo> _elegirEquipoTemporada(ResumenTemporadaNba r) async {
    final textos = t(context);
    final ofertas = [r.ofertaQuedarse, ...r.ofertasDeTraspaso];
    final elegida = await showDialog<OfertaDeEquipo>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(textos.decisionDeEquipoTitulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < ofertas.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Estilo.de(context).texto,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      side: BorderSide(color: colorModoCarrera),
                    ),
                    onPressed: () => Navigator.of(context).pop(ofertas[i]),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        EquipoLogo(codigoEquipo: ofertas[i].equipo, tamano: 28),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                i == 0
                                    ? textos.quedarmeEnMiEquipoBtn(infoDe(
                                            ofertas[i].equipo)
                                        .nombreCompleto)
                                    : textos.ficharPorBtn(
                                        infoDe(ofertas[i].equipo)
                                            .nombreCompleto),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                textos.contratoAnioMillones(
                                    textos.aniosDeContrato(
                                        ofertas[i].aniosContrato),
                                    formatearMillones(ofertas[i].salario)),
                                style: const TextStyle(fontSize: 12),
                              ),
                              Text(
                                _nombreDeSituacion(
                                    textos, ofertas[i].situacion),
                                style: const TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.w700),
                              ),
                              if (ofertas[i].prevision case final prevision?) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${textos.rolPrevistoJugadorLabel}: ${textos.rolPrevistoJugador(prevision.rol)}',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: prevision.rol == RolPrevistoJugador.estrella
                                        ? Estilo.de(context).bien : colorModoCarrera,
                                    fontSize: 13, fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(textos.minutosPrevistosJugador(prevision.minutos),
                                    style: const TextStyle(fontSize: 12)),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    return elegida!;
  }

  /// El evento de decisión de esta temporada: 2-3 opciones, cada una con una
  /// pista de lo arriesgada que es (ver `eventos_de_carrera.dart`). No se
  /// puede cerrar sin elegir — es una decisión de la temporada, no un aviso.
  Future<OpcionDeEventoDeCarrera> _elegirEvento(EventoDeCarrera evento) async {
    final traduccion = t(context).eventosContextoJugador[evento.clave];
    final elegida = await showDialog<OpcionDeEventoDeCarrera>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(traduccion?.titulo ?? evento.titulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(traduccion?.descripcion ?? evento.descripcion),
            const SizedBox(height: 16),
            for (final opcion in evento.opciones)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Estilo.de(context).texto,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      side: BorderSide(color: colorModoCarrera),
                    ),
                    onPressed: () => Navigator.of(context).pop(opcion),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(traduccion?.opciones[evento.opciones.indexOf(opcion)] ??
                            opcion.texto, textAlign: TextAlign.center),
                        const SizedBox(height: 2),
                        _PistaDeRiesgo(riesgo: opcion.riesgo),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    return elegida!;
  }

  Future<void> _mostrarResumenJuvenil(
      ResumenTemporadaJuvenil r, String? desenlace) async {
    final textos = t(context);
    final lesion = r.lesion;
    await _dialogoSimple(
      titulo: '${textos.edadLabel} ${r.edad}',
      mensaje: [
        if (desenlace != null) '$desenlace\n',
        '${textos.mediaLabel}: ${r.mediaAntes} → ${r.mediaDespues}',
        'PTS ${r.ptsPg.toStringAsFixed(1)} · '
            'AST ${r.astPg.toStringAsFixed(1)} · '
            'REB ${r.trbPg.toStringAsFixed(1)}',
        if (lesion != null) '🩹 ${textos.lesionJuvenil(lesion.gravedad)}',
      ].join('\n'),
    );
  }

  Future<void> _mostrarResumenNba(
      ResumenTemporadaNba r, String? desenlace) async {
    final textos = t(context);
    final lesion = r.lesion;
    final campeon = r.rondaPlayoffs == 5;
    await _dialogoSimple(
      titulo: '${textos.temporada} ${r.temporada}',
      mensaje: [
        if (desenlace != null) '$desenlace\n',
        '${textos.mediaLabel}: ${r.mediaAntes} → ${r.mediaDespues}',
        'PJ ${r.partidosJugados} · '
            'PTS ${r.ptsPg.toStringAsFixed(1)} · '
            'AST ${r.astPg.toStringAsFixed(1)} · '
            'REB ${r.trbPg.toStringAsFixed(1)}',
        if (lesion != null)
          '🩹 ${textos.lesionDeCarrera(lesion.gravedad, lesion.partidosBaja)}',
        '',
        textos.recordYPuesto(r.victorias, r.derrotas, r.puesto),
        '${campeon ? '💍 ' : ''}${textos.resultadoPlayoffs(r.rondaPlayoffs)}',
        if (r.ptsPgPlayoffs > 0)
          textos.ptsEnPlayoffs(r.ptsPgPlayoffs.toStringAsFixed(1)),
        if (!campeon)
          textos.campeonDeLaLiga(infoDe(r.campeon).nombreCompleto),
        if (r.premiosGanados.isNotEmpty) '',
        for (final premio in r.premiosGanados)
          '🏆 ${_nombreDePremio(textos, premio)}',
      ].join('\n'),
    );
  }

  Future<void> _mostrarRetiro() async {
    final hall = await (widget.db.select(widget.db.hallDeLaFama)
          ..where((t) => t.jugadorId.equals(_estado.jugadorId!)))
        .getSingleOrNull();
    if (!mounted) return;
    final textos = t(context);
    await _dialogoSimple(
      titulo: textos.carreraRetiradaTitulo,
      mensaje: [
        if (_estado.temporadaNba >= limiteTemporadasCarrera)
          textos.retiroPorLimite(limiteTemporadasCarrera),
        textos.seRetiraMensaje(_estado.edad),
        hall != null
            ? textos.entraEnHallDeLaFamaMensaje
            : textos.noEntraEnHallDeLaFamaMensaje,
      ].join('\n'),
    );
  }

  Future<void> _dialogoSimple(
      {required String titulo, required String mensaje}) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          BotonDialogoPrincipal(
            texto: t(context).continuar,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  /// Como [_dialogoSimple], pero con el escudo del equipo por delante del
  /// mensaje — para el resultado del draft y el aviso de cambio de equipo,
  /// donde el escudo es el protagonista (igual que en Copero).
  Future<void> _dialogoConEquipo(
      {required String titulo, required String equipo, required String mensaje}) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            EquipoLogo(codigoEquipo: equipo, tamano: 56),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
          ],
        ),
        actions: [
          BotonDialogoPrincipal(
            texto: t(context).continuar,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    final textos = t(context);

    return ScaffoldMessenger(
      key: _avisosCarrera,
      child: Scaffold(
      backgroundColor: e.fondo,
      appBar: BarraNeutraAppBar(
        titulo: '${_estado.apellido} #${_estado.dorsal}',
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _FichaDeJugador(
                    estado: _estado,
                    lineaDeTiempo: _lineaDeTiempo,
                    carrera: _carrera),
                const SizedBox(height: 24),
                if (_estado.fase == FaseCarrera.retirado)
                  _ResumenDeRetiro(db: widget.db, jugadorId: _estado.jugadorId!)
                else
                  BotonPrincipal(
                    texto: _textoBoton(textos),
                    color: colorModoCarrera,
                    onTap:
                        _avanzando ? null : () => _accionar(_accion()),
                  ),
                if (_estado.puedeRetirarse) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed:
                        _avanzando ? null : () => _accionar(_retirarse),
                    child: Text(textos.retirarmeBtn,
                        style: TextStyle(color: e.textoTenue)),
                  ),
                ],
                const SizedBox(height: 24),
                if (_estado.fase == FaseCarrera.nba) ...[
                  TextButton.icon(
                    onPressed: _avanzando ? null : () => _accionar(() async {
                      await Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => EquipoPersonalJugadorScreen(db: widget.db),
                      ));
                    }),
                    icon: const Icon(Icons.medical_services),
                    label: Text(textos.equipoPersonalJugador),
                  ),
                  const SizedBox(height: 8),
                ],
                if (widget.registroCompartido != null) ...[
                  TextButton.icon(
                    onPressed: _avanzando ? null : () => _accionar(_abrirLogrosJugador),
                    icon: const Icon(Icons.workspace_premium),
                    label: Text(textos.logrosModoJugador),
                  ),
                  const SizedBox(height: 12),
                ],
                _LineaDeTiempo(lineaDeTiempo: _lineaDeTiempo),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }

  String _textoBoton(Textos textos) => switch (_estado.fase) {
        FaseCarrera.juvenil => textos.avanzarTemporadaBtn,
        FaseCarrera.predraft => textos.entrarAlDraftBtn,
        FaseCarrera.nba => textos.avanzarTemporadaBtn,
        FaseCarrera.retirado => '',
      };

  Future<void> Function() _accion() => switch (_estado.fase) {
        FaseCarrera.juvenil => _avanzarJuvenil,
        FaseCarrera.predraft => _entrarAlDraft,
        FaseCarrera.nba => _avanzarNba,
        FaseCarrera.retirado => () async {},
      };
}

/// Cómo se llama un premio en el idioma del usuario. Los dos que faltan son
/// del fin de semana de las estrellas, que este modo no juega.
String _nombreDePremio(Textos textos, TipoPremio premio) => switch (premio) {
      TipoPremio.allStar => textos.allStar,
      TipoPremio.mvp => textos.premioMvp,
      TipoPremio.mvpFinales => textos.premioMvpFinales,
      TipoPremio.mejorDefensor => textos.premioMejorDefensor,
      TipoPremio.rookieDelAno => textos.premioRookieDelAno,
      TipoPremio.masMejorado => textos.premioMasMejorado,
      TipoPremio.primerQuinteto => textos.premioPrimerQuinteto,
      TipoPremio.segundoQuinteto => textos.premioSegundoQuinteto,
      TipoPremio.mvpAllStar || TipoPremio.mvpRisingStars => premio.name,
    };

/// Los premios de la vitrina, de más a menos.
const _premiosDeVitrina = [
  TipoPremio.mvp,
  TipoPremio.mvpFinales,
  TipoPremio.mejorDefensor,
  TipoPremio.primerQuinteto,
  TipoPremio.segundoQuinteto,
  TipoPremio.allStar,
  TipoPremio.rookieDelAno,
  TipoPremio.masMejorado,
];

String _nombreDeSituacion(Textos textos, SituacionEquipo s) => switch (s) {
      SituacionEquipo.aspirante => textos.situacionAspirante,
      SituacionEquipo.playoffs => textos.situacionPlayoffs,
      SituacionEquipo.reconstruccion => textos.situacionReconstruccion,
    };

String _emojiDeMedalla(PuestoSeleccion puesto) => switch (puesto) {
      PuestoSeleccion.oro => '🥇',
      PuestoSeleccion.plata => '🥈',
      PuestoSeleccion.bronce => '🥉',
      _ => '',
    };

/// "torneo olímpico" → "Torneo olímpico", para cuando va de título.
String _mayusInicial(String texto) =>
    texto.isEmpty ? texto : texto[0].toUpperCase() + texto.substring(1);

/// Lo arriesgada que es una opción, sin decir cuánto ni por qué.
class _PistaDeRiesgo extends StatelessWidget {
  final RiesgoOpcion riesgo;

  const _PistaDeRiesgo({required this.riesgo});

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    final textos = t(context);
    final (texto, color) = switch (riesgo) {
      RiesgoOpcion.segura => (textos.riesgoSegura, e.textoTenue),
      RiesgoOpcion.arriesgada => (textos.riesgoArriesgada, e.marca),
      RiesgoOpcion.muyArriesgada => (textos.riesgoMuyArriesgada, e.mal),
    };
    return Text(texto,
        style: TextStyle(
            fontSize: 11, fontWeight: FontWeight.w700, color: color));
  }
}

/// La vitrina: anillos, medallas con la selección y premios individuales.
/// La comparten la ficha en activo y el resumen de retiro.
class _Vitrina extends StatelessWidget {
  final CarreraJugador? carrera;
  final ExtrasDeCarrera? extras;

  const _Vitrina({required this.carrera, required this.extras});

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    final textos = t(context);
    final anillos = carrera?.anillos.length ?? 0;
    final etiquetas = [
      if (anillos > 0)
        _EtiquetaDePremio(texto: '💍 ${textos.anillos(anillos)}', veces: 1),
      for (final m in extras?.medallero ??
          const <({TorneoSeleccion torneo, PuestoSeleccion puesto, int anio})>[])
        _EtiquetaDePremio(
          texto: '${_emojiDeMedalla(m.puesto)} '
              '${_mayusInicial(textos.nombreDeTorneo(m.torneo))} ${m.anio}',
          veces: 1,
        ),
      for (final premio in _premiosDeVitrina)
        if ((carrera?.vecesGano(premio) ?? 0) > 0)
          _EtiquetaDePremio(
            texto: _nombreDePremio(textos, premio),
            veces: carrera!.vecesGano(premio),
          ),
    ];
    if (etiquetas.isEmpty) {
      return Row(
        children: [
          Icon(Icons.emoji_events_outlined, size: 18, color: e.textoRotulo),
          const SizedBox(width: 8),
          Text(mayus(textos.vitrinaVaciaLabel), style: rotulo(e)),
        ],
      );
    }
    return Wrap(spacing: 8, runSpacing: 8, children: etiquetas);
  }
}

/// La ficha del jugador: identidad y sus números de ahora mismo. Mismo
/// contenido que la tarjeta de Copero — bandera, dorsal y puesto, edad y
/// valor (aquí media/potencial, que es lo que este juego calcula), y las
/// tres estadísticas por partido de la última temporada.
class _FichaDeJugador extends StatelessWidget {
  final EstadoCarrera estado;
  final Future<List<FilaLineaDeTiempo>> lineaDeTiempo;
  final Future<(CarreraJugador?, ExtrasDeCarrera)> carrera;

  const _FichaDeJugador({
    required this.estado,
    required this.lineaDeTiempo,
    required this.carrera,
  });

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    final textos = t(context);
    final equipo = estado.equipoNba;
    final info = equipo == null ? null : infoDe(equipo);
    final bandera = rutasJuveniles[estado.nacionalidad]?.bandera ?? '';

    return PanelCortado(
      fondo: e.panel,
      corte: 14,
      borde: Border.all(color: e.linea),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(bandera, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: colorModoCarrera.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text('#${estado.dorsal} ${estado.posicion}',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: colorModoCarrera)),
                ),
                const Spacer(),
                PlacaMedia(media: estado.media),
              ],
            ),
            const SizedBox(height: 10),
            Text(mayus(estado.apellido), style: titular(e, tamano: 24)),
            const SizedBox(height: 4),
            Row(
              children: [
                if (equipo != null) ...[
                  EquipoLogo(codigoEquipo: equipo, tamano: 20),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: Text(
                    estado.fase == FaseCarrera.retirado
                        ? textos.carreraRetiradaTitulo
                        : info?.nombreCompleto ??
                            estado.organizacionActual ??
                            textos.ofertaJuvenilTitulo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, color: e.textoTenue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _Estadistica(label: textos.edadLabel, valor: '${estado.edad}'),
                // Con contrato real (fase NBA) se enseña el sueldo de
                // verdad, con años — como en cualquier otra ficha del
                // juego. Sin contrato (fase juvenil/predraft) se enseña el
                // valor de mercado estimado, la única cifra que existe
                // todavía.
                if (estado.fase == FaseCarrera.retirado)
                  const SizedBox.shrink()
                else if (estado.salario != null &&
                    estado.aniosContrato != null)
                  _Estadistica(
                    label: textos.sueldo,
                    valor: textos.contratoAnioMillones(
                        textos.aniosDeContrato(estado.aniosContrato!),
                        formatearMillones(estado.salario!)),
                  )
                else
                  _Estadistica(
                    label: textos.valorLabel,
                    valor:
                        '\$${formatearSalario(salarioEstimado(media: estado.media, edad: estado.edad))}',
                  ),
              ],
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<FilaLineaDeTiempo>>(
              future: lineaDeTiempo,
              builder: (context, snapshot) {
                final filas = snapshot.data ?? const [];
                // La más reciente, sea de la fase juvenil o de la NBA — las
                // temporadas juveniles no llevan partidos jugados (no se
                // sigue el boxscore ahí), pero sus PTS/AST por partido sí
                // existen y también hay que enseñarlos antes del draft.
                final ultima = filas.isEmpty ? null : filas.first;
                return Row(
                  children: [
                    _Estadistica(label: 'PJ', valor: '${ultima?.partidos ?? 0}'),
                    _Estadistica(
                        label: 'PTS',
                        valor: (ultima?.ptsPg ?? 0).toStringAsFixed(1)),
                    _Estadistica(
                        label: 'AST',
                        valor: (ultima?.astPg ?? 0).toStringAsFixed(1)),
                    _Estadistica(
                        label: 'REB',
                        valor: (ultima?.trbPg ?? 0).toStringAsFixed(1)),
                  ],
                );
              },
            ),
            const SizedBox(height: 14),
            const Divider(height: 1),
            const SizedBox(height: 12),
            FutureBuilder<(CarreraJugador?, ExtrasDeCarrera)>(
              future: carrera,
              builder: (context, snapshot) => _Vitrina(
                  carrera: snapshot.data?.$1, extras: snapshot.data?.$2),
            ),
          ],
        ),
      ),
    );
  }
}

/// La línea de tiempo: una fila por temporada jugada, de la más reciente a
/// la más vieja — el mismo vistazo de "cómo ha ido tu carrera" que enseña
/// Copero a la derecha de la ficha.
class _LineaDeTiempo extends StatelessWidget {
  final Future<List<FilaLineaDeTiempo>> lineaDeTiempo;

  const _LineaDeTiempo({required this.lineaDeTiempo});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<FilaLineaDeTiempo>>(
      future: lineaDeTiempo,
      builder: (context, snapshot) {
        final filas = snapshot.data ?? const [];
        if (filas.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final fila in filas) ...[
              _FilaTemporada(fila: fila),
              const SizedBox(height: 8),
            ],
          ],
        );
      },
    );
  }
}

class _FilaTemporada extends StatelessWidget {
  final FilaLineaDeTiempo fila;

  const _FilaTemporada({required this.fila});

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    return PanelCortado(
      fondo: e.panelSuave,
      corte: 10,
      borde: Border.all(color: e.linea),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            SizedBox(
              width: 34,
              child: Text('${fila.edad}',
                  style: cifra(e, tamano: 17, color: e.textoTenue)),
            ),
            if (fila.partidos > 0) ...[
              EquipoLogo(codigoEquipo: fila.lugar, tamano: 20),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      fila.partidos > 0
                          ? infoDe(fila.lugar).nombreCompleto
                          : fila.lugar,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: titular(e, tamano: 15)),
                  if (_hitos(fila) case final hitos when hitos.isNotEmpty)
                    Text(hitos, style: const TextStyle(fontSize: 13)),
                ],
              ),
            ),
            PlacaMedia(media: fila.media, tamano: 28),
            const SizedBox(width: 10),
            if (fila.partidos > 0) ...[
              _CifraCorta(label: 'PJ', valor: '${fila.partidos}'),
              _CifraCorta(label: 'PTS', valor: fila.ptsPg.toStringAsFixed(1)),
              _CifraCorta(label: 'AST', valor: fila.astPg.toStringAsFixed(1)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Lo que marcó la temporada, en iconos: anillo, premios, lesión seria y
/// medalla del verano.
String _hitos(FilaLineaDeTiempo fila) => [
      if (fila.campeon) '💍',
      if (fila.premios.contains(TipoPremio.mvp)) '👑',
      if (fila.premios.contains(TipoPremio.allStar)) '⭐',
      if (fila.premios.any(
          (p) => p != TipoPremio.mvp && p != TipoPremio.allStar))
        '🏆',
      if (fila.lesion != null && fila.lesion != GravedadLesion.leve) '🩹',
      if (fila.puestoSeleccion case final puesto?) _emojiDeMedalla(puesto),
    ].where((x) => x.isNotEmpty).join(' ');

class _CifraCorta extends StatelessWidget {
  final String label;
  final String valor;

  const _CifraCorta({required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(valor, style: titular(e, tamano: 14)),
          Text(label, style: rotulo(e, tamano: 8)),
        ],
      ),
    );
  }
}

class _Estadistica extends StatelessWidget {
  final String label;
  final String valor;

  const _Estadistica({required this.label, required this.valor});

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(mayus(label), style: rotulo(e)),
          Text(valor, style: cifra(e, tamano: 21)),
        ],
      ),
    );
  }
}

/// El resumen final de una carrera retirada: totales de toda la etapa NBA y
/// si entró en el Salón de la Fama. No hay botón de acción — la carrera ya
/// terminó — así que esta es la última pantalla del modo.
/// Todo lo que hace falta para el resumen final, leído de una sola vez: la
/// carrera, si entró en el Salón de la Fama y si tiene alguna camiseta
/// retirada.
class _DatosDeRetiro {
  final CarreraJugador carrera;
  final bool enHallDeLaFama;
  final List<String> camisetasRetiradas;
  final ExtrasDeCarrera extras;
  final FinanzasCarreraJugador finanzas;
  final int? puestoDraft;
  final PuestosHistoricos puestos;

  const _DatosDeRetiro({
    required this.carrera,
    required this.enHallDeLaFama,
    required this.camisetasRetiradas,
    required this.extras,
    required this.finanzas,
    required this.puestoDraft,
    required this.puestos,
  });
}

class _ResumenDeRetiro extends StatelessWidget {
  final AppDatabase db;
  final int jugadorId;

  const _ResumenDeRetiro({required this.db, required this.jugadorId});

  Future<_DatosDeRetiro?> _cargar() async {
    final carrera = await leerCarreraParaFicha(db, jugadorId);
    if (carrera == null) return null;
    final hof = await (db.select(db.hallDeLaFama)
          ..where((t) => t.jugadorId.equals(jugadorId)))
        .getSingleOrNull();
    final camisetas = await (db.select(db.camisetasRetiradas)
          ..where((t) => t.jugadorId.equals(jugadorId)))
        .get();
    return _DatosDeRetiro(
      carrera: carrera,
      enHallDeLaFama: hof != null,
      camisetasRetiradas: camisetas.map((c) => c.equipo).toList(),
      extras: await leerExtrasDeCarrera(db),
      finanzas: await leerFinanzasCarreraJugador(db),
      puestoDraft: (await leerPartidaCarrera(db))?.puestoDraft,
      puestos: await leerPuestosHistoricos(db, jugadorId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_DatosDeRetiro?>(
      future: _cargar(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final datos = snapshot.data;
        if (datos == null) return const SizedBox.shrink();
        final carrera = datos.carrera;

        final e = Estilo.de(context);
        final textos = t(context);
        final veredicto =
            veredictoDe(carrera, enElHall: datos.enHallDeLaFama);
        return PanelCortado(
          fondo: e.panel,
          corte: 14,
          borde: Border.all(color: e.linea),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mayus(textos.carreraRetiradaTitulo), style: rotulo(e)),
                const SizedBox(height: 4),
                Text(textos.nombreDeVeredicto(veredicto),
                    style: titular(e, tamano: 22)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Estadistica(
                        label: textos.mejorMediaLabel,
                        valor: '${carrera.mejorMedia}'),
                    if (datos.puestoDraft != null)
                      _Estadistica(
                          label: textos.puestoDraftLabel,
                          valor: '#${datos.puestoDraft}'),
                    if (datos.extras.gananciasTotales > 0)
                      _Estadistica(
                          label: textos.gananciasLabel,
                          valor: formatearMillones(
                              datos.extras.gananciasTotales)),
                  ],
                ),
                if (datos.extras.primasSeleccion > 0) ...[
                  const SizedBox(height: 6),
                  Text('${textos.primasSeleccionJugador}: ${formatearMillones(datos.extras.primasSeleccion)}'),
                ],
                if (datos.finanzas.gastado > 0) ...[
                  const SizedBox(height: 6),
                  Text('${textos.gastosPersonalJugador}: ${formatearMillones(datos.finanzas.gastado)}'),
                  Text('${textos.saldoLegadoJugador}: ${formatearMillones(datos.finanzas.patrimonioNeto)}'),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    _Estadistica(
                        label: 'PTS',
                        valor: carrera.puntosPorPartido.toStringAsFixed(1)),
                    _Estadistica(
                        label: 'AST',
                        valor:
                            carrera.asistenciasPorPartido.toStringAsFixed(1)),
                    _Estadistica(
                        label: 'REB',
                        valor: carrera.rebotesPorPartido.toStringAsFixed(1)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(textos.temporadasYPartidos(
                    carrera.temporadas, carrera.partidos)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Estadistica(
                        label: textos.ordenPuntos,
                        valor: conSeparadores(carrera.puntos)),
                    _Estadistica(
                        label: textos.ordenAsistencias,
                        valor: conSeparadores(carrera.asistencias)),
                    _Estadistica(
                        label: textos.ordenRebotes,
                        valor: conSeparadores(carrera.rebotes)),
                  ],
                ),
                for (final (puesto, texto) in [
                  (datos.puestos.puntos, textos.puestoEnPuntos),
                  (datos.puestos.asistencias, textos.puestoEnAsistencias),
                  (datos.puestos.rebotes, textos.puestoEnRebotes),
                ])
                  if (puesto != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.leaderboard,
                            color: colorModoCarrera, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(texto(puesto),
                              style: titular(e, tamano: 15)),
                        ),
                      ],
                    ),
                  ],
                if (datos.enHallDeLaFama) ...[
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Icon(Icons.emoji_events,
                          color: Color(0xFFFFC94D), size: 20),
                      const SizedBox(width: 8),
                      Text(textos.entraEnHallDeLaFamaMensaje,
                          style: titular(e, tamano: 15)),
                    ],
                  ),
                ],
                if (datos.camisetasRetiradas.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Icon(Icons.checkroom, color: colorModoCarrera, size: 18),
                      for (final equipo in datos.camisetasRetiradas)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            EquipoLogo(codigoEquipo: equipo, tamano: 18),
                            const SizedBox(width: 4),
                            Text(infoDe(equipo).nombreCompleto,
                                style: TextStyle(
                                    fontSize: 13, color: e.textoTenue)),
                          ],
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 14),
                _Vitrina(carrera: carrera, extras: datos.extras),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EtiquetaDePremio extends StatelessWidget {
  final String texto;
  final int veces;

  const _EtiquetaDePremio({required this.texto, required this.veces});

  @override
  Widget build(BuildContext context) {
    final e = Estilo.de(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorModoCarrera.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorModoCarrera.withValues(alpha: 0.4)),
      ),
      child: Text(
        veces > 1 ? '$texto ×$veces' : texto,
        style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.w700, color: e.texto),
      ),
    );
  }
}
