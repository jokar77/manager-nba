part of 'textos.dart';

/// Italiano. I termini NBA che anche la stampa italiana lascia in inglese
/// (playoff, All-Star, NBA Cup) restano tali: tradurli suonerebbe più
/// strano dell'originale.
class TextosIt extends Textos {
  const TextosIt();

  @override
  TextosDeEventos get eventos => const EventosIt();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorIt;

  @override
  String get aceptar => 'Conferma';
  @override
  String get cancelar => 'Annulla';
  @override
  String get cerrar => 'Chiudi';
  @override
  String get guardar => 'Salva';
  @override
  String get continuar => 'Continua';
  @override
  String get si => 'Sì';
  @override
  String get no => 'No';
  @override
  String get cargando => 'Caricamento…';

  @override
  String get nuevaPartida => 'Nuova partita';
  @override
  String get ajustes => 'Impostazioni';
  @override
  String get volverASurtres => 'Torna a Surtres Studios';
  @override
  String get elegirEquipo => 'Scegli la tua squadra';
  @override
  String get sobrescribir => 'Sovrascrivi';
  @override
  String get ranuraOcupada => 'Questo slot ha già una partita salvata';
  @override
  String get avisoSobrescribir =>
      'Se continui, la partita salvata qui verrà cancellata.';

  @override
  String get modoOscuro => 'Modalità scura';
  @override
  String get modoOscuroDetalle => 'Grigi e neri invece dei bianchi accesi';
  @override
  String get idioma => 'Lingua';
  @override
  String get idiomaDetalle => 'La lingua di tutto il gioco';

  @override
  String get calendario => 'Calendario';
  @override
  String get calendarioDetalle => 'Guarda la stagione e simula le partite';
  @override
  String get tuEquipo => 'La tua squadra';
  @override
  String get tuEquipoDetalle => 'Roster e quintetto';
  @override
  String get entrenador => 'Allenatore';
  @override
  String get banquilloVacante => 'La tua panchina è libera';
  @override
  String get clasificacion => 'Classifica';
  @override
  String get clasificacionDetalle => 'Squadre e leader statistici';
  @override
  String get mercado => 'Mercato';
  @override
  String get traspasos => 'Scambi';
  @override
  String get traspasosDetalle => 'Tratta scambi con il resto della lega';
  @override
  String get ofertasRecibidas => 'Offerte ricevute';
  @override
  String get agenciaLibre => 'Free agency';
  @override
  String get agenciaLibreDetalle => 'Giocatori svincolati e spazio salariale';
  @override
  String get competicion => 'Competizione';
  @override
  String get nbaCup => 'Coppa';
  @override
  String get allStar => 'All-Star';
  @override
  String get allStarDetalle => 'Votazione, All-Star Game e MVP';
  @override
  String get resumenTemporada => 'Riepilogo della stagione';
  @override
  String get resumenTemporadaDetalle => 'Record, tutte le partite e le medie';
  @override
  String get playoffs => 'Playoff';
  @override
  String get premios => 'Premi';
  @override
  String get legado => 'Eredità';

  @override
  String get record => 'Record';
  @override
  String get masaSalarial => 'Monte ingaggi';
  @override
  String get temporada => 'Stagione';

