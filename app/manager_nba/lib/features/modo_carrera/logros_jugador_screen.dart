import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../domain/progreso_global_jugador.dart';
import '../../domain/patrimonio_jugador_repository.dart';
import '../../domain/clasificacion_leyendas_jugador.dart';
import '../../domain/progreso_global_jugador_repository.dart';
import '../../i18n/textos.dart';
import '../../shared/estilo.dart';
import '../../shared/numeros.dart';
import 'museo_jugador_panel.dart';
import 'comparar_leyendas_jugador_screen.dart';

class LogrosJugadorScreen extends StatefulWidget {
  const LogrosJugadorScreen({super.key, required this.db, this.carreraInicial, this.logroInicial});
  final LogroJugadorDesbloqueado? logroInicial;
  final AppDatabase db;
  final String? carreraInicial;

  @override
  State<LogrosJugadorScreen> createState() => _LogrosJugadorScreenState();
}

class _LogrosJugadorScreenState extends State<LogrosJugadorScreen> {
  late final Future<RegistroJugadores> _datos = leerRegistroJugadores(widget.db);
  late Future<PatrimonioJugador> _patrimonio = leerPatrimonioJugador(widget.db);
  bool _comprandoGaleria = false;
  int _revisionMuseo = 0;
  String? _seleccion;
  MetricaLeyendaJugador _ordenGaleria = MetricaLeyendaJugador.puntos;

