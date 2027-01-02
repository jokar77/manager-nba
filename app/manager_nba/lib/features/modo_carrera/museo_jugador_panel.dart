import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../domain/modo_carrera_repository.dart' show PuestoSeleccion, TorneoSeleccion;
import '../../domain/patrimonio_jugador_repository.dart';
import '../../domain/progreso_global_jugador.dart';
import '../../i18n/textos.dart';
import '../../shared/estilo.dart';
import '../../shared/numeros.dart';
import 'museo_vitrina_jugador.dart';

/// Las vitrinas ocupan el lugar del museo monolítico: cada sala se abre
/// por separado y sus ampliaciones permiten mostrar más piezas.
class MuseoJugadorPanel extends StatefulWidget {
  const MuseoJugadorPanel({super.key, required this.db, required this.registro, this.onPatrimonioChanged});
  final VoidCallback? onPatrimonioChanged;
  final AppDatabase db;
  final RegistroJugadores registro;

  @override
  State<MuseoJugadorPanel> createState() => _MuseoJugadorPanelState();
}

class _MuseoJugadorPanelState extends State<MuseoJugadorPanel> {
  late Future<PatrimonioJugador> _datos = leerPatrimonioJugador(widget.db);
  bool _comprando = false;

  Future<void> _ampliar(SalaMuseoJugador sala, int nivel) async {
    if (_comprando) return;
    final textos = t(context);
    setState(() => _comprando = true);
    try {
      final si = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(_nombreSala(textos, sala)),
          content: Text('${textos.museoNivelJugador} $nivel · '
              '${_dinero(SalaMuseoJugador.precios[nivel - 1])}'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false),
                child: Text(textos.cancelar)),
            TextButton(onPressed: () => Navigator.pop(context, true),
                child: Text(textos.aceptar)),
          ],
        ),
      );
      if (si != true || !mounted) return;
      final resultado = await ampliarSalaMuseoJugador(widget.db, sala, nivel);
      if (!mounted) return;
      setState(() => _datos = leerPatrimonioJugador(widget.db));
      if (resultado == ResultadoCompraLegado.comprado) widget.onPatrimonioChanged?.call();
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
      if (mounted) setState(() => _comprando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textos = t(context);
    final e = Estilo.de(context);
    return FutureBuilder<PatrimonioJugador>(
      future: _datos,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text(textos.noSePudoCargarResumen(
              snapshot.error.toString())));
        }
        final p = snapshot.data;
        if (p == null) return const Center(child: CircularProgressIndicator());
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/museo_leyendas.jpg',
                    width: double.infinity, height: 150, fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
                const SizedBox(height: 12),
                PanelCortado(
                  fondo: e.panel,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(textos.museoSaldoJugador,
                            style: TextStyle(color: e.textoTenue)),
                        Text(_dinero(p.disponible), style: cifra(e, tamano: 27)),
                        const SizedBox(height: 12),
                        Text('${textos.museoSalasJugador} · '
                            '${p.salasAbiertas} / ${SalaMuseoJugador.values.length}'),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(
                          value: p.salasAbiertas / SalaMuseoJugador.values.length,
                          color: e.marca,
                        ),
                        const SizedBox(height: 10),
                        Text('${textos.museoNivelJugador} · ${p.nivelesMuseo} / 24'),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(value: p.nivelesMuseo / 24,
                            color: e.bien),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _logrosMuseo(context, p),
                const SizedBox(height: 16),
                for (final sala in SalaMuseoJugador.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _sala(context, sala, p),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _logrosMuseo(BuildContext context, PatrimonioJugador p) {
    final t0 = t(context);
    final e = Estilo.de(context);
    final anillos = p.nivelSala(SalaMuseoJugador.campeones) == 0 ? 0 :
        widget.registro.leyendas.fold<int>(0, (n,r) => n + r.anillos);
    final estatuas = p.nivelSala(SalaMuseoJugador.inmortalidad) == 0 ? 0 :
        _piezas(t0, SalaMuseoJugador.inmortalidad, widget.registro.leyendas).length;
    final metas = [
      for (final objetivo in [1, 4, 8])
        (label: t0.museoSalasJugador, actual: p.salasAbiertas, objetivo: objetivo),
      (label: t0.museoNivelJugador, actual: p.nivelesMuseo, objetivo: 24),
      (label: t0.campeonatosJugador, actual: anillos, objetivo: 100),
      (label: t0.museoInmortalidadJugador, actual: estatuas, objetivo: 10),
    ];
    return PanelCortado(
      fondo: e.panel,
      child: Material(
        type: MaterialType.transparency,
        child: ExpansionTile(
          title: Text(t0.logros, style: titular(e)),
          subtitle: Text(t0.nDeTotal(metas.where((m) => m.actual >= m.objetivo).length, metas.length)),
          childrenPadding: const EdgeInsets.all(14),
          children: [
            for (final m in metas) ...[
              Row(
                children: [
                  Icon(m.actual >= m.objetivo ? Icons.check_circle : Icons.lock_outline,
                      color: m.actual >= m.objetivo ? e.bien : e.textoTenue),
                  const SizedBox(width: 8),
                  Expanded(child: Text(m.label)),
                  Text('${m.actual} / ${m.objetivo}'),
                ],
              ),
              const SizedBox(height: 4),
              LinearProgressIndicator(value: (m.actual / m.objetivo).clamp(0, 1).toDouble(),
                  color: m.actual >= m.objetivo ? e.bien : e.marca),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sala(BuildContext context, SalaMuseoJugador sala, PatrimonioJugador p) {
    final textos = t(context);
    final e = Estilo.de(context);
    final nivel = p.nivelSala(sala);
    final proximo = nivel < SalaMuseoJugador.precios.length
        ? SalaMuseoJugador.precios[nivel] : null;
    final piezas = _piezas(textos, sala, widget.registro.leyendas);
    // La tarjeta de la sala tiene un ClipPath: no debe crecer con toda la
    // colección. En nivel 3 el resto se consulta en una lista virtualizada.
    final limite = const [0, 3, 10, 10][nivel];
    final expuestas = piezas.take(limite).toList();
    final salaFama = sala == SalaMuseoJugador.fama;
    final metal = metalMuseoJugador(nivel == 0 ? 1 : nivel);
    final acento = colorSalaMuseoJugador(sala);
    return PanelCortado(
      fondo: nivel == 0 ? e.panelSuave : e.panel,
      child: Material(
        type: MaterialType.transparency,
        child: ExpansionTile(
          key: PageStorageKey(sala.name),
          leading: Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: nivel == 0 ? e.panel : const Color(0xFF182234),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: nivel == 0 ? e.lineaFuerte : metal),
            ),
            child: Icon(nivel == 0 ? Icons.lock_outline : _icono(sala),
                size: 26, color: nivel == 0 ? e.textoTenue : acento),
          ),
          title: Text(_nombreSala(textos, sala), style: titular(e, tamano: 20)),
          subtitle: Text(
            nivel == 0
                ? '${textos.museoAbrirJugador} · ${_dinero(proximo!)}'
                : '${textos.museoNivelJugador} $nivel / 3 · '
                    '${nivel == 3 ? piezas.length : expuestas.length} / ${piezas.length} ${textos.museoPiezasJugador.toLowerCase()}',
            style: TextStyle(color: e.textoTenue),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (salaFama)
              Padding(padding: const EdgeInsets.only(bottom: 8),
                  child: Text(textos.salonFamaDetalleJugador)),
            if (sala == SalaMuseoJugador.inmortalidad)
              Padding(padding: const EdgeInsets.only(bottom: 8),
                  child: Text(textos.museoRequisitoEstatuaJugador)),
            if (nivel > 0) ...[
              const SizedBox(height: 4),
              Row(children: [
                for (var n = 1; n <= 3; n++) ...[
                  Expanded(child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: n <= nivel ? metal : e.lineaFuerte,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  )),
                  if (n < 3) const SizedBox(width: 4),
                ],
              ]),
              const SizedBox(height: 8),
              Text(_estiloVitrina(textos, nivel),
                style: titular(e, tamano: 17)),
              if (sala == SalaMuseoJugador.internacional &&
                  piezas.any((x) => x.prima != null))
                _balanceInternacional(context, piezas),
              if (piezas.isEmpty) Text(textos.museoSinPiezasJugador),
              if (nivel == 3 && piezas.length > expuestas.length)
                TextButton.icon(
                  onPressed: () => _abrirGaleria(context, sala, nivel, piezas),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text('${textos.museoPiezasJugador} · ${piezas.length}'),
                ),
              for (final pieza in expuestas)
                _exposicion(context, sala, nivel, pieza),
            ],
            const SizedBox(height: 10),
            if (proximo != null)
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: e.panelSuave,
                  border: Border.all(color: e.lineaFuerte),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(children: [
                  VitrinaMuseoJugador(sala: sala, nivel: nivel + 1),
                  const SizedBox(width: 12),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${textos.museoNivelJugador} ${nivel + 1}',
                        style: TextStyle(color: e.textoTenue)),
                      Text(_estiloVitrina(textos, nivel + 1),
                        style: titular(e, tamano: 16)),
                    ],
                  )),
                ]),
              ),
            if (proximo == null) Text(textos.museoCompletoJugador)
            else ...[
              ElevatedButton(
                onPressed: _comprando || p.disponible < proximo
                    ? null : () => _ampliar(sala, nivel + 1),
                child: Text('${nivel == 0 ? textos.museoAbrirJugador : textos.museoAmpliarJugador}'
                    ' · ${_dinero(proximo)}'),
              ),
              if (p.disponible < proximo)
                Text(textos.museoFondosJugador,
                    style: TextStyle(color: e.textoTenue)),
            ],
          ],
        ),
      ),
    );
  }

  /// En la galería solo se construyen y pintan las vitrinas cercanas a la
  /// pantalla, sin envolver toda la colección en un recorte gigante.
  Future<void> _abrirGaleria(BuildContext context, SalaMuseoJugador sala,
      int nivel, List<_Pieza> piezas) => Navigator.of(context).push<void>(
    MaterialPageRoute(builder: (context) {
      final textos = t(context);
      final e = Estilo.de(context);
      return Scaffold(
        backgroundColor: e.fondo,
        appBar: BarraNeutraAppBar(titulo: _nombreSala(textos, sala)),
        body: SafeArea(child: Center(child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView.builder(
            key: ValueKey('galeria-museo-${sala.name}'),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            itemCount: piezas.length + 1,
            itemBuilder: (context, indice) {
              if (indice == 0) {
                return Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${textos.museoPiezasJugador} · ${piezas.length}',
                      style: titular(e, tamano: 20)),
                    if (sala == SalaMuseoJugador.internacional &&
                        piezas.any((p) => p.prima != null))
                      _balanceInternacional(context, piezas),
                  ]);
              }
              return _exposicion(context, sala, nivel, piezas[indice - 1]);
            },
          ),
        ))),
      );
    }),
  );

  Widget _balanceInternacional(BuildContext context, List<_Pieza> piezas) {
    final textos = t(context);
    final total = piezas.fold<int>(0, (n, p) => n + (p.prima ?? 0));
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF182A26),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFF456A57)),
      ),
      child: Row(children: [
        const Icon(Icons.public, color: Color(0xFF91D6A4), size: 26),
        const SizedBox(width: 10),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(textos.primasSeleccionJugador,
              style: const TextStyle(color: Color(0xFFB7DCCC))),
            Text(_dinero(total), style: const TextStyle(
              color: Color(0xFFB3EAC5), fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        )),
      ]),
    );
  }

  Widget _exposicion(BuildContext context, SalaMuseoJugador sala, int nivel, _Pieza pieza) {
    final e = Estilo.de(context);
    final metal = metalMuseoJugador(nivel);
    final marco = nivel == 3 ? const Color(0xFF171D2A) :
        nivel == 2 ? const Color(0xFF202C3A) : const Color(0xFF22262F);
    final dorsal = sala == SalaMuseoJugador.camisetas && pieza.titulo.contains('#')
        ? pieza.titulo.split('#').last : null;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: EdgeInsets.all(nivel == 3 ? 12 : 9),
      decoration: BoxDecoration(
        border: Border.all(color: metal.withValues(alpha: nivel == 3 ? .95 : .55),
          width: nivel == 3 ? 1.5 : 1),
        gradient: LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [marco, const Color(0xFF101621)],
        ),
        borderRadius: BorderRadius.circular(nivel == 3 ? 8 : 5),
        boxShadow: [
          if (nivel == 3) BoxShadow(color: metal.withValues(alpha: .10), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          VitrinaMuseoJugador(sala: sala, nivel: nivel, dorsal: dorsal,
            puestoSeleccion: pieza.puestoSeleccion),
          const SizedBox(width: 12),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(pieza.titulo, style: titular(e, tamano: nivel == 3 ? 22 : 18)
                .copyWith(color: const Color(0xFFF9EEDD))),
              if (nivel == 3) ...[
                const SizedBox(height: 5),
                Container(height: 1, color: metal.withValues(alpha: .55)),
              ],
              const SizedBox(height: 5),
              Text(pieza.detalle, style: const TextStyle(color: Color(0xFFD8DDE7))),
              if (pieza.prima case final prima?)
                Container(
                  margin: const EdgeInsets.only(top: 7),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF203829), borderRadius: BorderRadius.circular(4)),
                  child: Text('${t(context).primaCobradaSeleccionJugador}\n${_dinero(prima)}',
                    style: const TextStyle(color: Color(0xFFB3EAC5), fontWeight: FontWeight.w600)),
                ),
            ],
          )),
        ],
      ),
    );
  }
}