  @override
  String get sinEntrenador => 'Senza allenatore';
  @override
  String get sinEntrenadorDetalle =>
      'La tua squadra gioca senza allenatore. Ingaggia qualcuno dalla lista qui sotto.';
  @override
  String get despedir => 'Esonerare';
  @override
  String get contratar => 'Ingaggiare';
  @override
  String get negociar => 'Tratta';
  @override
  String get ofrecer => 'Offri';
  @override
  String get sueldo => 'Stipendio';
  @override
  String get duracion => 'Durata';
  @override
  String get ataque => 'Attacco';
  @override
  String get defensa => 'Difesa';
  @override
  String get desarrollo => 'Sviluppo';
  @override
  String get habilidadesDelEntrenador => 'Abilità dell’allenatore';
  @override
  String get modoEntrenadorOpcion => 'Modalità Allenatore';
  @override
  String get nombreEntrenadorUsuario => 'Nome dell’allenatore';
  @override
  String get puntosEntrenadorDisponibles => 'Punti disponibili';
  @override
  String get puntosEntrenadorLibres => 'Punti liberi';
  @override
  String get grupoGestion => 'Gestione';
  @override
  String get grupoDesarrollo => 'Sviluppo';
  @override
  String get grupoAtaque => 'Attacco';
  @override
  String get grupoTactica => 'Tattica';
  @override
  String get inicioEntrenadorLibre => 'Carriera libera';
  @override
  String get inicioEntrenadorLibreDetalle => 'Scegli qualsiasi squadra.';
  @override
  String get inicioEntrenadorRealista => 'Realistica';
  @override
  String get inicioEntrenadorRealistaDetalle => 'Inizia in una delle quattro squadre più deboli.';
  @override
  String get inicioEntrenadorRetos => 'Sfide';
  @override
  String get inicioEntrenadorRetosDetalle => 'Ricostruisci una delle tre squadre con un obiettivo e una scadenza.';
  @override
  String get inicioEntrenadorEmergencia => 'Emergenza';
  @override
  String get inicioEntrenadorEmergenciaDetalle => 'Aspetta che una squadra cerchi un allenatore durante la stagione.';
  @override
  String get objetivoVictoriasEntrenador => 'Obiettivo vittorie';
  @override
  String get plazoEntrenador => 'Stagioni';
  @override
  String get busquedaEntrenador => 'In cerca di una panchina';
  @override
  String get avanzarSemanaEntrenador => 'Avanza di una settimana';
  @override
  String get sinVacantesEntrenador => 'Nessun posto libero';
  @override
  String get perfilEntrenadorUsuario => 'Il mio profilo';
  @override
  String get ofertasVeranoEntrenador => 'Offerte estive';
  @override
  String get continuidadEntrenador => 'Resta nella squadra';
  @override
  String get buscarOtroBanquillo => 'Cerca un altro incarico';
  @override
  String get prestigioEntrenador => 'Prestigio';
  @override
  String get confianzaDirectivaEntrenador => 'Fiducia della dirigenza';
  @override
  String get avisoUltimatumTecnico => "La dirigenza chiede risultati migliori. Hai tempo per reagire.";
  @override
  String get avisoDespidoTecnico => "La dirigenza ha risolto il tuo contratto. Puoi cercare un altro incarico.";
  @override
  String get bandejaTecnico => "Posta in arrivo";
  @override
  String get vestuarioTecnico => "Spogliatoio";
  @override
  String get satisfaccionTecnico => "Soddisfazione";
  @override
  String get relacionTecnico => "Rapporto con te";
  @override
  String get mensajesVaciosTecnico => "Nessun messaggio.";
  @override
  String get marcarLeidoTecnico => "Segna come letto";
  @override
  String get respuestaGuardadaTecnico => "Risposta salvata";
  @override
  String get mensajeArchivoTecnico => "Messaggio archiviato";
  @override
  String get mensajeNuevoTecnico => "Nuovo messaggio";
  @override
  String get bienvenidaTecnico => "La dirigenza ti dà il benvenuto.";
  @override
  String get cierreTraspasosTecnico => "Si avvicina la scadenza degli scambi. Cerchiamo rinforzi?";
  @override
  String get cierreAgenciaTecnico => "La free agency sta per chiudere. Cerchiamo rinforzi?";
  @override
  String get pedirRefuerzoTecnico => "Chiedi rinforzi";
  @override
  String get mantenerPlantillaTecnico => "Mantieni la rosa";
  @override
  String get quejaMinutosTecnico => "Ritiene insufficiente il proprio ruolo nella rotazione.";
  @override
  String get peleaTecnico => "La tensione per ruoli e risultati ha causato un litigio nello spogliatoio.";
  @override
  String get criticaTecnico => "Mette in discussione l’approccio dopo i cattivi risultati.";
  @override
  String get prensaTecnico => "La stampa chiede della serie positiva.";
  @override
  String get revisarMinutosTecnico => "Ascolta e rivedi i minuti (+ rapporto)";
  @override
  String get mantenerRolTecnico => "Mantieni il ruolo (rapporto a rischio)";
  @override
  String get mediarTecnico => "Media tra i due (+ rapporto)";
  @override
  String get apoyarPrimeroTecnico => "Sostieni il primo (l’altro può irritarsi)";
  @override
  String get escucharCriticaTecnico => "Ascolta e valuta modifiche (+ rapporto)";
  @override
  String get defenderSistemaTecnico => "Difendi il sistema (rischio di malcontento)";
  @override
  String get repartirMeritoTecnico => "Dai merito alla squadra (+ fiducia)";
  @override
  String get asumirMeritoTecnico => "Evidenzia il tuo lavoro (fiducia a rischio)";
  @override
  String get abrirBandejaTecnico => "Apri la posta";
  @override
  String get avisoMercadoTecnico => "La dirigenza vuole il tuo parere prima della chiusura del mercato.";
  @override
  String get avisoVestuarioTecnico => "Una situazione nello spogliatoio richiede attenzione.";
  @override
  String get pausarMercadoTecnico => "Avvisa prima della chiusura del mercato";
  @override
  String get pausarGravesTecnico => "Avvisa dei conflitti gravi";
  @override
  String get directorDeportivoTecnico => "Direzione sportiva";
  @override
  String get peticionesTecnico => "Richieste";
  @override
  String get solicitudFichajeTecnico => "Richiedi un giocatore";
  @override
  String get solicitudPuestoTecnico => "Rinforza un ruolo";
  @override
  String get solicitudSalidaTecnico => "Suggerisci una cessione";
  @override
  String get solicitudRenovarTecnico => "Richiedi rinnovo";
  @override
  String get solicitudImprescindibleTecnico => "Segna indispensabile";
  @override
  String get solicitudDraftTecnico => "Priorità draft";
  @override
  String get buscarJugadorTecnico => "Cerca giocatore";
  @override
  String get enviarPeticionTecnico => "Invia richiesta";
  @override
  String get confirmarPeticionTecnico => "La dirigenza valuterà la richiesta e potrà concludere un accordo sostenibile.";
  @override
  String get peticionRealizadaTecnico => "Operazione conclusa";
  @override
  String get peticionPrioridadTecnico => "Priorità accettata";
  @override
  String get peticionPresupuestoTecnico => "Budget insufficiente";
  @override
  String get peticionAcuerdoTecnico => "Nessun accordo sostenibile";
  @override
  String get peticionNoPrioridadTecnico => "Non è una priorità della dirigenza";
  @override
  String get peticionMercadoCerradoTecnico => "Il mercato è chiuso";
  @override
  String get peticionPlantillaTecnico => "La rosa è completa";
  @override
  String get peticionJugadorTecnico => "Giocatore non disponibile";
  @override
  String get peticionProtegidoTecnico => "La dirigenza ha accettato di tenere il giocatore";
  @override
  String get peticionPendienteTecnico => "In attesa di risposta";
  @override
  String get sinPeticionesTecnico => "Nessuna richiesta inviata.";
  @override
  String get peticionNoAprobadaTecnico => "La dirigenza ha rifiutato la richiesta.";
  @override
  String get entrenamientosTecnico => "Allenamenti";
  @override
  String get planGeneralTecnico => "Piano di squadra";
  @override
  String get trabajoIndividualTecnico => "Lavoro individuale";
  @override
  String get focoEquilibradoTecnico => "Equilibrato";
  @override
  String get focoAtaqueTecnico => "Attacco";
  @override
  String get focoDefensaTecnico => "Difesa";
  @override
  String get focoTiroTecnico => "Tiro";
  @override
  String get focoJuvenilTecnico => "Sviluppo giovani";
  @override
  String get focoRecuperacionTecnico => "Recupero";
  @override
  String get sinIndividualTecnico => "Nessun lavoro individuale";
  @override
  String get progresoEntrenoTecnico => "Progresso allenamento";
  @override
  String get mejorasEntrenoTecnico => "Punti attributo guadagnati in stagione";
  @override
  String get entrenoLimiteTecnico => "Fino a tre lavori individuali. I miglioramenti sono graduali.";
  @override
  String get entrenoDescRecuperacionTecnico => "Il recupero migliora la condizione senza punti attributo.";
  @override
  String get autonomiaEntrenadorDetalle => "Suggerisci quintetti e minuti. L’allenatore decide la rotazione, lo stile e i ruoli.";
  @override
  String get sugerirRotacionEntrenador => "Suggerisci rotazione";
  @override
  String get sugerenciaAceptadaEntrenador => "L’allenatore accetta la proposta di rotazione e minuti.";
  @override
  String get sugerenciaAjustadaEntrenador => "L’allenatore ha adattato la proposta alle esigenze della squadra. Consulta la rotazione.";
  @override
  String get rolesDecididosEntrenador => "Ruoli decisi dall’allenatore";
  @override
  String get diferenciaObjetivoEntrenador => 'Differenza dall’obiettivo';
  @override
  String get negociarObjetivoEntrenador => 'Negozia obiettivo';
  @override
  String get margenObjetivoEntrenador => 'Margine salariale aggiuntivo';
  @override
  String get objetivoPropuestoEntrenador => 'Obiettivo proposto';
  @override
  String get afinidadHistorica => 'Affinità storica';
  @override
  String get filosofiaHistorica => 'Filosofia storica';
  @override
  String get filosofiaFlexible => 'Flessibile';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => 'Influenza sulla dirigenza',
        HabilidadEntrenador.liderazgo => 'Leadership',
        HabilidadEntrenador.preparacionFisica => 'Preparazione fisica',
        HabilidadEntrenador.desarrolloJuvenil => 'Sviluppo dei giovani',
        HabilidadEntrenador.tecnicaIndividual => 'Tiro e tecnica individuale',
        HabilidadEntrenador.entrenamientoDefensivo => 'Allenamento difensivo',
        HabilidadEntrenador.tiroExterior => 'Tiro da fuori',
        HabilidadEntrenador.juegoInterior => 'Gioco interno',
        HabilidadEntrenador.juegoColectivo => 'Gioco collettivo',
        HabilidadEntrenador.defensaExterior => 'Difesa perimetrale',
        HabilidadEntrenador.defensaInterior => 'Difesa interna',
        HabilidadEntrenador.controlDelRitmo => 'Controllo del ritmo',
      };
  @override
  String get equilibrado => 'Equilibrato';
  @override
  String get especialistaAtaque => 'Specialista d\'attacco';
  @override
  String get especialistaDefensa => 'Specialista di difesa';
  @override
  String get formadorDeJovenes => 'Formatore di giovani';
  @override
  String get loQuePuedesOfrecer => 'Quello che puoi offrire';
  @override
  String get topeDeLaFranquicia => 'Tetto della franchigia';
  @override
  String get finiquitos => 'Buonuscite degli allenatori esonerati';
  @override
  String get aceptariaLaOferta => 'Accetterebbe questa offerta.';
  @override
  String get todaviaNo =>
      'Non ancora. Con più soldi o più anni potrebbe cambiare idea.';
  @override
  String get noVaAAceptar =>
      'Non accetterà: il tuo progetto è troppo lontano e i soldi non bastano.';

  @override
  String anios(int n) => n == 1 ? '1 stagione' : '$n stagioni';
  @override
  String alAnio(String importe) => '$importe all\'anno';

  @override
  String get pestanaEquipos => 'Squadre';
  @override
  String get pestanaJugadores => 'Giocatori';
  @override
  String get conferenciaEste => 'Est';
  @override
  String get conferenciaOeste => 'Ovest';
  @override
  String get fronteraPlayIn => 'Play-In';
  @override
  String get fronteraFueraDePlayoffs => 'Fuori dai playoff';
  @override
  String get ordenPuntos => 'Punti';
  @override
  String get ordenAsistencias => 'Assist';
  @override
  String get ordenRebotes => 'Rimbalzi';
  @override
  String get sinPartidosJugados => 'Non è stata ancora giocata nessuna partita';
  @override
  String edadJugador(int n) => '$n anni';
  @override
  String mediaJugador(int n) => 'Valutazione $n';
  @override
  String get estaTemporada => 'Questa stagione';
  @override
  String get todaviaNoHaJugado => 'Non ha ancora giocato';
  @override
  String get contrato => 'Contratto';
  @override
  String get intentarTraspasar => 'Tentare la cessione';
  @override
  String traspasoCerradoCon(String equipo) => 'Scambio concluso con $equipo.';
  @override
  String get fechaLimiteTraspasosPasada =>
      'La scadenza per gli scambi è già passata: questa stagione non si possono concludere altre operazioni.';

  @override
  String get tituloConferenciaEste => 'CONFERENCE EST';
  @override
  String get tituloConferenciaOeste => 'CONFERENCE OVEST';

  @override
  String comoFicharA(String nombre) => 'Come ingaggiare $nombre?';
  @override
  String get sinConQueConvencerles =>
      'Al momento non hai nulla di convincente da offrire: né la tua rosa né le tue scelte bastano senza indebolirti.';

  @override
  String get campeonesDeLaNba => 'Campioni della lega';
  @override
  String get campeonesDeLaCup => 'Campioni della Coppa';
  @override
  String get exclamacionCampeones => 'CAMPIONI!';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre si aggiudica il titolo.';
  @override
  String get enhorabuenaAnillo =>
      "Complimenti! Ce l'avete fatta: l'anello è vostro. La prossima stagione toccherà difenderlo.";
  @override
  String get enhorabuenaCup =>
      "Complimenti! Avete vinto la Coppa. L'anello è un'altra storia: la stagione continua.";
  @override
  String get aCelebrarlo => 'Si festeggia!';
  @override
  String mvpDeLasFinales(String nombre) => 'MVP delle Finals · $nombre';
  @override
  String partidosDeSerie(int n) => n == 1 ? 'in 1 partita' : 'in $n partite';
  @override
  String get verEstadisticas => 'Vedi statistiche';
  @override
  String get confirmarSimularTitulo => 'Simulare fino a questo giorno?';
  @override
  String get seJugaraProximoPartido => 'Verrà giocata la tua prossima partita.';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      'Verranno giocate tutte insieme le $partidos partite che ti restano fino al $dia/$mes.';
  @override
  String get simular => 'Simula';
  @override
  String finalCupVs(String enfrentamiento) =>
      'Finale di Coppa — $enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => 'Fine del mercato dei free agent';
  @override
  String get tituloEventoFechaLimiteTraspasos => 'Scadenza per gli scambi';
  @override
  String get tituloEventoAllStar => 'Weekend delle stelle';
  @override
  String get descEventoFinAgenciaLibre =>
      'Da qui in poi non si possono più ingaggiare free agent.';
  @override
  String get descEventoFechaLimiteTraspasos =>
      'Ultimo giorno per fare scambi in questa stagione.';
  @override
  String get descEventoAllStar =>
      'Questo weekend non hai partite. Approfittane per controllare la Classifica.';
  @override
  List<String> get nombresMeses => [
    'Gennaio',
    'Febbraio',
    'Marzo',
    'Aprile',
    'Maggio',
    'Giugno',
    'Luglio',
    'Agosto',
    'Settembre',
    'Ottobre',
    'Novembre',
    'Dicembre',
  ];
  @override
  List<String> get diasSemanaAbrev => ['L', 'M', 'M', 'G', 'V', 'S', 'D'];
  @override
  String get simularUnPartido => 'Simula 1 partita';
  @override
  String get unaSemana => '1 settimana';
  @override
  String get simularUnaSemana => 'Simula 1 settimana';
  @override
  String get unMes => '1 mese';
  @override
  String get simularUnMes => 'Simula 1 mese';
  @override
  String get simularTemporadaEntera => 'Stagione intera';
  @override
  String get verBracketCompleto => 'Vedi tabellone completo';
  @override
  String get empezarSiguienteTemporada => 'Inizia la prossima stagione';
  @override
  String get simularPartidoDePlayoffs => 'Simula partita di playoff';
  @override
  String get noClasificasteAPlayoffs =>
      'Non ti sei qualificato per i playoff questa stagione.';
  @override
  String get simularRestoDePlayoffs =>
      'Simula il resto dei playoff';
  @override
  String get eliminadoDeLosPlayoffs =>
      'Sei stato eliminato. Puoi simulare il resto e vedere chi vince l’anello.';
  @override
  String get laLigaSeMueve =>
      'La lega si sta muovendo…';
  @override
  String get dineroDisponible =>
      'Soldi disponibili';
  @override
  String elTopeSalarialEs(String tope) =>
      'Il tetto salariale è di $tope.';
  @override
  String get serieDecididaFaltaResto =>
      'La tua serie è decisa — manca il resto del tabellone per sapere chi sarà il tuo prossimo avversario.';
  @override
  String get simularRestoDeRonda => 'Simula il resto del turno';

  @override
  String ofertaTitulo(int n) =>
      n == 1 ? "Hai ricevuto un'offerta" : 'Hai delle offerte';
  @override
  String ofertaMensaje(int n) => n == 1
      ? 'Una squadra ha chiesto di un tuo giocatore e ha messo una proposta sul tavolo.'
      : '$n squadre hanno chiesto dei tuoi giocatori.';
  @override
  String get masTarde => 'Più tardi';
  @override
  String verOfertaBoton(int n) => n == 1 ? "Vedi l'offerta" : 'Vedi le offerte';
  @override
  String get preguntaSeguirSimulando =>
      'Hai raggiunto questa scadenza della stagione. Continui a simulare o ti fermi per fare le tue mosse?';
  @override
  String get irAAgenciaLibre => 'Vai al mercato free agent';
  @override
  String get irATraspasos => 'Vai agli scambi';
  @override
  String get seguirSimulando => 'Continua a simulare';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      'L\'All-Star Game è stato giocato. ${esteGana ? "L'Est" : "L'Ovest"} vince la partita $local-$visitante.${mvp == null ? "" : "\n\nMVP della partita: $mvp."}';
  @override
  String get verFinDeSemana => 'Vedi il weekend';
  @override
  String finalCupProgramada(String fecha) =>
      'Sei in finale di Coppa! La giochi il $fecha: simula fino a quel giorno.';
  @override
  String fechaCorta(int dia, int mes) =>
      '$dia ${nombresMeses[mes - 1].toLowerCase()}';

  @override
  String get sinPartidosTitulo => 'Nessuna partita';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n partite · $g-$p';
  }

  @override
  String get lesionesActivasAhora => 'Infortuni attivi in questo momento';
  @override
  String get verLosPremios => 'Vedi i premi';

  @override
  String get playoffsSeSiembranAlTerminar =>
      'I playoff vengono composti al termine della tua stagione regolare (82 partite).';
  @override
  String get verCelebracion => 'Vedi la celebrazione';
  @override
  String get siguienteTemporadaBtn => 'Prossima stagione';
  @override
  String get resolverPlayIn => 'Risolvi il Play-in';
  @override
  String get simularRondaCompleta => 'Simula il turno completo';
  @override
  String get bracketTitulo => 'Tabellone';
  @override
  String get primeraRondaEsperaPlayIn =>
      "Il primo turno non inizia finché il Play-in non decide chi sarà il 7° e l'8°.";
  @override
  String get playInGanadorEntra7 => 'Il vincitore entra come 7°';
  @override
  String get playInPerdedorEliminado => 'Il perdente viene eliminato';
  @override
  String get playInGanadorEntra8 => 'Il vincitore entra come 8°';
  @override
  String get conferenciaOesteTitulo => 'Conference Ovest';
  @override
  String get conferenciaEsteTitulo => 'Conference Est';
  @override
  String get sinPlayIn => 'Nessun play-in';
  @override
  String get jugarBtn => 'Gioca';
  @override
  String get porJugar => 'Da giocare';
  @override
  String get rondaPrimeraRonda => 'Primo turno';
  @override
  String get rondaSemifinalConferencia => 'Semifinale di conference';
  @override
  String get rondaFinalConferencia => 'Finale di conference';
  @override
  String get rondaFinalNba => 'Finali';
  @override
  List<String> get nombresDeRondaBracket => [
    'Primo\nturno',
    'Semifinali',
    'Finale\nOvest',
    'LE\nFINALI',
    'Finale\nEst',
    'Semifinali',
    'Primo\nturno',
  ];
  @override
  String get esperandoAlPlayIn => 'In attesa del Play-in';
  @override
  String get porDefinir => 'Da definire';

  @override
  String despedirConfirmacion(String nombre) => 'Esonerare $nombre?';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      "Gli restano $anios ${anios == 1 ? 'stagione' : 'stagioni'} di contratto e vanno pagate comunque: $importe che NON potrai spendere per il suo sostituto finché non saranno concluse.";
  @override
  String get despedirSinContrato =>
      'Diventerà free agent e potrà firmare con qualsiasi squadra. Finché non ingaggi qualcun altro, la tua squadra giocherà senza allenatore.';
  @override
  String get ficharPorElMinimoBtn => 'Ingaggia al minimo';
  @override
  String get noHayEntrenadorSinEquipo =>
      "Non c'è nessun allenatore senza squadra";
  @override
  String get dirigiendoAOtroEquipo => "Allena un'altra squadra";
  @override
  String get sePuedeOfertarPeroTrabajo =>
      "Puoi fare loro un'offerta, ma hanno già un lavoro: serve molto di più per convincerli, e la squadra a cui lo porti via cercherà subito un sostituto.";
  @override
  String get avisoObligatorioTexto =>
      'Non puoi giocare senza allenatore. Ingaggia qualcuno per continuare: se nessuno ti convince o il budget non basta, puoi sempre ingaggiarne uno al minimo.';
  @override
  String mediaDeTuEquipoEs(int n) =>
      'La media della tua squadra è $n. Più forte è un allenatore, più ambizioso deve essere il progetto — e i soldi coprono solo parte della differenza.';
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      "Chiede $importe all'anno e $anios stagioni.";
  @override
  String noLlegaMasaSalarial(String importe) =>
      'Il tuo monte ingaggi non basta: puoi offrire al massimo $importe.';
  @override
  String get tuEntrenadorLabel => 'Il tuo allenatore';
  @override
  String get masaSalarialConBanquillo => 'Monte ingaggi (staff incluso)';
  @override
  String get porEncimaDelTopeSoloMinimo =>
      'Sei sopra il tetto salariale: puoi ingaggiare solo allo stipendio minimo.';
  @override
  String get sueldoEntrenadorCuentaEnMasa =>
      'Lo stipendio dell\'allenatore conta nel tuo monte ingaggi: quello che spendi qui non lo hai per i giocatori.';
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio · contratto di $duracion';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      'Questa stagione: $victorias-$derrotas';
  @override
  String temporadasDirigiendo(int n) => '$n stagioni da allenatore';
  @override
  String anillos(int n) => n == 1 ? '1 anello' : '$n anelli';
  @override
  String entrenadorDelAnio(int n) => n == 1
      ? "1 volta allenatore dell'anno"
      : '$n volte allenatore dell\'anno';
  @override
  String dirigeAEquipo(String apodo) => 'Allena $apodo';
  @override
  String pideImportePorAnios(String importe, int anios) =>
      'Chiede $importe × $anios ${anios == 1 ? "anno" : "anni"}';
  @override
  String get noCabeEnPresupuesto => 'Non rientra nel tuo budget per lo staff';
  @override
  String get proyectoLeQuedaLejos =>
      'Il tuo progetto è troppo lontano dalle sue aspettative';
  @override
  String get asuPrecioNo => 'Al suo prezzo direbbe di no; con più soldi, forse';
  @override
  String get volver => 'Indietro';
  @override
  String get elegirEsteEquipo => 'Scegli questa squadra';

  @override
  String mediaDelEquipo(int n) => 'Media della squadra: $n';
  @override
  String get torneoDeMitadDeTemporada => 'Torneo di metà stagione';
  @override
  String get campeonNba => 'Campione della lega';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) =>
      esTitular ? 'titolare in $nombrePosicion' : 'riserva in $nombrePosicion';
  @override
  String get tituloTitular => 'Titolare';
  @override
  String get tituloSuplente => 'Riserva';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': 'Playmaker (PG)',
    'SG': 'Guardia (SG)',
    'SF': 'Ala piccola (SF)',
    'PF': 'Ala grande (PF)',
    'C': 'Centro (C)',
  };
  @override
  String get minutosTitularLabel => 'Minuti da titolare: ';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      'Oltre $minutos min si stanca: rende il $porCiento% in meno';

  @override
  String get porEncimaDelLimiteDeLujo => 'Limite di lusso superato';
  @override
  String fueraPorLesion(String nombres) => 'Fuori per infortunio: $nombres';
  @override
  String get alinearAutomaticamenteBtn => 'Schiera automaticamente';
  @override
  String get pestanaAlineacion => 'Formazione';
  @override
  String get pestanaEstadisticas => 'Statistiche';
  @override
  String get tusPicksDeDraft => 'Le tue scelte al draft';
  @override
  String get empezarTemporadaBtn => 'Inizia la stagione';
  @override
  String get guardarRotacionBtn => 'Salva la formazione';
  @override
  String get elegirJugadorPlaceholder => '— scegli giocatore —';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo ($partidos partite) — rientro il $fecha — nel frattempo giocherà la riserva';
  @override
  String get fueraDeSusDosPosiciones =>
      "Fuori dai suoi due ruoli (renderà un po' peggio)";
  @override
  String get sinPartidosJugadosTemporada =>
      'Nessuna partita giocata questa stagione';
  @override
  String get estrellaAtaqueLabel => 'Stella offensiva';
  @override
  String get estrellaDefensaLabel => 'Stella difensiva';
  @override
  String get sextoHombreLabel => 'Sesto uomo';
  @override
  String get ningunaOpcion => 'Nessuna';
  @override
  String get faltaAlineacionAviso =>
      "Completa il quintetto: ogni ruolo vuole un titolare e una riserva.";
  @override
  String get faltanRolesAviso =>
      "Devi ancora scegliere la stella d'attacco, quella di difesa e il sesto uomo.";
  @override
  String get sinPicksPropios =>
      'Non ti resta nessuna scelta di tua proprietà: le hai scambiate tutte.';
  @override
  String get traspasadoATiPorOtroEquipo => "Scambiato a te da un'altra squadra";
  @override
  String get quintetoInicial => 'Quintetto titolare';
  @override
  String get rotacionCompleta => 'Rotazione completa';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre ($posicion, valutazione $media)';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      'attualmente $descripcionHueco — verranno scambiati';
  @override
  String get tituloTusPicksDeDraft => 'Le tue scelte al draft';

  @override
  String lesionSimple(String motivo, String fecha) =>
      '$motivo, rientro il $fecha';

  @override
  String get rechazar => 'Rifiuta';
  @override
  String get proponer => 'Proponi';
  @override
  String get tituloAgenciaLibre => 'Free agency';
  @override
  String get verTuPlantilla => 'Vedi la tua rosa';
  @override
  String get agenciaLibreCerrada =>
      'La free agency si è chiusa per questa stagione: la scadenza è passata. Puoi continuare a guardare il mercato, ma non firmare nessuno fino al prossimo anno.';
  @override
  String get completarConContratosMinimos => 'Completa con contratti minimi';
  @override
  String get plantillaCompletada => 'Rosa completata.';
  @override
  String fichadosPorElMinimo(int n) => 'Firmati $n giocatori al minimo.';
  @override
  String get quePuedaPagar => 'Accessibile';
  @override
  String get noQuedaNadieEnMercado => 'Non resta nessuno sul mercato.';
  @override
  String get nadieEncajaConFiltro =>
      'Nessuno sul mercato corrisponde a quanto richiesto. Prova a togliere un filtro.';
  @override
  String contadorAgentesLibres(int n) => '$n free agent';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '$visibles free agent su $total (filtri attivi)';
  @override
  String get empezarLaTemporadaBtn => 'Inizia la stagione';
  @override
  String get completaLaPlantillaParaContinuar =>
      'Completa la rosa per continuare';
  @override
  String plantillaAlCompletoConN(int n) => 'Rosa al completo: $n giocatori.';
  @override
  String plantillaDeMax(int n, int max) => 'Rosa: $n di $max giocatori.';
  @override
  String faltanFichajesParaMinimo(int n) => 'Mancano $n ingaggi per il minimo.';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      'Le altre 29 squadre giocano con $max. Con $n puoi iniziare, ma sei indietro di $atras.';
  @override
  String sinRecambioEn(String lista) => 'Nessun cambio in: $lista.';
  @override
  String get yaNoNegocia => 'Non negozia più';
  @override
  String negociarConN(int n) => 'Negozia ($n)';
  @override
  String ofertaA(String nombre) => 'Offerta a $nombre';
  @override
  String pideAlAnio(String cantidad) => 'Chiede $cantidad all\'anno';
  @override
  String sueldoLabel(String cantidad) => 'Stipendio: $cantidad';
  @override
  String get insultoOferta => 'Lo prenderà come un insulto.';
  @override
  String get ofertaImprobable =>
      'Molto improbabile che accetti così: lo stipendio, gli anni o entrambi sono insufficienti.';
  @override
  String get ofertaSePuedePensar =>
      'Potrebbe pensarci; non è del tutto convinto.';
  @override
  String get ofertaProbableAceptar => 'È probabile che accetti.';
  @override
  String get ofertaSeguraAceptar => 'Quasi certo che dirà di sì.';
  @override
  String get aniosLabelDosPuntos => 'Anni: ';
  @override
  String get tituloRenovaciones => 'Rinnovi';
  @override
  String get ningunContratoSeAcaba =>
      'Nessun contratto in scadenza: la rosa resta legata per un altro anno.';
  @override
  String continuarConNAgenciaLibre(int n) =>
      'Continua ($n vanno in free agency)';
  @override
  String get seAcaboLaNegociacion => 'Trattativa\nconclusa';
  @override
  String ofrecerConN(int n) => 'Offri ($n)';
  @override
  String get cerramosElTraspaso => 'Chiudiamo lo scambio?';
  @override
  String get tituloOfertasRecibidasScreen => 'Offerte ricevute';
  @override
  String get nadieTePideNadaAhora =>
      'Al momento nessuno ti ha proposto nulla. Continua a simulare: le offerte arrivano durante la stagione.';
  @override
  String get ofertaAnterior => 'Offerta precedente';
  @override
  String get ofertaSiguiente => 'Offerta successiva';
  @override
  String ofertaNDeM(int n, int m) => 'Offerta $n di $m';
  @override
  String aniosDeContrato(int n) => n == 1 ? '1 anno' : '$n anni';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios · $millones all\'anno';
  @override
  String get tePiden => 'Ti chiedono';
  @override
  String get teOfrecen => 'Ti offrono';
  @override
  String get contraofertar => 'Controproposta';
  @override
  String get mejorNo => 'Meglio di no';
  @override
  String get traspasoCerradoSimple => 'Scambio concluso.';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones =>
      'La scadenza degli scambi è passata: non si possono chiudere altre operazioni questa stagione.';
  @override
  String quienSeLlevaA(String nombre) => 'Chi prenderebbe $nombre?';
  @override
  String quienSeLlevaPaquete(int n) =>
      'Chi prenderebbe il pacchetto da $n pezzi?';
  @override
  String get ningunEquipoTeDariaNada =>
      'Nessuna squadra ti darebbe nulla che valga la pena in cambio.';
  @override
  String get noTienesConQueConvencer =>
      'Non hai nulla per convincerli: né la tua rosa né le tue scelte bastano senza smembrarti.';
  @override
  String get tituloTraspasos => 'Scambi';
  @override
  String get fechaLimiteTraspasosBanner =>
      'La scadenza degli scambi è già passata questa stagione: puoi continuare a guardare il mercato, ma non chiudere nulla fino al prossimo anno.';
  @override
  String get noCuadraMeteATercero => 'Non torna? Aggiungi una terza squadra';
  @override
  String get cerrarTraspasoBtn => 'Chiudi scambio';
  @override
  String get tuEquipoLabel => 'La tua squadra';
  @override
  String get tercerEquipoLabel => 'Terza squadra';
  @override
  String get rivalLabel => 'Avversario';
  @override
  String get buscarQuienCompraria => 'Cerca chi lo comprerebbe';
  @override
  String get buscarQueDarPorEl => 'Cerca cosa servirebbe per prenderlo';
  @override
  String anadirDe(String equipo) => 'Aggiungi da $equipo';
  @override
  String get eleccionesDeDraft => 'Scelte al draft';
  @override
  String get yaHasPuestoTodo =>
      'Hai già messo sul tavolo tutto ciò che questa squadra aveva disponibile.';
  @override
  String get sacarDeLaOperacion => 'Rimuovi dall\'operazione';
  @override
  String get noCuadraMeteATerceroLarga =>
      'Non torna?\nAggiungi una terza squadra';
  @override
  String get anadirEquipoBtn => 'Aggiungi squadra';
  @override
  String get tocaParaElegirJugadoresOPicks =>
      'Tocca per scegliere\ngiocatori o scelte';

  @override
  String get mercadoCerradoNoSeBuscan =>
      'Il mercato è chiuso: la scadenza degli scambi è passata. Non si possono cercare operazioni fino al prossimo anno.';
  @override
  String get tituloLegado => 'Eredità';
  @override
  String get explicacionPuntuacionCarreraTooltip =>
      'Cosa significa il punteggio di carriera';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => 'Maglie ritirate';
  @override
  String get pestanaLideresHistoricos => 'Record all-time';
  @override
  String get camisetaRetiradaSingular => 'Maglia ritirata';
  @override
  String get unDorsalQueNoVolvera => 'Un numero che non verrà più indossato';
  @override
  String get dorsalesQueNoVolveran => 'Numeri che non verranno più indossati';
  @override
  String get tituloPartidosDeLaSerie => 'Partite della serie';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => 'Partita $n: $local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof => 'Un nuovo nome entra nella Hall of Fame.';
  @override
  String nNombresNuevosHof(int n) =>
      '$n nuovi nomi entrano nella Hall of Fame.';
  @override
  String entroEnAnio(int anio) => 'Entrato nel $anio';
  @override
  String get queEsPuntuacionCarrera => 'Cos\'è il punteggio di carriera?';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      'Riassume l\'intera carriera di un giocatore, non un semplice numero isolato:\n\n• Premi individuali (MVP, Miglior Difensore, quintetti ideali, Rookie dell\'Anno, Giocatore più Migliorato).\n• Anelli da campione e titoli della Coppa.\n• Il picco di livello raggiunto.\n• I punti, gli assist e i rimbalzi accumulati, in base a quante stagioni ha giocato.\n\nServono almeno 6 stagioni giocate e superare una soglia per entrare: un titolare solido senza premi non basta, deve essere stato davvero importante.';
  @override
  String get entendido => 'Capito';
  @override
  String noSePudoCargarHof(String error) =>
      'Impossibile caricare la Hall of Fame.\n$error';
  @override
  String get todaviaNadieEnHof =>
      'Non c\'è ancora nessuno nella Hall of Fame. Entrano solo giocatori già ritirati con una carriera delle grandi: premi, anelli e tanti anni ad alto livello.';
  @override
  String get nuevoChip => 'NUOVO';

  @override
  String get enActivoLeyenda => 'In attività: può ancora salire in classifica';
  @override
  String get todaviaNoHayEstadisticas =>
      'Non ci sono ancora statistiche da mostrare.';
  @override
  String noSePudieronCargarCamisetas(String error) =>
      'Impossibile caricare le maglie ritirate.\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga =>
      'Non è ancora stata ritirata nessuna maglia nella lega. Quando una leggenda si ritira potrai onorarla.';
  @override
  String get franquiciaLabel => 'Franchigia';
  @override
  String get todaLaLigaOpcion => 'Tutta la lega';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) =>
      '$equipo non ha ancora ritirato nessuna maglia.';
  @override
  String get tuEquipoBadge => 'LA TUA SQUADRA';
  @override
  String get retiradaRealDeLaFranquicia => 'Ritiro reale della franchigia';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      'Ritirata nella $etiquetaTemporada';
  @override
  String nPartidos(int n) => n == 1 ? '1 partita' : '$n partite';
  @override
  String get enElVestuario => 'Nello spogliatoio';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => 'Miglior Difensore';
  @override
  String get premioRookieDelAno => 'Rookie dell\'Anno';
  @override
  String get premioMasMejorado => 'Giocatore più Migliorato';
  @override
  String get premioPrimerQuinteto => 'Miglior Quintetto';
  @override
  String get premioSegundoQuinteto => 'Secondo Quintetto';
  @override
  String get risingStars => 'Rising Stars';
  @override
  String premioMvpAllStar(String allStar) => 'MVP dell\'$allStar';
  @override
  String premioMvpRisingStars(String risingStars) => 'MVP del $risingStars';
  @override
  String get tituloPremiosDeLaTemporada => 'Premi della stagione';
  @override
  String noSePudieronCargarPremios(String error) =>
      'Impossibile caricare i premi.\n$error';
  @override
  String get verCalendarioBtn => 'Vedi calendario';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '$pts pt, $ast ast, $reb rmb';

  @override
  String temporadaN(int n) => 'Stagione $n';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      'Inizia la stagione $n ($anioInicio-$anioFin)';
  @override
  String get plantillaHaCambiadoAviso =>
      'La tua rosa è cambiata: controllala prima della prima partita — è stata preparata una formazione automatica.';
  @override
  String get tusEleccionesDelDraft => 'Le tue scelte al draft';
  @override
  String get seRetiranDeTuEquipo => 'Si ritirano dalla tua squadra';
  @override
  String cuelgaLasBotasCon(int edad, int media) =>
      'Appende le scarpette al chiodo a $edad anni, valutazione $media';
  @override
  String get hanDadoUnPasoAdelante => 'Hanno fatto un passo avanti';
  @override
  String get empiezanABajar => 'Iniziano a calare';
  @override
  String get topDelDraft => 'Top del draft';
  @override
  String get movimientosEnLaLiga => 'Movimenti nella lega';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA riceve $jugadorB ($posicionB)';
  @override
  String get tambienSeRetiran => 'Si ritirano anche';
  @override
  String yNMas(int n) => 'e altri $n';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion · valutazione $media · ';

  @override
  String camisetaDeXRetirada(String nombre) => 'Maglia di $nombre ritirata.';
  @override
  String get tituloSeRetiran => 'Si ritirano';
  @override
  String get estaTemporadaNoSeRetiraNadie =>
      'Questa stagione nessuno si ritira.';
  @override
  String get restoDeLaLiga => 'Resto della lega';
  @override
  String get suCamisetaYaRetiradaSola =>
      ' · la sua maglia è già stata ritirata da sola (leggenda reale)';
  @override
  String get camisetaRetiradaSufijo => ' · maglia ritirata';

  @override
  String get tituloResultadoPartido => 'Risultato della partita';
  @override
  String get columnaTotal => 'Totale';
  @override
  String get columnaJugador => 'Giocatore';
  @override
  String get columnaMin => 'Min';
  @override
  String get columnaPts => 'Pt';
  @override
  String get columnaAst => 'Ass';
  @override
  String get columnaReb => 'Rmb';
  @override
  String get prefijoCuarto => 'Q';
  @override
  String get prefijoProrroga => 'P';

  @override
  String get ordenPotencial => 'Potenziale';
  @override
  String get ordenMediaDesc => 'Valutazione ↓';
  @override
  String get ordenMediaAsc => 'Valutazione ↑';
  @override
  String get tituloDraft => 'Draft';
  @override
  String get eligiendoElRestoDeEquipos =>
      'Le altre squadre stanno scegliendo...';
  @override
  String get queElijaLaCpuPorMi => 'Fai scegliere alla CPU per me';
  @override
  String get draftCompletado => 'Draft completato';
  @override
  String eleccionNumero(int n) => 'Scelta numero $n';
  @override
  String get teTocaElegir => 'Tocca a te scegliere!';
  @override
  String get ordenarPorLabel => 'Ordina per: ';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      'I quarti di finale della $nbaCup vengono definiti non appena termina la fase a gironi di tutta la lega.';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      'La Finale si gioca dal calendario: se sei finalista è segnata come un altro giorno della tua stagione.';
  @override
  String get cuartosDeFinalLabel => 'Quarti di finale';
  @override
  String get semifinalLabel => 'Semifinale';
  @override
  String finalDeLaCopaLabel(String nbaCup) => 'Finale della $nbaCup';
  @override
  String get cuartosRondaLabel => 'Quarti';
  @override
  String get finalRondaLabel => 'Finale';
  @override
  String get pendienteLabel => 'In attesa';

  @override
  String get tituloResumenDeLaTemporada => 'Riepilogo della stagione';
  @override
  String noSePudoCargarResumen(String error) =>
      'Impossibile caricare il riepilogo.\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => 'Stagione $etiqueta';
  @override
  String get pestanaBalance => 'Bilancio';
  @override
  String puestoEnConferencia(String conferencia) => 'Posizione a $conferencia';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '#$puesto della lega';
  @override
  String get puntosPorPartidoLabel => 'Punti a partita';
  @override
  String encajadosLabel(String valor) => 'subiti $valor';
  @override
  String get diferenciaLabel => 'Differenza';
  @override
  String get porPartidoLabel => 'a partita';
  @override
  String get mejorRachaLabel => 'Miglior striscia';
  @override
  String get victoriasSeguidasLabel => 'vittorie consecutive';
  @override
  String get peorRachaLabel => 'Peggior striscia';
  @override
  String get derrotasSeguidasLabel => 'sconfitte consecutive';
  @override
  String get mejorVictoriaLabel => 'Miglior vittoria';
  @override
  String get peorDerrotaLabel => 'Peggior sconfitta';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos partite · $pct% di vittorie';
  @override
  String get todaviaNoHayClasificacion => 'Non c\'è ancora una classifica.';
  @override
  String get columnaPJ => 'PG';
  @override
  String posicionMedia(String posicion, int media) =>
      '$posicion · valutazione $media';

  @override
  String get allStarSubtituloPendiente =>
      'Si gioca durante la pausa di febbraio. Simula fino al weekend delle stelle per vederlo.';
  @override
  String get risingStarsSubtituloPendiente =>
      'I migliori rookie contro quelli del secondo anno, nello stesso weekend.';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      'Il voto si apre quando la palla comincia a rotolare. Giocando le giornate vedrai chi si sta guadagnando il posto e con quanti voti.';
  @override
  String get verEstadisticasBtn => 'Vedi statistiche';
  @override
  String mvpConNombre(String nombre) => 'MVP · $nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) =>
      '$pts pt · $ast ass · $reb rmb';
  @override
  String escrutadoPorcentaje(int pct) => 'Scrutinato il $pct% dei voti...';
  @override
  String get recuentoCerradoAviso =>
      'Scrutinio chiuso: questi sono stati i prescelti.';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      'Votazione aperta, con il $pct% della stagione giocato. Continua a simulare e i voti si muoveranno.';
  @override
  String get votacionFinalLabel => 'Voto finale';
  @override
  String get votacionDeAficionadosLabel => 'Voto dei tifosi';
  @override
  String conferenciaConNombre(String conferenciaLabel) =>
      'Conference $conferenciaLabel';
  @override
  String get titularesLabel => 'Titolari';
  @override
  String get suplentesLabel => 'Riserve';
  @override
  String get seQuedanFueraLabel => 'Rimangono fuori';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion · valutazione $valoracion';

  @override
  String get noLlegoACompletarNingunaTemporada =>
      'Non ha mai completato una stagione con te.';
  @override
  String get tituloTrayectoria => 'Percorso';
  @override
  String get tituloPalmares => 'Palmarès';
  @override
  String get noRetirarElDorsal => 'Non ritirare il numero';
  @override
  String get retirarSuCamiseta => 'Ritira la maglia';
  @override
  String get mvpFinalesCorto => 'MVP delle Finali';
  @override
  String get mvpDeLasFinalesLabel => 'MVP delle Finali';
  @override
  String quintetosAllNba(int n) => '$n quintetti ideali';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n $etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => n == 1 ? '1 $nbaCup' : '$n Coppe';
  @override
  String get premioCampeonDeLaNba => 'Campione della lega';
  @override
  String get premioTercerQuinteto => 'Terzo Quintetto';
  @override
  String get premioMaximoAnotador => 'Miglior marcatore';
  @override
  String get premioMasMejoradoCorto => 'Più Migliorato';
  @override
  String get sinTitulosNiPremiosCarreraNba =>
      'Nessun titolo o premio nella sua carriera.';
  @override
  String get sinTitulosNiPremiosIndividuales =>
      'Nessun titolo o premio individuale.';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas stagioni · $posicion · $partidos partite';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      'Totali: $pts pt · $ast ass · $reb rmb';
  @override
  String temporadasPreviasAviso(int n) =>
      '$n di queste prima che tu prendessi il comando: di quelle non ci sono statistiche, le medie qui sotto sono della tua era.';
  @override
  String get antesDeTuPartidaTitulo => 'Prima della tua partita';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '$n ${n == 1 ? 'stagione' : 'stagioni'} già giocate quando hai preso in mano la squadra.';
  @override
  String get produccionDeReferenciaAviso =>
      'La sua produzione di riferimento all\'inizio della partita. Di quegli anni non ci sono statistiche partita per partita.';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      'Di $nombre non ci sono statistiche di carriera: viene da un\'epoca precedente a quella coperta dai dati del gioco. Il suo posto nella storia c\'è, i numeri no.';
  @override
  String get suCarreraEnLaNbaReal => 'La sua carriera nella realtà';
  @override
  String conEquipoEnLaNbaReal(String equipo) => 'Con $equipo nella realtà';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas stagioni · $partidos partite';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde a $hasta · $partidos partite';
  @override
  String rangoPartidos(String rango, int partidos) =>
      '$rango · $partidos partite';
  @override
  String temporadaMinuscula(int n) => 'stagione $n';

  @override
  String get nadieTePropuestoNadaAhora =>
      'Al momento nessuno ti ha proposto nulla';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores =>
      'Una squadra vuole un tuo giocatore';
  @override
  String nEquiposHanPreguntado(int n) =>
      '$n squadre hanno chiesto informazioni sui tuoi giocatori';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) =>
      'Tabellone e risultati della $nbaCup';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos =>
      'Si sblocca al termine della fase a gironi';
  @override
  String get premiosDeFinDeTemporadaSubtitulo => 'Premi di fine stagione';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular =>
      'Si sblocca al termine della regular season';
  @override
  String get bracketDeEliminatorias => 'Tabellone dei playoff';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame e $camisetas';
  @override
  String get salarialLabel => 'Monte ingaggi';

  @override
  String get sigueDondeLoDejaste => 'Riprendi da dove avevi lasciato';
  @override
  String get empiezaTuCarrera => 'Inizia la tua carriera';
  @override
  String get enQueRanuraQuieresEmpezar => 'In quale slot vuoi iniziare?';
  @override
  String get eligeLaPartidaQueQuieresCargar => 'Scegli la partita da caricare';
  @override
  String get nuevaPartidaBtn => 'Nuova partita';
  @override
  String get cargarPartidaBtn => 'Carica partita';
  @override
  String sobrescribirLaPartidaN(int n) => 'Sovrascrivere la partita $n?';
  @override
  String get sePerderaEnteraAviso =>
      'Quello slot ha già una carriera in corso che andrà persa del tutto: rose, calendario e palmarès. Non si può annullare.';
  @override
  String get sobrescribirBtn => 'Sovrascrivi';
  @override
  String get eligeTuEquipoTitulo => 'Scegli la tua squadra';
  @override
  String borrarLaPartidaN(int n) => 'Eliminare la partita $n?';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      'Andrà persa tutta la carriera di $nombre: rose, calendario, palmarès, leggende e maglie ritirate. Non si può annullare.';
  @override
  String get borrarBtn => 'Elimina';
  @override
  String get lasTresRanurasOcupadasAviso =>
      'I tre slot sono tutti occupati: eliminane uno per iniziare da capo, oppure continua uno di quelli che hai già.';
  @override
  String get ranuraDeVersionCompleta => 'Slot della versione completa';
  @override
  String partidaNumero(int n) => 'PARTITA $n';
  @override
  String get borrarEstaPartidaTooltip => 'Elimina questa partita';
  @override
  String get ranuraVaciaLabel => 'Slot vuoto';
  @override
  String get empezarBtn => 'Inizia';

  @override
  String get lesionLabel => 'Infortunio';
  @override
  String get recibesLabel => 'Ricevi';
  @override
  String get entregasLabel => 'Cedi';
  @override
  String get traspasarBtn => 'Scambia';
  @override
  String get potencialElite => 'Elite';
  @override
  String get potencialMuyAlto => 'Molto alto';
  @override
  String get potencialAlto => 'Alto';
  @override
  String get potencialMedio => 'Medio';
  @override
  String get potencialBajo => 'Basso';
  @override
  String potencialTooltip(String etiqueta) => 'Potenziale: $etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => 'Torna al menu principale';
  @override
  String get volverAInicioTooltip => 'Torna alla schermata iniziale';

  @override
  String get margenSalarialEvento => 'Spazio salariale';

  @override
  String get tuFranquiciaSeccion => 'La tua franchigia';

  @override
  String get proximoPartidoTitulo => 'Prossima partita';

  @override
  String get enCasaLabel => 'Casa';

  @override
  String get fueraLabel => 'Trasferta';

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => 'Sponsor';
  @override
  String get explicacionPatrocinadores =>
      "Ogni sponsorizzazione ha più offerte: più lungo è il contratto, meno "
      "paga all'anno. Quello che firmi occupa quella categoria fino alla "
      "scadenza.";
  @override
  String get patrocinioEstadioLabel => 'Sponsor del palazzetto';
  @override
  String get patrocinioCamisetaLabel => 'Sponsor di maglia';
  @override
  String get patrocinioBebidaLabel => 'Sponsor della ristorazione';
  @override
  String get patrocinioOcioLabel => 'Sponsor della comunità';
  @override
  String fundadoEnAnio(int anio) => 'Fondata nel $anio';
  @override
  String get alAnioSufijo => "all'anno";
  @override
  String sinPatrocinioFirmado(int ofertas) =>
      ofertas == 1 ? 'Non firmato · 1 offerta' : 'Non firmato · $ofertas offerte';
  @override
  String margenPatrocinio(String importe) => '+$importe di margine salariale';
  @override
  String get patrocinadoresBloqueados =>
      'Gli sponsor sono della versione completa. Guarda un video e li hai tutti e quattro per questa stagione.';
  @override
  String get verVideoPatrocinadores => 'GUARDA IL VIDEO E SBLOCCA';
  @override
  String get videoSinTerminar =>
      'Il video non è stato visto per intero, quindi restano bloccati. Puoi riprovare.';

  @override
  String get modoFranquiciaOpcion => 'Modalità Franchigia';
  @override
  String get modoCarreraOpcion => 'Modalità Giocatore';

  @override
  String get crearJugadorTitulo => 'Crea il tuo giocatore';
  @override
  String get apellidoLabel => 'Cognome';
  @override
  String get dorsalLabel => 'Numero';
  @override
  String get posicionLabel => 'Ruolo';
  @override
  String get nacionalidadLabel => 'Nazionalità';
  @override
  String get confirmarIdentidadBtn => 'Conferma identità';
  @override
  String get cadenciaLabel => 'Ogni quanto decidi?';
  @override
  String get cadenciaDescripcion =>
      'La carriera si ferma con questa frequenza per chiederti di '
      'eventi, offerte di squadra, ecc. Gli anni in mezzo si risolvono '
      'da soli.';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => 'Ogni anno',
        2 => 'Ogni 2 anni',
        _ => 'Ogni 3 anni',
      };

  @override
  String get ofertaJuvenilTitulo => 'Offerta giovanile';
  @override
  String get ofertaJuvenilDescripcion =>
      'Organizzazioni giovanili del tuo paese ti vogliono nel loro progetto. Scegli dove inizia la tua carriera.';
  @override
  String ficharPorBtn(String organizacion) => 'Firma con $organizacion';

  @override
  String get avanzarTemporadaBtn => 'Avanza stagione';
  @override
  String get entrarAlDraftBtn => 'Entra nel draft';

  @override
  String get edadLabel => 'Età';
  @override
  String get mediaLabel => 'Media';
  @override
  String get potencialLabel => 'Potenziale';
  @override
  String get valorLabel => 'Valore';
  @override
  String get vitrinaVaciaLabel => 'Bacheca vuota';
  @override
  String get equipoActualLabel => 'Squadra';
  @override
  String get organizacionActualLabel => 'Organizzazione';

  @override
  String get carreraRetiradaTitulo => 'Carriera finita';
  @override
  String get entraEnHallDeLaFamaMensaje => 'Entri nella Hall of Fame!';
  @override
  String get noEntraEnHallDeLaFamaMensaje => 'Non entri nella Hall of Fame.';
  @override
  String seRetiraMensaje(int edad) => 'Si ritira a $edad anni.';
  @override
  String cambioDeEquipoMensaje(String equipo) => 'Nuova squadra: $equipo.';
  @override
  String get decisionDeEquipoTitulo => 'Cosa fai questa stagione?';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => 'Resta a $equipo';

  @override
  String get comprarCompletaTitulo => 'Versione completa';
  @override
  String get comprarCompletaExplicacion =>
      "Un pagamento unico sblocca il gioco intero per sempre su questo account: le tue tre carriere in parallelo, simulare l'intera stagione in un colpo solo, sponsor sempre sbloccati e niente pubblicità.";
  @override
  String get comprarCompletaColumnaGratis => 'Gratis';
  @override
  String get comprarCompletaColumnaCompleta => 'Completa';
  @override
  String get comprarCompletaFilaRanuras => 'Slot di salvataggio';
  @override
  String get comprarCompletaFilaRanurasGratis => '1';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3';
  @override
  String get comprarCompletaFilaSimular => "Simulare l'intera stagione";
  @override
  String get comprarCompletaFilaSimularGratis => 'No';
  @override
  String get comprarCompletaFilaSimularCompleta => 'Sì';
  @override
  String get comprarCompletaFilaPatrocinadores => 'Sponsor';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis => 'Un video a stagione';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta =>
      'Sempre sbloccati';
  @override
  String get comprarCompletaFilaAnuncios => 'Pubblicità';
  @override
  String get comprarCompletaFilaAnunciosGratis =>
      'A ogni cambio di stagione';
  @override
  String get comprarCompletaFilaAnunciosCompleta => 'Nessuna';
  @override
  String get comprarBtn => 'Acquista';
  @override
  String get restaurarCompraBtn => 'Ripristina acquisto';
  @override
  String get restaurarSinCompraPreviaMensaje =>
      'Nessun acquisto trovato su questo account.';
  @override
  String get avisoVersionCompletaTitulo =>
      'Questo fa parte della versione completa';
  @override
  String get verVersionCompletaBtn => 'Vedi la versione completa';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      'Questo slot fa parte della versione completa: acquistala per portare avanti le tue tre carriere in parallelo.';
  @override
  String get premioMvpFinales => 'MVP delle Finali';
  @override
  String get riesgoSegura => 'Sicura';
  @override
  String get riesgoArriesgada => 'Rischiosa';
  @override
  String get riesgoMuyArriesgada => 'Molto rischiosa';
  @override
  String get situacionAspirante => 'In corsa per il titolo';
  @override
  String get situacionPlayoffs => 'Squadra da playoff';
  @override
  String get verLogroJugador => 'Vedi obiettivo';
  @override
  String get rolPrevistoJugadorLabel => 'Ruolo previsto';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => 'Stella',
    RolPrevistoJugador.titular => 'Titolare',
    RolPrevistoJugador.rotacion => 'Rotazione',
    RolPrevistoJugador.suplente => 'Riserva',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '$minutos min/partita previsti';
  @override
  String get situacionReconstruccion => 'In ricostruzione';
  @override
  String get convocatoriaTitulo => 'Convocazione in nazionale';
  @override
  String get irConLaSeleccionBtn => 'Vai in nazionale';
  @override
  String get primasSeleccionJugador => 'Premi della nazionale';
  @override
  String get primaCobradaSeleccionJugador => 'Premio ricevuto';
  @override
  String get descansarVeranoBtn => 'Rinuncia e riposa';
  @override
  String get retirarmeBtn => 'Ritirarmi';
  @override
  String get retirarmeConfirmacion => 'Appendi le scarpe al chiodo? Non si torna indietro.';
  @override
  String get seguirJugandoBtn => 'Continua a giocare';
  @override
  String get gananciasLabel => 'Guadagni';
  @override
  String get mejorMediaLabel => 'Miglior valore';
  @override
  String get puestoDraftLabel => 'Draft';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      '$equipo ti ha scelto al numero $puesto del draft.';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias-$derrotas · $puestoº nella conference';
  @override
  String campeonDeLaLiga(String equipo) =>
      'Campione: $equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '$puntos punti a partita nei playoff';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      'Il tuo Paese conta su di te: $torneo $anio. Se vai, inizierai la stagione più stanco; se riposi, più fresco.';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas stagioni · $partidos partite';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? 'Miglior marcatore di sempre' : '$nº miglior marcatore di sempre';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? 'Miglior assistman di sempre' : '$nº miglior assistman di sempre';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? 'Miglior rimbalzista di sempre' : '$nº miglior rimbalzista di sempre';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          'Fuori dai playoff',
        1 =>
          'Eliminati al primo turno',
        2 =>
          'Eliminati in semifinale di conference',
        3 =>
          'Eliminati in finale di conference',
        4 =>
          'Finali perse',
        _ =>
          'Campioni della lega!',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          'Infortunio lieve: $partidos partite saltate',
        GravedadLesion.media =>
          'Infortunio serio: $partidos partite saltate',
        GravedadLesion.grave =>
          'Infortunio grave: $partidos partite saltate. Lascerà il segno',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          'Un infortunio lieve ti ha fermato qualche giorno',
        GravedadLesion.media =>
          'Un infortunio serio ti è costato mesi',
        GravedadLesion.grave =>
          'Un infortunio grave ti ha tenuto fuori quasi tutto l\'anno',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          'Mondiale',
        TorneoSeleccion.juegos =>
          'Torneo olimpico',
        TorneoSeleccion.eurobasket =>
          'EuroBasket',
        TorneoSeleccion.americup =>
          'AmeriCup',
        TorneoSeleccion.asiaCup =>
          'Coppa d\'Asia',
      };
  @override
  String nombreDePuesto(PuestoSeleccion puesto) => switch (puesto) {
        PuestoSeleccion.oro =>
          'Oro',
        PuestoSeleccion.plata =>
          'Argento',
        PuestoSeleccion.bronce =>
          'Bronzo',
        PuestoSeleccion.cuarto =>
          'Quarto posto',
        PuestoSeleccion.cuartos =>
          'Eliminati ai quarti',
        PuestoSeleccion.grupos =>
          'Eliminati nella fase a gironi',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          'Leggenda della lega',
        VeredictoDeCarrera.estrella =>
          'Stella della lega',
        VeredictoDeCarrera.titular =>
          'Titolare affidabile',
        VeredictoDeCarrera.rotacion =>
          'Giocatore di rotazione',
        VeredictoDeCarrera.fondoDeArmario =>
          'La promessa mancata',
      };

  @override
  String get estiloDeJuego => 'Stile di gioco';
  @override
  String get estiloAutomatico => 'Automatico';
  @override
  String get estiloAutomaticoDetalle => 'La squadra gioca come conviene di più al tuo quintetto in ogni partita.';
  @override
  String get mentalidad => 'Mentalità';
  @override
  String get ritmo => 'Ritmo';
  @override
  String get encajaBien => 'Adatto alla tua squadra';
  @override
  String get encajaNormal => 'Non aiuta e non guasta';
  @override
  String get encajaMal => 'Non adatto alla tua squadra';
  @override
  String get tutorial => 'Tutorial';
  @override
  String get tutorialPregunta => 'Vuoi il tutorial?';
  @override
  String get tutorialPreguntaDetalle => 'Giochi una stagione vera e ogni schermata ti viene spiegata la prima volta che la apri.';
  @override
  String get tutorialSi => 'Sì, con tutorial';
  @override
  String get tutorialNo => 'Non serve';
  @override
  String get tutorialDejar => 'Lascia il tutorial';
  @override
  String get tutorialSiguiente => 'Tutorial · continua da qui';
  @override
  String get tuTemporada => 'La tua stagione';
  @override
  String get resumenFinalGestion => "Bilancio carriera";
  @override
  String retiroPorLimite(int temporadas) => "Hai raggiunto il limite di $temporadas stagioni. È il momento di ritirarti e celebrare la tua eredità.";
  @override
  String get legadoRegistroAviso => "Il bilancio conta le partite registrate, senza stimare le statistiche precedenti a questa funzione.";
  @override
  String legadoTemporadas(int n) => "Stagioni: $n";
  @override
  String legadoPlantilla(int n) => "Giocatori della tua franchigia: $n";
  @override
  String legadoTrofeos(int liga, int copa) => "Titoli: $liga · Coppe: $copa";

  @override
  String get compartir => 'Condividi';
  @override
  String get noSePudoCompartir => 'Impossibile condividere l\'immagine.';
  @override
  String get maximoAnotadorLabel => 'Miglior marcatore';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Difensiva',
        Mentalidad.equilibrada => 'Equilibrata',
        Mentalidad.ofensiva => 'Offensiva',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Subisci meno punti, ma ne segni anche meno. Per squadre che difendono meglio di come attaccano.',
        Mentalidad.equilibrada => 'Né chiusi dietro né tutti avanti.',
        Mentalidad.ofensiva => 'Segni di più, ma subisci anche di più. Per squadre che attaccano meglio di come difendono.',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Equilibrato',
        EstiloDeAtaque.triples => 'Tiri da tre',
        EstiloDeAtaque.interior => 'Gioco interno',
        EstiloDeAtaque.estrella => 'Per la stella',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'La palla gira senza cercare nessuno in particolare.',
        EstiloDeAtaque.triples => 'Comandano i tiratori. Serve tiro da fuori in tutta la rotazione.',
        EstiloDeAtaque.interior => 'La palla va ai lunghi. Servono lunghi che segnino.',
        EstiloDeAtaque.estrella => 'Tutto passa dalla tua stella offensiva. Funziona se è molto più forte degli altri.',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Equilibrata',
        EstiloDeDefensa.perimetro => 'Perimetro',
        EstiloDeDefensa.interior => 'Interna',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Si difende allo stesso modo fuori e dentro.',
        EstiloDeDefensa.perimetro => 'Pressione sui tiratori. Servono buoni difensori esterni.',
        EstiloDeDefensa.interior => 'Area chiusa. Servono lunghi che difendano.',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Lento',
        Ritmo.normal => 'Normale',
        Ritmo.rapido => 'Veloce',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Meno possessi e gambe più fresche. Va bene ai veterani.',
        Ritmo.normal => 'Il ritmo di sempre.',
        Ritmo.rapido => 'Più possessi e più punti per tutti, ma i titolari si stancano prima. Per squadre giovani.',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => 'Non finita',
        ResultadoEnPlayoffs.fuera => 'Fuori dai playoff',
        ResultadoEnPlayoffs.playIn => 'Eliminazione al play-in',
        ResultadoEnPlayoffs.primeraRonda => 'Primo turno',
        ResultadoEnPlayoffs.semifinales => 'Semifinali di conference',
        ResultadoEnPlayoffs.finalConferencia => 'Finale di conference',
        ResultadoEnPlayoffs.finalista => 'Secondo posto',
        ResultadoEnPlayoffs.campeon => 'Campioni',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      'Bilancio: $victorias-$derrotas con $equipo nel $temporada. Sai fare meglio?';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: 'Scegli la squadra',
            texto: 'La valutazione dice quanto è forte ognuna. Con una buona lotti subito per l\'anello; con una debole dovrai costruire. Qui la presidenza è tua: nessuno può cacciarti.'
          ),
        PasoTutorial.alineacion => (
            titulo: 'Il tuo quintetto',
            texto: 'Ogni ruolo ha un titolare e una riserva. Usa il pulsante della formazione automatica per partire in fretta e cambia ciò che vuoi. Oltre i 34 minuti i giocatori si stancano. In basso scegli le stelle e il sesto uomo.'
          ),
        PasoTutorial.estilo => (
            titulo: 'Come gioca la squadra',
            texto: 'Nessuno stile è migliore di un altro: dipende dai tuoi giocatori. L\'indicazione su ogni opzione dice se è adatta alla rosa. Se non vuoi complicarti, lascia Automatico.'
          ),
        PasoTutorial.patrocinadores => (
            titulo: 'Gli sponsor',
            texto: 'Ogni estate scegli chi mette i soldi. Quello che danno si aggiunge a quanto puoi spendere in stipendi.'
          ),
        PasoTutorial.menu => (
            titulo: 'Il tuo ufficio',
            texto: 'Da qui gestisci tutta la squadra. In alto vedi come vai e quanto paghi in stipendi. Ti indicherò dove proseguire, ma entra dove vuoi: ogni schermata si spiega la prima volta.'
          ),
        PasoTutorial.entrenador => (
            titulo: 'L\'allenatore',
            texto: 'Aiuta in attacco, in difesa o nella crescita dei giovani. Puoi cambiarlo, ma il suo stipendio esce dagli stessi soldi dei giocatori.'
          ),
        PasoTutorial.clasificacion => (
            titulo: 'La classifica',
            texto: 'Le prime sei di ogni conference vanno dirette ai playoff. Dalla settima alla decima si giocano gli ultimi due posti nel play-in.'
          ),
        PasoTutorial.traspasos => (
            titulo: 'Gli scambi',
            texto: 'Scegli una squadra, cosa dai e cosa chiedi. Gli stipendi devono combaciare e ogni squadra vuole cose diverse: alcune cercano giovani e scelte del draft, altre vogliono vincere subito. A febbraio il mercato chiude.'
          ),
        PasoTutorial.ofertas => (
            titulo: 'Offerte ricevute',
            texto: 'Quando un\'altra squadra vuole un tuo giocatore lo vedi qui. Puoi accettare, rifiutare o chiedere altro in cambio.'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: 'I free agent',
            texto: 'Qui ci sono i giocatori senza squadra. Utile per coprire un buco o un infortunio lungo, se hai ancora posto e soldi per gli stipendi.'
          ),
        PasoTutorial.calendario => (
            titulo: 'Il calendario',
            texto: 'Qui si gioca. Vai partita per partita o avanza di molte insieme. Se succede qualcosa di importante, come un infortunio o un\'offerta, ricevi un avviso e decidi tu.'
          ),
        PasoTutorial.nbaCup => (
            titulo: 'La coppa',
            texto: 'Alcune partite di inizio stagione valgono anche per la coppa. Le migliori passano all\'eliminazione diretta e giocano per un titolo a parte.'
          ),
        PasoTutorial.allStar => (
            titulo: 'L\'All-Star',
            texto: 'A febbraio giocano i migliori di ogni conference. Qui segui la votazione e poi com\'è finita la partita.'
          ),
        PasoTutorial.resumen => (
            titulo: 'Il riepilogo',
            texto: 'I tuoi numeri dell\'anno: serie, miglior e peggior partita e le statistiche di ogni giocatore. Guarda chi rende prima di rinnovare o scambiare.'
          ),
        PasoTutorial.premios => (
            titulo: 'I premi',
            texto: 'L\'MVP e gli altri premi della stagione regolare. Danno prestigio, ma quello che conta comincia ora: i playoff.'
          ),
        PasoTutorial.playoffs => (
            titulo: 'I playoff',
            texto: 'Serie al meglio delle sette: vince chi arriva prima a quattro. Puoi andare partita per partita. Prima di iniziare, controlla la formazione per eventuali infortuni.'
          ),
        PasoTutorial.legado => (
            titulo: 'L\'eredità',
            texto: 'La storia del tuo club: leggende, maglie ritirate e record. Ciò che vinci resta qui per sempre.'
          ),
        PasoTutorial.tarjeta => (
            titulo: 'Fine della stagione',
            texto: 'Ecco il tuo anno in un\'immagine, pronta da mandare a chi vuoi. Poi arriva l\'estate: rinnovi, draft e acquisti.'
          ),
        PasoTutorial.renovaciones => (
            titulo: 'I rinnovi',
            texto: 'A questi giocatori scade il contratto. Chi non rinnova se ne va gratis. Non serve tenere tutti: conserva i soldi per chi conta davvero.'
          ),
        PasoTutorial.draft => (
            titulo: 'Il draft',
            texto: 'I migliori giovani, a turno: le squadre peggiori scelgono prima. Guarda il potenziale oltre alla valutazione, perché servono alcuni anni per arrivare in alto.'
          ),
        PasoTutorial.pretemporada => (
            titulo: 'Ora sai giocare',
            texto: 'Ecco la tua squadra per il nuovo anno. Il tutorial finisce qui: da adesso tocca a te. Buona fortuna!'
          ),
      };

  @override
  String get logros => 'Obiettivi';

  @override
  String get logrosModoJugador => 'Traguardi giocatore';
  @override
  String get elegirModoPartida => 'Scegli una modalità di gioco';
  @override
  String get logrosYLegadoJugador => 'Traguardi e lascito';
  @override
  String get logrosGestion => 'Traguardi di gestione';
  @override
  String get salonFamaDetalleJugador => 'I giocatori entrano per meriti sportivi. Inaugura questa sala con il patrimonio delle tue carriere per esporre i tuoi membri.';

  @override
  String get compararLeyendasJugador => 'Confronta leggende';

  @override
  String get partidosGaleriaJugador => 'Partite giocate';

  @override
  String get patrimonioNetoJugador => 'Patrimonio netto';

  @override
  String get asistenciasPorPartidoJugador => 'Assist a partita';

  @override
  String get rebotesPorPartidoJugador => 'Rimbalzi a partita';

  @override
  String get equipoPersonalJugador => 'Staff personale';

  @override
  String get equipoPersonalDetalleJugador => 'Uno specialista per la prossima stagione. Nessun rinnovo automatico; annullabile prima di avanzare.';

  @override
  String get saldoCarreraJugador => 'Saldo della carriera';

  @override
  String get gastosPersonalJugador => 'Spese per specialisti';

  @override
  String get reservaPersonalJugador => 'Prenotazione in sospeso';

  @override
  String get saldoLegadoJugador => 'Patrimonio netto trasferito al lascito';

  @override
  String get contratarJugador => 'Ingaggia';

  @override
  String get cancelarReservaJugador => 'Annulla prenotazione';

  @override
  String get reservadoJugador => 'Prenotato';

  @override
  String get ingresosBrutosJugador => 'Entrate totali';

  @override
  String get fisioterapiaJugador => 'Fisioterapia';

  @override
  String get fisioterapiaDetalleJugador => 'Riduce del 15% il rischio base di infortunio nella stagione. Gli infortuni restano possibili.';

  @override
  String get preparacionJugador => 'Preparazione tecnica e fisica';

  @override
  String get preparacionDetalleJugador => 'Aggiunge 1 punto alla crescita annuale senza aumentare il potenziale nascosto.';

  @override
  String get representacionJugador => 'Rappresentanza';

  @override
  String get representacionDetalleJugador => 'Migliora del 5% il valore di mercato per i nuovi contratti, nei limiti salariali.';

  @override
  String get hazanasJugador => 'Imprese';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: 'Colpo al draft', detalle: 'Entra nella Hall of Fame dopo una scelta al secondo giro.'),
    HazanaJugador.lealtad => (titulo: 'Una sola maglia', detalle: 'Ritirati dopo almeno 10 stagioni con una sola squadra.'),
    HazanaJugador.regreso => (titulo: 'Ritorno a casa', detalle: 'Torna alla squadra della prima stagione dopo aver giocato altrove.'),
    HazanaJugador.novatoCampeon => (titulo: 'Matricola d’oro', detalle: 'Vinci il campionato nella prima stagione.'),
    HazanaJugador.dinastia => (titulo: 'Dinastia', detalle: 'Vinci tre campionati consecutivi con la stessa squadra.'),
    HazanaJugador.tripleCorona => (titulo: 'Tripla corona', detalle: 'Vinci campionato, MVP e MVP delle Finali nella stessa stagione.'),
    HazanaJugador.doblete => (titulo: 'Doppietta', detalle: 'Vinci coppa e campionato nella stessa stagione.'),
    HazanaJugador.renacer => (titulo: 'Rinascita', detalle: 'Vinci un campionato o MVP dopo una stagione con un grave infortunio.'),
    HazanaJugador.oro => (titulo: 'Oro nazionale', detalle: 'Vinci una medaglia d’oro con la nazionale.'),
    HazanaJugador.longevidad => (titulo: 'Instancabile', detalle: 'Ritirati a 40 anni o più dopo aver giocato nella lega.'),
    HazanaJugador.tripleDoble => (titulo: 'Tripla doppia', detalle: 'Mantieni una media di 10 punti, 10 assist e 10 rimbalzi in almeno 50 partite.'),
    HazanaJugador.tresCoronas => (titulo: 'Tre corone', detalle: 'Vinci campionati con tre squadre diverse.'),
  };

  @override
  String get museoJugador => 'Museo';

  @override
  String get museoSaldoJugador => 'Saldo disponibile';

  @override
  String get museoSalasJugador => 'Sale aperte';

  @override
  String get museoNivelJugador => 'Livello';

  @override
  String get museoAbrirJugador => 'Inaugura';

  @override
  String get museoAmpliarJugador => 'Amplia';

  @override
  String get museoCompletoJugador => 'Livello massimo';

  @override
  String get museoSinPiezasJugador => 'Non ci sono ancora pezzi da esporre.';

  @override
  String get museoFondosJugador => 'Saldo insufficiente';

  @override
  String get museoPiezasJugador => 'Pezzi esposti';
  @override
  String get museoVitrinaBasicaJugador => 'Vetrina di bronzo';
  @override
  String get museoVitrinaIluminadaJugador => 'Esposizione illuminata';
  @override
  String get museoVitrinaMonumentalJugador => 'Esposizione monumentale';

  @override
  String get museoCampeonesJugador => 'Sala dei campioni';

  @override
  String get museoPremiosJugador => 'Premi individuali';

  @override
  String get museoFamaJugador => 'Hall of Fame';

  @override
  String get museoRecordsJugador => 'Sala dei record';

  @override
  String get museoCamisetasJugador => 'Maglie leggendarie';

  @override
  String get museoInternacionalJugador => 'Sala internazionale';

  @override
  String get museoTemporadasJugador => 'Grandi stagioni';

  @override
  String get museoInmortalidadJugador => 'Sala degli immortali';

  @override
  String get museoRequisitoEstatuaJugador => 'Hall of Fame e 5 titoli, 3 MVP o 30.000 punti.';

  @override
  String get museoCopaJugador => 'Coppa';

  @override
  String get logrosGlobalesJugador => 'Globali';

  @override
  String get logrosPorCarreraJugador => 'Per carriera';

  @override
  String get galeriaLeyendasJugador => 'Galleria delle leggende';
  @override
  String get galeriaBasicaJugador => 'Galleria di base';
  @override
  String get galeriaCompletaJugador => 'Galleria completa';
  @override
  String get galeriaCompletaDetalleJugador => 'Sblocca schede dettagliate, statistiche, classifiche e confronti di tutte le leggende. Acquisto permanente con il patrimonio delle carriere.';

  @override
  String get carrerasCompletadasJugador => 'Carriere completate';

  @override
  String get nacionalidadesCompletadasJugador => 'Nazionalità rappresentate';

  @override
  String get temporadasCompletadasJugador => 'Stagioni completate';

  @override
  String get sinCarrerasJugador => 'Nessuna carriera giocatore.';

  @override
  String get sinLeyendasJugador => 'Fai ritirare un giocatore per inaugurare la galleria.';

  @override
  String get campeonatosJugador => 'Titoli';

  @override
  String get elegirCarreraJugador => 'Scegli carriera';
  @override
  String get logrosDetalle => 'Medaglie per ciò che ottieni in qualsiasi partita';
  @override
  String logroConseguido(int n) =>
      n == 1 ? 'Obiettivo raggiunto!' : 'Obiettivi raggiunti!';
  @override
  String nDeTotal(int llevas, int total) => '$llevas su $total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => 'Bronzo',
        Medalla.plata => 'Argento',
        Medalla.oro => 'Oro',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: 'Specialista di coppe',
            texto: 'Vinci la Coppa'
          ),
        Logro.primerAnillo => (
            titulo: 'Primo anello',
            texto: 'Vinci il titolo'
          ),
        Logro.bicampeon => (
            titulo: 'Due di fila',
            texto: 'Vinci due anelli consecutivi'
          ),
        Logro.doblete => (
            titulo: 'Doppietta',
            texto: 'Vinci il titolo e la Coppa nello stesso anno'
          ),
        Logro.dinastia => (
            titulo: 'Dinastia',
            texto: 'Vinci tre anelli consecutivi'
          ),
        Logro.leyenda => (
            titulo: 'Leggenda',
            texto: 'Vinci dieci anelli nella stessa partita'
          ),
        Logro.apisonadora => (
            titulo: 'Rullo compressore',
            texto: 'Vinci 65 gare di stagione regolare'
          ),
        Logro.imparable => (
            titulo: 'Inarrestabile',
            texto: 'Vinci 15 gare di fila'
          ),
        Logro.paliza => (
            titulo: 'Batosta',
            texto: 'Vinci una gara di 40 punti o più'
          ),
        Logro.historico => (
            titulo: 'Storico',
            texto: 'Vinci 74 gare: nella realtà non ci è riuscito nessuno'
          ),
        Logro.escoba => (
            titulo: 'Cappotto',
            texto: 'Vinci le Finals 4-0'
          ),
        Logro.alLimite => (
            titulo: 'Al limite',
            texto: 'Vinci le Finals in gara 7'
          ),
        Logro.remontada => (
            titulo: 'Rimonta',
            texto: 'Vinci una serie in cui eri sotto 3-1, come Cleveland nel 2016'
          ),
        Logro.milagro => (
            titulo: 'Miracolo',
            texto: 'Vinci una serie in cui eri sotto 3-0: nella realtà non ci è riuscito nessuno'
          ),
        Logro.desdeElBarro => (
            titulo: 'Dal fango',
            texto: 'Vinci l\'anello passando dal play-in'
          ),
        Logro.numeroUno => (
            titulo: 'Numero 1',
            texto: 'Fai la prima scelta del draft'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'Fabbrica di MVP',
            texto: 'Abbi l\'MVP della stagione in squadra'
          ),
        Logro.alTecho => (
            titulo: 'Sul soffitto',
            texto: 'Ritira la maglia di un tuo giocatore'
          ),
        Logro.hechoEnCasa => (
            titulo: 'Fatto in casa',
            texto: 'Vinci l\'anello con una stella scelta da te al draft'
          ),
        Logro.roboDelDraft => (
            titulo: 'Furto al draft',
            texto: 'Una tua scelta di secondo giro arriva a 85 di valutazione'
          ),
        Logro.llenoDePremios => (
            titulo: 'Bacheca piena',
            texto: 'Vinci tre premi individuali nello stesso anno'
          ),
        Logro.ojoDeLeyenda => (
            titulo: 'Occhio da leggenda',
            texto: 'Qualcuno che hai scelto al draft entra nella Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: 'Dal fondo alla vetta',
            texto: 'Vinci l\'anello al massimo tre anni dopo aver chiuso tra le cinque peggiori'
          ),
        Logro.todaUnaVida => (
            titulo: 'Una vita intera',
            texto: 'Completa 20 stagioni con la stessa squadra'
          ),
        Logro.sinTraspasos => (
            titulo: 'Senza scambi',
            texto: 'Vinci l\'anello senza aver fatto nemmeno uno scambio nella partita'
          ),
        Logro.ultimaBala => (
            titulo: 'Ultima cartuccia',
            texto: 'Vinci l\'anello con cinque titolari sopra i 32 anni'
          ),
        Logro.sinEstrellas => (
            titulo: 'Senza stelle',
            texto: 'Vinci l\'anello senza nessuno sopra 88 di valutazione'
          ),
        Logro.guarderia => (
            titulo: 'Asilo nido',
            texto: 'Vinci l\'anello senza nessuno sopra i 25 anni nella rotazione'
          ),
        Logro.ahorrador => (
            titulo: 'Risparmio',
            texto: 'Vinci l\'anello senza superare il tetto salariale'
          ),
        Logro.soloCantera => (
            titulo: 'Solo vivaio',
            texto: 'Vinci l\'anello con cinque titolari scelti da te al draft'
          ),
        Logro.maestroTactico => (
            titulo: 'Genio tattico',
            texto: 'Vinci un anello con ogni stile d\'attacco'
          ),
        Logro.reyDelEste => (
            titulo: 'Dominio a Est',
            texto: 'Vinci l\'anello con tutte le 15 squadre dell\'Est'
          ),
        Logro.reyDelOeste => (
            titulo: 'Dominio a Ovest',
            texto: 'Vinci l\'anello con tutte le 15 squadre dell\'Ovest'
          ),
        Logro.losTreinta => (
            titulo: 'Tutte e 30',
            texto: 'Vinci il titolo e la Coppa con tutte le 30 squadre'
          ),
      };

  @override
  String eligesA(String nombre) => 'Scegli $nombre?';
  @override
  String get elegirBtn => 'Scegli';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo: scelto $nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: 'Ancora vivi!',
            texto: 'Manca una gara per entrare nei playoff.'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: 'Un\'ultima occasione',
            texto: 'Avete perso, ma c\'è un\'altra gara per l\'ultimo posto. Vincetela e siete dentro.'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: 'Ai playoff!',
            texto: 'Il play-in è superato. Ora si gioca al meglio delle sette.'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: 'In semifinale!',
            texto: 'Primo turno superato. Restano otto squadre.'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: 'In finale di conference!',
            texto: 'Restano solo quattro squadre.'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: 'Alle Finals!',
            texto: 'Il titolo di conference è vostro. Manca l\'ultimo passo: l\'anello.'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: 'Fuori per una gara',
            texto: 'Il play-in non perdona: la stagione finisce qui.'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: 'Finita al primo turno',
            texto: 'Arrivare ai playoff era già qualcosa. L\'anno prossimo di più.'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: 'Il cammino si ferma in semifinale',
            texto: 'Eravate tra le otto migliori. Manca un altro passo.'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: 'A un passo dalle Finals',
            texto: 'La finale di conference sfugge. Poche sconfitte fanno così male.'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: 'Così vicini all\'anello',
            texto: 'Finals perse. Questa squadra è arrivata a un soffio dal vincere tutto.'
          ),
      };

  @override
  String get porQueHasGanado =>
      'Perché hai vinto';
  @override
  String get porQueHasPerdido =>
      'Perché hai perso';
  @override
  String get queHaPesado =>
      'Cosa ha pesato in queste partite';
  @override
  String get puntosDeCadaCosa =>
      'Punti che ogni cosa ti ha dato o tolto';
  @override
  String get puntosPorPartido =>
      'Punti che ogni cosa ti dà o ti toglie, in media a partita';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => 'Livello della rosa',
        FactorDePartido.bajas => 'Infortuni',
        FactorDePartido.puestos => 'Giocatori fuori ruolo',
        FactorDePartido.cansancio => 'Stanchezza',
        FactorDePartido.entrenador => 'Allenatore',
        FactorDePartido.estilo => 'Stile di gioco',
        FactorDePartido.campo => 'Fattore campo',
        FactorDePartido.aciertoPropio => 'La tua precisione',
        FactorDePartido.aciertoRival => 'La precisione dell\'avversario',
        FactorDePartido.prorroga => 'Supplementari',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          'L\'avversario ha una rosa migliore. Serve tempo: scambi, draft e free agent.',
        FactorDePartido.bajas =>
          'Ti mancano gli infortunati. Una panchina più lunga li coprirebbe.',
        FactorDePartido.puestos =>
          'Alcuni giocano fuori ruolo. Controlla i ruoli nella formazione.',
        FactorDePartido.cansancio =>
          'La tua squadra è più stanca dell\'avversario. Distribuisci i minuti: oltre i 34 si inizia a sentire.',
        FactorDePartido.entrenador =>
          'L\'allenatore avversario ottiene di più dai suoi. Uno migliore ti darebbe punti ogni sera.',
        FactorDePartido.estilo =>
          'Il tuo stile non si adatta ai tuoi giocatori. In automatico si sceglie quello più adatto.',
        _ => '',
      };
}
