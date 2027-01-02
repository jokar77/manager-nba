part of 'textos.dart';

/// Deutsch. NBA-Begriffe, die auch die deutschsprachige Presse unübersetzt
/// benutzt (Playoffs, All-Star, NBA Cup, Trade), bleiben stehen — eine
/// Übersetzung würde fremder klingen als das Original.
class TextosDe extends Textos {
  const TextosDe();

  @override
  TextosDeEventos get eventos => const EventosDe();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorDe;

  @override
  String get aceptar => 'Bestätigen';
  @override
  String get cancelar => 'Abbrechen';
  @override
  String get cerrar => 'Schließen';
  @override
  String get guardar => 'Speichern';
  @override
  String get continuar => 'Fortfahren';
  @override
  String get si => 'Ja';
  @override
  String get no => 'Nein';
  @override
  String get cargando => 'Wird geladen…';

  @override
  String get nuevaPartida => 'Neues Spiel';
  @override
  String get ajustes => 'Einstellungen';
  @override
  String get volverASurtres => 'Zurück zu Surtres Studios';
  @override
  String get elegirEquipo => 'Wähle dein Team';
  @override
  String get sobrescribir => 'Überschreiben';
  @override
  String get ranuraOcupada => 'In diesem Speicherplatz liegt schon ein Spiel';
  @override
  String get avisoSobrescribir =>
      'Wenn du fortfährst, wird der hier gespeicherte Spielstand gelöscht.';

  @override
  String get modoOscuro => 'Dunkelmodus';
  @override
  String get modoOscuroDetalle => 'Grau- und Schwarztöne statt hellem Weiß';
  @override
  String get idioma => 'Sprache';
  @override
  String get idiomaDetalle => 'Die Sprache des ganzen Spiels';

  @override
  String get calendario => 'Spielplan';
  @override
  String get calendarioDetalle => 'Deine Saison ansehen und Spiele simulieren';
  @override
  String get tuEquipo => 'Dein Team';
  @override
  String get tuEquipoDetalle => 'Kader und Aufstellung';
  @override
  String get entrenador => 'Head Coach';
  @override
  String get banquilloVacante => 'Deine Bank ist unbesetzt';
  @override
  String get clasificacion => 'Tabelle';
  @override
  String get clasificacionDetalle => 'Teams und Statistikführende';
  @override
  String get mercado => 'Markt';
  @override
  String get traspasos => 'Trades';
  @override
  String get traspasosDetalle => 'Verhandle Tauschgeschäfte mit der Liga';
  @override
  String get ofertasRecibidas => 'Erhaltene Angebote';
  @override
  String get agenciaLibre => 'Free Agency';
  @override
  String get agenciaLibreDetalle => 'Vereinslose Spieler und Gehaltsspielraum';
  @override
  String get competicion => 'Wettbewerb';
  @override
  String get nbaCup => 'Liga-Cup';
  @override
  String get allStar => 'All-Star';
  @override
  String get allStarDetalle => 'Abstimmung, All-Star Game und MVP';
  @override
  String get resumenTemporada => 'Saisonübersicht';
  @override
  String get resumenTemporadaDetalle => 'Bilanz, alle Spiele und Durchschnitte';
  @override
  String get playoffs => 'Playoffs';
  @override
  String get premios => 'Auszeichnungen';
  @override
  String get legado => 'Vermächtnis';

  @override
  String get record => 'Bilanz';
  @override
  String get masaSalarial => 'Gehaltssumme';
  @override
  String get temporada => 'Saison';

