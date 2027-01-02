part of 'textos.dart';

/// English. Basketball terms use the ones the NBA itself uses (roster, cap,
/// front office) rather than literal translations from Spanish.
class TextosEn extends Textos {
  const TextosEn();

  @override
  TextosDeEventos get eventos => const EventosEn();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorEn;

  @override
  String get aceptar => 'Accept';
  @override
  String get cancelar => 'Cancel';
  @override
  String get cerrar => 'Close';
  @override
  String get guardar => 'Save';
  @override
  String get continuar => 'Continue';
  @override
  String get si => 'Yes';
  @override
  String get no => 'No';
  @override
  String get cargando => 'Loading…';

  @override
  String get nuevaPartida => 'New game';
  @override
  String get ajustes => 'Settings';
  @override
  String get volverASurtres => 'Back to Surtres Studios';
  @override
  String get elegirEquipo => 'Pick your team';
  @override
  String get sobrescribir => 'Overwrite';
  @override
  String get ranuraOcupada => 'This slot already has a saved game';
  @override
  String get avisoSobrescribir =>
      'If you continue, the game saved here will be deleted.';

  @override
  String get modoOscuro => 'Dark mode';
  @override
  String get modoOscuroDetalle => 'Greys and blacks instead of bright whites';
  @override
  String get idioma => 'Language';
  @override
  String get idiomaDetalle => 'The language of the whole game';

  @override
  String get calendario => 'Schedule';
  @override
  String get calendarioDetalle => 'See your season and simulate games';
  @override
  String get tuEquipo => 'Your team';
  @override
  String get tuEquipoDetalle => 'Roster and lineup';
  @override
  String get entrenador => 'Head coach';
  @override
  String get banquilloVacante => 'Your bench is vacant';
  @override
  String get clasificacion => 'Standings';
  @override
  String get clasificacionDetalle => 'Teams and statistical leaders';
  @override
  String get mercado => 'Market';
  @override
  String get traspasos => 'Trades';
  @override
  String get traspasosDetalle => 'Negotiate deals with the rest of the league';
  @override
  String get ofertasRecibidas => 'Offers received';
  @override
  String get agenciaLibre => 'Free agency';
  @override
  String get agenciaLibreDetalle => 'Unsigned players and cap space';
  @override
  String get competicion => 'Competition';
  @override
  String get nbaCup => 'League Cup';
  @override
  String get allStar => 'All-Star';
  @override
  String get allStarDetalle => 'Voting, the All-Star Game and its MVP';
  @override
  String get resumenTemporada => 'Season summary';
  @override
  String get resumenTemporadaDetalle => 'Record, every game and averages';
  @override
  String get playoffs => 'Playoffs';
  @override
  String get premios => 'Awards';
  @override
  String get legado => 'Legacy';

  @override
  String get record => 'Record';
  @override
  String get masaSalarial => 'Payroll';
  @override
  String get temporada => 'Season';