  @override
  Widget build(BuildContext context) {
    final textos = t(context);
    final e = Estilo.de(context);
    return DefaultTabController(
      length: 4,
      initialIndex: widget.logroInicial?.global == true ? 0 :
          widget.carreraInicial == null ? 0 : 1,
      child: Scaffold(
        backgroundColor: e.fondo,
        appBar: BarraNeutraAppBar(titulo: textos.logrosModoJugador),
        body: FutureBuilder<RegistroJugadores>(
          future: _datos,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _vacio(context, textos.noSePudoCargarResumen(
                  snapshot.error.toString()));
            }
            final registro = snapshot.data;
            if (registro == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                TabBar(
                  isScrollable: true,
                  tabs: [
                    Tab(text: textos.logrosGlobalesJugador),
                    Tab(text: textos.logrosPorCarreraJugador),
                    Tab(text: textos.galeriaLeyendasJugador),
                    Tab(text: textos.museoJugador),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _listaLogros(context, progresoGlobalJugador(registro),
                          foco: widget.logroInicial?.global == true ? widget.logroInicial : null,
                          hazanas: _panelHazanas(context, recuentoHazanasJugador(registro), global: true,
                              foco: widget.logroInicial?.global == true ? widget.logroInicial : null)),
                      _porCarrera(context, registro),
                      _galeria(context, registro),
                      MuseoJugadorPanel(
                        key: ValueKey(_revisionMuseo),
                        db: widget.db, registro: registro,
                        onPatrimonioChanged: () => setState(() =>
                            _patrimonio = leerPatrimonioJugador(widget.db)),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _porCarrera(BuildContext context, RegistroJugadores registro) {
    final textos = t(context);
    final carreras = registro.carreras;
    if (carreras.isEmpty) return _vacio(context, textos.sinCarrerasJugador);
    final preferida = _seleccion ?? widget.carreraInicial;
    final actual = carreras.firstWhere(
      (r) => r.id == preferida,
      orElse: () => carreras.first,
    );
    final foco = widget.logroInicial?.global == false &&
        actual.id == widget.carreraInicial ? widget.logroInicial : null;
    return _listaLogros(
      context,
      progresoIndividualJugador(actual),
      foco: foco,
      hazanas: _panelHazanas(context, {
        for (final h in hazanasDeJugador(actual)) h: 1,
      }, global: false, foco: foco),
      cabecera: [
        Text(textos.elegirCarreraJugador),
        DropdownButton<String>(
          isExpanded: true,
          value: actual.id,
          items: [
            for (final carrera in carreras)
              DropdownMenuItem(
                value: carrera.id,
                child: Text(
                  '${carrera.apellido} · ${carrera.posicion} · '
                  '${conSeparadores(carrera.puntos)} ${textos.ordenPuntos}',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (id) => setState(() => _seleccion = id),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Future<void> _comprarGaleria() async {
    if (_comprandoGaleria) return;
    final textos = t(context);
    setState(() => _comprandoGaleria = true);
    try {
      final si = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(textos.galeriaCompletaJugador),
          content: Text(_valor(MetricaLogroJugador.ganancias, precioGaleriaCompletaJugador)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false),
                child: Text(textos.cancelar)),
            TextButton(onPressed: () => Navigator.pop(context, true),
                child: Text(textos.aceptar)),
          ],
        ),
      );
      if (si != true || !mounted) return;
      final resultado = await comprarGaleriaCompletaJugador(widget.db);
      if (!mounted) return;
      setState(() {
        _patrimonio = leerPatrimonioJugador(widget.db);
        if (resultado == ResultadoCompraLegado.comprado) _revisionMuseo++;
      });
      if (resultado == ResultadoCompraLegado.fondosInsuficientes) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(textos.museoFondosJugador)),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(textos.noSePudoCargarResumen(error.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _comprandoGaleria = false);
    }
  }

  Widget _galeria(BuildContext context, RegistroJugadores registro) {
    final textos = t(context);
    return FutureBuilder<PatrimonioJugador>(
      future: _patrimonio,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _vacio(context, textos.noSePudoCargarResumen(snapshot.error.toString()));
        }
        final p = snapshot.data;
        if (p == null) return const Center(child: CircularProgressIndicator());
        return p.galeriaCompleta
            ? _galeriaCompleta(context, registro)
            : _galeriaBasica(context, registro, p);
      },
    );
  }

  Widget _galeriaBasica(BuildContext context, RegistroJugadores registro, PatrimonioJugador p) {
    final textos = t(context);
    final e = Estilo.de(context);
    final jugadores = registro.leyendas.toList()
      ..sort((a, b) => a.apellido.toLowerCase().compareTo(b.apellido.toLowerCase()));
    final precio = precioGaleriaCompletaJugador;
    return _lista([
      PanelCortado(
        fondo: e.panel,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(children: [
                Icon(Icons.lock_outline, color: e.marca),
                const SizedBox(width: 8),
                Expanded(child: Text(textos.galeriaCompletaJugador,
                    style: titular(e, tamano: 22))),
              ]),
              const SizedBox(height: 8),
              Text(textos.galeriaCompletaDetalleJugador),
              const SizedBox(height: 12),
              Text('${textos.museoSaldoJugador}: ${_valor(MetricaLogroJugador.ganancias, p.disponible)}'),
              const SizedBox(height: 6),
              LinearProgressIndicator(value: (p.disponible / precio).clamp(0, 1).toDouble()),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _comprandoGaleria || p.disponible < precio ? null : _comprarGaleria,
                child: Text('${textos.museoAbrirJugador} · ${_valor(MetricaLogroJugador.ganancias, precio)}'),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      Text(textos.galeriaBasicaJugador, style: titular(e, tamano: 20)),
      const SizedBox(height: 8),
      if (jugadores.isEmpty) Text(textos.sinLeyendasJugador),
      for (final jugador in jugadores)
        ListTile(
          leading: Icon(Icons.person_outline, color: e.textoTenue),
          title: Text(jugador.apellido),
          subtitle: Text('${jugador.posicion} · ${jugador.nacionalidad}'),
        ),
    ]);
  }

  Widget _galeriaCompleta(BuildContext context, RegistroJugadores registro) {
    final textos = t(context);
    final filas = clasificarLeyendasJugador(registro.leyendas, _ordenGaleria);
    if (filas.isEmpty) return _vacio(context, textos.sinLeyendasJugador);
    return _lista([
      Text(textos.ordenarPorLabel),
      DropdownButton<MetricaLeyendaJugador>(
        value: _ordenGaleria,
        isExpanded: true,
        items: [
          for (final m in MetricaLeyendaJugador.values)
            if (m != MetricaLeyendaJugador.hallDeLaFama)
              DropdownMenuItem(value: m, child: Text(nombreMetricaLeyenda(textos, m))),
        ],
        onChanged: (m) {
          if (m != null) setState(() => _ordenGaleria = m);
        },
      ),
      if (filas.length >= 2)
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => CompararLeyendasJugadorScreen(
              leyendas: [for (final f in filas) f.jugador],
            ),
          )),
          icon: const Icon(Icons.compare_arrows),
          label: Text(textos.compararLeyendasJugador),
        ),
      const SizedBox(height: 12),
      for (final fila in filas)
        _tarjetaLeyenda(context, fila),
    ]);
  }

  Widget _tarjetaLeyenda(BuildContext context, FilaClasificacionLeyenda fila) {
    final textos = t(context);
    final e = Estilo.de(context);
    final r = fila.jugador;
    return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: PanelCortado(
            fondo: e.panel,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(r.apellido, style: titular(e, tamano: 24))),
                      if (fila.puesto != null)
                        Text('#${fila.puesto}', style: cifra(e, tamano: 22, color: e.marca)),
                    ],
                  ),
                  Text('${nombreMetricaLeyenda(textos, _ordenGaleria)} · ${valorMetricaLeyenda(textos, _ordenGaleria, fila.valor)}',
                      style: titular(e, tamano: 18)),
                  Text('${r.posicion} · ${r.nacionalidad}',
                      style: TextStyle(color: e.textoTenue)),
                  if (r.hallDeLaFama)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(textos.hallOfFame,
                          style: TextStyle(color: e.bien)),
                    ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 22,
                    runSpacing: 12,
                    children: [
                      for (final metrica in [
                        MetricaLogroJugador.puntos,
                        MetricaLogroJugador.asistencias,
                        MetricaLogroJugador.rebotes,
                        MetricaLogroJugador.anillos,
                        MetricaLogroJugador.mejorMedia,
                        MetricaLogroJugador.ganancias,
                      ])
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_valor(metrica, metrica.deCarrera(r)),
                                style: cifra(e, tamano: 20)),
                            Text(_nombre(textos, metrica),
                                style: TextStyle(color: e.textoTenue)),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
  }
}

Widget _vacio(BuildContext context, String mensaje) => Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(mensaje, textAlign: TextAlign.center),
      ),
    );

Widget _lista(List<Widget> children) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
          children: children,
        ),
      ),
    );