  @override
  String get sinEntrenador => 'Kein Head Coach';
  @override
  String get sinEntrenadorDetalle =>
      'Dein Team spielt ohne Coach. Verpflichte jemanden aus der Liste unten.';
  @override
  String get despedir => 'Entlassen';
  @override
  String get contratar => 'Verpflichten';
  @override
  String get negociar => 'Verhandeln';
  @override
  String get ofrecer => 'Anbieten';
  @override
  String get sueldo => 'Gehalt';
  @override
  String get duracion => 'Laufzeit';
  @override
  String get ataque => 'Angriff';
  @override
  String get defensa => 'Verteidigung';
  @override
  String get desarrollo => 'Entwicklung';
  @override
  String get habilidadesDelEntrenador => 'Trainerfähigkeiten';
  @override
  String get modoEntrenadorOpcion => 'Trainer-Modus';
  @override
  String get nombreEntrenadorUsuario => 'Name des Trainers';
  @override
  String get puntosEntrenadorDisponibles => 'Verfügbare Punkte';
  @override
  String get puntosEntrenadorLibres => 'Freie Punkte';
  @override
  String get grupoGestion => 'Management';
  @override
  String get grupoDesarrollo => 'Entwicklung';
  @override
  String get grupoAtaque => 'Angriff';
  @override
  String get grupoTactica => 'Taktik';
  @override
  String get inicioEntrenadorLibre => 'Freie Karriere';
  @override
  String get inicioEntrenadorLibreDetalle => 'Wähle ein beliebiges Team.';
  @override
  String get inicioEntrenadorRealista => 'Realistisch';
  @override
  String get inicioEntrenadorRealistaDetalle => 'Starte bei einem der vier schwächsten Teams.';
  @override
  String get inicioEntrenadorRetos => 'Herausforderungen';
  @override
  String get inicioEntrenadorRetosDetalle => 'Baue eines von drei Teams mit Ziel und Frist neu auf.';
  @override
  String get inicioEntrenadorEmergencia => 'Notfall';
  @override
  String get inicioEntrenadorEmergenciaDetalle => 'Warte, bis ein Team während der Saison einen Trainer braucht.';
  @override
  String get objetivoVictoriasEntrenador => 'Siegesziel';
  @override
  String get plazoEntrenador => 'Saisons';
  @override
  String get busquedaEntrenador => 'Auf Jobsuche';
  @override
  String get avanzarSemanaEntrenador => 'Eine Woche weiter';
  @override
  String get sinVacantesEntrenador => 'Noch keine offenen Stellen';
  @override
  String get perfilEntrenadorUsuario => 'Mein Profil';
  @override
  String get ofertasVeranoEntrenador => 'Sommerangebote';
  @override
  String get continuidadEntrenador => 'Beim Team bleiben';
  @override
  String get buscarOtroBanquillo => 'Neue Stelle suchen';
  @override
  String get prestigioEntrenador => 'Ansehen';
  @override
  String get confianzaDirectivaEntrenador => 'Vertrauen der Leitung';
  @override
  String get avisoUltimatumTecnico => "Der Vorstand verlangt bessere Ergebnisse. Du hast Zeit zu reagieren.";
  @override
  String get avisoDespidoTecnico => "Der Vorstand hat deinen Vertrag beendet. Du kannst eine neue Stelle suchen.";
  @override
  String get bandejaTecnico => "Posteingang";
  @override
  String get vestuarioTecnico => "Umkleide";
  @override
  String get satisfaccionTecnico => "Zufriedenheit";
  @override
  String get relacionTecnico => "Beziehung zu dir";
  @override
  String get mensajesVaciosTecnico => "Keine Nachrichten.";
  @override
  String get marcarLeidoTecnico => "Als gelesen markieren";
  @override
  String get respuestaGuardadaTecnico => "Antwort gespeichert";
  @override
  String get mensajeArchivoTecnico => "Archivierte Nachricht";
  @override
  String get mensajeNuevoTecnico => "Neue Nachricht";
  @override
  String get bienvenidaTecnico => "Der Vorstand begrüßt dich im Projekt.";
  @override
  String get cierreTraspasosTecnico => "Die Transferfrist naht. Sollen wir Verstärkung suchen?";
  @override
  String get cierreAgenciaTecnico => "Die Free Agency endet bald. Sollen wir Verstärkung suchen?";
  @override
  String get pedirRefuerzoTecnico => "Verstärkung anfragen";
  @override
  String get mantenerPlantillaTecnico => "Kader behalten";
  @override
  String get quejaMinutosTecnico => "Findet seine Rolle in der Rotation zu klein.";
  @override
  String get peleaTecnico => "Spannungen wegen Rollen und Ergebnissen führten zu einem Streit in der Kabine.";
  @override
  String get criticaTecnico => "Stellt nach schlechten Ergebnissen den Spielansatz infrage.";
  @override
  String get prensaTecnico => "Die Presse fragt nach der Siegesserie.";
  @override
  String get revisarMinutosTecnico => "Zuhören und Spielzeit prüfen (+ Beziehung)";
  @override
  String get mantenerRolTecnico => "Rolle behalten (Beziehung kann leiden)";
  @override
  String get mediarTecnico => "Zwischen beiden vermitteln (+ Beziehung)";
  @override
  String get apoyarPrimeroTecnico => "Den ersten unterstützen (der andere könnte verärgert sein)";
  @override
  String get escucharCriticaTecnico => "Zuhören und Anpassungen prüfen (+ Beziehung)";
  @override
  String get defenderSistemaTecnico => "System verteidigen (Unzufriedenheitsrisiko)";
  @override
  String get repartirMeritoTecnico => "Dem Team Anerkennung geben (+ Vertrauen)";
  @override
  String get asumirMeritoTecnico => "Eigene Arbeit hervorheben (Vertrauensrisiko)";
  @override
  String get abrirBandejaTecnico => "Posteingang öffnen";
  @override
  String get avisoMercadoTecnico => "Der Vorstand möchte deine Meinung vor der Transferfrist.";
  @override
  String get avisoVestuarioTecnico => "Eine Situation in der Kabine erfordert deine Aufmerksamkeit.";
  @override
  String get pausarMercadoTecnico => "Vor Transferfristen warnen";
  @override
  String get pausarGravesTecnico => "Bei schweren Konflikten warnen";
  @override
  String get directorDeportivoTecnico => "Sportliche Leitung";
  @override
  String get peticionesTecnico => "Anfragen";
  @override
  String get solicitudFichajeTecnico => "Spieler anfragen";
  @override
  String get solicitudPuestoTecnico => "Position verstärken";
  @override
  String get solicitudSalidaTecnico => "Abgang vorschlagen";
  @override
  String get solicitudRenovarTecnico => "Verlängerung anfragen";
  @override
  String get solicitudImprescindibleTecnico => "Als unverzichtbar markieren";
  @override
  String get solicitudDraftTecnico => "Draft-Priorität";
  @override
  String get buscarJugadorTecnico => "Spieler suchen";
  @override
  String get enviarPeticionTecnico => "Anfrage senden";
  @override
  String get confirmarPeticionTecnico => "Die Leitung prüft deine Anfrage und kann einen möglichen Deal abschließen.";
  @override
  String get peticionRealizadaTecnico => "Geschäft abgeschlossen";
  @override
  String get peticionPrioridadTecnico => "Priorität angenommen";
  @override
  String get peticionPresupuestoTecnico => "Nicht genug Budget";
  @override
  String get peticionAcuerdoTecnico => "Kein tragfähiger Deal";
  @override
  String get peticionNoPrioridadTecnico => "Keine Priorität der Leitung";
  @override
  String get peticionMercadoCerradoTecnico => "Der Markt ist geschlossen";
  @override
  String get peticionPlantillaTecnico => "Der Kader ist voll";
  @override
  String get peticionJugadorTecnico => "Spieler für den Deal nicht verfügbar";
  @override
  String get peticionProtegidoTecnico => "Die Leitung will den Spieler behalten";
  @override
  String get peticionPendienteTecnico => "Antwort ausstehend";
  @override
  String get sinPeticionesTecnico => "Noch keine Anfragen.";
  @override
  String get peticionNoAprobadaTecnico => "Die Leitung hat deine Anfrage abgelehnt.";
  @override
  String get entrenamientosTecnico => "Training";
  @override
  String get planGeneralTecnico => "Teamplan";
  @override
  String get trabajoIndividualTecnico => "Einzeltraining";
  @override
  String get focoEquilibradoTecnico => "Ausgewogen";
  @override
  String get focoAtaqueTecnico => "Angriff";
  @override
  String get focoDefensaTecnico => "Verteidigung";
  @override
  String get focoTiroTecnico => "Wurftraining";
  @override
  String get focoJuvenilTecnico => "Jugendentwicklung";
  @override
  String get focoRecuperacionTecnico => "Regeneration";
  @override
  String get sinIndividualTecnico => "Kein Einzeltraining";
  @override
  String get progresoEntrenoTecnico => "Trainingsfortschritt";
  @override
  String get mejorasEntrenoTecnico => "Attributpunkte in dieser Saison";
  @override
  String get entrenoLimiteTecnico => "Bis zu drei Einzelaufgaben. Verbesserungen sind schrittweise.";
  @override
  String get entrenoDescRecuperacionTecnico => "Regeneration verbessert die Einsatzbereitschaft, aber keine Attributpunkte.";
  @override
  String get autonomiaEntrenadorDetalle => "Du kannst Aufstellung und Minuten vorschlagen. Der Trainer entscheidet über Rotation, Stil und Rollen.";
  @override
  String get sugerirRotacionEntrenador => "Rotation vorschlagen";
  @override
  String get sugerenciaAceptadaEntrenador => "Der Trainer akzeptiert deinen Vorschlag zu Aufstellung und Minuten.";
  @override
  String get sugerenciaAjustadaEntrenador => "Der Trainer hat deinen Vorschlag an die Teambedürfnisse angepasst. Sieh dir die Rotation an.";
  @override
  String get rolesDecididosEntrenador => "Vom Trainer bestimmte Rollen";
  @override
  String get diferenciaObjetivoEntrenador => 'Abweichung vom Ziel';
  @override
  String get negociarObjetivoEntrenador => 'Ziel verhandeln';
  @override
  String get margenObjetivoEntrenador => 'Zusätzlicher Gehaltsspielraum';
  @override
  String get objetivoPropuestoEntrenador => 'Vorgeschlagenes Ziel';
  @override
  String get afinidadHistorica => 'Historische Eignung';
  @override
  String get filosofiaHistorica => 'Historische Philosophie';
  @override
  String get filosofiaFlexible => 'Flexibel';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => 'Einfluss auf die Vereinsführung',
        HabilidadEntrenador.liderazgo => 'Führung',
        HabilidadEntrenador.preparacionFisica => 'Athletiktraining',
        HabilidadEntrenador.desarrolloJuvenil => 'Jugendentwicklung',
        HabilidadEntrenador.tecnicaIndividual => 'Wurf und Individualtechnik',
        HabilidadEntrenador.entrenamientoDefensivo => 'Defensivtraining',
        HabilidadEntrenador.tiroExterior => 'Distanzwurf',
        HabilidadEntrenador.juegoInterior => 'Innenspiel',
        HabilidadEntrenador.juegoColectivo => 'Teamspiel',
        HabilidadEntrenador.defensaExterior => 'Perimeterverteidigung',
        HabilidadEntrenador.defensaInterior => 'Innenverteidigung',
        HabilidadEntrenador.controlDelRitmo => 'Tempokontrolle',
      };
  @override
  String get equilibrado => 'Ausgeglichen';
  @override
  String get especialistaAtaque => 'Angriffsspezialist';
  @override
  String get especialistaDefensa => 'Verteidigungsspezialist';
  @override
  String get formadorDeJovenes => 'Talentförderer';
  @override
  String get loQuePuedesOfrecer => 'Was du bieten kannst';
  @override
  String get topeDeLaFranquicia => 'Obergrenze der Franchise';
  @override
  String get finiquitos => 'Abfindungen entlassener Coaches';
  @override
  String get aceptariaLaOferta => 'Er würde dieses Angebot annehmen.';
  @override
  String get todaviaNo =>
      'Noch nicht. Mit mehr Geld oder mehr Jahren überlegt er es sich vielleicht.';
  @override
  String get noVaAAceptar =>
      'Er wird ablehnen: dein Projekt ist zu weit weg, und Geld ändert daran nichts.';

  @override
  String anios(int n) => n == 1 ? '1 Saison' : '$n Saisons';
  @override
  String alAnio(String importe) => '$importe pro Jahr';

  @override
  String get pestanaEquipos => 'Teams';
  @override
  String get pestanaJugadores => 'Spieler';
  @override
  String get conferenciaEste => 'Osten';
  @override
  String get conferenciaOeste => 'Westen';
  @override
  String get fronteraPlayIn => 'Play-In';
  @override
  String get fronteraFueraDePlayoffs => 'Außerhalb der Playoffs';
  @override
  String get ordenPuntos => 'Punkte';
  @override
  String get ordenAsistencias => 'Assists';
  @override
  String get ordenRebotes => 'Rebounds';
  @override
  String get sinPartidosJugados => 'Es wurde noch kein Spiel ausgetragen';
  @override
  String edadJugador(int n) => '$n Jahre';
  @override
  String mediaJugador(int n) => 'Gesamtwert $n';
  @override
  String get estaTemporada => 'Diese Saison';
  @override
  String get todaviaNoHaJugado => 'Hat noch nicht gespielt';
  @override
  String get contrato => 'Vertrag';
  @override
  String get intentarTraspasar => 'Transfer versuchen';
  @override
  String traspasoCerradoCon(String equipo) =>
      'Transfer mit $equipo abgeschlossen.';
  @override
  String get fechaLimiteTraspasosPasada =>
      'Die Transferfrist ist bereits abgelaufen: In dieser Saison können keine weiteren Transfers mehr abgeschlossen werden.';

  @override
  String get tituloConferenciaEste => 'OSTKONFERENZ';
  @override
  String get tituloConferenciaOeste => 'WESTKONFERENZ';

  @override
  String comoFicharA(String nombre) => 'Wie verpflichtet man $nombre?';
  @override
  String get sinConQueConvencerles =>
      'Du hast gerade nichts Überzeugendes anzubieten: Weder dein Kader noch deine Picks reichen aus, ohne dich zu schwächen.';

  @override
  String get campeonesDeLaNba => 'Meister';
  @override
  String get campeonesDeLaCup => 'Liga-Cup-Sieger';
  @override
  String get exclamacionCampeones => 'MEISTER!';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre holt sich den Titel.';
  @override
  String get enhorabuenaAnillo =>
      "Glückwunsch! Ihr habt es geschafft: Der Ring gehört euch. Nächste Saison heißt es, ihn zu verteidigen.";
  @override
  String get enhorabuenaCup =>
      'Glückwunsch! Ihr habt den Liga-Cup gewonnen. Der Ring ist eine andere Geschichte: Die Saison geht weiter.';
  @override
  String get aCelebrarlo => "Auf geht's, feiern!";
  @override
  String mvpDeLasFinales(String nombre) => 'Finals-MVP · $nombre';
  @override
  String partidosDeSerie(int n) => n == 1 ? 'in 1 Spiel' : 'in $n Spielen';
  @override
  String get verEstadisticas => 'Statistiken ansehen';
  @override
  String get confirmarSimularTitulo => 'Bis zu diesem Tag simulieren?';
  @override
  String get seJugaraProximoPartido => 'Dein nächstes Spiel wird ausgetragen.';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      'Die verbleibenden $partidos Spiele bis zum $dia.$mes. werden auf einmal ausgetragen.';
  @override
  String get simular => 'Simulieren';
  @override
  String finalCupVs(String enfrentamiento) =>
      'Liga-Cup-Finale — $enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => 'Ende der Free Agency';
  @override
  String get tituloEventoFechaLimiteTraspasos => 'Transferfrist';
  @override
  String get tituloEventoAllStar => 'All-Star-Wochenende';
  @override
  String get descEventoFinAgenciaLibre =>
      'Ab jetzt können keine Free Agents mehr verpflichtet werden.';
  @override
  String get descEventoFechaLimiteTraspasos =>
      'Letzter Tag für Transfers in dieser Saison.';
  @override
  String get descEventoAllStar =>
      'Du hast an diesem Wochenende kein Spiel. Nutze die Zeit, um dir die Tabelle anzusehen.';
  @override
  List<String> get nombresMeses => [
    'Januar',
    'Februar',
    'März',
    'April',
    'Mai',
    'Juni',
    'Juli',
    'August',
    'September',
    'Oktober',
    'November',
    'Dezember',
  ];
  @override
  List<String> get diasSemanaAbrev => ['M', 'D', 'M', 'D', 'F', 'S', 'S'];
  @override
  String get simularUnPartido => '1 Spiel simulieren';
  @override
  String get unaSemana => '1 Woche';
  @override
  String get simularUnaSemana => '1 Woche simulieren';
  @override
  String get unMes => '1 Monat';
  @override
  String get simularUnMes => '1 Monat simulieren';
  @override
  String get simularTemporadaEntera => 'Ganze Saison';
  @override
  String get verBracketCompleto => 'Komplettes Playoff-Schema ansehen';
  @override
  String get empezarSiguienteTemporada => 'Nächste Saison beginnen';
  @override
  String get simularPartidoDePlayoffs => 'Playoff-Spiel simulieren';
  @override
  String get noClasificasteAPlayoffs =>
      'Du hast dich diese Saison nicht für die Playoffs qualifiziert.';
  @override
  String get simularRestoDePlayoffs =>
      'Restliche Playoffs simulieren';
  @override
  String get eliminadoDeLosPlayoffs =>
      'Du bist ausgeschieden. Simuliere den Rest und sieh, wer den Ring holt.';
  @override
  String get laLigaSeMueve =>
      'In der Liga tut sich was…';
  @override
  String get dineroDisponible =>
      'Verfügbares Geld';
  @override
  String elTopeSalarialEs(String tope) =>
      'Das Gehaltsdach liegt bei $tope.';
  @override
  String get serieDecididaFaltaResto =>
      'Deine Serie ist entschieden — der Rest des Playoff-Schemas muss sich noch klären, um deinen nächsten Gegner zu kennen.';
  @override
  String get simularRestoDeRonda => 'Rest der Runde simulieren';

  @override
  String ofertaTitulo(int n) =>
      n == 1 ? 'Du hast ein Angebot bekommen' : 'Du hast Angebote';
  @override
  String ofertaMensaje(int n) => n == 1
      ? 'Ein Team hat nach einem deiner Spieler gefragt und ein Angebot vorgelegt.'
      : '$n Teams haben nach deinen Spielern gefragt.';
  @override
  String get masTarde => 'Später';
  @override
  String verOfertaBoton(int n) =>
      n == 1 ? 'Angebot ansehen' : 'Angebote ansehen';
  @override
  String get preguntaSeguirSimulando =>
      'Du hast diese Frist der Saison erreicht. Weiter simulieren oder anhalten, um Transfers zu tätigen?';
  @override
  String get irAAgenciaLibre => 'Zur Free Agency';
  @override
  String get irATraspasos => 'Zu Transfers';
  @override
  String get seguirSimulando => 'Weiter simulieren';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      'Das All-Star Game wurde gespielt. ${esteGana ? "Der Osten" : "Der Westen"} gewinnt mit $local:$visitante.${mvp == null ? "" : "\n\nMVP des Spiels: $mvp."}';
  @override
  String get verFinDeSemana => 'Wochenende ansehen';
  @override
  String finalCupProgramada(String fecha) =>
      'Ab ins Liga-Cup-Finale! Du spielst es am $fecha: simuliere bis zu diesem Tag.';
  @override
  String fechaCorta(int dia, int mes) => '$dia. ${nombresMeses[mes - 1]}';

  @override
  String get sinPartidosTitulo => 'Keine Spiele';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n Spiele · $g-$p';
  }

  @override
  String get lesionesActivasAhora => 'Aktuell verletzte Spieler';
  @override
  String get verLosPremios => 'Auszeichnungen ansehen';

  @override
  String get playoffsSeSiembranAlTerminar =>
      'Die Playoffs werden ausgelost, sobald deine reguläre Saison (82 Spiele) vorbei ist.';
  @override
  String get verCelebracion => 'Feier ansehen';
  @override
  String get siguienteTemporadaBtn => 'Nächste Saison';
  @override
  String get resolverPlayIn => 'Play-in klären';
  @override
  String get simularRondaCompleta => 'Komplette Runde simulieren';
  @override
  String get bracketTitulo => 'Playoff-Schema';
  @override
  String get primeraRondaEsperaPlayIn =>
      'Die erste Runde beginnt erst, wenn das Play-in geklärt hat, wer Platz 7 und 8 bekommt.';
  @override
  String get playInGanadorEntra7 => 'Sieger startet als Nr. 7';
  @override
  String get playInPerdedorEliminado => 'Verlierer scheidet aus';
  @override
  String get playInGanadorEntra8 => 'Sieger startet als Nr. 8';
  @override
  String get conferenciaOesteTitulo => 'Westkonferenz';
  @override
  String get conferenciaEsteTitulo => 'Ostkonferenz';
  @override
  String get sinPlayIn => 'Kein Play-in';
  @override
  String get jugarBtn => 'Spielen';
  @override
  String get porJugar => 'Noch zu spielen';
  @override
  String get rondaPrimeraRonda => 'Erste Runde';
  @override
  String get rondaSemifinalConferencia => 'Conference-Halbfinale';
  @override
  String get rondaFinalConferencia => 'Conference-Finale';
  @override
  String get rondaFinalNba => 'Finals';
  @override
  List<String> get nombresDeRondaBracket => [
    'Erste\nRunde',
    'Halbfinale',
    'West-\nFinale',
    'DIE\nFINALS',
    'Ost-\nFinale',
    'Halbfinale',
    'Erste\nRunde',
  ];
  @override
  String get esperandoAlPlayIn => 'Warten auf Play-in';
  @override
  String get porDefinir => 'Offen';

  @override
  String despedirConfirmacion(String nombre) => '$nombre entlassen?';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      'Er hat noch $anios ${anios == 1 ? "Saison" : "Saisons"} Vertrag, die trotzdem bezahlt werden müssen: $importe, die du bis dahin NICHT für seinen Nachfolger ausgeben kannst.';
  @override
  String get despedirSinContrato =>
      'Er wird frei und kann bei jedem Team unterschreiben. Bis du jemand anderen verpflichtest, spielt dein Team ohne Trainer.';
  @override
  String get ficharPorElMinimoBtn => 'Zum Minimum verpflichten';
  @override
  String get noHayEntrenadorSinEquipo => 'Es gibt keinen Trainer ohne Team';
  @override
  String get dirigiendoAOtroEquipo => 'Trainiert ein anderes Team';
  @override
  String get sePuedeOfertarPeroTrabajo =>
      'Du kannst ihnen ein Angebot machen, aber sie haben einen Job: Es braucht deutlich mehr, um sie zu überzeugen, und das Team, dem du ihn abwirbst, sucht sofort einen Ersatz.';
  @override
  String get avisoObligatorioTexto =>
      'Du kannst nicht ohne Trainer spielen. Verpflichte jemanden, um weiterzumachen: Wenn dich niemand überzeugt oder das Budget nicht reicht, kannst du immer jemanden zum Minimum verpflichten.';
  @override
  String mediaDeTuEquipoEs(int n) =>
      'Der Durchschnitt deines Teams liegt bei $n. Je besser ein Trainer ist, desto mehr Projekt verlangt er — und Geld gleicht nur einen Teil des Unterschieds aus.';
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      'Verlangt $importe pro Jahr und $anios Saisons.';
  @override
  String noLlegaMasaSalarial(String importe) =>
      'Dein Gehaltsbudget reicht nicht: Du kannst höchstens $importe bieten.';
  @override
  String get tuEntrenadorLabel => 'Dein Trainer';
  @override
  String get masaSalarialConBanquillo => 'Gehaltssumme (inkl. Trainerstab)';
  @override
  String get porEncimaDelTopeSoloMinimo =>
      'Du bist über dem Gehaltsdach: Du kannst nur zum Mindestgehalt verpflichten.';
  @override
  String get sueldoEntrenadorCuentaEnMasa =>
      'Das Trainergehalt zählt zu deiner Gehaltssumme: Was du hier ausgibst, hast du nicht mehr für Spieler.';
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio · Vertrag über $duracion';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      'Diese Saison: $victorias-$derrotas';
  @override
  String temporadasDirigiendo(int n) => '$n Saisons als Trainer';
  @override
  String anillos(int n) => n == 1 ? '1 Ring' : '$n Ringe';
  @override
  String entrenadorDelAnio(int n) =>
      n == 1 ? '1x Trainer des Jahres' : '${n}x Trainer des Jahres';
  @override
  String dirigeAEquipo(String apodo) => 'Trainiert $apodo';
  @override
  String pideImportePorAnios(String importe, int anios) =>
      'Verlangt $importe × $anios ${anios == 1 ? "Jahr" : "Jahre"}';
  @override
  String get noCabeEnPresupuesto => 'Passt nicht in dein Trainerbudget';
  @override
  String get proyectoLeQuedaLejos =>
      'Dein Projekt ist zu weit von seinen Vorstellungen entfernt';
  @override
  String get asuPrecioNo =>
      'Zu seinem Preis würde er ablehnen; mit mehr Geld vielleicht';
  @override
  String get volver => 'Zurück';
  @override
  String get elegirEsteEquipo => 'Dieses Team wählen';

  @override
  String mediaDelEquipo(int n) => 'Team-Durchschnitt: $n';
  @override
  String get torneoDeMitadDeTemporada => 'Mid-Season-Turnier';
  @override
  String get campeonNba => 'Meister';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) =>
      esTitular ? '$nombrePosicion-Starter' : '$nombrePosicion-Ersatz';
  @override
  String get tituloTitular => 'Starter';
  @override
  String get tituloSuplente => 'Ersatz';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': 'Point Guard (PG)',
    'SG': 'Shooting Guard (SG)',
    'SF': 'Small Forward (SF)',
    'PF': 'Power Forward (PF)',
    'C': 'Center (C)',
  };
  @override
  String get minutosTitularLabel => 'Starter-Minuten: ';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      'Über $minutos Min. Ermüdung: $porCiento % weniger Leistung';

  @override
  String get porEncimaDelLimiteDeLujo => 'Über der Luxusgrenze';
  @override
  String fueraPorLesion(String nombres) => 'Verletzt ausgefallen: $nombres';
  @override
  String get alinearAutomaticamenteBtn => 'Automatisch aufstellen';
  @override
  String get pestanaAlineacion => 'Aufstellung';
  @override
  String get pestanaEstadisticas => 'Statistiken';
  @override
  String get tusPicksDeDraft => 'Deine Draft-Picks';
  @override
  String get empezarTemporadaBtn => 'Saison starten';
  @override
  String get guardarRotacionBtn => 'Aufstellung speichern';
  @override
  String get elegirJugadorPlaceholder => '— Spieler wählen —';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo ($partidos Spiele) — zurück am $fecha — in der Zwischenzeit spielt der Ersatzspieler';
  @override
  String get fueraDeSusDosPosiciones =>
      'Außerhalb seiner beiden Positionen (spielt etwas schwächer)';
  @override
  String get sinPartidosJugadosTemporada => 'Diese Saison noch nicht gespielt';
  @override
  String get estrellaAtaqueLabel => 'Offensivstar';
  @override
  String get estrellaDefensaLabel => 'Defensivstar';
  @override
  String get sextoHombreLabel => 'Sechster Mann';
  @override
  String get ningunaOpcion => 'Keine';
  @override
  String get faltaAlineacionAviso =>
      "Vervollständige die Aufstellung: Jede Position braucht Starter und Ersatz.";
  @override
  String get faltanRolesAviso =>
      "Du musst noch Offensivstar, Defensivstar und sechsten Mann festlegen.";
  @override
  String get sinPicksPropios =>
      'Du hast keine eigenen Picks mehr: Du hast sie alle weggehandelt.';
  @override
  String get traspasadoATiPorOtroEquipo =>
      'Von einem anderen Team zu dir transferiert';
  @override
  String get quintetoInicial => 'Starting Five';
  @override
  String get rotacionCompleta => 'Komplette Rotation';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre ($posicion, Gesamtwert $media)';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      'aktuell $descripcionHueco — sie werden getauscht';
  @override
  String get tituloTusPicksDeDraft => 'Deine Draft-Picks';

  @override
  String lesionSimple(String motivo, String fecha) =>
      '$motivo, zurück am $fecha';

  @override
  String get rechazar => 'Ablehnen';
  @override
  String get proponer => 'Vorschlagen';
  @override
  String get tituloAgenciaLibre => 'Free Agency';
  @override
  String get verTuPlantilla => 'Deinen Kader ansehen';
  @override
  String get agenciaLibreCerrada =>
      'Die Free Agency ist für diese Saison geschlossen: die Frist ist abgelaufen. Du kannst den Markt weiter ansehen, aber erst nächstes Jahr wieder verpflichten.';
  @override
  String get completarConContratosMinimos => 'Mit Minimalverträgen auffüllen';
  @override
  String get plantillaCompletada => 'Kader aufgefüllt.';
  @override
  String fichadosPorElMinimo(int n) =>
      '$n Spieler mit Minimalvertrag verpflichtet.';
  @override
  String get quePuedaPagar => 'Bezahlbar';
  @override
  String get noQuedaNadieEnMercado => 'Niemand mehr auf dem Markt.';
  @override
  String get nadieEncajaConFiltro =>
      'Niemand auf dem Markt passt zu deiner Anfrage. Versuch, einen Filter zu entfernen.';
  @override
  String contadorAgentesLibres(int n) => '$n Free Agents';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '$visibles von $total Free Agents (Filter aktiv)';
  @override
  String get empezarLaTemporadaBtn => 'Saison starten';
  @override
  String get completaLaPlantillaParaContinuar =>
      'Fülle den Kader auf, um fortzufahren';
  @override
  String plantillaAlCompletoConN(int n) => 'Kader komplett: $n Spieler.';
  @override
  String plantillaDeMax(int n, int max) => 'Kader: $n von $max Spielern.';
  @override
  String faltanFichajesParaMinimo(int n) =>
      'Es fehlen noch $n Verpflichtungen bis zum Minimum.';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      'Die anderen 29 Teams spielen mit $max. Mit $n kannst du starten, liegst aber $atras zurück.';
  @override
  String sinRecambioEn(String lista) => 'Keine Vertretung bei: $lista.';
  @override
  String get yaNoNegocia => 'Verhandelt nicht mehr';
  @override
  String negociarConN(int n) => 'Verhandeln ($n)';
  @override
  String ofertaA(String nombre) => 'Angebot an $nombre';
  @override
  String pideAlAnio(String cantidad) => 'Fordert $cantidad pro Jahr';
  @override
  String sueldoLabel(String cantidad) => 'Gehalt: $cantidad';
  @override
  String get insultoOferta => 'Er wird das als Beleidigung auffassen.';
  @override
  String get ofertaImprobable =>
      'Sehr unwahrscheinlich, dass er das annimmt: Gehalt, Jahre oder beides reichen nicht.';
  @override
  String get ofertaSePuedePensar =>
      'Er könnte es sich überlegen; ganz sicher ist er sich nicht.';
  @override
  String get ofertaProbableAceptar => 'Er wird das wahrscheinlich annehmen.';
  @override
  String get ofertaSeguraAceptar => 'So gut wie sicher, dass er zusagt.';
  @override
  String get aniosLabelDosPuntos => 'Jahre: ';
  @override
  String get tituloRenovaciones => 'Vertragsverlängerungen';
  @override
  String get ningunContratoSeAcaba =>
      'Keine Verträge laufen aus: dein Kader bleibt ein weiteres Jahr gebunden.';
  @override
  String continuarConNAgenciaLibre(int n) =>
      'Weiter ($n gehen in die Free Agency)';
  @override
  String get seAcaboLaNegociacion => 'Verhandlung\nbeendet';
  @override
  String ofrecerConN(int n) => 'Anbieten ($n)';
  @override
  String get cerramosElTraspaso => 'Deal abschließen?';
  @override
  String get tituloOfertasRecibidasScreen => 'Erhaltene Angebote';
  @override
  String get nadieTePideNadaAhora =>
      'Im Moment hat dir niemand etwas angeboten. Simulier weiter: Angebote kommen während der Saison.';
  @override
  String get ofertaAnterior => 'Vorheriges Angebot';
  @override
  String get ofertaSiguiente => 'Nächstes Angebot';
  @override
  String ofertaNDeM(int n, int m) => 'Angebot $n von $m';
  @override
  String aniosDeContrato(int n) => n == 1 ? '1 Jahr' : '$n Jahre';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios · $millones pro Jahr';
  @override
  String get tePiden => 'Sie verlangen';
  @override
  String get teOfrecen => 'Sie bieten';
  @override
  String get contraofertar => 'Gegenangebot';
  @override
  String get mejorNo => 'Lieber nicht';
  @override
  String get traspasoCerradoSimple => 'Trade abgeschlossen.';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones =>
      'Die Trade-Frist ist abgelaufen: diese Saison können keine weiteren Deals mehr abgeschlossen werden.';
  @override
  String quienSeLlevaA(String nombre) => 'Wer würde $nombre nehmen?';
  @override
  String quienSeLlevaPaquete(int n) =>
      'Wer würde dieses Paket mit $n Teilen nehmen?';
  @override
  String get ningunEquipoTeDariaNada =>
      'Kein Team würde dir im Gegenzug etwas Brauchbares geben.';
  @override
  String get noTienesConQueConvencer =>
      'Du hast nichts, um sie zu überzeugen: weder dein Kader noch deine Picks reichen, ohne dich auszubluten.';
  @override
  String get tituloTraspasos => 'Trades';
  @override
  String get fechaLimiteTraspasosBanner =>
      'Die Trade-Frist ist diese Saison bereits abgelaufen: du kannst den Markt weiter ansehen, aber erst nächstes Jahr wieder etwas abschließen.';
  @override
  String get noCuadraMeteATercero =>
      'Passt nicht? Ein drittes Team einbeziehen';
  @override
  String get cerrarTraspasoBtn => 'Trade abschließen';
  @override
  String get tuEquipoLabel => 'Dein Team';
  @override
  String get tercerEquipoLabel => 'Drittes Team';
  @override
  String get rivalLabel => 'Gegner';
  @override
  String get buscarQuienCompraria => 'Suchen, wer ihn nehmen würde';
  @override
  String get buscarQueDarPorEl =>
      'Suchen, was es kosten würde, ihn zu bekommen';
  @override
  String anadirDe(String equipo) => 'Von $equipo hinzufügen';
  @override
  String get eleccionesDeDraft => 'Draft-Picks';
  @override
  String get yaHasPuestoTodo =>
      'Du hast bereits alles auf den Tisch gelegt, was dieses Team verfügbar hatte.';
  @override
  String get sacarDeLaOperacion => 'Aus dem Deal entfernen';
  @override
  String get noCuadraMeteATerceroLarga =>
      'Passt nicht?\nEin drittes Team einbeziehen';
  @override
  String get anadirEquipoBtn => 'Team hinzufügen';
  @override
  String get tocaParaElegirJugadoresOPicks =>
      'Tippen, um Spieler\noder Picks zu wählen';

  @override
  String get mercadoCerradoNoSeBuscan =>
      'Der Markt ist geschlossen: die Trade-Frist ist abgelaufen. Es können erst nächstes Jahr wieder Deals gesucht werden.';
  @override
  String get tituloLegado => 'Vermächtnis';
  @override
  String get explicacionPuntuacionCarreraTooltip =>
      'Was die Karrierepunktzahl bedeutet';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => 'Zurückgezogene Trikots';
  @override
  String get pestanaLideresHistoricos => 'Ewige Bestenliste';
  @override
  String get camisetaRetiradaSingular => 'Zurückgezogenes Trikot';
  @override
  String get unDorsalQueNoVolvera =>
      'Eine Nummer, die nie wieder getragen wird';
  @override
  String get dorsalesQueNoVolveran => 'Nummern, die nie wieder getragen werden';
  @override
  String get tituloPartidosDeLaSerie => 'Spiele der Serie';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => 'Spiel $n: $local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof =>
      'Ein neuer Name zieht in die Hall of Fame ein.';
  @override
  String nNombresNuevosHof(int n) =>
      '$n neue Namen ziehen in die Hall of Fame ein.';
  @override
  String entroEnAnio(int anio) => 'Aufgenommen $anio';
  @override
  String get queEsPuntuacionCarrera => 'Was ist die Karrierepunktzahl?';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      'Fasst die gesamte Karriere eines Spielers zusammen, nicht nur eine einzelne Zahl:\n\n• Individuelle Auszeichnungen (MVP, Defensive Player of the Year, All-League-Teams, Rookie of the Year, Most Improved Player).\n• Meisterringe und Liga-Cup-Titel.\n• Das Spitzenniveau, das er erreicht hat.\n• Die Punkte, Assists und Rebounds, die er je nach Anzahl gespielter Saisons gesammelt hat.\n\nEs braucht mindestens 6 gespielte Saisons und einen Schwellenwert: ein solider Starter ohne Auszeichnungen reicht nicht, er muss wirklich wichtig gewesen sein.';
  @override
  String get entendido => 'Verstanden';
  @override
  String noSePudoCargarHof(String error) =>
      'Die Hall of Fame konnte nicht geladen werden.\n$error';
  @override
  String get todaviaNadieEnHof =>
      'Noch ist niemand in der Hall of Fame. Es kommen nur zurückgetretene Spieler mit einer wirklich großen Karriere hinein: Auszeichnungen, Ringe und viele Jahre auf hohem Niveau.';
  @override
  String get nuevoChip => 'NEU';

  @override
  String get enActivoLeyenda => 'Aktiv: kann noch in der Rangliste aufsteigen';
  @override
  String get todaviaNoHayEstadisticas => 'Noch keine Statistiken vorhanden.';
  @override
  String noSePudieronCargarCamisetas(String error) =>
      'Die zurückgezogenen Trikots konnten nicht geladen werden.\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga =>
      'In der Liga wurde noch kein Trikot zurückgezogen. Wenn eine Legende zurücktritt, kannst du sie ehren.';
  @override
  String get franquiciaLabel => 'Franchise';
  @override
  String get todaLaLigaOpcion => 'Ganze Liga';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) =>
      '$equipo hat noch kein Trikot zurückgezogen.';
  @override
  String get tuEquipoBadge => 'DEIN TEAM';
  @override
  String get retiradaRealDeLaFranquicia => 'Echte Ehrung der Franchise';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      'Zurückgezogen in der $etiquetaTemporada';
  @override
  String nPartidos(int n) => n == 1 ? '1 Spiel' : '$n Spiele';
  @override
  String get enElVestuario => 'In der Kabine';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => 'Defensivspieler des Jahres';
  @override
  String get premioRookieDelAno => 'Rookie des Jahres';
  @override
  String get premioMasMejorado => 'Most Improved Player';
  @override
  String get premioPrimerQuinteto => 'All-League First Team';
  @override
  String get premioSegundoQuinteto => 'All-League Second Team';
  @override
  String get risingStars => 'Rising Stars';
  @override
  String premioMvpAllStar(String allStar) => '$allStar-MVP';
  @override
  String premioMvpRisingStars(String risingStars) => '$risingStars-MVP';
  @override
  String get tituloPremiosDeLaTemporada => 'Saisonauszeichnungen';
  @override
  String noSePudieronCargarPremios(String error) =>
      'Die Auszeichnungen konnten nicht geladen werden.\n$error';
  @override
  String get verCalendarioBtn => 'Kalender ansehen';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '$pts Pkt, $ast Ass, $reb Reb';

  @override
  String temporadaN(int n) => 'Saison $n';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      'Saison $n beginnt ($anioInicio-$anioFin)';
  @override
  String get plantillaHaCambiadoAviso =>
      'Dein Kader hat sich geändert: überprüfe ihn vor dem ersten Spiel — es wurde bereits eine automatische Aufstellung erstellt.';
  @override
  String get tusEleccionesDelDraft => 'Deine Draft-Picks';
  @override
  String get seRetiranDeTuEquipo => 'Treten aus deinem Team zurück';
  @override
  String cuelgaLasBotasCon(int edad, int media) =>
      'Beendet die Karriere mit $edad Jahren, Gesamtwert $media';
  @override
  String get hanDadoUnPasoAdelante => 'Haben einen Schritt nach vorn gemacht';
  @override
  String get empiezanABajar => 'Beginnen nachzulassen';
  @override
  String get topDelDraft => 'Draft-Highlights';
  @override
  String get movimientosEnLaLiga => 'Transfers in der Liga';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA bekommt $jugadorB ($posicionB)';
  @override
  String get tambienSeRetiran => 'Treten außerdem zurück';
  @override
  String yNMas(int n) => 'und $n weitere';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion · Gesamtwert $media · ';

  @override
  String camisetaDeXRetirada(String nombre) =>
      'Trikot von $nombre zurückgezogen.';
  @override
  String get tituloSeRetiran => 'Treten zurück';
  @override
  String get estaTemporadaNoSeRetiraNadie =>
      'Diese Saison tritt niemand zurück.';
  @override
  String get restoDeLaLiga => 'Rest der Liga';
  @override
  String get suCamisetaYaRetiradaSola =>
      ' · sein Trikot wurde bereits automatisch zurückgezogen (echte Legende)';
  @override
  String get camisetaRetiradaSufijo => ' · Trikot zurückgezogen';

  @override
  String get tituloResultadoPartido => 'Spielergebnis';
  @override
  String get columnaTotal => 'Gesamt';
  @override
  String get columnaJugador => 'Spieler';
  @override
  String get columnaMin => 'Min';
  @override
  String get columnaPts => 'Pkt';
  @override
  String get columnaAst => 'Ass';
  @override
  String get columnaReb => 'Reb';
  @override
  String get prefijoCuarto => 'Q';
  @override
  String get prefijoProrroga => 'V';

  @override
  String get ordenPotencial => 'Potenzial';
  @override
  String get ordenMediaDesc => 'Gesamtwert ↓';
  @override
  String get ordenMediaAsc => 'Gesamtwert ↑';
  @override
  String get tituloDraft => 'Draft';
  @override
  String get eligiendoElRestoDeEquipos => 'Die restlichen Teams wählen...';
  @override
  String get queElijaLaCpuPorMi => 'Der Computer soll für mich wählen';
  @override
  String get draftCompletado => 'Draft abgeschlossen';
  @override
  String eleccionNumero(int n) => 'Pick Nummer $n';
  @override
  String get teTocaElegir => 'Du bist am Zug!';
  @override
  String get ordenarPorLabel => 'Sortieren nach: ';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      'Die Viertelfinals des $nbaCup werden gesetzt, sobald die Gruppenphase der ganzen Liga beendet ist.';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      'Das Finale wird über den Kalender gespielt: als Finalist ist es einfach als ein weiterer Tag deiner Saison markiert.';
  @override
  String get cuartosDeFinalLabel => 'Viertelfinale';
  @override
  String get semifinalLabel => 'Halbfinale';
  @override
  String finalDeLaCopaLabel(String nbaCup) => '$nbaCup-Finale';
  @override
  String get cuartosRondaLabel => 'Viertelfinale';
  @override
  String get finalRondaLabel => 'Finale';
  @override
  String get pendienteLabel => 'Ausstehend';

  @override
  String get tituloResumenDeLaTemporada => 'Saisonübersicht';
  @override
  String noSePudoCargarResumen(String error) =>
      'Die Übersicht konnte nicht geladen werden.\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => 'Saison $etiqueta';
  @override
  String get pestanaBalance => 'Bilanz';
  @override
  String puestoEnConferencia(String conferencia) => 'Platz im $conferencia';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '#$puesto der Liga';
  @override
  String get puntosPorPartidoLabel => 'Punkte pro Spiel';
  @override
  String encajadosLabel(String valor) => '$valor zugelassen';
  @override
  String get diferenciaLabel => 'Differenz';
  @override
  String get porPartidoLabel => 'pro Spiel';
  @override
  String get mejorRachaLabel => 'Beste Serie';
  @override
  String get victoriasSeguidasLabel => 'Siege in Folge';
  @override
  String get peorRachaLabel => 'Schlechteste Serie';
  @override
  String get derrotasSeguidasLabel => 'Niederlagen in Folge';
  @override
  String get mejorVictoriaLabel => 'Bester Sieg';
  @override
  String get peorDerrotaLabel => 'Schlechteste Niederlage';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos Spiele · $pct% Siege';
  @override
  String get todaviaNoHayClasificacion => 'Noch keine Tabelle.';
  @override
  String get columnaPJ => 'Sp';
  @override
  String posicionMedia(String posicion, int media) =>
      '$posicion · Gesamtwert $media';

  @override
  String get allStarSubtituloPendiente =>
      'Wird in der Februarpause gespielt. Simulier bis zum All-Star-Wochenende, um es zu sehen.';
  @override
  String get risingStarsSubtituloPendiente =>
      'Die besten Rookies gegen Spieler im zweiten Jahr, am selben Wochenende.';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      'Die Abstimmung öffnet, sobald der Ball rollt. Während du die Saison spielst, siehst du, wer sich den Platz sichert und mit wie vielen Stimmen.';
  @override
  String get verEstadisticasBtn => 'Statistiken ansehen';
  @override
  String mvpConNombre(String nombre) => 'MVP · $nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) =>
      '$pts Pkt · $ast Ass · $reb Reb';
  @override
  String escrutadoPorcentaje(int pct) => '$pct% der Stimmen ausgezählt...';
  @override
  String get recuentoCerradoAviso =>
      'Auszählung beendet: das waren die Gewählten.';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      'Abstimmung offen, $pct% der Saison gespielt. Simulier weiter, und die Stimmen werden sich verschieben.';
  @override
  String get votacionFinalLabel => 'Endabstimmung';
  @override
  String get votacionDeAficionadosLabel => 'Fan-Abstimmung';
  @override
  String conferenciaConNombre(String conferenciaLabel) =>
      'Conference $conferenciaLabel';
  @override
  String get titularesLabel => 'Starter';
  @override
  String get suplentesLabel => 'Reservisten';
  @override
  String get seQuedanFueraLabel => 'Bleiben außen vor';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion · Bewertung $valoracion';

  @override
  String get noLlegoACompletarNingunaTemporada =>
      'Hat nie eine ganze Saison mit dir absolviert.';
  @override
  String get tituloTrayectoria => 'Laufbahn';
  @override
  String get tituloPalmares => 'Auszeichnungen';
  @override
  String get noRetirarElDorsal => 'Nummer nicht zurückziehen';
  @override
  String get retirarSuCamiseta => 'Trikot zurückziehen';
  @override
  String get mvpFinalesCorto => 'Finals-MVP';
  @override
  String get mvpDeLasFinalesLabel => 'Finals-MVP';
  @override
  String quintetosAllNba(int n) => '$n All-League-Team-Nominierungen';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n $etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => '$n× $nbaCup';
  @override
  String get premioCampeonDeLaNba => 'Meister';
  @override
  String get premioTercerQuinteto => 'All-League Third Team';
  @override
  String get premioMaximoAnotador => 'Topscorer';
  @override
  String get premioMasMejoradoCorto => 'Most Improved';
  @override
  String get sinTitulosNiPremiosCarreraNba =>
      'Keine Titel oder Auszeichnungen in seiner Karriere.';
  @override
  String get sinTitulosNiPremiosIndividuales =>
      'Keine Titel oder individuellen Auszeichnungen.';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas Saisons · $posicion · $partidos Spiele';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      'Gesamt: $pts Pkt · $ast Ass · $reb Reb';
  @override
  String temporadasPreviasAviso(int n) =>
      '$n davon, bevor du übernommen hast: dafür gibt es keine Statistiken, die Durchschnittswerte unten stammen aus deiner Ära.';
  @override
  String get antesDeTuPartidaTitulo => 'Vor deinem Spielstand';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '$n bereits gespielte ${n == 1 ? 'Saison' : 'Saisons'}, als du das Team übernommen hast.';
  @override
  String get produccionDeReferenciaAviso =>
      'Seine Referenzleistung zu Beginn des Spielstands. Aus jenen Jahren gibt es keine Statistiken pro Spiel.';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      'Für $nombre gibt es keine Karrierestatistiken: er stammt aus einer Zeit vor der Datenabdeckung des Spiels. Sein Platz in der Geschichte ist da, die Zahlen nicht.';
  @override
  String get suCarreraEnLaNbaReal => 'Seine echte Karriere';
  @override
  String conEquipoEnLaNbaReal(String equipo) => 'Mit $equipo in Wirklichkeit';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas Saisons · $partidos Spiele';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde bis $hasta · $partidos Spiele';
  @override
  String rangoPartidos(String rango, int partidos) =>
      '$rango · $partidos Spiele';
  @override
  String temporadaMinuscula(int n) => 'Saison $n';

  @override
  String get nadieTePropuestoNadaAhora =>
      'Bisher hat dir niemand etwas vorgeschlagen';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores =>
      'Ein Team möchte einen deiner Spieler';
  @override
  String nEquiposHanPreguntado(int n) =>
      '$n Teams haben nach deinen Spielern gefragt';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) =>
      'Turnierbaum und Ergebnisse des $nbaCup';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos =>
      'Wird nach der Gruppenphase freigeschaltet';
  @override
  String get premiosDeFinDeTemporadaSubtitulo =>
      'Saisonabschluss-Auszeichnungen';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular =>
      'Wird nach der regulären Saison freigeschaltet';
  @override
  String get bracketDeEliminatorias => 'Playoff-Turnierbaum';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame und $camisetas';
  @override
  String get salarialLabel => 'Gehaltsdach';

  @override
  String get sigueDondeLoDejaste => 'Mach weiter, wo du aufgehört hast';
  @override
  String get empiezaTuCarrera => 'Starte deine Karriere';
  @override
  String get enQueRanuraQuieresEmpezar =>
      'In welchem Slot möchtest du starten?';
  @override
  String get eligeLaPartidaQueQuieresCargar =>
      'Wähle den Spielstand, den du laden möchtest';
  @override
  String get nuevaPartidaBtn => 'Neues Spiel';
  @override
  String get cargarPartidaBtn => 'Spiel laden';
  @override
  String sobrescribirLaPartidaN(int n) => 'Spielstand $n überschreiben?';
  @override
  String get sePerderaEnteraAviso =>
      'Dieser Slot hat bereits eine laufende Karriere, die komplett verloren geht: Kader, Kalender und Auszeichnungen. Das kann nicht rückgängig gemacht werden.';
  @override
  String get sobrescribirBtn => 'Überschreiben';
  @override
  String get eligeTuEquipoTitulo => 'Wähle dein Team';
  @override
  String borrarLaPartidaN(int n) => 'Spielstand $n löschen?';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      'Die gesamte Karriere von $nombre geht verloren: Kader, Kalender, Auszeichnungen, Legenden und zurückgezogene Trikots. Das kann nicht rückgängig gemacht werden.';
  @override
  String get borrarBtn => 'Löschen';
  @override
  String get lasTresRanurasOcupadasAviso =>
      'Alle drei Slots sind belegt: lösche einen, um neu zu beginnen, oder setze einen deiner vorhandenen fort.';
  @override
  String get ranuraDeVersionCompleta => 'Slot der Vollversion';
  @override
  String partidaNumero(int n) => 'SPIELSTAND $n';
  @override
  String get borrarEstaPartidaTooltip => 'Diesen Spielstand löschen';
  @override
  String get ranuraVaciaLabel => 'Leerer Slot';
  @override
  String get empezarBtn => 'Starten';

  @override
  String get lesionLabel => 'Verletzung';
  @override
  String get recibesLabel => 'Du bekommst';
  @override
  String get entregasLabel => 'Du gibst ab';
  @override
  String get traspasarBtn => 'Traden';
  @override
  String get potencialElite => 'Elite';
  @override
  String get potencialMuyAlto => 'Sehr hoch';
  @override
  String get potencialAlto => 'Hoch';
  @override
  String get potencialMedio => 'Mittel';
  @override
  String get potencialBajo => 'Niedrig';
  @override
  String potencialTooltip(String etiqueta) => 'Potenzial: $etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => 'Zurück zum Hauptmenü';
  @override
  String get volverAInicioTooltip => 'Zum Startbildschirm';

  @override
  String get margenSalarialEvento => 'Gehaltsspielraum';

  @override
  String get tuFranquiciaSeccion => 'Dein Franchise';

  @override
  String get proximoPartidoTitulo => 'Nächstes Spiel';

  @override
  String get enCasaLabel => 'Heim';

  @override
  String get fueraLabel => 'Auswärts';

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => 'Sponsoren';
  @override
  String get explicacionPatrocinadores =>
      'Jedes Sponsoring hat mehrere Angebote: je länger der Vertrag, desto weniger zahlt er pro Jahr. Was du unterschreibst, belegt diese Kategorie bis zum Vertragsende.';
  @override
  String get patrocinioEstadioLabel => 'Hallensponsor';
  @override
  String get patrocinioCamisetaLabel => 'Trikotsponsor';
  @override
  String get patrocinioBebidaLabel => 'Gastronomiesponsor';
  @override
  String get patrocinioOcioLabel => 'Gemeinschaftssponsor';
  @override
  String fundadoEnAnio(int anio) => 'Gegründet $anio';
  @override
  String get alAnioSufijo => 'pro Jahr';
  @override
  String sinPatrocinioFirmado(int ofertas) => ofertas == 1
      ? 'Nicht unterschrieben · 1 Angebot'
      : 'Nicht unterschrieben · $ofertas Angebote';
  @override
  String margenPatrocinio(String importe) => '+$importe Gehaltsspielraum';
  @override
  String get patrocinadoresBloqueados =>
      'Sponsoren gehören zur Vollversion. Sieh dir ein Video an und du hast alle vier für diese Saison.';
  @override
  String get verVideoPatrocinadores => 'VIDEO ANSEHEN UND FREISCHALTEN';
  @override
  String get videoSinTerminar =>
      'Das Video wurde nicht zu Ende gesehen, sie bleiben also gesperrt. Du kannst es noch einmal versuchen.';

  @override
  String get modoFranquiciaOpcion => 'Franchise-Modus';
  @override
  String get modoCarreraOpcion => 'Spielermodus';

  @override
  String get crearJugadorTitulo => 'Erstelle deinen Spieler';
  @override
  String get apellidoLabel => 'Nachname';
  @override
  String get dorsalLabel => 'Rückennummer';
  @override
  String get posicionLabel => 'Position';
  @override
  String get nacionalidadLabel => 'Nationalität';
  @override
  String get confirmarIdentidadBtn => 'Identität bestätigen';
  @override
  String get cadenciaLabel => 'Wie oft entscheidest du?';
  @override
  String get cadenciaDescripcion =>
      'So oft hält die Karriere an, um nach Ereignissen, Team-Angeboten '
      'usw. zu fragen. Die Jahre dazwischen laufen von allein ab.';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => 'Jedes Jahr',
        2 => 'Alle 2 Jahre',
        _ => 'Alle 3 Jahre',
      };

  @override
  String get ofertaJuvenilTitulo => 'Nachwuchsangebot';
  @override
  String get ofertaJuvenilDescripcion =>
      'Nachwuchsorganisationen deines Landes wollen dich für ihr Projekt. Wähle, wo deine Karriere beginnt.';
  @override
  String ficharPorBtn(String organizacion) =>
      'Bei $organizacion unterschreiben';

  @override
  String get avanzarTemporadaBtn => 'Saison fortsetzen';
  @override
  String get entrarAlDraftBtn => 'Am Draft teilnehmen';

  @override
  String get edadLabel => 'Alter';
  @override
  String get mediaLabel => 'Bewertung';
  @override
  String get potencialLabel => 'Potenzial';
  @override
  String get valorLabel => 'Marktwert';
  @override
  String get vitrinaVaciaLabel => 'Leere Vitrine';
  @override
  String get equipoActualLabel => 'Team';
  @override
  String get organizacionActualLabel => 'Organisation';

  @override
  String get carreraRetiradaTitulo => 'Karriere beendet';
  @override
  String get entraEnHallDeLaFamaMensaje => 'Du kommst in die Hall of Fame!';
  @override
  String get noEntraEnHallDeLaFamaMensaje =>
      'Du schaffst es nicht in die Hall of Fame.';
  @override
  String seRetiraMensaje(int edad) => 'Beendet die Karriere mit $edad Jahren.';
  @override
  String cambioDeEquipoMensaje(String equipo) => 'Neues Team: $equipo.';
  @override
  String get decisionDeEquipoTitulo => 'Was machst du diese Saison?';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => 'Bei $equipo bleiben';

  @override
  String get comprarCompletaTitulo => 'Vollversion';
  @override
  String get comprarCompletaExplicacion =>
      'Eine einmalige Zahlung schaltet das gesamte Spiel für immer auf diesem Konto frei: deine drei Karrieren parallel, die ganze Saison auf einmal simulieren, immer freigeschaltete Sponsoren und keine Werbung mehr.';
  @override
  String get comprarCompletaColumnaGratis => 'Kostenlos';
  @override
  String get comprarCompletaColumnaCompleta => 'Vollversion';
  @override
  String get comprarCompletaFilaRanuras => 'Speicherplätze';
  @override
  String get comprarCompletaFilaRanurasGratis => '1';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3';
  @override
  String get comprarCompletaFilaSimular => 'Die ganze Saison simulieren';
  @override
  String get comprarCompletaFilaSimularGratis => 'Nein';
  @override
  String get comprarCompletaFilaSimularCompleta => 'Ja';
  @override
  String get comprarCompletaFilaPatrocinadores => 'Sponsoren';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis =>
      'Ein Video pro Saison';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta =>
      'Immer freigeschaltet';
  @override
  String get comprarCompletaFilaAnuncios => 'Werbung';
  @override
  String get comprarCompletaFilaAnunciosGratis => 'Beim Saisonwechsel';
  @override
  String get comprarCompletaFilaAnunciosCompleta => 'Keine';
  @override
  String get comprarBtn => 'Kaufen';
  @override
  String get restaurarCompraBtn => 'Kauf wiederherstellen';
  @override
  String get restaurarSinCompraPreviaMensaje =>
      'Auf diesem Konto wurde kein Kauf gefunden.';
  @override
  String get avisoVersionCompletaTitulo => 'Das gehört zur Vollversion';
  @override
  String get verVersionCompletaBtn => 'Vollversion ansehen';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      'Dieser Speicherplatz gehört zur Vollversion: kaufe sie, um deine drei Karrieren parallel zu führen.';
  @override
  String get premioMvpFinales => 'Finals-MVP';
  @override
  String get riesgoSegura => 'Sicher';
  @override
  String get riesgoArriesgada => 'Riskant';
  @override
  String get riesgoMuyArriesgada => 'Sehr riskant';
  @override
  String get situacionAspirante => 'Titelanwärter';
  @override
  String get situacionPlayoffs => 'Playoff-Team';
  @override
  String get verLogroJugador => 'Erfolg ansehen';
  @override
  String get rolPrevistoJugadorLabel => 'Voraussichtliche Rolle';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => 'Star',
    RolPrevistoJugador.titular => 'Startspieler',
    RolPrevistoJugador.rotacion => 'Rotation',
    RolPrevistoJugador.suplente => 'Ersatzspieler',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '$minutos Min./Spiel erwartet';
  @override
  String get situacionReconstruccion => 'Im Umbruch';
  @override
  String get convocatoriaTitulo => 'Ruf der Nationalmannschaft';
  @override
  String get irConLaSeleccionBtn => 'Zur Nationalmannschaft';
  @override
  String get primasSeleccionJugador => 'Nationalmannschaftsprämien';
  @override
  String get primaCobradaSeleccionJugador => 'Erhaltene Prämie';
  @override
  String get descansarVeranoBtn => 'Absagen und erholen';
  @override
  String get retirarmeBtn => 'Karriere beenden';
  @override
  String get retirarmeConfirmacion => 'Hängst du die Schuhe an den Nagel? Es gibt kein Zurück.';
  @override
  String get seguirJugandoBtn => 'Weiterspielen';
  @override
  String get gananciasLabel => 'Verdient';
  @override
  String get mejorMediaLabel => 'Bestwert';
  @override
  String get puestoDraftLabel => 'Draft';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      '$equipo hat dich an Position $puesto gedraftet.';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias-$derrotas · Platz $puesto der Conference';
  @override
  String campeonDeLaLiga(String equipo) =>
      'Meister: $equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '$puntos Punkte pro Spiel in den Playoffs';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      'Dein Land zählt auf dich: $torneo $anio. Fährst du mit, startest du müder in die Saison; ruhst du dich aus, frischer.';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas Saisons · $partidos Spiele';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? 'Die meisten Punkte aller Zeiten' : 'Platz $n der meisten Punkte aller Zeiten';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? 'Die meisten Assists aller Zeiten' : 'Platz $n der meisten Assists aller Zeiten';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? 'Die meisten Rebounds aller Zeiten' : 'Platz $n der meisten Rebounds aller Zeiten';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          'Playoffs verpasst',
        1 =>
          'Aus in Runde eins',
        2 =>
          'Aus im Conference-Halbfinale',
        3 =>
          'Aus im Conference-Finale',
        4 =>
          'Finals verloren',
        _ =>
          'Champions!',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          'Leichte Verletzung: $partidos Spiele Pause',
        GravedadLesion.media =>
          'Ernste Verletzung: $partidos Spiele Pause',
        GravedadLesion.grave =>
          'Schwere Verletzung: $partidos Spiele Pause. Das hinterlässt Spuren',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          'Eine leichte Verletzung hat dich ein paar Tage gestoppt',
        GravedadLesion.media =>
          'Eine ernste Verletzung hat dich Monate gekostet',
        GravedadLesion.grave =>
          'Eine schwere Verletzung hat dich fast das ganze Jahr gekostet',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          'Weltmeisterschaft',
        TorneoSeleccion.juegos =>
          'Olympisches Turnier',
        TorneoSeleccion.eurobasket =>
          'EuroBasket',
        TorneoSeleccion.americup =>
          'AmeriCup',
        TorneoSeleccion.asiaCup =>
          'Asienmeisterschaft',
      };
  @override
  String nombreDePuesto(PuestoSeleccion puesto) => switch (puesto) {
        PuestoSeleccion.oro =>
          'Gold',
        PuestoSeleccion.plata =>
          'Silber',
        PuestoSeleccion.bronce =>
          'Bronze',
        PuestoSeleccion.cuarto =>
          'Vierter Platz',
        PuestoSeleccion.cuartos =>
          'Aus im Viertelfinale',
        PuestoSeleccion.grupos =>
          'Aus in der Gruppenphase',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          'Liga-Legende',
        VeredictoDeCarrera.estrella =>
          'Star der Liga',
        VeredictoDeCarrera.titular =>
          'Verlässlicher Starter',
        VeredictoDeCarrera.rotacion =>
          'Rotationsspieler',
        VeredictoDeCarrera.fondoDeArmario =>
          'Das Talent ohne Durchbruch',
      };

  @override
  String get estiloDeJuego => 'Spielstil';
  @override
  String get estiloAutomatico => 'Automatisch';
  @override
  String get estiloAutomaticoDetalle => 'Das Team spielt in jeder Partie so, wie es am besten zu deiner Aufstellung passt.';
  @override
  String get mentalidad => 'Mentalität';
  @override
  String get ritmo => 'Tempo';
  @override
  String get encajaBien => 'Passt zu deinem Team';
  @override
  String get encajaNormal => 'Hilft nicht, schadet nicht';
  @override
  String get encajaMal => 'Passt nicht zu deinem Team';
  @override
  String get tutorial => 'Tutorial';
  @override
  String get tutorialPregunta => 'Möchtest du das Tutorial?';
  @override
  String get tutorialPreguntaDetalle => 'Du spielst eine echte Saison und jeder Bildschirm wird beim ersten Öffnen erklärt.';
  @override
  String get tutorialSi => 'Ja, mit Tutorial';
  @override
  String get tutorialNo => 'Nicht nötig';
  @override
  String get tutorialDejar => 'Tutorial beenden';
  @override
  String get tutorialSiguiente => 'Tutorial · hier geht es weiter';
  @override
  String get tuTemporada => 'Deine Saison';
  @override
  String get resumenFinalGestion => "Karrierebilanz";
  @override
  String retiroPorLimite(int temporadas) => "Du hast das Limit von $temporadas Spielzeiten erreicht. Es ist Zeit, in den Ruhestand zu gehen und dein Vermächtnis zu feiern.";
  @override
  String get legadoRegistroAviso => "Die Bilanz umfasst erfasste Spiele. Frühere Statistiken werden nicht geschätzt.";
  @override
  String legadoTemporadas(int n) => "Saisons: $n";
  @override
  String legadoPlantilla(int n) => "Spieler deiner Franchise: $n";
  @override
  String legadoTrofeos(int liga, int copa) => "Titel: $liga · Pokale: $copa";

  @override
  String get compartir => 'Teilen';
  @override
  String get noSePudoCompartir => 'Das Bild konnte nicht geteilt werden.';
  @override
  String get maximoAnotadorLabel => 'Topscorer';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Defensiv',
        Mentalidad.equilibrada => 'Ausgewogen',
        Mentalidad.ofensiva => 'Offensiv',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Du kassierst weniger, triffst aber auch weniger. Für Teams, die besser verteidigen als angreifen.',
        Mentalidad.equilibrada => 'Weder hinten eingeigelt noch völlig offen.',
        Mentalidad.ofensiva => 'Du triffst mehr, kassierst aber auch mehr. Für Teams, die besser angreifen als verteidigen.',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Ausgewogen',
        EstiloDeAtaque.triples => 'Dreier',
        EstiloDeAtaque.interior => 'Spiel am Korb',
        EstiloDeAtaque.estrella => 'Über den Star',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Der Ball läuft, ohne jemanden besonders zu suchen.',
        EstiloDeAtaque.triples => 'Die Schützen geben den Ton an. Dafür braucht die ganze Rotation einen guten Distanzwurf.',
        EstiloDeAtaque.interior => 'Der Ball geht zu den Großen. Dafür brauchst du Big Men, die punkten.',
        EstiloDeAtaque.estrella => 'Alles läuft über deinen Offensivstar. Lohnt sich, wenn er viel besser ist als der Rest.',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Ausgewogen',
        EstiloDeDefensa.perimetro => 'Außen',
        EstiloDeDefensa.interior => 'Innen',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Außen und innen wird gleich verteidigt.',
        EstiloDeDefensa.perimetro => 'Druck auf die Schützen. Dafür brauchst du gute Außenverteidiger.',
        EstiloDeDefensa.interior => 'Die Zone ist dicht. Dafür brauchst du Große, die verteidigen.',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Langsam',
        Ritmo.normal => 'Normal',
        Ritmo.rapido => 'Schnell',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Weniger Angriffe und frischere Beine. Gut für Routiniers.',
        Ritmo.normal => 'Das übliche Tempo.',
        Ritmo.rapido => 'Mehr Angriffe und mehr Punkte für alle, aber die Starter ermüden früher. Für junge Teams.',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => 'Nicht beendet',
        ResultadoEnPlayoffs.fuera => 'Playoffs verpasst',
        ResultadoEnPlayoffs.playIn => 'Aus im Play-in',
        ResultadoEnPlayoffs.primeraRonda => 'Erste Runde',
        ResultadoEnPlayoffs.semifinales => 'Conference-Halbfinale',
        ResultadoEnPlayoffs.finalConferencia => 'Conference-Finale',
        ResultadoEnPlayoffs.finalista => 'Vizemeister',
        ResultadoEnPlayoffs.campeon => 'Meister',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      'Bilanz: $victorias-$derrotas mit $equipo in $temporada. Schaffst du mehr?';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: 'Wähle dein Team',
            texto: 'Der Wert zeigt, wie stark jedes Team ist. Mit einem guten kämpfst du sofort um den Titel, ein schwaches musst du aufbauen. Du leitest den Klub: Hier kann dich niemand entlassen.'
          ),
        PasoTutorial.alineacion => (
            titulo: 'Deine Aufstellung',
            texto: 'Jede Position hat einen Starter und einen Ersatz. Mit der automatischen Aufstellung geht es schnell, danach änderst du, was du willst. Ab 34 Minuten werden Spieler müde. Unten wählst du deine Stars und den sechsten Mann.'
          ),
        PasoTutorial.estilo => (
            titulo: 'So spielt dein Team',
            texto: 'Kein Stil ist besser als der andere: Es kommt auf deine Spieler an. Der Hinweis bei jeder Option zeigt, ob sie zu deinem Kader passt. Wenn du es einfach magst, lass es auf Automatisch.'
          ),
        PasoTutorial.patrocinadores => (
            titulo: 'Sponsoren',
            texto: 'Jeden Sommer wählst du, wer Geld gibt. Es kommt zu dem hinzu, was du für Gehälter ausgeben darfst.'
          ),
        PasoTutorial.menu => (
            titulo: 'Dein Büro',
            texto: 'Von hier führst du das ganze Team. Oben siehst du, wie es läuft und was du an Gehältern zahlst. Ich zeige dir, wo es weitergeht, aber geh ruhig überall hin: Jeder Bildschirm erklärt sich beim ersten Mal.'
          ),
        PasoTutorial.entrenador => (
            titulo: 'Der Trainer',
            texto: 'Er hilft im Angriff, in der Verteidigung oder bei der Entwicklung der Jungen. Du kannst ihn wechseln, aber sein Gehalt kommt aus demselben Topf wie das der Spieler.'
          ),
        PasoTutorial.clasificacion => (
            titulo: 'Die Tabelle',
            texto: 'Die ersten sechs jeder Conference sind direkt in den Playoffs. Platz sieben bis zehn spielen im Play-in um die letzten zwei Plätze.'
          ),
        PasoTutorial.traspasos => (
            titulo: 'Trades',
            texto: 'Wähle ein Team, was du gibst und was du willst. Die Gehälter müssen passen und jedes Team will etwas anderes: Manche suchen junge Spieler und Draftpicks, andere wollen sofort gewinnen. Im Februar schließt der Markt.'
          ),
        PasoTutorial.ofertas => (
            titulo: 'Erhaltene Angebote',
            texto: 'Will ein anderes Team einen deiner Spieler, siehst du es hier. Du kannst annehmen, ablehnen oder etwas anderes verlangen.'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: 'Free Agency',
            texto: 'Hier sind die Spieler ohne Team. Gut, um eine Lücke oder lange Verletzung zu füllen, solange du Platz und Geld für Gehälter hast.'
          ),
        PasoTutorial.calendario => (
            titulo: 'Der Kalender',
            texto: 'Hier wird gespielt. Geh Spiel für Spiel vor oder überspringe mehrere auf einmal. Passiert etwas Wichtiges, etwa eine Verletzung oder ein Angebot, wirst du gefragt.'
          ),
        PasoTutorial.nbaCup => (
            titulo: 'Der Pokal',
            texto: 'Einige Spiele zu Saisonbeginn zählen auch für den Pokal. Die Besten kommen in die K.-o.-Runde und spielen um einen eigenen Titel.'
          ),
        PasoTutorial.allStar => (
            titulo: 'Das All-Star',
            texto: 'Im Februar spielen die Besten jeder Conference. Hier verfolgst du die Abstimmung und danach das Ergebnis.'
          ),
        PasoTutorial.resumen => (
            titulo: 'Der Rückblick',
            texto: 'Deine Zahlen des Jahres: Serien, bestes und schlechtestes Spiel und die Werte jedes Spielers. Schau, wer liefert, bevor du verlängerst oder tauschst.'
          ),
        PasoTutorial.premios => (
            titulo: 'Die Auszeichnungen',
            texto: 'Der MVP und die anderen Preise der Hauptrunde. Schön fürs Prestige, aber jetzt beginnt, was zählt: die Playoffs.'
          ),
        PasoTutorial.playoffs => (
            titulo: 'Die Playoffs',
            texto: 'Serien im Modus Best-of-seven: Wer zuerst vier Siege hat, kommt weiter. Du kannst Spiel für Spiel vorgehen. Prüfe vorher deine Aufstellung auf Verletzte.'
          ),
        PasoTutorial.legado => (
            titulo: 'Das Vermächtnis',
            texto: 'Die Geschichte deines Klubs: Legenden, zurückgezogene Trikots und Rekorde. Was du gewinnst, bleibt für immer hier.'
          ),
        PasoTutorial.tarjeta => (
            titulo: 'Saisonende',
            texto: 'Das ist dein Jahr in einem Bild, bereit zum Verschicken. Danach kommt der Sommer: Verlängerungen, Draft und neue Spieler.'
          ),
        PasoTutorial.renovaciones => (
            titulo: 'Verlängerungen',
            texto: 'Bei diesen Spielern läuft der Vertrag aus. Wer nicht verlängert, geht ablösefrei. Du musst nicht alle halten: Spar dir Geld für die, auf die es ankommt.'
          ),
        PasoTutorial.draft => (
            titulo: 'Der Draft',
            texto: 'Die besten Talente der Reihe nach: Die schwächsten Teams wählen zuerst. Achte neben dem Wert auch auf das Potenzial, denn bis nach oben dauert es ein paar Jahre.'
          ),
        PasoTutorial.pretemporada => (
            titulo: 'Jetzt kannst du es',
            texto: 'Das ist dein Team für das neue Jahr. Hier endet das Tutorial: Ab jetzt gehört alles dir. Viel Glück!'
          ),
      };

  @override
  String get logros => 'Erfolge';

  @override
  String get logrosModoJugador => 'Spielererfolge';
  @override
  String get elegirModoPartida => 'Wähle einen Spielmodus';
  @override
  String get logrosYLegadoJugador => 'Erfolge und Vermächtnis';
  @override
  String get logrosGestion => 'Management-Erfolge';
  @override
  String get salonFamaDetalleJugador => 'Die Aufnahme erfolgt aufgrund sportlicher Leistungen. Eröffne diesen Raum mit deinem Karrierevermögen, um deine Mitglieder auszustellen.';

  @override
  String get compararLeyendasJugador => 'Legenden vergleichen';

  @override
  String get partidosGaleriaJugador => 'Gespielte Partien';

  @override
  String get patrimonioNetoJugador => 'Nettovermögen';

  @override
  String get asistenciasPorPartidoJugador => 'Assists pro Spiel';

  @override
  String get rebotesPorPartidoJugador => 'Rebounds pro Spiel';

  @override
  String get equipoPersonalJugador => 'Persönliches Team';

  @override
  String get equipoPersonalDetalleJugador => 'Ein Spezialist für die nächste Saison. Keine automatische Verlängerung; vor dem Weiterspielen stornierbar.';

  @override
  String get saldoCarreraJugador => 'Karriereguthaben';

  @override
  String get gastosPersonalJugador => 'Ausgaben für Spezialisten';

  @override
  String get reservaPersonalJugador => 'Offene Reservierung';

  @override
  String get saldoLegadoJugador => 'Nettovermögen für das Vermächtnis';

  @override
  String get contratarJugador => 'Verpflichten';

  @override
  String get cancelarReservaJugador => 'Reservierung stornieren';

  @override
  String get reservadoJugador => 'Reserviert';

  @override
  String get ingresosBrutosJugador => 'Gesamteinnahmen';

  @override
  String get fisioterapiaJugador => 'Physiotherapie';

  @override
  String get fisioterapiaDetalleJugador => 'Senkt das grundlegende Verletzungsrisiko der Saison um 15 %. Verletzungen bleiben möglich.';

  @override
  String get preparacionJugador => 'Technisches und körperliches Training';

  @override
  String get preparacionDetalleJugador => 'Erhöht den jährlichen Entwicklungseffekt um 1 Punkt, ohne das verborgene Potenzial zu erhöhen.';

  @override
  String get representacionJugador => 'Vertretung';

  @override
  String get representacionDetalleJugador => 'Erhöht den Marktwert für neue Verträge um 5 % innerhalb der Gehaltsgrenzen.';

  @override
  String get hazanasJugador => 'Große Taten';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: 'Draft-Coup', detalle: 'Erreiche die Hall of Fame nach einer Auswahl in Runde zwei.'),
    HazanaJugador.lealtad => (titulo: 'Nur ein Trikot', detalle: 'Beende deine Karriere nach mindestens 10 Saisons bei nur einem Team.'),
    HazanaJugador.regreso => (titulo: 'Heimkehr', detalle: 'Kehre nach einem Wechsel zu deinem ersten Team zurück.'),
    HazanaJugador.novatoCampeon => (titulo: 'Goldener Rookie', detalle: 'Gewinne die Meisterschaft in deiner ersten Saison.'),
    HazanaJugador.dinastia => (titulo: 'Dynastie', detalle: 'Gewinne drei Meisterschaften in Folge mit demselben Team.'),
    HazanaJugador.tripleCorona => (titulo: 'Dreifache Krone', detalle: 'Gewinne Meisterschaft, MVP und Finals-MVP in einer Saison.'),
    HazanaJugador.doblete => (titulo: 'Double', detalle: 'Gewinne Pokal und Meisterschaft in derselben Saison.'),
    HazanaJugador.renacer => (titulo: 'Comeback', detalle: 'Gewinne eine Meisterschaft oder MVP nach einer Saison mit schwerer Verletzung.'),
    HazanaJugador.oro => (titulo: 'Nationales Gold', detalle: 'Gewinne Gold mit deiner Nationalmannschaft.'),
    HazanaJugador.longevidad => (titulo: 'Unermüdlich', detalle: 'Beende deine Karriere mit mindestens 40 Jahren nach Einsätzen in der Liga.'),
    HazanaJugador.tripleDoble => (titulo: 'Triple-Double', detalle: 'Erziele im Schnitt 10 Punkte, 10 Assists und 10 Rebounds in mindestens 50 Spielen.'),
    HazanaJugador.tresCoronas => (titulo: 'Drei Kronen', detalle: 'Gewinne Meisterschaften mit drei verschiedenen Teams.'),
  };

  @override
  String get museoJugador => 'Museum';

  @override
  String get museoSaldoJugador => 'Verfügbares Guthaben';

  @override
  String get museoSalasJugador => 'Offene Räume';

  @override
  String get museoNivelJugador => 'Stufe';

  @override
  String get museoAbrirJugador => 'Eröffnen';

  @override
  String get museoAmpliarJugador => 'Ausbauen';

  @override
  String get museoCompletoJugador => 'Maximale Stufe';

  @override
  String get museoSinPiezasJugador => 'Noch keine Ausstellungsstücke.';

  @override
  String get museoFondosJugador => 'Zu wenig Guthaben';

  @override
  String get museoPiezasJugador => 'Ausgestellte Stücke';
  @override
  String get museoVitrinaBasicaJugador => 'Bronzevitrine';
  @override
  String get museoVitrinaIluminadaJugador => 'Beleuchtete Ausstellung';
  @override
  String get museoVitrinaMonumentalJugador => 'Monumentalausstellung';

  @override
  String get museoCampeonesJugador => 'Meisterschaftssaal';

  @override
  String get museoPremiosJugador => 'Einzelauszeichnungen';

  @override
  String get museoFamaJugador => 'Hall of Fame';

  @override
  String get museoRecordsJugador => 'Rekordsaal';

  @override
  String get museoCamisetasJugador => 'Legendäre Trikots';

  @override
  String get museoInternacionalJugador => 'Internationaler Saal';

  @override
  String get museoTemporadasJugador => 'Große Saisons';

  @override
  String get museoInmortalidadJugador => 'Halle der Unsterblichen';

  @override
  String get museoRequisitoEstatuaJugador => 'Hall of Fame und 5 Titel, 3 MVPs oder 30.000 Punkte.';

  @override
  String get museoCopaJugador => 'Pokal';

  @override
  String get logrosGlobalesJugador => 'Global';

  @override
  String get logrosPorCarreraJugador => 'Karriere';

  @override
  String get galeriaLeyendasJugador => 'Legendengalerie';
  @override
  String get galeriaBasicaJugador => 'Basisgalerie';
  @override
  String get galeriaCompletaJugador => 'Vollständige Galerie';
  @override
  String get galeriaCompletaDetalleJugador => 'Schalte detaillierte Spielerprofile, Statistiken, Ranglisten und Vergleiche aller Legenden frei. Dauerhafter Kauf mit deinem Karrierevermögen.';

  @override
  String get carrerasCompletadasJugador => 'Abgeschlossene Karrieren';

  @override
  String get nacionalidadesCompletadasJugador => 'Vertretene Nationalitäten';

  @override
  String get temporadasCompletadasJugador => 'Abgeschlossene Saisons';

  @override
  String get sinCarrerasJugador => 'Noch keine Spielerkarrieren.';

  @override
  String get sinLeyendasJugador => 'Beende eine Spielerkarriere, um die Galerie zu eröffnen.';

  @override
  String get campeonatosJugador => 'Meisterschaften';

  @override
  String get elegirCarreraJugador => 'Karriere wählen';
  @override
  String get logrosDetalle => 'Medaillen für alles, was dir in deinen Spielständen gelingt';
  @override
  String logroConseguido(int n) =>
      n == 1 ? 'Erfolg erzielt!' : 'Erfolge erzielt!';
  @override
  String nDeTotal(int llevas, int total) => '$llevas von $total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => 'Bronze',
        Medalla.plata => 'Silber',
        Medalla.oro => 'Gold',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: 'Pokalspezialist',
            texto: 'Gewinne den Liga-Cup'
          ),
        Logro.primerAnillo => (
            titulo: 'Erster Ring',
            texto: 'Gewinne den Titel'
          ),
        Logro.bicampeon => (
            titulo: 'Titel verteidigt',
            texto: 'Gewinne zwei Ringe in Folge'
          ),
        Logro.doblete => (
            titulo: 'Das Double',
            texto: 'Gewinne Titel und Liga-Cup im selben Jahr'
          ),
        Logro.dinastia => (
            titulo: 'Dynastie',
            texto: 'Gewinne drei Ringe in Folge'
          ),
        Logro.leyenda => (
            titulo: 'Legende',
            texto: 'Gewinne zehn Ringe im selben Spielstand'
          ),
        Logro.apisonadora => (
            titulo: 'Dampfwalze',
            texto: 'Gewinne 65 Spiele der Hauptrunde'
          ),
        Logro.imparable => (
            titulo: 'Unaufhaltsam',
            texto: 'Gewinne 15 Spiele in Folge'
          ),
        Logro.paliza => (
            titulo: 'Kantersieg',
            texto: 'Gewinne ein Spiel mit mindestens 40 Punkten Vorsprung'
          ),
        Logro.historico => (
            titulo: 'Historisch',
            texto: 'Gewinne 74 Spiele: In Wirklichkeit hat das niemand geschafft'
          ),
        Logro.escoba => (
            titulo: 'Sweep',
            texto: 'Gewinne die Finals mit 4-0'
          ),
        Logro.alLimite => (
            titulo: 'Am Limit',
            texto: 'Gewinne die Finals im siebten Spiel'
          ),
        Logro.remontada => (
            titulo: 'Aufholjagd',
            texto: 'Gewinne eine Serie nach 1-3-Rückstand, wie Cleveland 2016'
          ),
        Logro.milagro => (
            titulo: 'Wunder',
            texto: 'Gewinne eine Serie nach 0-3-Rückstand: In Wirklichkeit hat das niemand geschafft'
          ),
        Logro.desdeElBarro => (
            titulo: 'Aus dem Schlamm',
            texto: 'Hol den Ring über das Play-in'
          ),
        Logro.numeroUno => (
            titulo: 'Nummer 1',
            texto: 'Triff die erste Wahl im Draft'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'MVP-Fabrik',
            texto: 'Hab den MVP der Saison in deinem Team'
          ),
        Logro.alTecho => (
            titulo: 'Unter die Hallendecke',
            texto: 'Zieh das Trikot eines deiner Spieler zurück'
          ),
        Logro.hechoEnCasa => (
            titulo: 'Eigengewächs',
            texto: 'Hol den Ring mit einem Star, den du gedraftet hast'
          ),
        Logro.roboDelDraft => (
            titulo: 'Draft-Schnäppchen',
            texto: 'Einer deiner Zweitrundenpicks erreicht Gesamtwert 85'
          ),
        Logro.llenoDePremios => (
            titulo: 'Voller Trophäenschrank',
            texto: 'Gewinne drei Einzelauszeichnungen im selben Jahr'
          ),
        Logro.ojoDeLeyenda => (
            titulo: 'Auge für Legenden',
            texto: 'Jemand, den du gedraftet hast, kommt in die Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: 'Von ganz unten nach oben',
            texto: 'Hol den Ring höchstens drei Jahre nach einem Platz unter den fünf Schlechtesten'
          ),
        Logro.todaUnaVida => (
            titulo: 'Ein Leben lang',
            texto: 'Spiele 20 Saisons mit demselben Team zu Ende'
          ),
        Logro.sinTraspasos => (
            titulo: 'Ohne Trades',
            texto: 'Hol den Ring, ohne im Spielstand einen einzigen Trade gemacht zu haben'
          ),
        Logro.ultimaBala => (
            titulo: 'Letzte Patrone',
            texto: 'Hol den Ring mit fünf Startern über 32'
          ),
        Logro.sinEstrellas => (
            titulo: 'Ohne Stars',
            texto: 'Hol den Ring, ohne dass jemand über Gesamtwert 88 liegt'
          ),
        Logro.guarderia => (
            titulo: 'Kindergarten',
            texto: 'Hol den Ring, ohne dass jemand in deiner Rotation über 25 ist'
          ),
        Logro.ahorrador => (
            titulo: 'Sparfuchs',
            texto: 'Hol den Ring, ohne die Gehaltsobergrenze zu überschreiten'
          ),
        Logro.soloCantera => (
            titulo: 'Nur Eigengewächse',
            texto: 'Hol den Ring mit fünf Startern, die du gedraftet hast'
          ),
        Logro.maestroTactico => (
            titulo: 'Taktikmeister',
            texto: 'Hol mit jedem Angriffsstil einen Ring'
          ),
        Logro.reyDelEste => (
            titulo: 'Herrschaft im Osten',
            texto: 'Hol den Ring mit allen 15 Teams des Ostens'
          ),
        Logro.reyDelOeste => (
            titulo: 'Herrschaft im Westen',
            texto: 'Hol den Ring mit allen 15 Teams des Westens'
          ),
        Logro.losTreinta => (
            titulo: 'Alle 30',
            texto: 'Gewinne Titel und Liga-Cup mit allen 30 Teams'
          ),
      };

  @override
  String eligesA(String nombre) => '$nombre wählen?';
  @override
  String get elegirBtn => 'Wählen';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo wählen $nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: 'Noch am Leben!',
            texto: 'Ein Spiel fehlt noch bis zu den Playoffs.'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: 'Eine Chance bleibt',
            texto: 'Verloren, aber es gibt noch ein Spiel um den letzten Platz. Gewinnt ihr, seid ihr dabei.'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: 'Ab in die Playoffs!',
            texto: 'Das Play-in ist geschafft. Jetzt geht es im Best-of-seven weiter.'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: 'Ab ins Halbfinale!',
            texto: 'Erste Runde geschafft. Noch acht Teams.'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: 'Conference-Finale!',
            texto: 'Nur noch vier Teams sind übrig.'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: 'Ab in die Finals!',
            texto: 'Der Conference-Titel gehört euch. Ein letzter Schritt: der Ring.'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: 'Raus wegen eines Spiels',
            texto: 'Das Play-in kennt keine Gnade: Die Saison endet hier.'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: 'Schluss in der ersten Runde',
            texto: 'Schon die Playoffs waren etwas wert. Nächstes Jahr mehr.'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: 'Endstation Halbfinale',
            texto: 'Ihr wart unter den besten acht. Ein Schritt fehlt noch.'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: 'Einen Schritt vor den Finals',
            texto: 'Das Conference-Finale ist verloren. Kaum eine Niederlage tut so weh.'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: 'So nah am Ring',
            texto: 'Die Finals sind verloren. Dieses Team stand kurz vor dem ganz großen Wurf.'
          ),
      };

  @override
  String get porQueHasGanado =>
      'Warum du gewonnen hast';
  @override
  String get porQueHasPerdido =>
      'Warum du verloren hast';
  @override
  String get queHaPesado =>
      'Was in diesen Spielen den Ausschlag gab';
  @override
  String get puntosDeCadaCosa =>
      'Punkte, die dir jede Sache gebracht oder gekostet hat';
  @override
  String get puntosPorPartido =>
      'Punkte pro Spiel im Schnitt, die dir jede Sache bringt oder kostet';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => 'Kaderqualität',
        FactorDePartido.bajas => 'Verletzte',
        FactorDePartido.puestos => 'Spieler auf falscher Position',
        FactorDePartido.cansancio => 'Müdigkeit',
        FactorDePartido.entrenador => 'Trainer',
        FactorDePartido.estilo => 'Spielstil',
        FactorDePartido.campo => 'Heimvorteil',
        FactorDePartido.aciertoPropio => 'Deine Trefferquote',
        FactorDePartido.aciertoRival => 'Trefferquote des Gegners',
        FactorDePartido.prorroga => 'Verlängerung',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          'Der Gegner hat den besseren Kader. Das braucht Zeit: Trades, Draft und Free Agents.',
        FactorDePartido.bajas =>
          'Dir fehlen deine Verletzten. Eine tiefere Bank würde sie auffangen.',
        FactorDePartido.puestos =>
          'Einige spielen auf der falschen Position. Prüfe die Aufstellung.',
        FactorDePartido.cansancio =>
          'Deine Spieler sind müder als der Gegner. Verteile die Minuten: Ab 34 macht es sich bemerkbar.',
        FactorDePartido.entrenador =>
          'Der gegnerische Trainer holt mehr heraus. Ein besserer brächte dir jeden Abend Punkte.',
        FactorDePartido.estilo =>
          'Dein Stil passt nicht zu deinen Spielern. Automatisch wählt den passendsten.',
        _ => '',
      };
}