  @override
  String get sinEntrenador => 'No head coach';
  @override
  String get sinEntrenadorDetalle =>
      'Your team is playing without a coach. Sign one from the list below.';
  @override
  String get despedir => 'Fire';
  @override
  String get contratar => 'Hire';
  @override
  String get negociar => 'Negotiate';
  @override
  String get ofrecer => 'Offer';
  @override
  String get sueldo => 'Salary';
  @override
  String get duracion => 'Length';
  @override
  String get ataque => 'Offence';
  @override
  String get defensa => 'Defence';
  @override
  String get desarrollo => 'Development';
  @override
  String get habilidadesDelEntrenador => 'Coach skills';
  @override
  String get modoEntrenadorOpcion => 'Coach Mode';
  @override
  String get nombreEntrenadorUsuario => 'Coach name';
  @override
  String get puntosEntrenadorDisponibles => 'Available points';
  @override
  String get puntosEntrenadorLibres => 'Free points';
  @override
  String get grupoGestion => 'Management';
  @override
  String get grupoDesarrollo => 'Development';
  @override
  String get grupoAtaque => 'Offense';
  @override
  String get grupoTactica => 'Tactics';
  @override
  String get inicioEntrenadorLibre => 'Free career';
  @override
  String get inicioEntrenadorLibreDetalle => 'Choose any team.';
  @override
  String get inicioEntrenadorRealista => 'Realistic';
  @override
  String get inicioEntrenadorRealistaDetalle => 'Start with one of the four weakest teams.';
  @override
  String get inicioEntrenadorRetos => 'Challenges';
  @override
  String get inicioEntrenadorRetosDetalle => 'Rebuild one of three teams with a target and deadline.';
  @override
  String get inicioEntrenadorEmergencia => 'Emergency';
  @override
  String get inicioEntrenadorEmergenciaDetalle => 'Wait for a franchise to need a coach during the season.';
  @override
  String get objetivoVictoriasEntrenador => 'Win target';
  @override
  String get plazoEntrenador => 'Seasons';
  @override
  String get busquedaEntrenador => 'Looking for a job';
  @override
  String get avanzarSemanaEntrenador => 'Advance one week';
  @override
  String get sinVacantesEntrenador => 'No vacancies yet';
  @override
  String get perfilEntrenadorUsuario => 'My profile';
  @override
  String get ofertasVeranoEntrenador => 'Summer offers';
  @override
  String get continuidadEntrenador => 'Stay with your team';
  @override
  String get buscarOtroBanquillo => 'Look for another job';
  @override
  String get prestigioEntrenador => 'Prestige';
  @override
  String get confianzaDirectivaEntrenador => 'Board confidence';
  @override
  String get avisoUltimatumTecnico => "The board demands better results. You will have time to respond.";
  @override
  String get avisoDespidoTecnico => "The board has ended your contract. You can look for another job.";
  @override
  String get bandejaTecnico => "Inbox";
  @override
  String get vestuarioTecnico => "Locker room";
  @override
  String get satisfaccionTecnico => "Satisfaction";
  @override
  String get relacionTecnico => "Relationship with you";
  @override
  String get mensajesVaciosTecnico => "No messages.";
  @override
  String get marcarLeidoTecnico => "Mark as read";
  @override
  String get respuestaGuardadaTecnico => "Response saved";
  @override
  String get mensajeArchivoTecnico => "Archived message";
  @override
  String get mensajeNuevoTecnico => "New message";
  @override
  String get bienvenidaTecnico => "The board welcomes you to the project.";
  @override
  String get cierreTraspasosTecnico => "The trade deadline is approaching. Should we look for reinforcements?";
  @override
  String get cierreAgenciaTecnico => "Free agency is about to close. Should we look for reinforcements?";
  @override
  String get pedirRefuerzoTecnico => "Request reinforcements";
  @override
  String get mantenerPlantillaTecnico => "Keep the roster";
  @override
  String get quejaMinutosTecnico => "Feels their role in the rotation is too small.";
  @override
  String get peleaTecnico => "Tension over roles and results has led to an argument in the locker room.";
  @override
  String get criticaTecnico => "Questions the team approach after poor results.";
  @override
  String get prensaTecnico => "The press asks about the team’s winning run.";
  @override
  String get revisarMinutosTecnico => "Listen and review minutes (+ relationship)";
  @override
  String get mantenerRolTecnico => "Keep the role (relationship may worsen)";
  @override
  String get mediarTecnico => "Mediate between both (+ relationship)";
  @override
  String get apoyarPrimeroTecnico => "Back the first player (the other may be upset)";
  @override
  String get escucharCriticaTecnico => "Listen and consider adjustments (+ relationship)";
  @override
  String get defenderSistemaTecnico => "Defend the system (risk of discontent)";
  @override
  String get repartirMeritoTecnico => "Credit the team (+ trust)";
  @override
  String get asumirMeritoTecnico => "Highlight your own work (trust risk)";
  @override
  String get abrirBandejaTecnico => "Open inbox";
  @override
  String get avisoMercadoTecnico => "The board wants your input before the market closes.";
  @override
  String get avisoVestuarioTecnico => "There is a locker room situation to address.";
  @override
  String get pausarMercadoTecnico => "Notify before market deadlines";
  @override
  String get pausarGravesTecnico => "Notify about serious conflicts";
  @override
  String get directorDeportivoTecnico => "Front office";
  @override
  String get peticionesTecnico => "Requests";
  @override
  String get solicitudFichajeTecnico => "Request a player";
  @override
  String get solicitudPuestoTecnico => "Reinforce a position";
  @override
  String get solicitudSalidaTecnico => "Suggest a departure";
  @override
  String get solicitudRenovarTecnico => "Request renewal";
  @override
  String get solicitudImprescindibleTecnico => "Mark as essential";
  @override
  String get solicitudDraftTecnico => "Draft priority";
  @override
  String get buscarJugadorTecnico => "Search players";
  @override
  String get enviarPeticionTecnico => "Send request";
  @override
  String get confirmarPeticionTecnico => "The front office will review your request and may complete a deal if viable.";
  @override
  String get peticionRealizadaTecnico => "Deal completed";
  @override
  String get peticionPrioridadTecnico => "Priority accepted";
  @override
  String get peticionPresupuestoTecnico => "Insufficient budget";
  @override
  String get peticionAcuerdoTecnico => "No viable deal";
  @override
  String get peticionNoPrioridadTecnico => "Not a front-office priority";
  @override
  String get peticionMercadoCerradoTecnico => "The market is closed";
  @override
  String get peticionPlantillaTecnico => "The roster is full";
  @override
  String get peticionJugadorTecnico => "Player unavailable for this deal";
  @override
  String get peticionProtegidoTecnico => "The front office agreed to retain the player";
  @override
  String get peticionPendienteTecnico => "Awaiting response";
  @override
  String get sinPeticionesTecnico => "No requests yet.";
  @override
  String get peticionNoAprobadaTecnico => "The front office has declined your request.";
  @override
  String get entrenamientosTecnico => "Training";
  @override
  String get planGeneralTecnico => "Team plan";
  @override
  String get trabajoIndividualTecnico => "Individual work";
  @override
  String get focoEquilibradoTecnico => "Balanced";
  @override
  String get focoAtaqueTecnico => "Offense";
  @override
  String get focoDefensaTecnico => "Defense";
  @override
  String get focoTiroTecnico => "Shooting";
  @override
  String get focoJuvenilTecnico => "Youth development";
  @override
  String get focoRecuperacionTecnico => "Recovery";
  @override
  String get sinIndividualTecnico => "No individual work";
  @override
  String get progresoEntrenoTecnico => "Training progress";
  @override
  String get mejorasEntrenoTecnico => "Attribute points gained this season";
  @override
  String get entrenoLimiteTecnico => "Up to three individual assignments. Improvements are gradual.";
  @override
  String get entrenoDescRecuperacionTecnico => "Recovery improves readiness but grants no attribute points.";
  @override
  String get autonomiaEntrenadorDetalle => "Suggest lineups and minutes. The coach decides the final rotation, style and roles.";
  @override
  String get sugerirRotacionEntrenador => "Suggest rotation";
  @override
  String get sugerenciaAceptadaEntrenador => "The coach accepts your lineup and minutes suggestion.";
  @override
  String get sugerenciaAjustadaEntrenador => "The coach has adjusted your suggestion to the team’s needs. Check the rotation to see the decision.";
  @override
  String get rolesDecididosEntrenador => "Roles decided by the coach";
  @override
  String get diferenciaObjetivoEntrenador => 'Difference from target';
  @override
  String get negociarObjetivoEntrenador => 'Negotiate target';
  @override
  String get margenObjetivoEntrenador => 'Extra salary cap room';
  @override
  String get objetivoPropuestoEntrenador => 'Proposed target';
  @override
  String get afinidadHistorica => 'Historical fit';
  @override
  String get filosofiaHistorica => 'Historical philosophy';
  @override
  String get filosofiaFlexible => 'Flexible';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => 'Front office influence',
        HabilidadEntrenador.liderazgo => 'Leadership',
        HabilidadEntrenador.preparacionFisica => 'Physical preparation',
        HabilidadEntrenador.desarrolloJuvenil => 'Youth development',
        HabilidadEntrenador.tecnicaIndividual => 'Shooting and individual skills',
        HabilidadEntrenador.entrenamientoDefensivo => 'Defensive training',
        HabilidadEntrenador.tiroExterior => 'Outside shooting',
        HabilidadEntrenador.juegoInterior => 'Inside game',
        HabilidadEntrenador.juegoColectivo => 'Team offense',
        HabilidadEntrenador.defensaExterior => 'Perimeter defense',
        HabilidadEntrenador.defensaInterior => 'Interior defense',
        HabilidadEntrenador.controlDelRitmo => 'Pace control',
      };
  @override
  String get equilibrado => 'Balanced';
  @override
  String get especialistaAtaque => 'Offensive specialist';
  @override
  String get especialistaDefensa => 'Defensive specialist';
  @override
  String get formadorDeJovenes => 'Player developer';
  @override
  String get loQuePuedesOfrecer => 'What you can offer';
  @override
  String get topeDeLaFranquicia => 'Franchise cap';
  @override
  String get finiquitos => 'Buyouts of fired coaches';
  @override
  String get aceptariaLaOferta => 'He would accept this offer.';
  @override
  String get todaviaNo =>
      'Not yet. More money or more years might change his mind.';
  @override
  String get noVaAAceptar =>
      'He will not accept: your project is too far off and money will not fix it.';

  @override
  String anios(int n) => n == 1 ? '1 season' : '$n seasons';
  @override
  String alAnio(String importe) => '$importe per year';

  @override
  String get pestanaEquipos => 'Teams';
  @override
  String get pestanaJugadores => 'Players';
  @override
  String get conferenciaEste => 'East';
  @override
  String get conferenciaOeste => 'West';
  @override
  String get fronteraPlayIn => 'Play-In';
  @override
  String get fronteraFueraDePlayoffs => 'Out of playoffs';
  @override
  String get ordenPuntos => 'Points';
  @override
  String get ordenAsistencias => 'Assists';
  @override
  String get ordenRebotes => 'Rebounds';
  @override
  String get sinPartidosJugados => 'No games have been played yet';
  @override
  String edadJugador(int n) => '$n years old';
  @override
  String mediaJugador(int n) => 'Overall $n';
  @override
  String get estaTemporada => 'This season';
  @override
  String get todaviaNoHaJugado => "Hasn't played yet";
  @override
  String get contrato => 'Contract';
  @override
  String get intentarTraspasar => 'Try to trade';
  @override
  String traspasoCerradoCon(String equipo) => 'Trade completed with $equipo.';
  @override
  String get fechaLimiteTraspasosPasada =>
      'The trade deadline has already passed: no more deals can be closed this season.';

  @override
  String get tituloConferenciaEste => 'EASTERN CONFERENCE';
  @override
  String get tituloConferenciaOeste => 'WESTERN CONFERENCE';

  @override
  String comoFicharA(String nombre) => 'How to sign $nombre?';
  @override
  String get sinConQueConvencerles =>
      "You don't have anything convincing to offer right now: neither your roster nor your picks are enough without leaving you short.";

  @override
  String get campeonesDeLaNba => 'League Champions';
  @override
  String get campeonesDeLaCup => 'League Cup Champions';
  @override
  String get exclamacionCampeones => 'CHAMPIONS!';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre takes the title.';
  @override
  String get enhorabuenaAnillo =>
      "Congratulations! You've done it: the ring is yours. Next season you'll have to defend it.";
  @override
  String get enhorabuenaCup =>
      "Congratulations! You've won the League Cup. The ring is a different story: the season goes on.";
  @override
  String get aCelebrarlo => 'Time to celebrate!';
  @override
  String mvpDeLasFinales(String nombre) => 'Finals MVP · $nombre';
  @override
  String partidosDeSerie(int n) => n == 1 ? 'in 1 game' : 'in $n games';
  @override
  String get verEstadisticas => 'View stats';
  @override
  String get confirmarSimularTitulo => 'Simulate up to this day?';
  @override
  String get seJugaraProximoPartido => 'Your next game will be played.';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      'All $partidos games you have left until $mes/$dia will be played at once.';
  @override
  String get simular => 'Simulate';
  @override
  String finalCupVs(String enfrentamiento) => 'League Cup Final — $enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => 'Free agency ends';
  @override
  String get tituloEventoFechaLimiteTraspasos => 'Trade deadline';
  @override
  String get tituloEventoAllStar => 'All-Star Weekend';
  @override
  String get descEventoFinAgenciaLibre =>
      'From here on, free agents can no longer be signed.';
  @override
  String get descEventoFechaLimiteTraspasos =>
      'Last day to make trades this season.';
  @override
  String get descEventoAllStar =>
      "You don't have a game this weekend. Take the chance to check the Standings.";
  @override
  List<String> get nombresMeses => [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  @override
  List<String> get diasSemanaAbrev => ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  @override
  String get simularUnPartido => 'Simulate 1 game';
  @override
  String get unaSemana => '1 week';
  @override
  String get simularUnaSemana => 'Simulate 1 week';
  @override
  String get unMes => '1 month';
  @override
  String get simularUnMes => 'Simulate 1 month';
  @override
  String get simularTemporadaEntera => 'Whole season';
  @override
  String get verBracketCompleto => 'View full bracket';
  @override
  String get empezarSiguienteTemporada => 'Start next season';
  @override
  String get simularPartidoDePlayoffs => 'Simulate playoff game';
  @override
  String get noClasificasteAPlayoffs =>
      "You didn't make the playoffs this season.";
  @override
  String get simularRestoDePlayoffs =>
      'Simulate the rest of the playoffs';
  @override
  String get eliminadoDeLosPlayoffs =>
      'You have been knocked out. You can simulate what is left and see who wins the ring.';
  @override
  String get laLigaSeMueve =>
      'The league is on the move…';
  @override
  String get dineroDisponible =>
      'Money available';
  @override
  String elTopeSalarialEs(String tope) =>
      'The salary cap is $tope.';
  @override
  String get serieDecididaFaltaResto =>
      'Your series is decided — the rest of the bracket needs to play out to know your next opponent.';
  @override
  String get simularRestoDeRonda => 'Simulate rest of the round';

  @override
  String ofertaTitulo(int n) =>
      n == 1 ? "You've got an offer" : 'You have offers';
  @override
  String ofertaMensaje(int n) => n == 1
      ? 'A team has asked about one of your players and put a proposal on the table.'
      : '$n teams have asked about your players.';
  @override
  String get masTarde => 'Later';
  @override
  String verOfertaBoton(int n) => n == 1 ? 'View offer' : 'View offers';
  @override
  String get preguntaSeguirSimulando =>
      "You've reached this deadline of the season. Keep simulating, or stop to make moves?";
  @override
  String get irAAgenciaLibre => 'Go to Free Agency';
  @override
  String get irATraspasos => 'Go to Trades';
  @override
  String get seguirSimulando => 'Keep simulating';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      'The All-Star Game has been played. ${esteGana ? "The East" : "The West"} takes it $local-$visitante.${mvp == null ? "" : "\n\nGame MVP: $mvp."}';
  @override
  String get verFinDeSemana => 'View the weekend';
  @override
  String finalCupProgramada(String fecha) =>
      "You're through to the League Cup Final! You play it on $fecha: simulate up to that day.";
  @override
  String fechaCorta(int dia, int mes) => '${nombresMeses[mes - 1]} $dia';

  @override
  String get sinPartidosTitulo => 'No games';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n games · $g-$p';
  }

  @override
  String get lesionesActivasAhora => 'Currently active injuries';
  @override
  String get verLosPremios => 'View the awards';

  @override
  String get playoffsSeSiembranAlTerminar =>
      'The playoffs are seeded once your regular season (82 games) is over.';
  @override
  String get verCelebracion => 'View celebration';
  @override
  String get siguienteTemporadaBtn => 'Next season';
  @override
  String get resolverPlayIn => 'Resolve the Play-in';
  @override
  String get simularRondaCompleta => 'Simulate full round';
  @override
  String get bracketTitulo => 'Bracket';
  @override
  String get primeraRondaEsperaPlayIn =>
      "The first round doesn't start until the Play-in decides who gets the 7 and 8 seeds.";
  @override
  String get playInGanadorEntra7 => 'Winner enters as 7';
  @override
  String get playInPerdedorEliminado => 'Loser is eliminated';
  @override
  String get playInGanadorEntra8 => 'Winner enters as 8';
  @override
  String get conferenciaOesteTitulo => 'Western Conference';
  @override
  String get conferenciaEsteTitulo => 'Eastern Conference';
  @override
  String get sinPlayIn => 'No play-in';
  @override
  String get jugarBtn => 'Play';
  @override
  String get porJugar => 'To be played';
  @override
  String get rondaPrimeraRonda => 'First round';
  @override
  String get rondaSemifinalConferencia => 'Conference semifinal';
  @override
  String get rondaFinalConferencia => 'Conference final';
  @override
  String get rondaFinalNba => 'The Finals';
  @override
  List<String> get nombresDeRondaBracket => [
    'First\nround',
    'Semifinals',
    'West\nFinal',
    'THE\nFINALS',
    'East\nFinal',
    'Semifinals',
    'First\nround',
  ];
  @override
  String get esperandoAlPlayIn => 'Waiting on Play-in';
  @override
  String get porDefinir => 'TBD';

  @override
  String despedirConfirmacion(String nombre) => 'Fire $nombre?';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      "He has $anios ${anios == 1 ? 'season' : 'seasons'} left on his contract and you have to pay them anyway: $importe you WON'T be able to spend on his replacement until then.";
  @override
  String get despedirSinContrato =>
      "He'll become a free agent and can sign with any team. Until you hire someone else, your team will play without a coach.";
  @override
  String get ficharPorElMinimoBtn => 'Sign for the minimum';
  @override
  String get noHayEntrenadorSinEquipo => 'There are no coaches without a team';
  @override
  String get dirigiendoAOtroEquipo => 'Coaching another team';
  @override
  String get sePuedeOfertarPeroTrabajo =>
      'You can make them an offer, but they have a job: it takes a lot more to convince them, and the team you poach them from will look for a replacement right away.';
  @override
  String get avisoObligatorioTexto =>
      "You can't play without a coach. Sign someone to continue: if no one convinces you or the budget doesn't allow it, you can always sign one for the minimum.";
  @override
  String mediaDeTuEquipoEs(int n) =>
      "Your team's average is $n. The better a coach is, the better a project he demands — and money only covers part of the difference.";
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      'Wants $importe a year and $anios seasons.';
  @override
  String noLlegaMasaSalarial(String importe) =>
      "You don't have enough cap space: you can only offer $importe.";
  @override
  String get tuEntrenadorLabel => 'Your coach';
  @override
  String get masaSalarialConBanquillo => 'Payroll (including bench)';
  @override
  String get porEncimaDelTopeSoloMinimo =>
      "You're over the cap: you can only sign for the minimum salary.";
  @override
  String get sueldoEntrenadorCuentaEnMasa =>
      "The coach's salary counts toward your payroll: what you spend here you don't have for players.";
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio · $duracion contract';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      'This season: $victorias-$derrotas';
  @override
  String temporadasDirigiendo(int n) => '$n seasons coaching';
  @override
  String anillos(int n) => n == 1 ? '1 ring' : '$n rings';
  @override
  String entrenadorDelAnio(int n) =>
      n == 1 ? '1-time Coach of the Year' : '$n-time Coach of the Year';
  @override
  String dirigeAEquipo(String apodo) => 'Coaches $apodo';
  @override
  String pideImportePorAnios(String importe, int anios) =>
      'Wants $importe × $anios ${anios == 1 ? "year" : "years"}';
  @override
  String get noCabeEnPresupuesto => "Doesn't fit your coaching budget";
  @override
  String get proyectoLeQuedaLejos =>
      'Your project is too far from what he wants';
  @override
  String get asuPrecioNo =>
      "At his asking price he'd say no; with more money, maybe";
  @override
  String get volver => 'Back';
  @override
  String get elegirEsteEquipo => 'Choose this team';

  @override
  String mediaDelEquipo(int n) => 'Team average: $n';
  @override
  String get torneoDeMitadDeTemporada => 'Midseason tournament';
  @override
  String get campeonNba => 'League Champion';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) =>
      esTitular ? '$nombrePosicion starter' : '$nombrePosicion backup';
  @override
  String get tituloTitular => 'Starter';
  @override
  String get tituloSuplente => 'Backup';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': 'Point Guard (PG)',
    'SG': 'Shooting Guard (SG)',
    'SF': 'Small Forward (SF)',
    'PF': 'Power Forward (PF)',
    'C': 'Center (C)',
  };
  @override
  String get minutosTitularLabel => 'Starter minutes: ';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      'Over $minutos min, fatigue: $porCiento% less effective';

  @override
  String get porEncimaDelLimiteDeLujo => 'Over the luxury limit';
  @override
  String fueraPorLesion(String nombres) => 'Out injured: $nombres';
  @override
  String get alinearAutomaticamenteBtn => 'Auto-lineup';
  @override
  String get pestanaAlineacion => 'Lineup';
  @override
  String get pestanaEstadisticas => 'Stats';
  @override
  String get tusPicksDeDraft => 'Your draft picks';
  @override
  String get empezarTemporadaBtn => 'Start season';
  @override
  String get guardarRotacionBtn => 'Save lineup';
  @override
  String get elegirJugadorPlaceholder => '— pick a player —';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo ($partidos games) — back on $fecha — the backup will play meanwhile';
  @override
  String get fueraDeSusDosPosiciones =>
      'Out of both his positions (will perform a bit worse)';
  @override
  String get sinPartidosJugadosTemporada => "Hasn't played this season";
  @override
  String get estrellaAtaqueLabel => 'Offensive star';
  @override
  String get estrellaDefensaLabel => 'Defensive star';
  @override
  String get sextoHombreLabel => 'Sixth man';
  @override
  String get ningunaOpcion => 'None';
  @override
  String get faltaAlineacionAviso =>
      "Finish the lineup: every slot needs a starter and a backup.";
  @override
  String get faltanRolesAviso =>
      "You still have to pick your offensive star, defensive star and sixth man.";
  @override
  String get sinPicksPropios =>
      "You have no picks of your own left: you've traded them all away.";
  @override
  String get traspasadoATiPorOtroEquipo => 'Traded to you by another team';
  @override
  String get quintetoInicial => 'Starting five';
  @override
  String get rotacionCompleta => 'Full rotation';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre ($posicion, overall $media)';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      'currently $descripcionHueco — they will swap';
  @override
  String get tituloTusPicksDeDraft => 'Your draft picks';

  @override
  String lesionSimple(String motivo, String fecha) => '$motivo, back on $fecha';

  @override
  String get rechazar => 'Decline';
  @override
  String get proponer => 'Propose';
  @override
  String get tituloAgenciaLibre => 'Free agency';
  @override
  String get verTuPlantilla => 'View your roster';
  @override
  String get agenciaLibreCerrada =>
      'Free agency has closed for this season: the deadline has passed. You can keep browsing the market, but you cannot sign anyone until next year.';
  @override
  String get completarConContratosMinimos => 'Fill out with minimum contracts';
  @override
  String get plantillaCompletada => 'Roster filled out.';
  @override
  String fichadosPorElMinimo(int n) => 'Signed $n players to minimum deals.';
  @override
  String get quePuedaPagar => 'Affordable';
  @override
  String get noQuedaNadieEnMercado => 'Nobody left on the market.';
  @override
  String get nadieEncajaConFiltro =>
      'Nobody on the market matches what you asked for. Try removing a filter.';
  @override
  String contadorAgentesLibres(int n) => '$n free agents';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '$visibles of $total free agents (filters applied)';
  @override
  String get empezarLaTemporadaBtn => 'Start the season';
  @override
  String get completaLaPlantillaParaContinuar =>
      'Fill out the roster to continue';
  @override
  String plantillaAlCompletoConN(int n) => 'Full roster: $n players.';
  @override
  String plantillaDeMax(int n, int max) => 'Roster: $n of $max players.';
  @override
  String faltanFichajesParaMinimo(int n) =>
      '$n more signings needed to reach the minimum.';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      'The other 29 teams play with $max. You can start with $n, but you\'re $atras behind.';
  @override
  String sinRecambioEn(String lista) => 'No backup at: $lista.';
  @override
  String get yaNoNegocia => 'No longer negotiating';
  @override
  String negociarConN(int n) => 'Negotiate ($n)';
  @override
  String ofertaA(String nombre) => 'Offer to $nombre';
  @override
  String pideAlAnio(String cantidad) => 'Asking $cantidad a year';
  @override
  String sueldoLabel(String cantidad) => 'Salary: $cantidad';
  @override
  String get insultoOferta => 'He\'ll take it as an insult.';
  @override
  String get ofertaImprobable =>
      'Very unlikely he accepts this: the salary, the years, or both fall short.';
  @override
  String get ofertaSePuedePensar =>
      'He might think it over; he\'s not fully convinced.';
  @override
  String get ofertaProbableAceptar => 'He\'ll likely accept.';
  @override
  String get ofertaSeguraAceptar => 'Almost certain to say yes.';
  @override
  String get aniosLabelDosPuntos => 'Years: ';
  @override
  String get tituloRenovaciones => 'Re-signings';
  @override
  String get ningunContratoSeAcaba =>
      'No contracts are expiring: your roster stays locked in for another year.';
  @override
  String continuarConNAgenciaLibre(int n) =>
      'Continue ($n heading to free agency)';
  @override
  String get seAcaboLaNegociacion => 'Negotiation\nis over';
  @override
  String ofrecerConN(int n) => 'Offer ($n)';
  @override
  String get cerramosElTraspaso => 'Close the trade?';
  @override
  String get tituloOfertasRecibidasScreen => 'Offers received';
  @override
  String get nadieTePideNadaAhora =>
      'Nobody has offered you anything right now. Keep simming: offers arrive during the season.';
  @override
  String get ofertaAnterior => 'Previous offer';
  @override
  String get ofertaSiguiente => 'Next offer';
  @override
  String ofertaNDeM(int n, int m) => 'Offer $n of $m';
  @override
  String aniosDeContrato(int n) => n == 1 ? '1 year' : '$n years';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios · $millones a year';
  @override
  String get tePiden => 'They want';
  @override
  String get teOfrecen => 'They offer';
  @override
  String get contraofertar => 'Counteroffer';
  @override
  String get mejorNo => 'Better not';
  @override
  String get traspasoCerradoSimple => 'Trade completed.';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones =>
      'The trade deadline has passed: no more deals can be closed this season.';
  @override
  String quienSeLlevaA(String nombre) => 'Who would take $nombre?';
  @override
  String quienSeLlevaPaquete(int n) => 'Who would take this $n-piece package?';
  @override
  String get ningunEquipoTeDariaNada =>
      'No team would give you anything worthwhile in return.';
  @override
  String get noTienesConQueConvencer =>
      'You have nothing to convince them with: neither your roster nor your picks get there without gutting you.';
  @override
  String get tituloTraspasos => 'Trades';
  @override
  String get fechaLimiteTraspasosBanner =>
      'The trade deadline has already passed this season: you can keep browsing the market, but can\'t close anything until next year.';
  @override
  String get noCuadraMeteATercero => 'Doesn\'t add up? Bring in a third team';
  @override
  String get cerrarTraspasoBtn => 'Close trade';
  @override
  String get tuEquipoLabel => 'Your team';
  @override
  String get tercerEquipoLabel => 'Third team';
  @override
  String get rivalLabel => 'Opponent';
  @override
  String get buscarQuienCompraria => 'Find who would buy him';
  @override
  String get buscarQueDarPorEl => 'Find what it would cost to get him';
  @override
  String anadirDe(String equipo) => 'Add from $equipo';
  @override
  String get eleccionesDeDraft => 'Draft picks';
  @override
  String get yaHasPuestoTodo =>
      'You\'ve already put everything this team had on the table.';
  @override
  String get sacarDeLaOperacion => 'Remove from the deal';
  @override
  String get noCuadraMeteATerceroLarga =>
      'Doesn\'t add up?\nBring in a third team';
  @override
  String get anadirEquipoBtn => 'Add team';
  @override
  String get tocaParaElegirJugadoresOPicks => 'Tap to pick\nplayers or picks';

  @override
  String get mercadoCerradoNoSeBuscan =>
      'The market is closed: the trade deadline has passed. You can\'t search for deals until next year.';
  @override
  String get tituloLegado => 'Legacy';
  @override
  String get explicacionPuntuacionCarreraTooltip =>
      'What the career score means';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => 'Retired jerseys';
  @override
  String get pestanaLideresHistoricos => 'All-time leaders';
  @override
  String get camisetaRetiradaSingular => 'Retired jersey';
  @override
  String get unDorsalQueNoVolvera => 'A number that will never be worn again';
  @override
  String get dorsalesQueNoVolveran => 'Numbers that will never be worn again';
  @override
  String get tituloPartidosDeLaSerie => 'Series games';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => 'Game $n: $local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof => 'A new name joins the Hall of Fame.';
  @override
  String nNombresNuevosHof(int n) => '$n new names join the Hall of Fame.';
  @override
  String entroEnAnio(int anio) => 'Inducted in $anio';
  @override
  String get queEsPuntuacionCarrera => 'What is the career score?';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      'Sums up a player\'s whole career, not a single isolated number:\n\n• Individual awards (MVP, Defensive Player of the Year, All-League teams, Rookie of the Year, Most Improved).\n• Championship rings and League Cup titles.\n• The peak level he reached.\n• The points, assists and rebounds he racked up, relative to how many seasons he played.\n\nAt least 6 seasons played and a threshold to clear are required: a solid starter with no awards isn\'t enough — he has to have truly mattered.';
  @override
  String get entendido => 'Got it';
  @override
  String noSePudoCargarHof(String error) =>
      'The Hall of Fame couldn\'t be loaded.\n$error';
  @override
  String get todaviaNadieEnHof =>
      'Nobody\'s in the Hall of Fame yet. Only retired players with a truly great career get in: awards, rings and many years at a high level.';
  @override
  String get nuevoChip => 'NEW';

  @override
  String get enActivoLeyenda => 'Active: can still climb the ranking';
  @override
  String get todaviaNoHayEstadisticas => 'No stats to show yet.';
  @override
  String noSePudieronCargarCamisetas(String error) =>
      'The retired jerseys couldn\'t be loaded.\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga =>
      'No jersey has been retired in the league yet. When a legend retires you\'ll be able to honor them.';
  @override
  String get franquiciaLabel => 'Franchise';
  @override
  String get todaLaLigaOpcion => 'Whole league';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) =>
      '$equipo hasn\'t retired any jersey yet.';
  @override
  String get tuEquipoBadge => 'YOUR TEAM';
  @override
  String get retiradaRealDeLaFranquicia => 'Real franchise retirement';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      'Retired in $etiquetaTemporada';
  @override
  String nPartidos(int n) => n == 1 ? '1 game' : '$n games';
  @override
  String get enElVestuario => 'In the locker room';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => 'Defensive Player of the Year';
  @override
  String get premioRookieDelAno => 'Rookie of the Year';
  @override
  String get premioMasMejorado => 'Most Improved Player';
  @override
  String get premioPrimerQuinteto => 'All-League First Team';
  @override
  String get premioSegundoQuinteto => 'All-League Second Team';
  @override
  String get risingStars => 'Rising Stars';
  @override
  String premioMvpAllStar(String allStar) => '$allStar MVP';
  @override
  String premioMvpRisingStars(String risingStars) => '$risingStars MVP';
  @override
  String get tituloPremiosDeLaTemporada => 'Season awards';
  @override
  String noSePudieronCargarPremios(String error) =>
      'The awards couldn\'t be loaded.\n$error';
  @override
  String get verCalendarioBtn => 'View calendar';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '$pts pts, $ast ast, $reb reb';

  @override
  String temporadaN(int n) => 'Season $n';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      'Season $n begins ($anioInicio-$anioFin)';
  @override
  String get plantillaHaCambiadoAviso =>
      'Your roster has changed: review it before the first game — an automatic lineup has been set for you.';
  @override
  String get tusEleccionesDelDraft => 'Your draft picks';
  @override
  String get seRetiranDeTuEquipo => 'Retiring from your team';
  @override
  String cuelgaLasBotasCon(int edad, int media) =>
      'Hangs it up at $edad, overall $media';
  @override
  String get hanDadoUnPasoAdelante => 'Took a step forward';
  @override
  String get empiezanABajar => 'Starting to decline';
  @override
  String get topDelDraft => 'Draft standouts';
  @override
  String get movimientosEnLaLiga => 'League moves';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA gets $jugadorB ($posicionB)';
  @override
  String get tambienSeRetiran => 'Also retiring';
  @override
  String yNMas(int n) => 'and $n more';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion · overall $media · ';

  @override
  String camisetaDeXRetirada(String nombre) => '$nombre\'s jersey retired.';
  @override
  String get tituloSeRetiran => 'Retiring';
  @override
  String get estaTemporadaNoSeRetiraNadie => 'Nobody is retiring this season.';
  @override
  String get restoDeLaLiga => 'Rest of the league';
  @override
  String get suCamisetaYaRetiradaSola =>
      ' · their jersey was already retired on its own (real legend)';
  @override
  String get camisetaRetiradaSufijo => ' · jersey retired';

  @override
  String get tituloResultadoPartido => 'Game result';
  @override
  String get columnaTotal => 'Total';
  @override
  String get columnaJugador => 'Player';
  @override
  String get columnaMin => 'Min';
  @override
  String get columnaPts => 'Pts';
  @override
  String get columnaAst => 'Ast';
  @override
  String get columnaReb => 'Reb';
  @override
  String get prefijoCuarto => 'Q';
  @override
  String get prefijoProrroga => 'OT';

  @override
  String get ordenPotencial => 'Potential';
  @override
  String get ordenMediaDesc => 'Overall ↓';
  @override
  String get ordenMediaAsc => 'Overall ↑';
  @override
  String get tituloDraft => 'Draft';
  @override
  String get eligiendoElRestoDeEquipos =>
      'The rest of the teams are picking...';
  @override
  String get queElijaLaCpuPorMi => 'Let the CPU pick for me';
  @override
  String get draftCompletado => 'Draft complete';
  @override
  String eleccionNumero(int n) => 'Pick number $n';
  @override
  String get teTocaElegir => 'Your turn to pick!';
  @override
  String get ordenarPorLabel => 'Sort by: ';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      'The $nbaCup quarterfinals are seeded as soon as the group stage finishes across the whole league.';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      'The Final is played from the calendar: if you\'re a finalist, it\'s marked as just another day of your season.';
  @override
  String get cuartosDeFinalLabel => 'Quarterfinals';
  @override
  String get semifinalLabel => 'Semifinal';
  @override
  String finalDeLaCopaLabel(String nbaCup) => '$nbaCup Final';
  @override
  String get cuartosRondaLabel => 'Quarters';
  @override
  String get finalRondaLabel => 'Final';
  @override
  String get pendienteLabel => 'Pending';

  @override
  String get tituloResumenDeLaTemporada => 'Season summary';
  @override
  String noSePudoCargarResumen(String error) =>
      'The summary couldn\'t be loaded.\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => 'Season $etiqueta';
  @override
  String get pestanaBalance => 'Overview';
  @override
  String puestoEnConferencia(String conferencia) =>
      'Position in the $conferencia';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '#$puesto in the league';
  @override
  String get puntosPorPartidoLabel => 'Points per game';
  @override
  String encajadosLabel(String valor) => 'allowed $valor';
  @override
  String get diferenciaLabel => 'Point differential';
  @override
  String get porPartidoLabel => 'per game';
  @override
  String get mejorRachaLabel => 'Best streak';
  @override
  String get victoriasSeguidasLabel => 'wins in a row';
  @override
  String get peorRachaLabel => 'Worst streak';
  @override
  String get derrotasSeguidasLabel => 'losses in a row';
  @override
  String get mejorVictoriaLabel => 'Best win';
  @override
  String get peorDerrotaLabel => 'Worst loss';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos games · $pct% wins';
  @override
  String get todaviaNoHayClasificacion => 'No standings yet.';
  @override
  String get columnaPJ => 'GP';
  @override
  String posicionMedia(String posicion, int media) =>
      '$posicion · overall $media';

  @override
  String get allStarSubtituloPendiente =>
      'Played during the February break. Sim forward to All-Star weekend to see it.';
  @override
  String get risingStarsSubtituloPendiente =>
      'The best rookies against second-year players, the same weekend.';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      'Voting opens once the ball starts rolling. As you play through the season you\'ll see who\'s earning a spot and by how many votes.';
  @override
  String get verEstadisticasBtn => 'View stats';
  @override
  String mvpConNombre(String nombre) => 'MVP · $nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) =>
      '$pts pts · $ast ast · $reb reb';
  @override
  String escrutadoPorcentaje(int pct) => '$pct% of the votes counted...';
  @override
  String get recuentoCerradoAviso =>
      'Count closed: these were the ones chosen.';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      'Voting open, with $pct% of the season played. Keep simming and the votes will shift.';
  @override
  String get votacionFinalLabel => 'Final vote';
  @override
  String get votacionDeAficionadosLabel => 'Fan vote';
  @override
  String conferenciaConNombre(String conferenciaLabel) =>
      '$conferenciaLabel Conference';
  @override
  String get titularesLabel => 'Starters';
  @override
  String get suplentesLabel => 'Reserves';
  @override
  String get seQuedanFueraLabel => 'Snubbed';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion · $valoracion rating';

  @override
  String get noLlegoACompletarNingunaTemporada =>
      'Never completed a full season with you.';
  @override
  String get tituloTrayectoria => 'Career path';
  @override
  String get tituloPalmares => 'Honors';
  @override
  String get noRetirarElDorsal => 'Don\'t retire the number';
  @override
  String get retirarSuCamiseta => 'Retire the jersey';
  @override
  String get mvpFinalesCorto => 'Finals MVP';
  @override
  String get mvpDeLasFinalesLabel => 'Finals MVP';
  @override
  String quintetosAllNba(int n) => '$n All-League teams';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n $etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => '$n $nbaCup${n == 1 ? '' : 's'}';
  @override
  String get premioCampeonDeLaNba => 'League Champion';
  @override
  String get premioTercerQuinteto => 'All-League Third Team';
  @override
  String get premioMaximoAnotador => 'Scoring champion';
  @override
  String get premioMasMejoradoCorto => 'Most Improved';
  @override
  String get sinTitulosNiPremiosCarreraNba =>
      'No titles or awards in his career.';
  @override
  String get sinTitulosNiPremiosIndividuales =>
      'No titles or individual awards.';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas seasons · $posicion · $partidos games';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      'Totals: $pts pts · $ast ast · $reb reb';
  @override
  String temporadasPreviasAviso(int n) =>
      '$n of them before you took over: there are no stats for those, the averages below are from your era.';
  @override
  String get antesDeTuPartidaTitulo => 'Before your save';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '$n ${n == 1 ? 'season' : 'seasons'} already played by the time you took over the team.';
  @override
  String get produccionDeReferenciaAviso =>
      'His baseline production when the save started. There are no game-by-game stats from those years.';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      'There are no career stats for $nombre: he\'s from an era before the game\'s data coverage. His place in history is there, the numbers aren\'t.';
  @override
  String get suCarreraEnLaNbaReal => 'His real career';
  @override
  String conEquipoEnLaNbaReal(String equipo) => 'With $equipo in real life';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas seasons · $partidos games';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde to $hasta · $partidos games';
  @override
  String rangoPartidos(String rango, int partidos) =>
      '$rango · $partidos games';
  @override
  String temporadaMinuscula(int n) => 'season $n';

  @override
  String get nadieTePropuestoNadaAhora =>
      'Nobody has proposed anything to you yet';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores =>
      'A team wants one of your players';
  @override
  String nEquiposHanPreguntado(int n) =>
      '$n teams have asked about your players';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) =>
      '$nbaCup bracket and results';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos =>
      'Unlocks once the group stage ends';
  @override
  String get premiosDeFinDeTemporadaSubtitulo => 'End-of-season awards';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular =>
      'Unlocks once the regular season ends';
  @override
  String get bracketDeEliminatorias => 'Playoff bracket';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame and $camisetas';
  @override
  String get salarialLabel => 'Payroll';

  @override
  String get sigueDondeLoDejaste => 'Pick up where you left off';
  @override
  String get empiezaTuCarrera => 'Start your career';
  @override
  String get enQueRanuraQuieresEmpezar => 'Which slot do you want to start in?';
  @override
  String get eligeLaPartidaQueQuieresCargar =>
      'Choose the save you want to load';
  @override
  String get nuevaPartidaBtn => 'New game';
  @override
  String get cargarPartidaBtn => 'Load game';
  @override
  String sobrescribirLaPartidaN(int n) => 'Overwrite save $n?';
  @override
  String get sePerderaEnteraAviso =>
      'That slot already has a career in progress and it will be lost entirely: rosters, calendar and honors. This can\'t be undone.';
  @override
  String get sobrescribirBtn => 'Overwrite';
  @override
  String get eligeTuEquipoTitulo => 'Choose your team';
  @override
  String borrarLaPartidaN(int n) => 'Delete save $n?';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      'The whole $nombre career will be lost: rosters, calendar, honors, legends and retired jerseys. This can\'t be undone.';
  @override
  String get borrarBtn => 'Delete';
  @override
  String get lasTresRanurasOcupadasAviso =>
      'All three slots are full: delete one to start fresh, or continue one you already have.';
  @override
  String get ranuraDeVersionCompleta => 'Full version slot';
  @override
  String partidaNumero(int n) => 'SAVE $n';
  @override
  String get borrarEstaPartidaTooltip => 'Delete this save';
  @override
  String get ranuraVaciaLabel => 'Empty slot';
  @override
  String get empezarBtn => 'Start';

  @override
  String get lesionLabel => 'Injury';
  @override
  String get recibesLabel => 'You receive';
  @override
  String get entregasLabel => 'You give up';
  @override
  String get traspasarBtn => 'Trade';
  @override
  String get potencialElite => 'Elite';
  @override
  String get potencialMuyAlto => 'Very high';
  @override
  String get potencialAlto => 'High';
  @override
  String get potencialMedio => 'Medium';
  @override
  String get potencialBajo => 'Low';
  @override
  String potencialTooltip(String etiqueta) => 'Potential: $etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => 'Back to main menu';
  @override
  String get volverAInicioTooltip => 'Exit to start screen';

  @override
  String get margenSalarialEvento => 'Cap space';

  @override
  String get tuFranquiciaSeccion => 'Your franchise';

  @override
  String get proximoPartidoTitulo => 'Next game';

  @override
  String get enCasaLabel => 'Home';

  @override
  String get fueraLabel => 'Away';

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => 'Sponsors';
  @override
  String get explicacionPatrocinadores =>
      'Each sponsorship has several offers: the longer the deal, the less it pays per year. Whatever you sign ties up that slot until it expires.';
  @override
  String get patrocinioEstadioLabel => 'Arena sponsor';
  @override
  String get patrocinioCamisetaLabel => 'Jersey sponsor';
  @override
  String get patrocinioBebidaLabel => 'Food & beverage sponsor';
  @override
  String get patrocinioOcioLabel => 'Community sponsor';
  @override
  String fundadoEnAnio(int anio) => 'Founded in $anio';
  @override
  String get alAnioSufijo => 'a year';
  @override
  String sinPatrocinioFirmado(int ofertas) =>
      ofertas == 1 ? 'Unsigned · 1 offer' : 'Unsigned · $ofertas offers';
  @override
  String margenPatrocinio(String importe) => '+$importe salary cap room';
  @override
  String get patrocinadoresBloqueados =>
      'Sponsors are part of the full version. Watch a video and all four are yours for this season.';
  @override
  String get verVideoPatrocinadores => 'WATCH VIDEO TO UNLOCK';
  @override
  String get videoSinTerminar =>
      "The video wasn't watched all the way through, so they stay locked. You can try again.";

  @override
  String get modoFranquiciaOpcion => 'Franchise Mode';
  @override
  String get modoCarreraOpcion => 'Player Mode';

  @override
  String get crearJugadorTitulo => 'Create your player';
  @override
  String get apellidoLabel => 'Last name';
  @override
  String get dorsalLabel => 'Number';
  @override
  String get posicionLabel => 'Position';
  @override
  String get nacionalidadLabel => 'Nationality';
  @override
  String get confirmarIdentidadBtn => 'Confirm identity';
  @override
  String get cadenciaLabel => 'How often do you decide?';
  @override
  String get cadenciaDescripcion =>
      'The career pauses this often to ask about events, team offers, '
      'and so on. The years in between play out on their own.';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => 'Every year',
        2 => 'Every 2 years',
        _ => 'Every 3 years',
      };

  @override
  String get ofertaJuvenilTitulo => 'Youth offer';
  @override
  String get ofertaJuvenilDescripcion =>
      'Youth organizations from your country want you in their project. Choose where your career begins.';
  @override
  String ficharPorBtn(String organizacion) => 'Sign with $organizacion';

  @override
  String get avanzarTemporadaBtn => 'Advance season';
  @override
  String get entrarAlDraftBtn => 'Enter the draft';

  @override
  String get edadLabel => 'Age';
  @override
  String get mediaLabel => 'Rating';
  @override
  String get potencialLabel => 'Potential';
  @override
  String get valorLabel => 'Value';
  @override
  String get vitrinaVaciaLabel => 'Empty trophy case';
  @override
  String get equipoActualLabel => 'Team';
  @override
  String get organizacionActualLabel => 'Organization';

  @override
  String get carreraRetiradaTitulo => 'Career over';
  @override
  String get entraEnHallDeLaFamaMensaje => 'You made the Hall of Fame!';
  @override
  String get noEntraEnHallDeLaFamaMensaje =>
      "You didn't make the Hall of Fame.";
  @override
  String seRetiraMensaje(int edad) => 'Retires at age $edad.';
  @override
  String cambioDeEquipoMensaje(String equipo) => 'New team: $equipo.';
  @override
  String get decisionDeEquipoTitulo => 'What do you do this season?';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => 'Stay with $equipo';

  @override
  String get comprarCompletaTitulo => 'Full version';
  @override
  String get comprarCompletaExplicacion =>
      'A single payment unlocks the whole game forever on this account: your three careers running side by side, simulating the whole season in one go, sponsors always open, and not a single ad.';
  @override
  String get comprarCompletaColumnaGratis => 'Free';
  @override
  String get comprarCompletaColumnaCompleta => 'Full';
  @override
  String get comprarCompletaFilaRanuras => 'Save slots';
  @override
  String get comprarCompletaFilaRanurasGratis => '1';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3';
  @override
  String get comprarCompletaFilaSimular => 'Simulate the whole season';
  @override
  String get comprarCompletaFilaSimularGratis => 'No';
  @override
  String get comprarCompletaFilaSimularCompleta => 'Yes';
  @override
  String get comprarCompletaFilaPatrocinadores => 'Sponsors';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis =>
      'One video per season';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta => 'Always unlocked';
  @override
  String get comprarCompletaFilaAnuncios => 'Ads';
  @override
  String get comprarCompletaFilaAnunciosGratis => 'On every new season';
  @override
  String get comprarCompletaFilaAnunciosCompleta => 'None';
  @override
  String get comprarBtn => 'Buy';
  @override
  String get restaurarCompraBtn => 'Restore purchase';
  @override
  String get restaurarSinCompraPreviaMensaje =>
      'No purchase was found on this account.';
  @override
  String get avisoVersionCompletaTitulo => 'This is part of the full version';
  @override
  String get verVersionCompletaBtn => 'See the full version';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      'This slot is part of the full version: buy it to run your three careers side by side.';
  @override
  String get premioMvpFinales => 'Finals MVP';
  @override
  String get riesgoSegura => 'Safe';
  @override
  String get riesgoArriesgada => 'Risky';
  @override
  String get riesgoMuyArriesgada => 'Very risky';
  @override
  String get situacionAspirante => 'Title contender';
  @override
  String get situacionPlayoffs => 'Playoff team';
  @override
  String get verLogroJugador => 'View achievement';
  @override
  String get rolPrevistoJugadorLabel => 'Expected role';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => 'Star',
    RolPrevistoJugador.titular => 'Starter',
    RolPrevistoJugador.rotacion => 'Rotation',
    RolPrevistoJugador.suplente => 'Bench',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '$minutos projected min/game';
  @override
  String get situacionReconstruccion => 'Rebuilding';
  @override
  String get convocatoriaTitulo => 'National team call-up';
  @override
  String get irConLaSeleccionBtn => 'Join the national team';
  @override
  String get primasSeleccionJugador => 'National team bonuses';
  @override
  String get primaCobradaSeleccionJugador => 'Bonus received';
  @override
  String get descansarVeranoBtn => 'Decline and rest';
  @override
  String get retirarmeBtn => 'Retire';
  @override
  String get retirarmeConfirmacion => 'Hang up your sneakers? There is no going back.';
  @override
  String get seguirJugandoBtn => 'Keep playing';
  @override
  String get gananciasLabel => 'Earnings';
  @override
  String get mejorMediaLabel => 'Peak rating';
  @override
  String get puestoDraftLabel => 'Draft';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      '$equipo picked you at number $puesto in the draft.';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias-$derrotas · No. $puesto in the conference';
  @override
  String campeonDeLaLiga(String equipo) =>
      'Champions: $equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '$puntos points per game in the playoffs';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      'Your country wants you for the $anio $torneo. If you go, you will start the season with more miles in your legs; if you rest, fresher.';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas seasons · $partidos games';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? 'All-time leader in points' : 'No. $n all-time in points';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? 'All-time leader in assists' : 'No. $n all-time in assists';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? 'All-time leader in rebounds' : 'No. $n all-time in rebounds';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          'Missed the playoffs',
        1 =>
          'Out in the first round',
        2 =>
          'Out in the conference semifinals',
        3 =>
          'Out in the conference finals',
        4 =>
          'Lost the Finals',
        _ =>
          'League champions!',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          'Minor injury: $partidos games out',
        GravedadLesion.media =>
          'Serious injury: $partidos games out',
        GravedadLesion.grave =>
          'Major injury: $partidos games out. It will leave a mark',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          'A minor injury kept you out for a few days',
        GravedadLesion.media =>
          'A serious injury cost you months',
        GravedadLesion.grave =>
          'A major injury kept you out for most of the year',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          'World Cup',
        TorneoSeleccion.juegos =>
          'Olympic tournament',
        TorneoSeleccion.eurobasket =>
          'EuroBasket',
        TorneoSeleccion.americup =>
          'AmeriCup',
        TorneoSeleccion.asiaCup =>
          'Asia Cup',
      };
  @override
  String nombreDePuesto(PuestoSeleccion puesto) => switch (puesto) {
        PuestoSeleccion.oro =>
          'Gold',
        PuestoSeleccion.plata =>
          'Silver',
        PuestoSeleccion.bronce =>
          'Bronze',
        PuestoSeleccion.cuarto =>
          'Fourth place',
        PuestoSeleccion.cuartos =>
          'Out in the quarterfinals',
        PuestoSeleccion.grupos =>
          'Out in the group stage',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          'League legend',
        VeredictoDeCarrera.estrella =>
          'League star',
        VeredictoDeCarrera.titular =>
          'Reliable starter',
        VeredictoDeCarrera.rotacion =>
          'Rotation player',
        VeredictoDeCarrera.fondoDeArmario =>
          'The prospect who never panned out',
      };

  @override
  String get estiloDeJuego => 'Playing style';
  @override
  String get estiloAutomatico => 'Automatic';
  @override
  String get estiloAutomaticoDetalle => 'The team plays whatever suits your lineup best in each game.';
  @override
  String get mentalidad => 'Mentality';
  @override
  String get ritmo => 'Pace';
  @override
  String get encajaBien => 'Suits your team';
  @override
  String get encajaNormal => 'Neither helps nor hurts';
  @override
  String get encajaMal => 'Doesn\'t suit your team';
  @override
  String get tutorial => 'Tutorial';
  @override
  String get tutorialPregunta => 'Want the tutorial?';
  @override
  String get tutorialPreguntaDetalle => 'You play a real season and each screen is explained the first time you open it.';
  @override
  String get tutorialSi => 'Yes, with tutorial';
  @override
  String get tutorialNo => 'No need';
  @override
  String get tutorialDejar => 'Leave the tutorial';
  @override
  String get tutorialSiguiente => 'Tutorial · next stop';
  @override
  String get tuTemporada => 'Your season';
  @override
  String get resumenFinalGestion => "Career summary";
  @override
  String retiroPorLimite(int temporadas) => "You've reached the $temporadas-season limit. It's time to retire and celebrate your legacy.";
  @override
  String get legadoRegistroAviso => "Career records count tracked games only, without estimating statistics from before this feature.";
  @override
  String legadoTemporadas(int n) => "Seasons: $n";
  @override
  String legadoPlantilla(int n) => "Players in your franchise: $n";
  @override
  String legadoTrofeos(int liga, int copa) => "Titles: $liga · Cups: $copa";

  @override
  String get compartir => 'Share';
  @override
  String get noSePudoCompartir => 'The image could not be shared.';
  @override
  String get maximoAnotadorLabel => 'Top scorer';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Defensive',
        Mentalidad.equilibrada => 'Balanced',
        Mentalidad.ofensiva => 'Offensive',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'You concede less but also score less. For teams that defend better than they attack.',
        Mentalidad.equilibrada => 'Neither parked at the back nor wide open.',
        Mentalidad.ofensiva => 'You score more but also concede more. For teams that attack better than they defend.',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Balanced',
        EstiloDeAtaque.triples => 'Three-pointers',
        EstiloDeAtaque.interior => 'Inside game',
        EstiloDeAtaque.estrella => 'Through the star',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'The ball moves around without looking for anyone in particular.',
        EstiloDeAtaque.triples => 'Shooters lead. You need outside shooting across the rotation.',
        EstiloDeAtaque.interior => 'The ball goes to the big men. You need bigs who can score.',
        EstiloDeAtaque.estrella => 'Everything runs through your star scorer. Works if they are far better than the rest.',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Balanced',
        EstiloDeDefensa.perimetro => 'Perimeter',
        EstiloDeDefensa.interior => 'Inside',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Same effort outside and inside.',
        EstiloDeDefensa.perimetro => 'Pressure on the shooters. You need good perimeter defenders.',
        EstiloDeDefensa.interior => 'The paint is closed. You need bigs who defend.',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Slow',
        Ritmo.normal => 'Normal',
        Ritmo.rapido => 'Fast',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Fewer possessions and fresher legs. Suits veterans.',
        Ritmo.normal => 'The usual pace.',
        Ritmo.rapido => 'More possessions and more points for everyone, but starters tire sooner. For young teams.',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => 'Not finished',
        ResultadoEnPlayoffs.fuera => 'Missed the playoffs',
        ResultadoEnPlayoffs.playIn => 'Out in the play-in',
        ResultadoEnPlayoffs.primeraRonda => 'First round',
        ResultadoEnPlayoffs.semifinales => 'Conference semifinals',
        ResultadoEnPlayoffs.finalConferencia => 'Conference finals',
        ResultadoEnPlayoffs.finalista => 'Runners-up',
        ResultadoEnPlayoffs.campeon => 'Champions',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      'Result: $victorias-$derrotas with $equipo in $temporada. Can you beat it?';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: 'Pick your team',
            texto: 'The rating shows how strong each one is. With a good team you can chase the ring right away; with a weak one you will have to build. You are the president here: nobody can fire you.'
          ),
        PasoTutorial.alineacion => (
            titulo: 'Your lineup',
            texto: 'Each position has a starter and a backup. Tap the automatic lineup button for a quick start and change whatever you like. Beyond 34 minutes players get tired. At the bottom you pick your stars and your sixth man.'
          ),
        PasoTutorial.estilo => (
            titulo: 'How your team plays',
            texto: 'No style is better than the others: it depends on your players. The mark on each option tells you if it suits your roster. If you\'d rather not bother, leave it on Automatic.'
          ),
        PasoTutorial.patrocinadores => (
            titulo: 'Sponsors',
            texto: 'Every summer you choose who puts up the money. What they give is added to what you can spend on salaries.'
          ),
        PasoTutorial.menu => (
            titulo: 'Your office',
            texto: 'You run the whole team from here. At the top you see how you are doing and how much you pay in salaries. I\'ll point out where to go next, but go wherever you like: each screen explains itself the first time.'
          ),
        PasoTutorial.entrenador => (
            titulo: 'The coach',
            texto: 'Adds points on offense, on defense, or helps young players grow. You can change coaches, but the salary comes out of the same money as the players\'.'
          ),
        PasoTutorial.clasificacion => (
            titulo: 'The standings',
            texto: 'The top six in each conference go straight to the playoffs. Seventh to tenth fight for the last two spots in the play-in.'
          ),
        PasoTutorial.traspasos => (
            titulo: 'Trades',
            texto: 'Choose a team, what you give and what you ask for. Salaries have to match and every team wants different things: some look for youth and draft picks, others want to win now. The market closes in February.'
          ),
        PasoTutorial.ofertas => (
            titulo: 'Offers received',
            texto: 'When another team wants one of your players you will see it here. You can accept, decline or ask for something else in return.'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: 'Free agency',
            texto: 'These are the players without a team. Useful to fill a gap or cover a long injury, as long as you have room and salary money left.'
          ),
        PasoTutorial.calendario => (
            titulo: 'The calendar',
            texto: 'This is where you play. Go game by game or move several ahead at once. If something important comes up, like an injury or an offer, you\'ll be told and you decide.'
          ),
        PasoTutorial.nbaCup => (
            titulo: 'The cup',
            texto: 'A few games early in the season also count for the cup. The best teams reach the knockout rounds and play for a separate title.'
          ),
        PasoTutorial.allStar => (
            titulo: 'The All-Star',
            texto: 'In February the best of each conference play each other. Here you can follow the vote and, afterwards, see how the game went.'
          ),
        PasoTutorial.resumen => (
            titulo: 'The summary',
            texto: 'Your numbers for the year: streaks, best and worst game, and every player\'s stats. Check who delivers before renewing or trading.'
          ),
        PasoTutorial.premios => (
            titulo: 'The awards',
            texto: 'The MVP and the other regular season awards. Winners bring prestige, but what counts starts now: the playoffs.'
          ),
        PasoTutorial.playoffs => (
            titulo: 'The playoffs',
            texto: 'Best-of-seven series: first to four wins. You can go game by game. Before you start, check your lineup in case someone is injured.'
          ),
        PasoTutorial.legado => (
            titulo: 'The legacy',
            texto: 'Your club\'s history: legends, retired jerseys and records. Whatever you win stays here forever.'
          ),
        PasoTutorial.tarjeta => (
            titulo: 'End of the season',
            texto: 'This is your year in one picture, ready to send to anyone you like. Then comes summer: renewals, the draft and signings.'
          ),
        PasoTutorial.renovaciones => (
            titulo: 'Renewals',
            texto: 'These players\' contracts are ending. If you don\'t renew someone, they leave for free. You don\'t have to keep everyone: save money for those who really matter.'
          ),
        PasoTutorial.draft => (
            titulo: 'The draft',
            texto: 'The best young players, in turns: the worst teams pick first. Look at potential as well as rating, because they take a few years to reach the top.'
          ),
        PasoTutorial.pretemporada => (
            titulo: 'You know how to play',
            texto: 'This is your team for the new year. That\'s the end of the tutorial: from now on it\'s all yours. Good luck!'
          ),
      };

  @override
  String get logros => 'Achievements';

  @override
  String get logrosModoJugador => 'Player achievements';
  @override
  String get elegirModoPartida => 'Choose a game mode';
  @override
  String get logrosYLegadoJugador => 'Achievements and legacy';
  @override
  String get logrosGestion => 'Management achievements';
  @override
  String get salonFamaDetalleJugador => 'Players earn induction through their sporting achievements. Open this room with career wealth to display your inducted players.';

  @override
  String get compararLeyendasJugador => 'Compare legends';

  @override
  String get partidosGaleriaJugador => 'Games played';

  @override
  String get patrimonioNetoJugador => 'Net wealth';

  @override
  String get asistenciasPorPartidoJugador => 'Assists per game';

  @override
  String get rebotesPorPartidoJugador => 'Rebounds per game';

  @override
  String get equipoPersonalJugador => 'Personal staff';

  @override
  String get equipoPersonalDetalleJugador => 'One specialist for next season. No automatic renewal; cancel before advancing.';

  @override
  String get saldoCarreraJugador => 'Career balance';

  @override
  String get gastosPersonalJugador => 'Spent on specialists';

  @override
  String get reservaPersonalJugador => 'Pending reservation';

  @override
  String get saldoLegadoJugador => 'Net wealth transferred to legacy';

  @override
  String get contratarJugador => 'Hire';

  @override
  String get cancelarReservaJugador => 'Cancel reservation';

  @override
  String get reservadoJugador => 'Reserved';

  @override
  String get ingresosBrutosJugador => 'Total earnings';

  @override
  String get fisioterapiaJugador => 'Physiotherapy';

  @override
  String get fisioterapiaDetalleJugador => 'Reduces the season’s base injury risk by 15%. Injuries remain possible.';

  @override
  String get preparacionJugador => 'Technical and physical training';

  @override
  String get preparacionDetalleJugador => 'Adds 1 point to the annual development effect, without increasing hidden potential.';

  @override
  String get representacionJugador => 'Representation';

  @override
  String get representacionDetalleJugador => 'Improves market value for new contracts by 5%, within salary limits.';

  @override
  String get hazanasJugador => 'Feats';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: 'Draft steal', detalle: 'Reach the Hall of Fame after being drafted in the second round.'),
    HazanaJugador.lealtad => (titulo: 'One jersey', detalle: 'Retire after 10 or more seasons with only one team.'),
    HazanaJugador.regreso => (titulo: 'Back home', detalle: 'Return to your first-season team after playing elsewhere.'),
    HazanaJugador.novatoCampeon => (titulo: 'Golden rookie', detalle: 'Win a championship in your first season.'),
    HazanaJugador.dinastia => (titulo: 'Dynasty', detalle: 'Win three consecutive championships with the same team.'),
    HazanaJugador.tripleCorona => (titulo: 'Triple crown', detalle: 'Win the championship, MVP and Finals MVP in one season.'),
    HazanaJugador.doblete => (titulo: 'Double', detalle: 'Win the cup and championship in one season.'),
    HazanaJugador.renacer => (titulo: 'Rise again', detalle: 'Win a championship or MVP after a season with a serious injury.'),
    HazanaJugador.oro => (titulo: 'National gold', detalle: 'Win a gold medal with your national team.'),
    HazanaJugador.longevidad => (titulo: 'Evergreen', detalle: 'Retire at age 40 or older after playing in the league.'),
    HazanaJugador.tripleDoble => (titulo: 'Triple-double', detalle: 'Average 10 points, 10 assists and 10 rebounds in a season of at least 50 games.'),
    HazanaJugador.tresCoronas => (titulo: 'Three crowns', detalle: 'Win championships with three different teams.'),
  };

  @override
  String get museoJugador => 'Museum';

  @override
  String get museoSaldoJugador => 'Available balance';

  @override
  String get museoSalasJugador => 'Open rooms';

  @override
  String get museoNivelJugador => 'Level';

  @override
  String get museoAbrirJugador => 'Open room';

  @override
  String get museoAmpliarJugador => 'Upgrade';

  @override
  String get museoCompletoJugador => 'Max level';

  @override
  String get museoSinPiezasJugador => 'No exhibits yet.';

  @override
  String get museoFondosJugador => 'Insufficient balance';

  @override
  String get museoPiezasJugador => 'Exhibits on display';
  @override
  String get museoVitrinaBasicaJugador => 'Bronze display';
  @override
  String get museoVitrinaIluminadaJugador => 'Illuminated exhibition';
  @override
  String get museoVitrinaMonumentalJugador => 'Monumental exhibition';

  @override
  String get museoCampeonesJugador => 'Champions room';

  @override
  String get museoPremiosJugador => 'Individual awards';

  @override
  String get museoFamaJugador => 'Hall of Fame';

  @override
  String get museoRecordsJugador => 'Records room';

  @override
  String get museoCamisetasJugador => 'Legendary jerseys';

  @override
  String get museoInternacionalJugador => 'International room';

  @override
  String get museoTemporadasJugador => 'Great seasons';

  @override
  String get museoInmortalidadJugador => 'Hall of immortality';

  @override
  String get museoRequisitoEstatuaJugador => 'Hall of Fame and 5 rings, 3 MVPs or 30,000 points.';

  @override
  String get museoCopaJugador => 'Cup';

  @override
  String get logrosGlobalesJugador => 'Global';

  @override
  String get logrosPorCarreraJugador => 'Career';

  @override
  String get galeriaLeyendasJugador => 'Legends gallery';
  @override
  String get galeriaBasicaJugador => 'Basic gallery';
  @override
  String get galeriaCompletaJugador => 'Full gallery';
  @override
  String get galeriaCompletaDetalleJugador => 'Unlock detailed player profiles, statistics, rankings and comparisons for all your legends. Permanent purchase using your career wealth.';

  @override
  String get carrerasCompletadasJugador => 'Completed careers';

  @override
  String get nacionalidadesCompletadasJugador => 'Nationalities completed';

  @override
  String get temporadasCompletadasJugador => 'Completed seasons';

  @override
  String get sinCarrerasJugador => 'No player careers yet.';

  @override
  String get sinLeyendasJugador => 'Retire a player to open the gallery.';

  @override
  String get campeonatosJugador => 'Championships';

  @override
  String get elegirCarreraJugador => 'Choose career';
  @override
  String get logrosDetalle => 'Medals for what you do in any save';
  @override
  String logroConseguido(int n) =>
      n == 1 ? 'Achievement unlocked!' : 'Achievements unlocked!';
  @override
  String nDeTotal(int llevas, int total) => '$llevas of $total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => 'Bronze',
        Medalla.plata => 'Silver',
        Medalla.oro => 'Gold',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: 'Cup specialist',
            texto: 'Win the League Cup'
          ),
        Logro.primerAnillo => (
            titulo: 'First ring',
            texto: 'Win the title'
          ),
        Logro.bicampeon => (
            titulo: 'Back to back',
            texto: 'Win two rings in a row'
          ),
        Logro.doblete => (
            titulo: 'The double',
            texto: 'Win the title and the League Cup in the same year'
          ),
        Logro.dinastia => (
            titulo: 'Dynasty',
            texto: 'Win three rings in a row'
          ),
        Logro.leyenda => (
            titulo: 'Legend',
            texto: 'Win ten rings in the same save'
          ),
        Logro.apisonadora => (
            titulo: 'Steamroller',
            texto: 'Win 65 regular season games'
          ),
        Logro.imparable => (
            titulo: 'Unstoppable',
            texto: 'Win 15 games in a row'
          ),
        Logro.paliza => (
            titulo: 'Blowout',
            texto: 'Win a game by 40 points or more'
          ),
        Logro.historico => (
            titulo: 'Historic',
            texto: 'Win 74 games: nobody has done it in real life'
          ),
        Logro.escoba => (
            titulo: 'Sweep',
            texto: 'Win the Finals 4-0'
          ),
        Logro.alLimite => (
            titulo: 'To the limit',
            texto: 'Win the Finals in Game 7'
          ),
        Logro.remontada => (
            titulo: 'Comeback',
            texto: 'Win a series you trailed 3-1, like Cleveland in 2016'
          ),
        Logro.milagro => (
            titulo: 'Miracle',
            texto: 'Win a series you trailed 3-0: nobody has done it in real life'
          ),
        Logro.desdeElBarro => (
            titulo: 'From the mud',
            texto: 'Win the ring after coming through the play-in'
          ),
        Logro.numeroUno => (
            titulo: 'Number 1',
            texto: 'Make the No. 1 pick in the draft'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'MVP factory',
            texto: 'Have the season MVP on your team'
          ),
        Logro.alTecho => (
            titulo: 'To the rafters',
            texto: 'Retire the jersey of one of your players'
          ),
        Logro.hechoEnCasa => (
            titulo: 'Homegrown',
            texto: 'Win the ring with a star you drafted'
          ),
        Logro.roboDelDraft => (
            titulo: 'Draft steal',
            texto: 'One of your second-round picks reaches 85 overall'
          ),
        Logro.llenoDePremios => (
            titulo: 'Trophy cabinet',
            texto: 'Win three individual awards in the same year'
          ),
        Logro.ojoDeLeyenda => (
            titulo: 'Eye for a legend',
            texto: 'Someone you drafted enters the Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: 'From worst to first',
            texto: 'Win the ring within three years of finishing in the bottom five'
          ),
        Logro.todaUnaVida => (
            titulo: 'A lifetime',
            texto: 'Complete 20 seasons with the same team'
          ),
        Logro.sinTraspasos => (
            titulo: 'No trades',
            texto: 'Win the ring without making a single trade in the save'
          ),
        Logro.ultimaBala => (
            titulo: 'Last shot',
            texto: 'Win the ring with five starters over 32'
          ),
        Logro.sinEstrellas => (
            titulo: 'No stars',
            texto: 'Win the ring with nobody above 88 overall'
          ),
        Logro.guarderia => (
            titulo: 'Kindergarten',
            texto: 'Win the ring with nobody over 25 in your rotation'
          ),
        Logro.ahorrador => (
            titulo: 'Penny pincher',
            texto: 'Win the ring without going over the salary cap'
          ),
        Logro.soloCantera => (
            titulo: 'All homegrown',
            texto: 'Win the ring with five starters you drafted'
          ),
        Logro.maestroTactico => (
            titulo: 'Tactical master',
            texto: 'Win a ring with every attacking style'
          ),
        Logro.reyDelEste => (
            titulo: 'Rule the East',
            texto: 'Win the ring with all 15 Eastern teams'
          ),
        Logro.reyDelOeste => (
            titulo: 'Rule the West',
            texto: 'Win the ring with all 15 Western teams'
          ),
        Logro.losTreinta => (
            titulo: 'All 30',
            texto: 'Win the title and the League Cup with all 30 teams'
          ),
      };

  @override
  String eligesA(String nombre) => 'Pick $nombre?';
  @override
  String get elegirBtn => 'Pick';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo pick $nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: 'Still alive!',
            texto: 'One more game to reach the playoffs.'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: 'One shot left',
            texto: 'You lost, but there is another game for the last spot. Win it and you\'re in.'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: 'Into the playoffs!',
            texto: 'You made it through the play-in. Now it\'s best of seven.'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: 'On to the semifinals!',
            texto: 'First round done. Eight teams left.'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: 'Conference finals!',
            texto: 'Only four teams left.'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: 'To the Finals!',
            texto: 'The conference title is yours. One last step: the ring.'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: 'Out by one game',
            texto: 'The play-in shows no mercy: the season ends here.'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: 'Over in the first round',
            texto: 'Making the playoffs was something. More next year.'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: 'The road ends in the semifinals',
            texto: 'You were among the best eight. One more step to go.'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: 'One step from the Finals',
            texto: 'The conference finals slip away. Few defeats hurt this much.'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: 'So close to the ring',
            texto: 'You lost the Finals. This team came within touching distance of it all.'
          ),
      };

  @override
  String get porQueHasGanado =>
      'Why you won';
  @override
  String get porQueHasPerdido =>
      'Why you lost';
  @override
  String get queHaPesado =>
      'What made the difference in these games';
  @override
  String get puntosDeCadaCosa =>
      'Points each thing gave you or cost you';
  @override
  String get puntosPorPartido =>
      'Points each thing gives or costs you, average per game';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => 'Roster quality',
        FactorDePartido.bajas => 'Injuries',
        FactorDePartido.puestos => 'Players out of position',
        FactorDePartido.cansancio => 'Fatigue',
        FactorDePartido.entrenador => 'Coach',
        FactorDePartido.estilo => 'Playing style',
        FactorDePartido.campo => 'Home court',
        FactorDePartido.aciertoPropio => 'Your shooting',
        FactorDePartido.aciertoRival => 'Opponent\'s shooting',
        FactorDePartido.prorroga => 'Overtime',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          'They have the better roster. That takes time: trades, the draft and free agents.',
        FactorDePartido.bajas =>
          'You miss your injured players. A deeper bench would cover for them.',
        FactorDePartido.puestos =>
          'Some players are out of position. Check the spots in your lineup.',
        FactorDePartido.cansancio =>
          'Your players are more tired than theirs. Spread the minutes: beyond 34 it starts to show.',
        FactorDePartido.entrenador =>
          'Their coach gets more out of the team. A better one would give you points every night.',
        FactorDePartido.estilo =>
          'Your style doesn\'t suit your players. Automatic picks the one that fits them best.',
        _ => '',
      };
}