String _estiloVitrina(Textos t, int nivel) => switch (nivel) {
  1 => t.museoVitrinaBasicaJugador,
  2 => t.museoVitrinaIluminadaJugador,
  _ => t.museoVitrinaMonumentalJugador,
};

String _dinero(int cantidad) => '\$${conSeparadores(cantidad)}';

String _nombreSala(Textos t, SalaMuseoJugador s) => switch (s) {
  SalaMuseoJugador.campeones => t.museoCampeonesJugador,
  SalaMuseoJugador.premios => t.museoPremiosJugador,
  SalaMuseoJugador.fama => t.museoFamaJugador,
  SalaMuseoJugador.records => t.museoRecordsJugador,
  SalaMuseoJugador.camisetas => t.museoCamisetasJugador,
  SalaMuseoJugador.internacional => t.museoInternacionalJugador,
  SalaMuseoJugador.temporadas => t.museoTemporadasJugador,
  SalaMuseoJugador.inmortalidad => t.museoInmortalidadJugador,
};

IconData _icono(SalaMuseoJugador s) => switch (s) {
  SalaMuseoJugador.campeones => Icons.emoji_events,
  SalaMuseoJugador.premios => Icons.workspace_premium,
  SalaMuseoJugador.fama => Icons.star,
  SalaMuseoJugador.records => Icons.leaderboard,
  SalaMuseoJugador.camisetas => Icons.checkroom,
  SalaMuseoJugador.internacional => Icons.public,
  SalaMuseoJugador.temporadas => Icons.calendar_today,
  SalaMuseoJugador.inmortalidad => Icons.account_balance,
};