Widget _listaLogros(
  BuildContext context,
  List<ProgresoLogroJugador> progresos, {
  List<Widget> cabecera = const [],
  Widget? hazanas,
  LogroJugadorDesbloqueado? foco,
}) {
  final e = Estilo.de(context);
  final textos = t(context);
  final familias = proximosLogrosJugador(progresos);
  if (foco?.metrica != null) {
    for (final exacto in progresos) {
      if (exacto.clave != foco!.clave) continue;
      familias.removeWhere((p) => p.metrica == exacto.metrica);
      familias.insert(0, exacto);
      break;
    }
  }
  return _lista([
    ...cabecera,
    Text(
      textos.nDeTotal(
        progresos.where((p) => p.conseguido).length,
        progresos.length,
      ),
      style: cifra(e, tamano: 24),
    ),
    const SizedBox(height: 12),
    if (hazanas != null && foco?.metrica == null) ...[hazanas, const SizedBox(height: 12)],
    for (final siguiente in familias)
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: PanelCortado(
          fondo: e.panel,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_nombre(textos, siguiente.metrica),
                    style: titular(e, tamano: 20)),
                if (foco?.clave == siguiente.clave)
                  Text(textos.logroConseguido(1),
                      style: TextStyle(color: e.bien, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(
                  '${_valor(siguiente.metrica, siguiente.llevas)} / '
                  '${_valor(siguiente.metrica, siguiente.objetivo)}',
                  style: cifra(e, tamano: 20),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: siguiente.fraccion,
                  minHeight: 8,
                  color: siguiente.conseguido ? e.bien : e.marca,
                  backgroundColor: e.lineaFuerte,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final p in progresos)
                      if (p.metrica == siguiente.metrica)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 5),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: foco?.clave == p.clave ? e.marca :
                                  p.conseguido ? e.bien :
                                  p.objetivo == siguiente.objetivo ? e.marca : e.lineaFuerte,
                              width: foco?.clave == p.clave ? 2 : 1,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (p.conseguido) ...[
                                Icon(Icons.check, color: e.bien, size: 14),
                                const SizedBox(width: 4),
                              ],
                              Text(
                                _valor(p.metrica, p.objetivo),
                                style: TextStyle(
                                  color: p.conseguido ? e.bien : e.texto,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    if (hazanas != null && foco?.metrica != null) hazanas,
  ]);
}


Widget _panelHazanas(
  BuildContext context,
  Map<HazanaJugador, int> recuento, {
  required bool global,
  LogroJugadorDesbloqueado? foco,
}) {
  final e = Estilo.de(context);
  final textos = t(context);
  final objetivos = global ? metasHazanasGlobales : const [1];
  final primera = foco?.hazana;
  final orden = HazanaJugador.values.toList();
  if (primera != null) {
    orden.remove(primera);
    orden.insert(0, primera);
  }
  final total = HazanaJugador.values.length * objetivos.length;
  final conseguidos = HazanaJugador.values.fold<int>(0, (n,h) =>
      n + objetivos.where((o) => (recuento[h] ?? 0) >= o).length);
  return PanelCortado(
    fondo: e.panel,
    child: Material(
      type: MaterialType.transparency,
      child: ExpansionTile(
        key: PageStorageKey(global ? 'hazanas-globales' : 'hazanas-carrera'),
        initiallyExpanded: primera != null,
        leading: Icon(Icons.workspace_premium, color: e.marca),
        title: Text(textos.hazanasJugador, style: titular(e, tamano: 20)),
        subtitle: Text(textos.nDeTotal(conseguidos, total)),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        children: [
          for (final h in orden)
            _filaHazana(context, h, recuento[h] ?? 0, objetivos,
              foco: h == primera ? foco : null),
        ],
      ),
    ),
  );
}

Widget _filaHazana(
  BuildContext context, HazanaJugador h, int actual, List<int> objetivos,
  {LogroJugadorDesbloqueado? foco}
) {
  final e = Estilo.de(context);
  final textos = t(context);
  final texto = textos.hazanaJugador(h);
  final siguiente = foco?.objetivo ?? objetivos.firstWhere((o) => actual < o,
      orElse: () => objetivos.last);
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(actual >= objetivos.first ? Icons.check_circle : Icons.lock_outline,
                color: actual >= objetivos.first ? e.bien : e.textoTenue),
            const SizedBox(width: 8),
            Expanded(child: Text(texto.titulo, style: titular(e, tamano: 18))),
            Text('$actual / $siguiente', style: cifra(e, tamano: 16)),
          ],
        ),
        const SizedBox(height: 4),
        if (foco != null)
          Text(textos.logroConseguido(1), style: TextStyle(color: e.bien, fontWeight: FontWeight.bold)),
        Text(texto.detalle, style: TextStyle(color: e.textoTenue)),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: (actual / siguiente).clamp(0, 1).toDouble(),
          color: actual >= siguiente ? e.bien : e.marca,
          backgroundColor: e.lineaFuerte,
        ),
        if (objetivos.length > 1)
          Wrap(
            spacing: 10,
            children: [
              for (final o in objetivos)
                Text('${actual >= o ? "✓ " : ""}$o',
                    style: TextStyle(color: actual >= o ? e.bien : e.textoTenue,
                    fontWeight: foco?.objetivo == o ? FontWeight.bold : FontWeight.normal)),
            ],
          ),
        const Divider(),
      ],
    ),
  );
}