class _Pieza {
  const _Pieza({required this.titulo, required this.detalle,
    this.puestoSeleccion, this.prima});
  final String titulo, detalle;
  final PuestoSeleccion? puestoSeleccion;
  final int? prima;
}

List<_Pieza> _piezas(Textos t, SalaMuseoJugador sala, List<ResumenJugadorGlobal> registros) {
  final r = registros.toList()..sort((a,b) => b.puntos.compareTo(a.puntos));
  String temporada(TemporadaMuseoJugador x) => '${x.equipo} · ${t.temporada} ${x.numero}';
  String numeros(TemporadaMuseoJugador x) =>
      '${conSeparadores(x.puntos)} ${t.ordenPuntos} · '
      '${conSeparadores(x.asistencias)} ${t.ordenAsistencias} · '
      '${conSeparadores(x.rebotes)} ${t.ordenRebotes}';
  switch (sala) {
    case SalaMuseoJugador.campeones:
      return [
        for (final j in r) ...[
          for (final x in j.vitrinaTemporadas) ...[
            if (x.anillo) _Pieza(titulo: j.apellido, detalle: '${t.campeonatosJugador} · ${temporada(x)}'),
            if (x.copa) _Pieza(titulo: j.apellido, detalle: '${t.museoCopaJugador} · ${temporada(x)}'),
          ],
          if (j.anillos > j.vitrinaTemporadas.where((x) => x.anillo).length)
            _Pieza(titulo: j.apellido, detalle: t.anillos(j.anillos - j.vitrinaTemporadas.where((x) => x.anillo).length)),
        ],
      ];
    case SalaMuseoJugador.premios:
      return [
        for (final j in r) ...[
          for (final x in j.vitrinaTemporadas) ...[
            if (x.mvp) _Pieza(titulo: j.apellido, detalle: '${t.premioMvp} · ${temporada(x)}'),
            if (x.mvpFinales) _Pieza(titulo: j.apellido, detalle: '${t.premioMvpFinales} · ${temporada(x)}'),
          ],
          if (j.mvp > j.vitrinaTemporadas.where((x) => x.mvp).length)
            _Pieza(titulo: j.apellido, detalle: '${t.premioMvp} × ${j.mvp - j.vitrinaTemporadas.where((x) => x.mvp).length}'),
          if (j.allStar > 0)
            _Pieza(titulo: j.apellido, detalle: '${t.allStar} × ${j.allStar}'),
        ],
      ];
    case SalaMuseoJugador.fama:
      return [for (final j in r.where((j) => j.hallDeLaFama))
        _Pieza(titulo: j.apellido, detalle: '${j.nacionalidad} · ${j.posicion}\n'
          '${conSeparadores(j.puntos)} ${t.ordenPuntos} · ${t.anillos(j.anillos)} · ${t.premioMvp} × ${j.mvp}')];
    case SalaMuseoJugador.records:
      final asistentes = r.toList()..sort((a,b) => b.asistencias.compareTo(a.asistencias));
      final reboteadores = r.toList()..sort((a,b) => b.rebotes.compareTo(a.rebotes));
      return [
        for (var i = 0; i < r.length; i++) ...[
          _Pieza(titulo: r[i].apellido, detalle: '#${i+1} · ${t.ordenPuntos} · ${conSeparadores(r[i].puntos)}'),
          _Pieza(titulo: asistentes[i].apellido, detalle: '#${i+1} · ${t.ordenAsistencias} · ${conSeparadores(asistentes[i].asistencias)}'),
          _Pieza(titulo: reboteadores[i].apellido, detalle: '#${i+1} · ${t.ordenRebotes} · ${conSeparadores(reboteadores[i].rebotes)}'),
        ],
      ];
    case SalaMuseoJugador.camisetas:
      return [
        for (final j in r.where((j) => j.dorsal != null))
          _Pieza(titulo: '${j.apellido} #${j.dorsal}',
          detalle: '${j.posicion} · ${j.nacionalidad}'),
      ];
    case SalaMuseoJugador.internacional:
      final torneos = [
        for (final j in r)
          for (final m in j.torneosExpuestos)
            (jugador: j, torneo: m, puesto: PuestoSeleccion.values.byName(m.puesto)),
      ]..sort((a,b) {
        final porPuesto = a.puesto.index.compareTo(b.puesto.index);
        return porPuesto != 0 ? porPuesto : b.torneo.anio.compareTo(a.torneo.anio);
      });
      return [
        for (final x in torneos)
          _Pieza(titulo: x.jugador.apellido,
            detalle: '${x.jugador.nacionalidad} · '
                '${t.nombreDeTorneo(TorneoSeleccion.values.byName(x.torneo.torneo))} ${x.torneo.anio}\n'
                '${t.nombreDePuesto(x.puesto)}',
            puestoSeleccion: x.puesto, prima: x.torneo.prima),
      ];
    case SalaMuseoJugador.temporadas:
      final temporadas = [
        for (final j in r)
          for (final x in j.vitrinaTemporadas)
            (jugador: j, temporada: x),
      ]..sort((a,b) => b.temporada.puntos.compareTo(a.temporada.puntos));
      return [
        for (final p in temporadas)
          _Pieza(titulo: p.jugador.apellido, detalle: '${temporada(p.temporada)} · ${numeros(p.temporada)}'),
      ];
    case SalaMuseoJugador.inmortalidad:
      return [
        for (final j in r.where((j) => j.hallDeLaFama &&
            (j.anillos >= 5 || j.mvp >= 3 || j.puntos >= 30000)))
          _Pieza(titulo: j.apellido, detalle: '${t.anillos(j.anillos)} · ${t.premioMvp} × ${j.mvp} · '
              '${conSeparadores(j.puntos)} ${t.ordenPuntos}'),
      ];
  }
}