String _nombre(Textos textos, MetricaLogroJugador metrica) => switch (metrica) {
      MetricaLogroJugador.puntos => textos.ordenPuntos,
      MetricaLogroJugador.asistencias => textos.ordenAsistencias,
      MetricaLogroJugador.rebotes => textos.ordenRebotes,
      MetricaLogroJugador.anillos => textos.campeonatosJugador,
      MetricaLogroJugador.mvp => textos.premioMvp,
      MetricaLogroJugador.allStar => textos.allStar,
      MetricaLogroJugador.ganancias => textos.gananciasLabel,
      MetricaLogroJugador.carreras => textos.carrerasCompletadasJugador,
      MetricaLogroJugador.nacionalidades => textos.nacionalidadesCompletadasJugador,
      MetricaLogroJugador.hallDeLaFama => textos.hallOfFame,
      MetricaLogroJugador.mejorMedia => textos.mejorMediaLabel,
      MetricaLogroJugador.temporadas => textos.temporadasCompletadasJugador,
    };

String _valor(MetricaLogroJugador metrica, int valor) =>
    metrica == MetricaLogroJugador.ganancias
        ? '\$${conSeparadores(valor)}'
        : conSeparadores(valor);

String tituloLogroJugador(Textos textos, LogroJugadorDesbloqueado logro) {
  final metrica = logro.metrica;
  if (metrica != null) {
    return '${_nombre(textos, metrica)} · ${_valor(metrica, logro.objetivo)}';
  }
  final titulo = textos.hazanaJugador(logro.hazana!).titulo;
  return logro.global ? '$titulo · ×${logro.objetivo}' : titulo;
}

SnackBar avisoLogroJugador(Textos textos, LogroJugadorDesbloqueado logro, {
  required VoidCallback onPressed,
}) => SnackBar(
  persist: false,
  duration: const Duration(seconds: 5),
  showCloseIcon: true,
  content: Text('${textos.logroConseguido(1)}\n'
    '${tituloLogroJugador(textos, logro)} · '
    '${logro.global ? textos.logrosGlobalesJugador : textos.logrosPorCarreraJugador}'),
  action: SnackBarAction(label: textos.verLogroJugador, onPressed: onPressed),
);

/// Una tanda de temporadas puede conseguir varios peldaños de golpe. Se
/// muestran todos en un solo aviso desplazable, sin encadenar diálogos.
SnackBar avisoVariosLogrosJugador(Textos textos, List<LogroJugadorDesbloqueado> logros, {
  required VoidCallback onPressed,
}) => SnackBar(
  persist: false,
  duration: const Duration(seconds: 5),
  showCloseIcon: true,
  content: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(textos.logroConseguido(logros.length)),
      ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 120),
        child: SingleChildScrollView(child: Text([
          for (final logro in logros)
            '${tituloLogroJugador(textos, logro)} · '
            '${logro.global ? textos.logrosGlobalesJugador : textos.logrosPorCarreraJugador}',
        ].join('\n'))),
      ),
    ],
  ),
  action: SnackBarAction(label: textos.logros, onPressed: onPressed),
);
