part of 'textos.dart';

/// Français. On garde les termes NBA que la presse francophone emploie tels
/// quels (playoffs, All-Star, NBA Cup) : les traduire ferait plus étrange
/// que les laisser.
class TextosFr extends Textos {
  const TextosFr();

  @override
  TextosDeEventos get eventos => const EventosFr();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorFr;

  @override
  String get aceptar => 'Accepter';
  @override
  String get cancelar => 'Annuler';
  @override
  String get cerrar => 'Fermer';
  @override
  String get guardar => 'Enregistrer';
  @override
  String get continuar => 'Continuer';
  @override
  String get si => 'Oui';
  @override
  String get no => 'Non';
  @override
  String get cargando => 'Chargement…';

  @override
  String get nuevaPartida => 'Nouvelle partie';
  @override
  String get ajustes => 'Réglages';
  @override
  String get volverASurtres => 'Retour à Surtres Studios';
  @override
  String get elegirEquipo => 'Choisis ton équipe';
  @override
  String get sobrescribir => 'Écraser';
  @override
  String get ranuraOcupada => 'Cet emplacement contient déjà une partie';
  @override
  String get avisoSobrescribir =>
      'Si tu continues, la partie enregistrée ici sera supprimée.';

  @override
  String get modoOscuro => 'Mode sombre';
  @override
  String get modoOscuroDetalle =>
      'Des gris et des noirs au lieu de blancs vifs';
  @override
  String get idioma => 'Langue';
  @override
  String get idiomaDetalle => 'La langue de tout le jeu';

  @override
  String get calendario => 'Calendrier';
  @override
  String get calendarioDetalle => 'Vois ta saison et simule des matchs';
  @override
  String get tuEquipo => 'Ton équipe';
  @override
  String get tuEquipoDetalle => 'Effectif et cinq de départ';
  @override
  String get entrenador => 'Entraîneur';
  @override
  String get banquilloVacante => 'Ton banc est vacant';
  @override
  String get clasificacion => 'Classement';
  @override
  String get clasificacionDetalle => 'Équipes et meilleurs statisticiens';
  @override
  String get mercado => 'Marché';
  @override
  String get traspasos => 'Transferts';
  @override
  String get traspasosDetalle =>
      'Négocie des échanges avec le reste de la ligue';
  @override
  String get ofertasRecibidas => 'Offres reçues';
  @override
  String get agenciaLibre => 'Agence libre';
  @override
  String get agenciaLibreDetalle => 'Joueurs sans équipe et marge salariale';
  @override
  String get competicion => 'Compétition';
  @override
  String get nbaCup => 'Coupe';
  @override
  String get allStar => 'All-Star';
  @override
  String get allStarDetalle => 'Vote, match des étoiles et MVP';
  @override
  String get resumenTemporada => 'Résumé de la saison';
  @override
  String get resumenTemporadaDetalle =>
      'Bilan, tous tes matchs et tes moyennes';
  @override
  String get playoffs => 'Playoffs';
  @override
  String get premios => 'Trophées';
  @override
  String get legado => 'Héritage';

  @override
  String get record => 'Bilan';
  @override
  String get masaSalarial => 'Masse salariale';
  @override
  String get temporada => 'Saison';

  @override
  String get sinEntrenador => 'Sans entraîneur';
  @override
  String get sinEntrenadorDetalle =>
      'Ton équipe joue sans entraîneur. Recrute quelqu\'un dans la liste ci-dessous.';
  @override
  String get despedir => 'Licencier';
  @override
  String get contratar => 'Recruter';
  @override
  String get negociar => 'Négocier';
  @override
  String get ofrecer => 'Proposer';
  @override
  String get sueldo => 'Salaire';
  @override
  String get duracion => 'Durée';
  @override
  String get ataque => 'Attaque';
  @override
  String get defensa => 'Défense';
  @override
  String get desarrollo => 'Formation';
  @override
  String get habilidadesDelEntrenador => 'Compétences du coach';
  @override
  String get modoEntrenadorOpcion => 'Mode Entraîneur';
  @override
  String get nombreEntrenadorUsuario => 'Nom de l’entraîneur';
  @override
  String get puntosEntrenadorDisponibles => 'Points disponibles';
  @override
  String get puntosEntrenadorLibres => 'Points libres';
  @override
  String get grupoGestion => 'Gestion';
  @override
  String get grupoDesarrollo => 'Développement';
  @override
  String get grupoAtaque => 'Attaque';
  @override
  String get grupoTactica => 'Tactique';
  @override
  String get inicioEntrenadorLibre => 'Carrière libre';
  @override
  String get inicioEntrenadorLibreDetalle => 'Choisissez n’importe quelle équipe.';
  @override
  String get inicioEntrenadorRealista => 'Réaliste';
  @override
  String get inicioEntrenadorRealistaDetalle => 'Commencez dans une des quatre équipes les plus faibles.';
  @override
  String get inicioEntrenadorRetos => 'Défis';
  @override
  String get inicioEntrenadorRetosDetalle => 'Reconstruisez une des trois équipes avec un objectif et un délai.';
  @override
  String get inicioEntrenadorEmergencia => 'Urgence';
  @override
  String get inicioEntrenadorEmergenciaDetalle => 'Attendez qu’une franchise cherche un entraîneur en cours de saison.';
  @override
  String get objetivoVictoriasEntrenador => 'Objectif de victoires';
  @override
  String get plazoEntrenador => 'Saisons';
  @override
  String get busquedaEntrenador => 'Recherche de poste';
  @override
  String get avanzarSemanaEntrenador => 'Avancer d’une semaine';
  @override
  String get sinVacantesEntrenador => 'Aucun poste vacant';
  @override
  String get perfilEntrenadorUsuario => 'Mon profil';
  @override
  String get ofertasVeranoEntrenador => 'Offres estivales';
  @override
  String get continuidadEntrenador => 'Rester dans votre équipe';
  @override
  String get buscarOtroBanquillo => 'Chercher un autre poste';
  @override
  String get prestigioEntrenador => 'Prestige';
  @override
  String get confianzaDirectivaEntrenador => 'Confiance de la direction';
  @override
  String get avisoUltimatumTecnico => "La direction exige de meilleurs résultats. Tu as le temps de réagir.";
  @override
  String get avisoDespidoTecnico => "La direction a mis fin à ton contrat. Tu peux chercher un autre poste.";
  @override
  String get bandejaTecnico => "Boîte de réception";
  @override
  String get vestuarioTecnico => "Vestiaire";
  @override
  String get satisfaccionTecnico => "Satisfaction";
  @override
  String get relacionTecnico => "Relation avec toi";
  @override
  String get mensajesVaciosTecnico => "Aucun message.";
  @override
  String get marcarLeidoTecnico => "Marquer comme lu";
  @override
  String get respuestaGuardadaTecnico => "Réponse enregistrée";
  @override
  String get mensajeArchivoTecnico => "Message archivé";
  @override
  String get mensajeNuevoTecnico => "Nouveau message";
  @override
  String get bienvenidaTecnico => "La direction te souhaite la bienvenue.";
  @override
  String get cierreTraspasosTecnico => "La date limite des transferts approche. Faut-il chercher des renforts ?";
  @override
  String get cierreAgenciaTecnico => "La période des agents libres touche à sa fin. Faut-il chercher des renforts ?";
  @override
  String get pedirRefuerzoTecnico => "Demander des renforts";
  @override
  String get mantenerPlantillaTecnico => "Conserver l’effectif";
  @override
  String get quejaMinutosTecnico => "Juge son rôle dans la rotation insuffisant.";
  @override
  String get peleaTecnico => "Les tensions liées aux rôles et aux résultats ont provoqué une dispute.";
  @override
  String get criticaTecnico => "Remet en question l’approche après les mauvais résultats.";
  @override
  String get prensaTecnico => "La presse interroge sur la bonne série.";
  @override
  String get revisarMinutosTecnico => "Écouter et revoir les minutes (+ relation)";
  @override
  String get mantenerRolTecnico => "Maintenir le rôle (relation potentiellement dégradée)";
  @override
  String get mediarTecnico => "Médier entre les deux (+ relation)";
  @override
  String get apoyarPrimeroTecnico => "Soutenir le premier (l’autre peut se vexer)";
  @override
  String get escucharCriticaTecnico => "Écouter et envisager des ajustements (+ relation)";
  @override
  String get defenderSistemaTecnico => "Défendre le système (risque de mécontentement)";
  @override
  String get repartirMeritoTecnico => "Féliciter l’équipe (+ confiance)";
  @override
  String get asumirMeritoTecnico => "Mettre en avant ton travail (risque de confiance)";
  @override
  String get abrirBandejaTecnico => "Ouvrir la messagerie";
  @override
  String get avisoMercadoTecnico => "La direction souhaite ton avis avant la clôture du marché.";
  @override
  String get avisoVestuarioTecnico => "Une situation au vestiaire mérite ton attention.";
  @override
  String get pausarMercadoTecnico => "Prévenir avant la fermeture du marché";
  @override
  String get pausarGravesTecnico => "Prévenir des conflits graves";
  @override
  String get directorDeportivoTecnico => "Direction sportive";
  @override
  String get peticionesTecnico => "Demandes";
  @override
  String get solicitudFichajeTecnico => "Demander un joueur";
  @override
  String get solicitudPuestoTecnico => "Renforcer un poste";
  @override
  String get solicitudSalidaTecnico => "Suggérer un départ";
  @override
  String get solicitudRenovarTecnico => "Demander un renouvellement";
  @override
  String get solicitudImprescindibleTecnico => "Marquer indispensable";
  @override
  String get solicitudDraftTecnico => "Priorité de draft";
  @override
  String get buscarJugadorTecnico => "Chercher un joueur";
  @override
  String get enviarPeticionTecnico => "Envoyer la demande";
  @override
  String get confirmarPeticionTecnico => "La direction étudiera la demande et pourra conclure une opération viable.";
  @override
  String get peticionRealizadaTecnico => "Opération conclue";
  @override
  String get peticionPrioridadTecnico => "Priorité acceptée";
  @override
  String get peticionPresupuestoTecnico => "Budget insuffisant";
  @override
  String get peticionAcuerdoTecnico => "Pas d’accord viable";
  @override
  String get peticionNoPrioridadTecnico => "Pas une priorité de la direction";
  @override
  String get peticionMercadoCerradoTecnico => "Le marché est fermé";
  @override
  String get peticionPlantillaTecnico => "L’effectif est complet";
  @override
  String get peticionJugadorTecnico => "Joueur indisponible pour cette opération";
  @override
  String get peticionProtegidoTecnico => "La direction a accepté de conserver le joueur";
  @override
  String get peticionPendienteTecnico => "En attente de réponse";
  @override
  String get sinPeticionesTecnico => "Aucune demande envoyée.";
  @override
  String get peticionNoAprobadaTecnico => "La direction a refusé ta demande.";
  @override
  String get entrenamientosTecnico => "Entraînement";
  @override
  String get planGeneralTecnico => "Plan collectif";
  @override
  String get trabajoIndividualTecnico => "Travail individuel";
  @override
  String get focoEquilibradoTecnico => "Équilibré";
  @override
  String get focoAtaqueTecnico => "Attaque";
  @override
  String get focoDefensaTecnico => "Défense";
  @override
  String get focoTiroTecnico => "Tir";
  @override
  String get focoJuvenilTecnico => "Développement des jeunes";
  @override
  String get focoRecuperacionTecnico => "Récupération";
  @override
  String get sinIndividualTecnico => "Pas de travail individuel";
  @override
  String get progresoEntrenoTecnico => "Progression à l’entraînement";
  @override
  String get mejorasEntrenoTecnico => "Points d’attribut gagnés cette saison";
  @override
  String get entrenoLimiteTecnico => "Jusqu’à trois suivis individuels. Les progrès sont graduels.";
  @override
  String get entrenoDescRecuperacionTecnico => "La récupération améliore la forme sans points d’attribut.";
  @override
  String get autonomiaEntrenadorDetalle => "Suggère composition et minutes. Le coach décide de la rotation, du style et des rôles.";
  @override
  String get sugerirRotacionEntrenador => "Suggérer la rotation";
  @override
  String get sugerenciaAceptadaEntrenador => "Le coach accepte ta suggestion de composition et de minutes.";
  @override
  String get sugerenciaAjustadaEntrenador => "Le coach a adapté ta suggestion aux besoins de l’équipe. Consulte la rotation.";
  @override
  String get rolesDecididosEntrenador => "Rôles décidés par le coach";
  @override
  String get diferenciaObjetivoEntrenador => 'Écart par rapport à l’objectif';
  @override
  String get negociarObjetivoEntrenador => 'Négocier l’objectif';
  @override
  String get margenObjetivoEntrenador => 'Marge salariale supplémentaire';
  @override
  String get objetivoPropuestoEntrenador => 'Objectif proposé';
  @override
  String get afinidadHistorica => 'Affinité historique';
  @override
  String get filosofiaHistorica => 'Philosophie historique';
  @override
  String get filosofiaFlexible => 'Flexible';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => 'Influence sur la direction',
        HabilidadEntrenador.liderazgo => 'Leadership',
        HabilidadEntrenador.preparacionFisica => 'Préparation physique',
        HabilidadEntrenador.desarrolloJuvenil => 'Développement des jeunes',
        HabilidadEntrenador.tecnicaIndividual => 'Tir et technique individuelle',
        HabilidadEntrenador.entrenamientoDefensivo => 'Entraînement défensif',
        HabilidadEntrenador.tiroExterior => 'Tir extérieur',
        HabilidadEntrenador.juegoInterior => 'Jeu intérieur',
        HabilidadEntrenador.juegoColectivo => 'Jeu collectif',
        HabilidadEntrenador.defensaExterior => 'Défense extérieure',
        HabilidadEntrenador.defensaInterior => 'Défense intérieure',
        HabilidadEntrenador.controlDelRitmo => 'Contrôle du rythme',
      };
  @override
  String get equilibrado => 'Équilibré';
  @override
  String get especialistaAtaque => 'Spécialiste de l\'attaque';
  @override
  String get especialistaDefensa => 'Spécialiste de la défense';
  @override
  String get formadorDeJovenes => 'Formateur de jeunes';
  @override
  String get loQuePuedesOfrecer => 'Ce que tu peux proposer';
  @override
  String get topeDeLaFranquicia => 'Plafond de la franchise';
  @override
  String get finiquitos => 'Indemnités des entraîneurs licenciés';
  @override
  String get aceptariaLaOferta => 'Il accepterait cette offre.';
  @override
  String get todaviaNo =>
      'Pas encore. Avec plus d\'argent ou plus d\'années, il pourrait changer d\'avis.';
  @override
  String get noVaAAceptar =>
      'Il n\'acceptera pas : ton projet est trop loin et l\'argent n\'y changera rien.';

  @override
  String anios(int n) => n == 1 ? '1 saison' : '$n saisons';
  @override
  String alAnio(String importe) => '$importe par an';

  @override
  String get pestanaEquipos => 'Équipes';
  @override
  String get pestanaJugadores => 'Joueurs';
  @override
  String get conferenciaEste => 'Est';
  @override
  String get conferenciaOeste => 'Ouest';
  @override
  String get fronteraPlayIn => 'Play-In';
  @override
  String get fronteraFueraDePlayoffs => 'Hors playoffs';
  @override
  String get ordenPuntos => 'Points';
  @override
  String get ordenAsistencias => 'Passes décisives';
  @override
  String get ordenRebotes => 'Rebonds';
  @override
  String get sinPartidosJugados => 'Aucun match joué pour le moment';
  @override
  String edadJugador(int n) => '$n ans';
  @override
  String mediaJugador(int n) => 'Niveau $n';
  @override
  String get estaTemporada => 'Cette saison';
  @override
  String get todaviaNoHaJugado => "N'a pas encore joué";
  @override
  String get contrato => 'Contrat';
  @override
  String get intentarTraspasar => 'Tenter un échange';
  @override
  String traspasoCerradoCon(String equipo) => 'Échange conclu avec $equipo.';
  @override
  String get fechaLimiteTraspasosPasada =>
      'La date limite des échanges est déjà passée : plus aucune opération ne peut être conclue cette saison.';

  @override
  String get tituloConferenciaEste => 'CONFÉRENCE EST';
  @override
  String get tituloConferenciaOeste => 'CONFÉRENCE OUEST';

  @override
  String comoFicharA(String nombre) => 'Comment recruter $nombre ?';
  @override
  String get sinConQueConvencerles =>
      "Tu n'as rien d'assez convaincant à proposer pour l'instant : ni ton effectif ni tes picks ne suffisent sans t'affaiblir.";

  @override
  String get campeonesDeLaNba => 'Champions';
  @override
  String get campeonesDeLaCup => 'Champions de la Coupe';
  @override
  String get exclamacionCampeones => 'CHAMPIONS !';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre remporte le titre.';
  @override
  String get enhorabuenaAnillo =>
      "Félicitations ! Vous l'avez fait : la bague est à vous. La saison prochaine, il faudra la défendre.";
  @override
  String get enhorabuenaCup =>
      'Félicitations ! Vous avez remporté la Coupe. La bague, c\'est une autre histoire : la saison continue.';
  @override
  String get aCelebrarlo => 'À fêter ça !';
  @override
  String mvpDeLasFinales(String nombre) => 'MVP des Finales · $nombre';
  @override
  String partidosDeSerie(int n) => n == 1 ? 'en 1 match' : 'en $n matchs';
  @override
  String get verEstadisticas => 'Voir les statistiques';
  @override
  String get confirmarSimularTitulo => 'Simuler jusqu\'à ce jour ?';
  @override
  String get seJugaraProximoPartido => 'Ton prochain match va être joué.';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      'Les $partidos matchs qu\'il te reste jusqu\'au $dia/$mes vont être joués d\'un coup.';
  @override
  String get simular => 'Simuler';
  @override
  String finalCupVs(String enfrentamiento) =>
      'Finale de la Coupe — $enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => 'Fin du marché des agents libres';
  @override
  String get tituloEventoFechaLimiteTraspasos => 'Date limite des échanges';
  @override
  String get tituloEventoAllStar => 'Week-end des étoiles';
  @override
  String get descEventoFinAgenciaLibre =>
      "À partir de maintenant, il n'est plus possible de signer des agents libres.";
  @override
  String get descEventoFechaLimiteTraspasos =>
      'Dernier jour pour faire des échanges cette saison.';
  @override
  String get descEventoAllStar =>
      "Tu n'as pas de match ce week-end. Profites-en pour consulter le Classement.";
  @override
  List<String> get nombresMeses => [
    'Janvier',
    'Février',
    'Mars',
    'Avril',
    'Mai',
    'Juin',
    'Juillet',
    'Août',
    'Septembre',
    'Octobre',
    'Novembre',
    'Décembre',
  ];
  @override
  List<String> get diasSemanaAbrev => ['L', 'M', 'M', 'J', 'V', 'S', 'D'];
  @override
  String get simularUnPartido => 'Simuler 1 match';
  @override
  String get unaSemana => '1 semaine';
  @override
  String get simularUnaSemana => 'Simuler 1 semaine';
  @override
  String get unMes => '1 mois';
  @override
  String get simularUnMes => 'Simuler 1 mois';
  @override
  String get simularTemporadaEntera => 'Saison entière';
  @override
  String get verBracketCompleto => 'Voir le tableau complet';
  @override
  String get empezarSiguienteTemporada => 'Commencer la saison suivante';
  @override
  String get simularPartidoDePlayoffs => 'Simuler un match de playoffs';
  @override
  String get noClasificasteAPlayoffs =>
      "Tu ne t'es pas qualifié pour les playoffs cette saison.";
  @override
  String get simularRestoDePlayoffs =>
      'Simuler le reste des playoffs';
  @override
  String get eliminadoDeLosPlayoffs =>
      'Tu es éliminé. Tu peux simuler la suite et voir qui gagne la bague.';
  @override
  String get laLigaSeMueve =>
      'La ligue est en mouvement…';
  @override
  String get dineroDisponible =>
      'Argent disponible';
  @override
  String elTopeSalarialEs(String tope) =>
      'Le plafond salarial est de $tope.';
  @override
  String get serieDecididaFaltaResto =>
      'Ta série est décidée — il faut attendre le reste du tableau pour connaître ton prochain adversaire.';
  @override
  String get simularRestoDeRonda => 'Simuler le reste du tour';

  @override
  String ofertaTitulo(int n) =>
      n == 1 ? 'Tu as reçu une offre' : 'Tu as des offres';
  @override
  String ofertaMensaje(int n) => n == 1
      ? "Une équipe s'est renseignée sur un de tes joueurs et a mis une proposition sur la table."
      : '$n équipes se sont renseignées sur tes joueurs.';
  @override
  String get masTarde => 'Plus tard';
  @override
  String verOfertaBoton(int n) => n == 1 ? "Voir l'offre" : 'Voir les offres';
  @override
  String get preguntaSeguirSimulando =>
      "Tu as atteint cette date limite de la saison. Tu continues à simuler ou tu t'arrêtes pour faire des mouvements ?";
  @override
  String get irAAgenciaLibre => 'Aller au marché des agents libres';
  @override
  String get irATraspasos => 'Aller aux échanges';
  @override
  String get seguirSimulando => 'Continuer à simuler';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      'Le All-Star Game a été joué. ${esteGana ? "L'Est" : "L'Ouest"} remporte la rencontre $local-$visitante.${mvp == null ? "" : "\n\nMVP du match : $mvp."}';
  @override
  String get verFinDeSemana => 'Voir le week-end';
  @override
  String finalCupProgramada(String fecha) =>
      'En route pour la finale de la Coupe ! Tu la joues le $fecha : simule jusqu\'à ce jour-là.';
  @override
  String fechaCorta(int dia, int mes) =>
      '$dia ${nombresMeses[mes - 1].toLowerCase()}';

  @override
  String get sinPartidosTitulo => 'Aucun match';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n matchs · $g-$p';
  }

  @override
  String get lesionesActivasAhora => 'Blessures actives en ce moment';
  @override
  String get verLosPremios => 'Voir les récompenses';

  @override
  String get playoffsSeSiembranAlTerminar =>
      'Les playoffs se composent une fois ta saison régulière (82 matchs) terminée.';
  @override
  String get verCelebracion => 'Voir la célébration';
  @override
  String get siguienteTemporadaBtn => 'Saison suivante';
  @override
  String get resolverPlayIn => 'Résoudre le Play-in';
  @override
  String get simularRondaCompleta => 'Simuler le tour complet';
  @override
  String get bracketTitulo => 'Tableau';
  @override
  String get primeraRondaEsperaPlayIn =>
      "Le premier tour ne commence pas tant que le Play-in n'a pas désigné le 7e et le 8e.";
  @override
  String get playInGanadorEntra7 => 'Le vainqueur entre en 7';
  @override
  String get playInPerdedorEliminado => 'Le perdant est éliminé';
  @override
  String get playInGanadorEntra8 => 'Le vainqueur entre en 8';
  @override
  String get conferenciaOesteTitulo => 'Conférence Ouest';
  @override
  String get conferenciaEsteTitulo => 'Conférence Est';
  @override
  String get sinPlayIn => 'Pas de play-in';
  @override
  String get jugarBtn => 'Jouer';
  @override
  String get porJugar => 'À jouer';
  @override
  String get rondaPrimeraRonda => 'Premier tour';
  @override
  String get rondaSemifinalConferencia => 'Demi-finale de conférence';
  @override
  String get rondaFinalConferencia => 'Finale de conférence';
  @override
  String get rondaFinalNba => 'Finales';
  @override
  List<String> get nombresDeRondaBracket => [
    'Premier\ntour',
    'Demi-finales',
    'Finale\nOuest',
    'LES\nFINALES',
    'Finale\nEst',
    'Demi-finales',
    'Premier\ntour',
  ];
  @override
  String get esperandoAlPlayIn => 'En attente du Play-in';
  @override
  String get porDefinir => 'À déterminer';

  @override
  String despedirConfirmacion(String nombre) => 'Licencier $nombre ?';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      "Il lui reste $anios ${anios == 1 ? 'saison' : 'saisons'} de contrat et il faut les payer quand même : $importe que tu ne pourras PAS dépenser sur son remplaçant tant qu'elles ne seront pas écoulées.";
  @override
  String get despedirSinContrato =>
      "Il redeviendra libre et pourra signer avec n'importe quelle équipe. Tant que tu n'auras pas recruté quelqu'un d'autre, ton équipe jouera sans entraîneur.";
  @override
  String get ficharPorElMinimoBtn => 'Recruter au minimum';
  @override
  String get noHayEntrenadorSinEquipo =>
      "Il n'y a aucun entraîneur sans équipe";
  @override
  String get dirigiendoAOtroEquipo => 'Entraîne une autre équipe';
  @override
  String get sePuedeOfertarPeroTrabajo =>
      "Tu peux leur faire une offre, mais ils ont un emploi : il faut bien plus pour les convaincre, et l'équipe à qui tu le prends cherchera un remplaçant sur-le-champ.";
  @override
  String get avisoObligatorioTexto =>
      "Tu ne peux pas jouer sans entraîneur. Recrute quelqu'un pour continuer : si personne ne te convainc ou que ton budget ne suit pas, tu peux toujours en recruter un au minimum.";
  @override
  String mediaDeTuEquipoEs(int n) =>
      "Le niveau moyen de ton équipe est $n. Meilleur est un entraîneur, meilleur est le projet qu'il exige — et l'argent ne comble qu'une partie de la différence.";
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      'Demande $importe par an et $anios saisons.';
  @override
  String noLlegaMasaSalarial(String importe) =>
      "Ta masse salariale ne suffit pas : tu ne peux proposer que $importe.";
  @override
  String get tuEntrenadorLabel => 'Ton entraîneur';
  @override
  String get masaSalarialConBanquillo => 'Masse salariale (banc inclus)';
  @override
  String get porEncimaDelTopeSoloMinimo =>
      'Tu es au-dessus du plafond : tu ne peux recruter qu\'au salaire minimum.';
  @override
  String get sueldoEntrenadorCuentaEnMasa =>
      "Le salaire de l'entraîneur compte dans ta masse salariale : ce que tu dépenses ici, tu ne l'as plus pour les joueurs.";
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio · contrat de $duracion';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      'Cette saison : $victorias-$derrotas';
  @override
  String temporadasDirigiendo(int n) => '$n saisons à entraîner';
  @override
  String anillos(int n) => n == 1 ? '1 bague' : '$n bagues';
  @override
  String entrenadorDelAnio(int n) => n == 1
      ? "1 fois entraîneur de l'année"
      : '$n fois entraîneur de l\'année';
  @override
  String dirigeAEquipo(String apodo) => 'Entraîne $apodo';
  @override
  String pideImportePorAnios(String importe, int anios) =>
      'Demande $importe × $anios ${anios == 1 ? "an" : "ans"}';
  @override
  String get noCabeEnPresupuesto => 'Ne rentre pas dans ton budget de banc';
  @override
  String get proyectoLeQuedaLejos => 'Ton projet est trop loin de ses attentes';
  @override
  String get asuPrecioNo =>
      'À son prix, il dirait non ; avec plus d\'argent, peut-être';
  @override
  String get volver => 'Retour';
  @override
  String get elegirEsteEquipo => 'Choisir cette équipe';

  @override
  String mediaDelEquipo(int n) => "Niveau de l'équipe : $n";
  @override
  String get torneoDeMitadDeTemporada => 'Tournoi de mi-saison';
  @override
  String get campeonNba => 'Champion';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) => esTitular
      ? 'titulaire au poste de $nombrePosicion'
      : 'remplaçant au poste de $nombrePosicion';
  @override
  String get tituloTitular => 'Titulaire';
  @override
  String get tituloSuplente => 'Remplaçant';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': 'Meneur (PG)',
    'SG': 'Arrière (SG)',
    'SF': 'Ailier (SF)',
    'PF': 'Ailier fort (PF)',
    'C': 'Pivot (C)',
  };
  @override
  String get minutosTitularLabel => 'Minutes du titulaire : ';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      'Au-delà de $minutos min, fatigue : rendement -$porCiento %';

  @override
  String get porEncimaDelLimiteDeLujo => 'Limite de luxe dépassée';
  @override
  String fueraPorLesion(String nombres) => 'Absents sur blessure : $nombres';
  @override
  String get alinearAutomaticamenteBtn => 'Aligner automatiquement';
  @override
  String get pestanaAlineacion => 'Composition';
  @override
  String get pestanaEstadisticas => 'Statistiques';
  @override
  String get tusPicksDeDraft => 'Tes choix de draft';
  @override
  String get empezarTemporadaBtn => 'Commencer la saison';
  @override
  String get guardarRotacionBtn => 'Enregistrer la composition';
  @override
  String get elegirJugadorPlaceholder => '— choisir un joueur —';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo ($partidos matchs) — retour le $fecha — le remplaçant jouera en attendant';
  @override
  String get fueraDeSusDosPosiciones =>
      'Hors de ses deux postes (rendra un peu moins bien)';
  @override
  String get sinPartidosJugadosTemporada => 'Aucun match joué cette saison';
  @override
  String get estrellaAtaqueLabel => 'Star offensive';
  @override
  String get estrellaDefensaLabel => 'Star défensive';
  @override
  String get sextoHombreLabel => 'Sixième homme';
  @override
  String get ningunaOpcion => 'Aucune';
  @override
  String get faltaAlineacionAviso =>
      "Complétez le cinq : chaque poste a besoin d'un titulaire et d'un remplaçant.";
  @override
  String get faltanRolesAviso =>
      "Il vous reste à choisir la star offensive, la star défensive et le sixième homme.";
  @override
  String get sinPicksPropios =>
      "Il ne te reste aucun choix qui t'appartienne : tu les as tous échangés.";
  @override
  String get traspasadoATiPorOtroEquipo =>
      'Échangé vers toi par une autre équipe';
  @override
  String get quintetoInicial => 'Cinq de départ';
  @override
  String get rotacionCompleta => 'Rotation complète';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre ($posicion, niveau $media)';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      'actuellement $descripcionHueco — ils vont être échangés';
  @override
  String get tituloTusPicksDeDraft => 'Tes choix de draft';

  @override
  String lesionSimple(String motivo, String fecha) =>
      '$motivo, retour le $fecha';

  @override
  String get rechazar => 'Refuser';
  @override
  String get proponer => 'Proposer';
  @override
  String get tituloAgenciaLibre => 'Agence libre';
  @override
  String get verTuPlantilla => 'Voir ton effectif';
  @override
  String get agenciaLibreCerrada =>
      'L\'agence libre est fermée pour cette saison : la date limite est passée. Tu peux continuer à consulter le marché, mais plus signer personne avant l\'année prochaine.';
  @override
  String get completarConContratosMinimos =>
      'Compléter avec des contrats minimums';
  @override
  String get plantillaCompletada => 'Effectif complété.';
  @override
  String fichadosPorElMinimo(int n) => '$n joueurs signés au contrat minimum.';
  @override
  String get quePuedaPagar => 'Abordable';
  @override
  String get noQuedaNadieEnMercado =>
      'Il ne reste plus personne sur le marché.';
  @override
  String get nadieEncajaConFiltro =>
      'Personne sur le marché ne correspond à ta demande. Essaie de retirer un filtre.';
  @override
  String contadorAgentesLibres(int n) => '$n agents libres';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '$visibles agents libres sur $total (filtres actifs)';
  @override
  String get empezarLaTemporadaBtn => 'Démarrer la saison';
  @override
  String get completaLaPlantillaParaContinuar =>
      'Complète l\'effectif pour continuer';
  @override
  String plantillaAlCompletoConN(int n) => 'Effectif au complet : $n joueurs.';
  @override
  String plantillaDeMax(int n, int max) => 'Effectif : $n joueurs sur $max.';
  @override
  String faltanFichajesParaMinimo(int n) =>
      'Il manque $n recrues pour atteindre le minimum.';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      'Les 29 autres équipes jouent à $max. Tu peux démarrer avec $n, mais tu es en retard de $atras.';
  @override
  String sinRecambioEn(String lista) => 'Pas de remplaçant à : $lista.';
  @override
  String get yaNoNegocia => 'Ne négocie plus';
  @override
  String negociarConN(int n) => 'Négocier ($n)';
  @override
  String ofertaA(String nombre) => 'Offre à $nombre';
  @override
  String pideAlAnio(String cantidad) => 'Demande $cantidad par an';
  @override
  String sueldoLabel(String cantidad) => 'Salaire : $cantidad';
  @override
  String get insultoOferta => 'Il va le prendre comme une insulte.';
  @override
  String get ofertaImprobable =>
      'Très improbable qu\'il accepte comme ça : le salaire, les années, ou les deux sont insuffisants.';
  @override
  String get ofertaSePuedePensar =>
      'Il peut y réfléchir ; il n\'est pas totalement convaincu.';
  @override
  String get ofertaProbableAceptar => 'Il devrait accepter.';
  @override
  String get ofertaSeguraAceptar => 'Presque certain qu\'il dira oui.';
  @override
  String get aniosLabelDosPuntos => 'Années : ';
  @override
  String get tituloRenovaciones => 'Renouvellements';
  @override
  String get ningunContratoSeAcaba =>
      'Aucun contrat n\'expire : ton effectif reste engagé un an de plus.';
  @override
  String continuarConNAgenciaLibre(int n) =>
      'Continuer ($n partent en agence libre)';
  @override
  String get seAcaboLaNegociacion => 'Négociation\nterminée';
  @override
  String ofrecerConN(int n) => 'Offrir ($n)';
  @override
  String get cerramosElTraspaso => 'On conclut l\'échange ?';
  @override
  String get tituloOfertasRecibidasScreen => 'Offres reçues';
  @override
  String get nadieTePideNadaAhora =>
      'Personne ne te propose rien pour l\'instant. Continue à simuler : les offres arrivent en cours de saison.';
  @override
  String get ofertaAnterior => 'Offre précédente';
  @override
  String get ofertaSiguiente => 'Offre suivante';
  @override
  String ofertaNDeM(int n, int m) => 'Offre $n sur $m';
  @override
  String aniosDeContrato(int n) => n == 1 ? '1 an' : '$n ans';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios · $millones par an';
  @override
  String get tePiden => 'On te demande';
  @override
  String get teOfrecen => 'On t\'offre';
  @override
  String get contraofertar => 'Contre-offre';
  @override
  String get mejorNo => 'Plutôt pas';
  @override
  String get traspasoCerradoSimple => 'Échange conclu.';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones =>
      'La date limite des échanges est passée : plus aucune opération ne peut être conclue cette saison.';
  @override
  String quienSeLlevaA(String nombre) => 'Qui prendrait $nombre ?';
  @override
  String quienSeLlevaPaquete(int n) => 'Qui prendrait ce lot de $n éléments ?';
  @override
  String get ningunEquipoTeDariaNada =>
      'Aucune équipe ne te donnerait quelque chose qui en vaille la peine.';
  @override
  String get noTienesConQueConvencer =>
      'Tu n\'as pas de quoi les convaincre : ni ton effectif ni tes choix n\'y suffisent sans te ruiner.';
  @override
  String get tituloTraspasos => 'Échanges';
  @override
  String get fechaLimiteTraspasosBanner =>
      'La date limite des échanges est déjà passée cette saison : tu peux continuer à consulter le marché, mais rien conclure avant l\'année prochaine.';
  @override
  String get noCuadraMeteATercero =>
      'Ça ne colle pas ? Ajoute une troisième équipe';
  @override
  String get cerrarTraspasoBtn => 'Conclure l\'échange';
  @override
  String get tuEquipoLabel => 'Ton équipe';
  @override
  String get tercerEquipoLabel => 'Troisième équipe';
  @override
  String get rivalLabel => 'Adversaire';
  @override
  String get buscarQuienCompraria => 'Chercher qui l\'achèterait';
  @override
  String get buscarQueDarPorEl => 'Chercher ce qu\'il faudrait donner pour lui';
  @override
  String anadirDe(String equipo) => 'Ajouter depuis $equipo';
  @override
  String get eleccionesDeDraft => 'Choix de draft';
  @override
  String get yaHasPuestoTodo =>
      'Tu as déjà mis sur la table tout ce que cette équipe avait de disponible.';
  @override
  String get sacarDeLaOperacion => 'Retirer de l\'opération';
  @override
  String get noCuadraMeteATerceroLarga =>
      'Ça ne colle pas ?\nAjoute une troisième équipe';
  @override
  String get anadirEquipoBtn => 'Ajouter une équipe';
  @override
  String get tocaParaElegirJugadoresOPicks =>
      'Touche pour choisir\ndes joueurs ou des choix';

  @override
  String get mercadoCerradoNoSeBuscan =>
      'Le marché est fermé : la date limite des échanges est passée. Impossible de chercher des opérations avant l\'année prochaine.';
  @override
  String get tituloLegado => 'Héritage';
  @override
  String get explicacionPuntuacionCarreraTooltip =>
      'Ce que signifie le score de carrière';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => 'Maillots retirés';
  @override
  String get pestanaLideresHistoricos => 'Meilleurs de tous les temps';
  @override
  String get camisetaRetiradaSingular => 'Maillot retiré';
  @override
  String get unDorsalQueNoVolvera => 'Un numéro qui ne sera plus jamais porté';
  @override
  String get dorsalesQueNoVolveran =>
      'Des numéros qui ne seront plus jamais portés';
  @override
  String get tituloPartidosDeLaSerie => 'Matchs de la série';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => 'Match $n : $local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof => 'Un nouveau nom entre au Hall of Fame.';
  @override
  String nNombresNuevosHof(int n) =>
      '$n nouveaux noms entrent au Hall of Fame.';
  @override
  String entroEnAnio(int anio) => 'Intronisé en $anio';
  @override
  String get queEsPuntuacionCarrera => 'Qu\'est-ce que le score de carrière ?';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      'Résume toute la carrière d\'un joueur, pas un simple chiffre isolé :\n\n• Trophées individuels (MVP, Meilleur défenseur, équipes types, Rookie de l\'année, Progression de l\'année).\n• Bagues de champion et titres de la Coupe.\n• Le meilleur niveau atteint.\n• Les points, passes et rebonds accumulés, selon le nombre de saisons jouées.\n\nIl faut au moins 6 saisons jouées et dépasser un seuil pour entrer : un titulaire solide sans trophée ne suffit pas, il faut avoir vraiment compté.';
  @override
  String get entendido => 'Compris';
  @override
  String noSePudoCargarHof(String error) =>
      'Impossible de charger le Hall of Fame.\n$error';
  @override
  String get todaviaNadieEnHof =>
      'Personne n\'est encore au Hall of Fame. N\'y entrent que les joueurs retraités avec une grande carrière : trophées, bagues et de nombreuses années à haut niveau.';
  @override
  String get nuevoChip => 'NOUVEAU';

  @override
  String get enActivoLeyenda =>
      'En activité : peut encore grimper au classement';
  @override
  String get todaviaNoHayEstadisticas =>
      'Pas encore de statistiques à afficher.';
  @override
  String noSePudieronCargarCamisetas(String error) =>
      'Impossible de charger les maillots retirés.\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga =>
      'Aucun maillot n\'a encore été retiré dans la ligue. Quand une légende prendra sa retraite, tu pourras l\'honorer.';
  @override
  String get franquiciaLabel => 'Franchise';
  @override
  String get todaLaLigaOpcion => 'Toute la ligue';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) =>
      '$equipo n\'a encore retiré aucun maillot.';
  @override
  String get tuEquipoBadge => 'TON ÉQUIPE';
  @override
  String get retiradaRealDeLaFranquicia => 'Retrait réel de la franchise';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      'Retirée en $etiquetaTemporada';
  @override
  String nPartidos(int n) => n == 1 ? '1 match' : '$n matchs';
  @override
  String get enElVestuario => 'Dans le vestiaire';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => 'Meilleur défenseur';
  @override
  String get premioRookieDelAno => 'Rookie de l\'année';
  @override
  String get premioMasMejorado => 'Progression de l\'année';
  @override
  String get premioPrimerQuinteto => 'Meilleur cinq majeur';
  @override
  String get premioSegundoQuinteto => 'Deuxième cinq majeur';
  @override
  String get risingStars => 'Rising Stars';
  @override
  String premioMvpAllStar(String allStar) => 'MVP du $allStar';
  @override
  String premioMvpRisingStars(String risingStars) => 'MVP du $risingStars';
  @override
  String get tituloPremiosDeLaTemporada => 'Trophées de la saison';
  @override
  String noSePudieronCargarPremios(String error) =>
      'Impossible de charger les trophées.\n$error';
  @override
  String get verCalendarioBtn => 'Voir le calendrier';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '$pts pts, $ast pd, $reb reb';

  @override
  String temporadaN(int n) => 'Saison $n';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      'La saison $n démarre ($anioInicio-$anioFin)';
  @override
  String get plantillaHaCambiadoAviso =>
      'Ton effectif a changé : vérifie-le avant le premier match — un alignement automatique a été préparé.';
  @override
  String get tusEleccionesDelDraft => 'Tes choix de draft';
  @override
  String get seRetiranDeTuEquipo => 'Prennent leur retraite de ton équipe';
  @override
  String cuelgaLasBotasCon(int edad, int media) =>
      'Prend sa retraite à $edad ans, niveau $media';
  @override
  String get hanDadoUnPasoAdelante => 'Ont franchi un cap';
  @override
  String get empiezanABajar => 'Commencent à décliner';
  @override
  String get topDelDraft => 'Top de la draft';
  @override
  String get movimientosEnLaLiga => 'Mouvements dans la ligue';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA récupère $jugadorB ($posicionB)';
  @override
  String get tambienSeRetiran => 'Prennent aussi leur retraite';
  @override
  String yNMas(int n) => 'et $n autres';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion · niveau $media · ';

  @override
  String camisetaDeXRetirada(String nombre) => 'Maillot de $nombre retiré.';
  @override
  String get tituloSeRetiran => 'Prennent leur retraite';
  @override
  String get estaTemporadaNoSeRetiraNadie =>
      'Personne ne prend sa retraite cette saison.';
  @override
  String get restoDeLaLiga => 'Reste de la ligue';
  @override
  String get suCamisetaYaRetiradaSola =>
      ' · son maillot a déjà été retiré automatiquement (légende réelle)';
  @override
  String get camisetaRetiradaSufijo => ' · maillot retiré';

  @override
  String get tituloResultadoPartido => 'Résultat du match';
  @override
  String get columnaTotal => 'Total';
  @override
  String get columnaJugador => 'Joueur';
  @override
  String get columnaMin => 'Min';
  @override
  String get columnaPts => 'Pts';
  @override
  String get columnaAst => 'Pd';
  @override
  String get columnaReb => 'Reb';
  @override
  String get prefijoCuarto => 'Q';
  @override
  String get prefijoProrroga => 'P';

  @override
  String get ordenPotencial => 'Potentiel';
  @override
  String get ordenMediaDesc => 'Niveau ↓';
  @override
  String get ordenMediaAsc => 'Niveau ↑';
  @override
  String get tituloDraft => 'Draft';
  @override
  String get eligiendoElRestoDeEquipos => 'Les autres équipes choisissent...';
  @override
  String get queElijaLaCpuPorMi => 'Laisser l\'IA choisir pour moi';
  @override
  String get draftCompletado => 'Draft terminée';
  @override
  String eleccionNumero(int n) => 'Choix numéro $n';
  @override
  String get teTocaElegir => 'À toi de choisir !';
  @override
  String get ordenarPorLabel => 'Trier par : ';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      'Les quarts de finale de la $nbaCup sont établis dès que la phase de groupes de toute la ligue est terminée.';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      'La finale se joue depuis le calendrier : si tu es finaliste, elle est indiquée comme un jour de plus de ta saison.';
  @override
  String get cuartosDeFinalLabel => 'Quarts de finale';
  @override
  String get semifinalLabel => 'Demi-finale';
  @override
  String finalDeLaCopaLabel(String nbaCup) => 'Finale de la $nbaCup';
  @override
  String get cuartosRondaLabel => 'Quarts';
  @override
  String get finalRondaLabel => 'Finale';
  @override
  String get pendienteLabel => 'À venir';

  @override
  String get tituloResumenDeLaTemporada => 'Résumé de la saison';
  @override
  String noSePudoCargarResumen(String error) =>
      'Impossible de charger le résumé.\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => 'Saison $etiqueta';
  @override
  String get pestanaBalance => 'Bilan';
  @override
  String puestoEnConferencia(String conferencia) =>
      'Position à l\'$conferencia';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '#$puesto de la ligue';
  @override
  String get puntosPorPartidoLabel => 'Points par match';
  @override
  String encajadosLabel(String valor) => 'encaissés $valor';
  @override
  String get diferenciaLabel => 'Différentiel';
  @override
  String get porPartidoLabel => 'par match';
  @override
  String get mejorRachaLabel => 'Meilleure série';
  @override
  String get victoriasSeguidasLabel => 'victoires d\'affilée';
  @override
  String get peorRachaLabel => 'Pire série';
  @override
  String get derrotasSeguidasLabel => 'défaites d\'affilée';
  @override
  String get mejorVictoriaLabel => 'Meilleure victoire';
  @override
  String get peorDerrotaLabel => 'Pire défaite';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos matchs · $pct% de victoires';
  @override
  String get todaviaNoHayClasificacion => 'Pas encore de classement.';
  @override
  String get columnaPJ => 'MJ';
  @override
  String posicionMedia(String posicion, int media) =>
      '$posicion · niveau $media';

  @override
  String get allStarSubtituloPendiente =>
      'Se joue pendant la pause de février. Simule jusqu\'au week-end des étoiles pour le voir.';
  @override
  String get risingStarsSubtituloPendiente =>
      'Les meilleurs rookies contre les joueurs de deuxième année, le même week-end.';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      'Le vote ouvre dès le coup d\'envoi. Au fil des journées jouées, tu verras qui gagne sa place et par combien de voix.';
  @override
  String get verEstadisticasBtn => 'Voir les statistiques';
  @override
  String mvpConNombre(String nombre) => 'MVP · $nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) =>
      '$pts pts · $ast pd · $reb reb';
  @override
  String escrutadoPorcentaje(int pct) => '$pct% des voix dépouillées...';
  @override
  String get recuentoCerradoAviso => 'Dépouillement terminé : voici les élus.';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      'Vote ouvert, avec $pct% de la saison jouée. Continue à simuler et les voix évolueront.';
  @override
  String get votacionFinalLabel => 'Vote final';
  @override
  String get votacionDeAficionadosLabel => 'Vote des supporters';
  @override
  String conferenciaConNombre(String conferenciaLabel) =>
      'Conférence $conferenciaLabel';
  @override
  String get titularesLabel => 'Titulaires';
  @override
  String get suplentesLabel => 'Remplaçants';
  @override
  String get seQuedanFueraLabel => 'Non retenus';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion · note de $valoracion';

  @override
  String get noLlegoACompletarNingunaTemporada =>
      'N\'a jamais terminé une saison complète avec toi.';
  @override
  String get tituloTrayectoria => 'Parcours';
  @override
  String get tituloPalmares => 'Palmarès';
  @override
  String get noRetirarElDorsal => 'Ne pas retirer le numéro';
  @override
  String get retirarSuCamiseta => 'Retirer son maillot';
  @override
  String get mvpFinalesCorto => 'MVP des finales';
  @override
  String get mvpDeLasFinalesLabel => 'MVP des finales';
  @override
  String quintetosAllNba(int n) => '$n sélections dans l\'équipe type';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n $etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => '$n $nbaCup${n == 1 ? '' : 's'}';
  @override
  String get premioCampeonDeLaNba => 'Champion';
  @override
  String get premioTercerQuinteto => 'Troisième cinq majeur';
  @override
  String get premioMaximoAnotador => 'Meilleur marqueur';
  @override
  String get premioMasMejoradoCorto => 'Progression de l\'année';
  @override
  String get sinTitulosNiPremiosCarreraNba =>
      'Aucun titre ni trophée dans sa carrière.';
  @override
  String get sinTitulosNiPremiosIndividuales =>
      'Aucun titre ni trophée individuel.';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas saisons · $posicion · $partidos matchs';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      'Totaux : $pts pts · $ast pd · $reb reb';
  @override
  String temporadasPreviasAviso(int n) =>
      '$n d\'entre elles avant que tu ne prennes les commandes : pas de statistiques pour celles-là, les moyennes ci-dessous sont celles de ton ère.';
  @override
  String get antesDeTuPartidaTitulo => 'Avant ta partie';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '$n ${n == 1 ? 'saison' : 'saisons'} déjà jouées avant que tu prennes l\'équipe en main.';
  @override
  String get produccionDeReferenciaAviso =>
      'Sa production de référence au début de la partie. Il n\'y a pas de statistiques match par match pour ces années-là.';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      'Il n\'y a pas de statistiques de carrière pour $nombre : il vient d\'une époque antérieure à celle couverte par les données du jeu. Sa place dans l\'histoire existe, les chiffres non.';
  @override
  String get suCarreraEnLaNbaReal => 'Sa carrière dans la réalité';
  @override
  String conEquipoEnLaNbaReal(String equipo) =>
      'Avec $equipo dans la réalité';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas saisons · $partidos matchs';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde à $hasta · $partidos matchs';
  @override
  String rangoPartidos(String rango, int partidos) =>
      '$rango · $partidos matchs';
  @override
  String temporadaMinuscula(int n) => 'saison $n';

  @override
  String get nadieTePropuestoNadaAhora =>
      'Personne ne t\'a rien proposé pour l\'instant';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores =>
      'Une équipe veut l\'un de tes joueurs';
  @override
  String nEquiposHanPreguntado(int n) =>
      '$n équipes se sont renseignées sur tes joueurs';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) =>
      'Tableau et résultats de la $nbaCup';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos =>
      'Se débloque à la fin de la phase de groupes';
  @override
  String get premiosDeFinDeTemporadaSubtitulo => 'Trophées de fin de saison';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular =>
      'Se débloque à la fin de la saison régulière';
  @override
  String get bracketDeEliminatorias => 'Tableau des séries éliminatoires';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame et $camisetas';
  @override
  String get salarialLabel => 'Masse salariale';

  @override
  String get sigueDondeLoDejaste => 'Reprends où tu en étais';
  @override
  String get empiezaTuCarrera => 'Commence ta carrière';
  @override
  String get enQueRanuraQuieresEmpezar =>
      'Dans quel emplacement veux-tu commencer ?';
  @override
  String get eligeLaPartidaQueQuieresCargar =>
      'Choisis la partie que tu veux charger';
  @override
  String get nuevaPartidaBtn => 'Nouvelle partie';
  @override
  String get cargarPartidaBtn => 'Charger une partie';
  @override
  String sobrescribirLaPartidaN(int n) => 'Écraser la partie $n ?';
  @override
  String get sePerderaEnteraAviso =>
      'Cet emplacement a déjà une carrière en cours et elle sera entièrement perdue : effectifs, calendrier et palmarès. C\'est irréversible.';
  @override
  String get sobrescribirBtn => 'Écraser';
  @override
  String get eligeTuEquipoTitulo => 'Choisis ton équipe';
  @override
  String borrarLaPartidaN(int n) => 'Supprimer la partie $n ?';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      'Toute la carrière de $nombre sera perdue : effectifs, calendrier, palmarès, légendes et maillots retirés. C\'est irréversible.';
  @override
  String get borrarBtn => 'Supprimer';
  @override
  String get lasTresRanurasOcupadasAviso =>
      'Les trois emplacements sont occupés : supprime-en un pour recommencer, ou continue l\'un de ceux que tu as déjà.';
  @override
  String get ranuraDeVersionCompleta => 'Emplacement de la version complète';
  @override
  String partidaNumero(int n) => 'PARTIE $n';
  @override
  String get borrarEstaPartidaTooltip => 'Supprimer cette partie';
  @override
  String get ranuraVaciaLabel => 'Emplacement vide';
  @override
  String get empezarBtn => 'Commencer';

  @override
  String get lesionLabel => 'Blessure';
  @override
  String get recibesLabel => 'Tu reçois';
  @override
  String get entregasLabel => 'Tu donnes';
  @override
  String get traspasarBtn => 'Échanger';
  @override
  String get potencialElite => 'Élite';
  @override
  String get potencialMuyAlto => 'Très élevé';
  @override
  String get potencialAlto => 'Élevé';
  @override
  String get potencialMedio => 'Moyen';
  @override
  String get potencialBajo => 'Faible';
  @override
  String potencialTooltip(String etiqueta) => 'Potentiel : $etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => 'Retour au menu principal';
  @override
  String get volverAInicioTooltip => 'Retour à l\'écran d\'accueil';

  @override
  String get margenSalarialEvento => 'Marge salariale';

  @override
  String get tuFranquiciaSeccion => 'Ta franchise';

  @override
  String get proximoPartidoTitulo => 'Prochain match';

  @override
  String get enCasaLabel => 'À domicile';

  @override
  String get fueraLabel => "À l'extérieur";

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => 'Sponsors';
  @override
  String get explicacionPatrocinadores =>
      "Chaque partenariat a plusieurs offres : plus le contrat est long, "
      "moins il rapporte par an. Ce que vous signez bloque cette catégorie "
      "jusqu'à son terme.";
  @override
  String get patrocinioEstadioLabel => 'Sponsor de la salle';
  @override
  String get patrocinioCamisetaLabel => 'Sponsor maillot';
  @override
  String get patrocinioBebidaLabel => 'Sponsor de la restauration';
  @override
  String get patrocinioOcioLabel => 'Sponsor communautaire';
  @override
  String fundadoEnAnio(int anio) => 'Fondé en $anio';
  @override
  String get alAnioSufijo => 'par an';
  @override
  String sinPatrocinioFirmado(int ofertas) =>
      ofertas == 1 ? 'Non signé · 1 offre' : 'Non signé · $ofertas offres';
  @override
  String margenPatrocinio(String importe) => '+$importe de marge salariale';
  @override
  String get patrocinadoresBloqueados =>
      'Les sponsors font partie de la version complète. Regarde une vidéo et tu as les quatre pour cette saison.';
  @override
  String get verVideoPatrocinadores => 'REGARDER LA VIDÉO ET DÉBLOQUER';
  @override
  String get videoSinTerminar =>
      "La vidéo n'a pas été regardée en entier, ils restent donc bloqués. Tu peux réessayer.";

  @override
  String get modoFranquiciaOpcion => 'Mode Franchise';
  @override
  String get modoCarreraOpcion => 'Mode Joueur';

  @override
  String get crearJugadorTitulo => 'Crée ton joueur';
  @override
  String get apellidoLabel => 'Nom de famille';
  @override
  String get dorsalLabel => 'Numéro';
  @override
  String get posicionLabel => 'Poste';
  @override
  String get nacionalidadLabel => 'Nationalité';
  @override
  String get confirmarIdentidadBtn => "Confirmer l'identité";
  @override
  String get cadenciaLabel => 'À quelle fréquence décides-tu ?';
  @override
  String get cadenciaDescripcion =>
      'La carrière s\'arrête à cette fréquence pour te demander des '
      'événements, des offres d\'équipe, etc. Les années entre les deux '
      'se jouent toutes seules.';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => 'Chaque année',
        2 => 'Tous les 2 ans',
        _ => 'Tous les 3 ans',
      };

  @override
  String get ofertaJuvenilTitulo => 'Offre de centre de formation';
  @override
  String get ofertaJuvenilDescripcion =>
      'Des organisations de jeunes de ton pays veulent te rejoindre à leur projet. Choisis où commence ta carrière.';
  @override
  String ficharPorBtn(String organizacion) => 'Signer avec $organizacion';

  @override
  String get avanzarTemporadaBtn => 'Avancer la saison';
  @override
  String get entrarAlDraftBtn => 'Entrer dans la draft';

  @override
  String get edadLabel => 'Âge';
  @override
  String get mediaLabel => 'Note';
  @override
  String get potencialLabel => 'Potentiel';
  @override
  String get valorLabel => 'Valeur';
  @override
  String get vitrinaVaciaLabel => 'Vitrine vide';
  @override
  String get equipoActualLabel => 'Équipe';
  @override
  String get organizacionActualLabel => 'Organisation';

  @override
  String get carreraRetiradaTitulo => 'Carrière terminée';
  @override
  String get entraEnHallDeLaFamaMensaje => 'Tu entres au Hall of Fame !';
  @override
  String get noEntraEnHallDeLaFamaMensaje =>
      "Tu n'entres pas au Hall of Fame.";
  @override
  String seRetiraMensaje(int edad) => 'Prend sa retraite à $edad ans.';
  @override
  String cambioDeEquipoMensaje(String equipo) => 'Nouvelle équipe : $equipo.';
  @override
  String get decisionDeEquipoTitulo => 'Que fais-tu cette saison ?';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => 'Rester à $equipo';

  @override
  String get comprarCompletaTitulo => 'Version complète';
  @override
  String get comprarCompletaExplicacion =>
      "Un paiement unique débloque le jeu entier pour toujours sur ce compte : tes trois carrières en parallèle, simuler la saison entière d'un coup, des sponsors toujours ouverts et plus aucune publicité.";
  @override
  String get comprarCompletaColumnaGratis => 'Gratuite';
  @override
  String get comprarCompletaColumnaCompleta => 'Complète';
  @override
  String get comprarCompletaFilaRanuras => 'Emplacements de sauvegarde';
  @override
  String get comprarCompletaFilaRanurasGratis => '1';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3';
  @override
  String get comprarCompletaFilaSimular => 'Simuler la saison entière';
  @override
  String get comprarCompletaFilaSimularGratis => 'Non';
  @override
  String get comprarCompletaFilaSimularCompleta => 'Oui';
  @override
  String get comprarCompletaFilaPatrocinadores => 'Sponsors';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis =>
      'Une vidéo par saison';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta =>
      'Toujours débloqués';
  @override
  String get comprarCompletaFilaAnuncios => 'Publicités';
  @override
  String get comprarCompletaFilaAnunciosGratis =>
      'À chaque changement de saison';
  @override
  String get comprarCompletaFilaAnunciosCompleta => 'Aucune';
  @override
  String get comprarBtn => 'Acheter';
  @override
  String get restaurarCompraBtn => "Restaurer l'achat";
  @override
  String get restaurarSinCompraPreviaMensaje =>
      'Aucun achat trouvé sur ce compte.';
  @override
  String get avisoVersionCompletaTitulo =>
      'Ceci fait partie de la version complète';
  @override
  String get verVersionCompletaBtn => 'Voir la version complète';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      "Cet emplacement fait partie de la version complète : achète-la pour mener tes trois carrières en parallèle.";
  @override
  String get premioMvpFinales => 'MVP des Finales';
  @override
  String get riesgoSegura => 'Sûr';
  @override
  String get riesgoArriesgada => 'Risqué';
  @override
  String get riesgoMuyArriesgada => 'Très risqué';
  @override
  String get situacionAspirante => 'Candidat au titre';
  @override
  String get situacionPlayoffs => 'Équipe de playoffs';
  @override
  String get verLogroJugador => 'Voir le succès';
  @override
  String get rolPrevistoJugadorLabel => 'Rôle prévu';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => 'Star',
    RolPrevistoJugador.titular => 'Titulaire',
    RolPrevistoJugador.rotacion => 'Rotation',
    RolPrevistoJugador.suplente => 'Remplaçant',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '$minutos min/match prévues';
  @override
  String get situacionReconstruccion => 'En reconstruction';
  @override
  String get convocatoriaTitulo => 'Appel en sélection';
  @override
  String get irConLaSeleccionBtn => 'Rejoindre la sélection';
  @override
  String get primasSeleccionJugador => 'Primes en sélection';
  @override
  String get primaCobradaSeleccionJugador => 'Prime reçue';
  @override
  String get descansarVeranoBtn => 'Refuser et se reposer';
  @override
  String get retirarmeBtn => 'Prendre ma retraite';
  @override
  String get retirarmeConfirmacion => 'Tu raccroches ? Pas de retour en arrière.';
  @override
  String get seguirJugandoBtn => 'Continuer à jouer';
  @override
  String get gananciasLabel => 'Gains';
  @override
  String get mejorMediaLabel => 'Meilleure note';
  @override
  String get puestoDraftLabel => 'Draft';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      '$equipo t\'a choisi en position $puesto de la draft.';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias-$derrotas · n° $puesto de la conférence';
  @override
  String campeonDeLaLiga(String equipo) =>
      'Champion : $equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '$puntos points par match en playoffs';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      'Ton pays compte sur toi : $torneo $anio. Si tu y vas, tu attaqueras la saison plus fatigué ; si tu te reposes, plus frais.';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas saisons · $partidos matchs';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? 'Meilleur marqueur de l\'histoire' : '${n}e meilleur marqueur de l\'histoire';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? 'Meilleur passeur de l\'histoire' : '${n}e meilleur passeur de l\'histoire';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? 'Meilleur rebondeur de l\'histoire' : '${n}e meilleur rebondeur de l\'histoire';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          'Pas de playoffs',
        1 =>
          'Éliminés au premier tour',
        2 =>
          'Éliminés en demi-finale de conférence',
        3 =>
          'Éliminés en finale de conférence',
        4 =>
          'Finales perdues',
        _ =>
          'Champions !',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          'Blessure légère : $partidos matchs manqués',
        GravedadLesion.media =>
          'Blessure sérieuse : $partidos matchs manqués',
        GravedadLesion.grave =>
          'Blessure grave : $partidos matchs manqués. Elle laissera des traces',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          'Une blessure légère t\'a arrêté quelques jours',
        GravedadLesion.media =>
          'Une blessure sérieuse t\'a coûté des mois',
        GravedadLesion.grave =>
          'Une blessure grave t\'a privé de presque toute l\'année',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          'Coupe du monde',
        TorneoSeleccion.juegos =>
          'Tournoi olympique',
        TorneoSeleccion.eurobasket =>
          'EuroBasket',
        TorneoSeleccion.americup =>
          'AmeriCup',
        TorneoSeleccion.asiaCup =>
          'Coupe d\'Asie',
      };
  @override
  String nombreDePuesto(PuestoSeleccion puesto) => switch (puesto) {
        PuestoSeleccion.oro =>
          'Or',
        PuestoSeleccion.plata =>
          'Argent',
        PuestoSeleccion.bronce =>
          'Bronze',
        PuestoSeleccion.cuarto =>
          'Quatrième place',
        PuestoSeleccion.cuartos =>
          'Éliminés en quarts',
        PuestoSeleccion.grupos =>
          'Éliminés en phase de groupes',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          'Légende de la ligue',
        VeredictoDeCarrera.estrella =>
          'Star de la ligue',
        VeredictoDeCarrera.titular =>
          'Titulaire solide',
        VeredictoDeCarrera.rotacion =>
          'Joueur de rotation',
        VeredictoDeCarrera.fondoDeArmario =>
          'L\'espoir qui n\'a pas percé',
      };

  @override
  String get estiloDeJuego => 'Style de jeu';
  @override
  String get estiloAutomatico => 'Automatique';
  @override
  String get estiloAutomaticoDetalle => 'L\'équipe joue ce qui convient le mieux à ta composition à chaque match.';
  @override
  String get mentalidad => 'Mentalité';
  @override
  String get ritmo => 'Rythme';
  @override
  String get encajaBien => 'Convient à ton équipe';
  @override
  String get encajaNormal => 'Ni mieux ni moins bien';
  @override
  String get encajaMal => 'Ne convient pas à ton équipe';
  @override
  String get tutorial => 'Tutoriel';
  @override
  String get tutorialPregunta => 'Tu veux le tutoriel ?';
  @override
  String get tutorialPreguntaDetalle => 'Tu joues une vraie saison et chaque écran t\'est expliqué la première fois que tu l\'ouvres.';
  @override
  String get tutorialSi => 'Oui, avec tutoriel';
  @override
  String get tutorialNo => 'Pas besoin';
  @override
  String get tutorialDejar => 'Quitter le tutoriel';
  @override
  String get tutorialSiguiente => 'Tutoriel · la suite par ici';
  @override
  String get tuTemporada => 'Ta saison';
  @override
  String get resumenFinalGestion => "Bilan de carrière";
  @override
  String retiroPorLimite(int temporadas) => "Tu as atteint la limite de $temporadas saisons. Il est temps de prendre ta retraite et de célébrer ton héritage.";
  @override
  String get legadoRegistroAviso => "Le bilan compte les matchs enregistrés, sans estimer les statistiques antérieures à cette fonction.";
  @override
  String legadoTemporadas(int n) => "Saisons : $n";
  @override
  String legadoPlantilla(int n) => "Joueurs de votre franchise : $n";
  @override
  String legadoTrofeos(int liga, int copa) => "Titres : $liga · Coupes : $copa";

  @override
  String get compartir => 'Partager';
  @override
  String get noSePudoCompartir => 'Impossible de partager l\'image.';
  @override
  String get maximoAnotadorLabel => 'Meilleur marqueur';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Défensive',
        Mentalidad.equilibrada => 'Équilibrée',
        Mentalidad.ofensiva => 'Offensive',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Tu encaisses moins, mais tu marques moins aussi. Pour les équipes qui défendent mieux qu\'elles n\'attaquent.',
        Mentalidad.equilibrada => 'Ni repliés derrière ni complètement ouverts.',
        Mentalidad.ofensiva => 'Tu marques plus, mais tu encaisses plus aussi. Pour les équipes qui attaquent mieux qu\'elles ne défendent.',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Équilibrée',
        EstiloDeAtaque.triples => 'Trois points',
        EstiloDeAtaque.interior => 'Jeu intérieur',
        EstiloDeAtaque.estrella => 'Pour la star',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Le ballon circule sans chercher quelqu\'un en particulier.',
        EstiloDeAtaque.triples => 'Les tireurs mènent le jeu. Il faut de l\'adresse extérieure dans toute la rotation.',
        EstiloDeAtaque.interior => 'Le ballon va aux intérieurs. Il faut des grands qui marquent.',
        EstiloDeAtaque.estrella => 'Tout passe par ta star offensive. Efficace si elle est bien au-dessus des autres.',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Équilibrée',
        EstiloDeDefensa.perimetro => 'Périmètre',
        EstiloDeDefensa.interior => 'Intérieure',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Même effort dehors et dedans.',
        EstiloDeDefensa.perimetro => 'Pression sur les tireurs. Il faut de bons défenseurs extérieurs.',
        EstiloDeDefensa.interior => 'La raquette est fermée. Il faut des grands qui défendent.',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Lent',
        Ritmo.normal => 'Normal',
        Ritmo.rapido => 'Rapide',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Moins de possessions et des jambes plus fraîches. Convient aux vétérans.',
        Ritmo.normal => 'Le rythme habituel.',
        Ritmo.rapido => 'Plus de possessions et plus de points pour tous, mais les titulaires fatiguent plus vite. Pour les équipes jeunes.',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => 'Pas terminé',
        ResultadoEnPlayoffs.fuera => 'Hors des playoffs',
        ResultadoEnPlayoffs.playIn => 'Élimination au play-in',
        ResultadoEnPlayoffs.primeraRonda => 'Premier tour',
        ResultadoEnPlayoffs.semifinales => 'Demi-finales de conférence',
        ResultadoEnPlayoffs.finalConferencia => 'Finale de conférence',
        ResultadoEnPlayoffs.finalista => 'Finaliste',
        ResultadoEnPlayoffs.campeon => 'Champions',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      'Bilan : $victorias-$derrotas avec $equipo en $temporada. Tu fais mieux ?';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: 'Choisis ton équipe',
            texto: 'La note indique la force de chacune. Avec une bonne équipe tu viseras le titre tout de suite ; avec une faible il faudra construire. Ici tu présides le club : personne ne peut te renvoyer.'
          ),
        PasoTutorial.alineacion => (
            titulo: 'Ta composition',
            texto: 'Chaque poste a un titulaire et un remplaçant. Utilise le bouton d\'alignement automatique pour aller vite, puis change ce que tu veux. Au-delà de 34 minutes, les joueurs fatiguent. En bas, tu choisis tes stars et ton sixième homme.'
          ),
        PasoTutorial.estilo => (
            titulo: 'Comment joue ton équipe',
            texto: 'Aucun style n\'est meilleur qu\'un autre : tout dépend de tes joueurs. L\'indication sur chaque option dit si elle convient à ton effectif. Pour faire simple, laisse sur Automatique.'
          ),
        PasoTutorial.patrocinadores => (
            titulo: 'Les sponsors',
            texto: 'Chaque été tu choisis qui apporte l\'argent. Ce qu\'ils donnent s\'ajoute à ce que tu peux dépenser en salaires.'
          ),
        PasoTutorial.menu => (
            titulo: 'Ton bureau',
            texto: 'D\'ici tu gères toute l\'équipe. En haut, tu vois tes résultats et ta masse salariale. Je t\'indiquerai la suite, mais va où tu veux : chaque écran s\'explique la première fois.'
          ),
        PasoTutorial.entrenador => (
            titulo: 'L\'entraîneur',
            texto: 'Il apporte en attaque, en défense, ou aide les jeunes à progresser. Tu peux en changer, mais son salaire vient du même budget que celui des joueurs.'
          ),
        PasoTutorial.clasificacion => (
            titulo: 'Le classement',
            texto: 'Les six premiers de chaque conférence vont directement en playoffs. Du septième au dixième, on se dispute les deux dernières places au play-in.'
          ),
        PasoTutorial.traspasos => (
            titulo: 'Les échanges',
            texto: 'Choisis une équipe, ce que tu donnes et ce que tu demandes. Les salaires doivent correspondre et chaque équipe veut autre chose : certaines cherchent des jeunes et des choix de draft, d\'autres veulent gagner maintenant. Le marché ferme en février.'
          ),
        PasoTutorial.ofertas => (
            titulo: 'Offres reçues',
            texto: 'Quand une équipe veut un de tes joueurs, tu le vois ici. Tu peux accepter, refuser ou demander autre chose en échange.'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: 'Les agents libres',
            texto: 'Voici les joueurs sans équipe. Pratique pour combler un trou ou une longue blessure, s\'il te reste de la place et du budget.'
          ),
        PasoTutorial.calendario => (
            titulo: 'Le calendrier',
            texto: 'C\'est ici qu\'on joue. Avance match par match ou plusieurs d\'un coup. S\'il se passe quelque chose d\'important, comme une blessure ou une offre, on te prévient et tu décides.'
          ),
        PasoTutorial.nbaCup => (
            titulo: 'La coupe',
            texto: 'Quelques matchs du début de saison comptent aussi pour la coupe. Les meilleurs passent en phase éliminatoire et jouent un titre à part.'
          ),
        PasoTutorial.allStar => (
            titulo: 'Le All-Star',
            texto: 'En février, les meilleurs de chaque conférence s\'affrontent. Suis ici le vote et, ensuite, le résultat du match.'
          ),
        PasoTutorial.resumen => (
            titulo: 'Le résumé',
            texto: 'Tes chiffres de l\'année : séries, meilleur et pire match, et les statistiques de chaque joueur. Regarde qui est performant avant de prolonger ou d\'échanger.'
          ),
        PasoTutorial.premios => (
            titulo: 'Les récompenses',
            texto: 'Le MVP et les autres trophées de la saison régulière. C\'est prestigieux, mais l\'essentiel commence maintenant : les playoffs.'
          ),
        PasoTutorial.playoffs => (
            titulo: 'Les playoffs',
            texto: 'Séries au meilleur des sept matchs : il faut quatre victoires. Tu peux avancer match par match. Avant de commencer, vérifie ta composition en cas de blessure.'
          ),
        PasoTutorial.legado => (
            titulo: 'L\'héritage',
            texto: 'L\'histoire de ton club : légendes, maillots retirés et records. Ce que tu gagnes y reste pour toujours.'
          ),
        PasoTutorial.tarjeta => (
            titulo: 'Fin de la saison',
            texto: 'Voici ton année en une image, prête à envoyer à qui tu veux. Ensuite vient l\'été : prolongations, draft et recrutement.'
          ),
        PasoTutorial.renovaciones => (
            titulo: 'Les prolongations',
            texto: 'Le contrat de ces joueurs se termine. Sans prolongation, ils partent gratuitement. Inutile de garder tout le monde : garde de l\'argent pour ceux qui comptent vraiment.'
          ),
        PasoTutorial.draft => (
            titulo: 'La draft',
            texto: 'Les meilleurs jeunes, à tour de rôle : les moins bonnes équipes choisissent d\'abord. Regarde le potentiel autant que la note, car il leur faut quelques années pour arriver au sommet.'
          ),
        PasoTutorial.pretemporada => (
            titulo: 'Tu sais jouer',
            texto: 'Voilà ton équipe pour la nouvelle année. Le tutoriel s\'arrête ici : à toi de jouer. Bonne chance !'
          ),
      };

  @override
  String get logros => 'Succès';

  @override
  String get logrosModoJugador => 'Succès joueur';
  @override
  String get elegirModoPartida => 'Choisissez un mode de jeu';
  @override
  String get logrosYLegadoJugador => 'Succès et héritage';
  @override
  String get logrosGestion => 'Succès de gestion';
  @override
  String get salonFamaDetalleJugador => 'Les joueurs sont intronisés grâce à leurs performances sportives. Inaugurez cette salle avec le patrimoine de vos carrières pour exposer vos membres.';

  @override
  String get compararLeyendasJugador => 'Comparer les légendes';

  @override
  String get partidosGaleriaJugador => 'Matchs joués';

  @override
  String get patrimonioNetoJugador => 'Patrimoine net';

  @override
  String get asistenciasPorPartidoJugador => 'Passes par match';

  @override
  String get rebotesPorPartidoJugador => 'Rebonds par match';

  @override
  String get equipoPersonalJugador => 'Équipe personnelle';

  @override
  String get equipoPersonalDetalleJugador => 'Un spécialiste pour la prochaine saison. Pas de renouvellement automatique ; annulation avant de jouer.';

  @override
  String get saldoCarreraJugador => 'Solde de carrière';

  @override
  String get gastosPersonalJugador => 'Dépenses en spécialistes';

  @override
  String get reservaPersonalJugador => 'Réservation en attente';

  @override
  String get saldoLegadoJugador => 'Patrimoine net transmis au patrimoine global';

  @override
  String get contratarJugador => 'Engager';

  @override
  String get cancelarReservaJugador => 'Annuler la réservation';

  @override
  String get reservadoJugador => 'Réservé';

  @override
  String get ingresosBrutosJugador => 'Revenus totaux';

  @override
  String get fisioterapiaJugador => 'Kinésithérapie';

  @override
  String get fisioterapiaDetalleJugador => 'Réduit de 15 % le risque de blessure de base pour la saison. Les blessures restent possibles.';

  @override
  String get preparacionJugador => 'Préparation technique et physique';

  @override
  String get preparacionDetalleJugador => 'Ajoute 1 point au développement annuel, sans augmenter le potentiel caché.';

  @override
  String get representacionJugador => 'Représentation';

  @override
  String get representacionDetalleJugador => 'Améliore de 5 % la valeur de marché des nouveaux contrats, dans les limites salariales.';

  @override
  String get hazanasJugador => 'Exploits';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: 'Vol de la draft', detalle: 'Entrez au Hall of Fame après une sélection au deuxième tour.'),
    HazanaJugador.lealtad => (titulo: 'Un seul maillot', detalle: 'Prenez votre retraite après au moins 10 saisons dans une seule équipe.'),
    HazanaJugador.regreso => (titulo: 'Retour aux sources', detalle: 'Revenez dans votre première équipe après un passage ailleurs.'),
    HazanaJugador.novatoCampeon => (titulo: 'Rookie en or', detalle: 'Remportez le championnat dès votre première saison.'),
    HazanaJugador.dinastia => (titulo: 'Dynastie', detalle: 'Remportez trois championnats consécutifs avec la même équipe.'),
    HazanaJugador.tripleCorona => (titulo: 'Triple couronne', detalle: 'Gagnez le championnat, le MVP et le MVP des finales la même saison.'),
    HazanaJugador.doblete => (titulo: 'Doublé', detalle: 'Gagnez la coupe et le championnat la même saison.'),
    HazanaJugador.renacer => (titulo: 'Renaissance', detalle: 'Gagnez un championnat ou un MVP après une saison avec une blessure grave.'),
    HazanaJugador.oro => (titulo: 'Or national', detalle: 'Gagnez une médaille d’or avec votre sélection.'),
    HazanaJugador.longevidad => (titulo: 'Inépuisable', detalle: 'Prenez votre retraite à 40 ans ou plus après avoir joué dans la ligue.'),
    HazanaJugador.tripleDoble => (titulo: 'Triple-double', detalle: 'Affichez 10 points, 10 passes et 10 rebonds de moyenne sur au moins 50 matchs.'),
    HazanaJugador.tresCoronas => (titulo: 'Trois couronnes', detalle: 'Gagnez des championnats avec trois équipes différentes.'),
  };

  @override
  String get museoJugador => 'Musée';

  @override
  String get museoSaldoJugador => 'Solde disponible';

  @override
  String get museoSalasJugador => 'Salles ouvertes';

  @override
  String get museoNivelJugador => 'Niveau';

  @override
  String get museoAbrirJugador => 'Inaugurer';

  @override
  String get museoAmpliarJugador => 'Agrandir';

  @override
  String get museoCompletoJugador => 'Niveau maximal';

  @override
  String get museoSinPiezasJugador => 'Aucune pièce à exposer.';

  @override
  String get museoFondosJugador => 'Solde insuffisant';

  @override
  String get museoPiezasJugador => 'Pièces exposées';
  @override
  String get museoVitrinaBasicaJugador => 'Vitrine de bronze';
  @override
  String get museoVitrinaIluminadaJugador => 'Exposition éclairée';
  @override
  String get museoVitrinaMonumentalJugador => 'Exposition monumentale';

  @override
  String get museoCampeonesJugador => 'Salle des champions';

  @override
  String get museoPremiosJugador => 'Récompenses individuelles';

  @override
  String get museoFamaJugador => 'Temple de la renommée';

  @override
  String get museoRecordsJugador => 'Salle des records';

  @override
  String get museoCamisetasJugador => 'Maillots légendaires';

  @override
  String get museoInternacionalJugador => 'Salle internationale';

  @override
  String get museoTemporadasJugador => 'Grandes saisons';

  @override
  String get museoInmortalidadJugador => 'Salle des immortels';

  @override
  String get museoRequisitoEstatuaJugador => 'Hall of Fame et 5 titres, 3 MVP ou 30 000 points.';

  @override
  String get museoCopaJugador => 'Coupe';

  @override
  String get logrosGlobalesJugador => 'Globaux';

  @override
  String get logrosPorCarreraJugador => 'Par carrière';

  @override
  String get galeriaLeyendasJugador => 'Galerie des légendes';
  @override
  String get galeriaBasicaJugador => 'Galerie de base';
  @override
  String get galeriaCompletaJugador => 'Galerie complète';
  @override
  String get galeriaCompletaDetalleJugador => 'Débloquez les fiches détaillées, statistiques, classements et comparaisons de toutes vos légendes. Achat permanent avec votre patrimoine de carrière.';

  @override
  String get carrerasCompletadasJugador => 'Carrières terminées';

  @override
  String get nacionalidadesCompletadasJugador => 'Nationalités représentées';

  @override
  String get temporadasCompletadasJugador => 'Saisons terminées';

  @override
  String get sinCarrerasJugador => 'Aucune carrière de joueur.';

  @override
  String get sinLeyendasJugador => 'Prenez votre retraite pour inaugurer la galerie.';

  @override
  String get campeonatosJugador => 'Titres';

  @override
  String get elegirCarreraJugador => 'Choisir une carrière';
  @override
  String get logrosDetalle => 'Des médailles pour tes exploits dans toutes tes parties';
  @override
  String logroConseguido(int n) =>
      n == 1 ? 'Succès débloqué !' : 'Succès débloqués !';
  @override
  String nDeTotal(int llevas, int total) => '$llevas sur $total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => 'Bronze',
        Medalla.plata => 'Argent',
        Medalla.oro => 'Or',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: 'Spécialiste des coupes',
            texto: 'Gagne la Coupe'
          ),
        Logro.primerAnillo => (
            titulo: 'Première bague',
            texto: 'Gagne le titre'
          ),
        Logro.bicampeon => (
            titulo: 'Deux d\'affilée',
            texto: 'Gagne deux bagues de suite'
          ),
        Logro.doblete => (
            titulo: 'Doublé',
            texto: 'Gagne le titre et la Coupe la même année'
          ),
        Logro.dinastia => (
            titulo: 'Dynastie',
            texto: 'Gagne trois bagues de suite'
          ),
        Logro.leyenda => (
            titulo: 'Légende',
            texto: 'Gagne dix bagues dans la même partie'
          ),
        Logro.apisonadora => (
            titulo: 'Rouleau compresseur',
            texto: 'Gagne 65 matchs de saison régulière'
          ),
        Logro.imparable => (
            titulo: 'Inarrêtable',
            texto: 'Gagne 15 matchs de suite'
          ),
        Logro.paliza => (
            titulo: 'Raclée',
            texto: 'Gagne un match de 40 points ou plus'
          ),
        Logro.historico => (
            titulo: 'Historique',
            texto: 'Gagne 74 matchs : personne ne l\'a fait dans la réalité'
          ),
        Logro.escoba => (
            titulo: 'Coup de balai',
            texto: 'Gagne les Finales 4-0'
          ),
        Logro.alLimite => (
            titulo: 'À la limite',
            texto: 'Gagne les Finales au septième match'
          ),
        Logro.remontada => (
            titulo: 'Remontée',
            texto: 'Gagne une série où tu étais à 1-3, comme Cleveland en 2016'
          ),
        Logro.milagro => (
            titulo: 'Miracle',
            texto: 'Gagne une série où tu étais à 0-3 : personne ne l\'a fait dans la réalité'
          ),
        Logro.desdeElBarro => (
            titulo: 'Parti de rien',
            texto: 'Gagne la bague en passant par le play-in'
          ),
        Logro.numeroUno => (
            titulo: 'Numéro 1',
            texto: 'Fais le premier choix de la draft'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'Usine à MVP',
            texto: 'Aie le MVP de la saison dans ton équipe'
          ),
        Logro.alTecho => (
            titulo: 'Au plafond',
            texto: 'Retire le maillot d\'un de tes joueurs'
          ),
        Logro.hechoEnCasa => (
            titulo: 'Fait maison',
            texto: 'Gagne la bague avec une star que tu as draftée'
          ),
        Logro.roboDelDraft => (
            titulo: 'Vol de la draft',
            texto: 'Un de tes choix de second tour atteint le niveau 85'
          ),
        Logro.llenoDePremios => (
            titulo: 'Vitrine pleine',
            texto: 'Gagne trois récompenses individuelles la même année'
          ),
        Logro.ojoDeLeyenda => (
            titulo: 'L\'œil des légendes',
            texto: 'Quelqu\'un que tu as drafté entre au Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: 'Du fond au sommet',
            texto: 'Gagne la bague au plus tard trois ans après avoir fini parmi les cinq derniers'
          ),
        Logro.todaUnaVida => (
            titulo: 'Toute une vie',
            texto: 'Termine 20 saisons avec la même équipe'
          ),
        Logro.sinTraspasos => (
            titulo: 'Sans transfert',
            texto: 'Gagne la bague sans avoir fait un seul transfert dans la partie'
          ),
        Logro.ultimaBala => (
            titulo: 'Dernière cartouche',
            texto: 'Gagne la bague avec cinq titulaires de plus de 32 ans'
          ),
        Logro.sinEstrellas => (
            titulo: 'Sans stars',
            texto: 'Gagne la bague sans personne au-dessus du niveau 88'
          ),
        Logro.guarderia => (
            titulo: 'Jardin d\'enfants',
            texto: 'Gagne la bague sans personne de plus de 25 ans dans ta rotation'
          ),
        Logro.ahorrador => (
            titulo: 'Économe',
            texto: 'Gagne la bague sans dépasser le plafond salarial'
          ),
        Logro.soloCantera => (
            titulo: 'Que du fait maison',
            texto: 'Gagne la bague avec cinq titulaires que tu as draftés'
          ),
        Logro.maestroTactico => (
            titulo: 'Maître tacticien',
            texto: 'Gagne une bague avec chaque style d\'attaque'
          ),
        Logro.reyDelEste => (
            titulo: 'Règne sur l\'Est',
            texto: 'Gagne la bague avec les 15 équipes de l\'Est'
          ),
        Logro.reyDelOeste => (
            titulo: 'Règne sur l\'Ouest',
            texto: 'Gagne la bague avec les 15 équipes de l\'Ouest'
          ),
        Logro.losTreinta => (
            titulo: 'Les 30',
            texto: 'Gagne le titre et la Coupe avec les 30 équipes'
          ),
      };

  @override
  String eligesA(String nombre) => 'Tu choisis $nombre ?';
  @override
  String get elegirBtn => 'Choisir';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo : choix de $nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: 'Toujours en vie !',
            texto: 'Encore un match pour entrer en playoffs.'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: 'Une dernière chance',
            texto: 'C\'est perdu, mais il reste un match pour la dernière place. Une victoire et vous y êtes.'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: 'En playoffs !',
            texto: 'Le play-in est passé. Maintenant, au meilleur des sept.'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: 'En demi-finales !',
            texto: 'Premier tour passé. Il reste huit équipes.'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: 'En finale de conférence !',
            texto: 'Il ne reste que quatre équipes.'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: 'En Finales !',
            texto: 'Le titre de conférence est à vous. Dernière étape : la bague.'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: 'Dehors pour un match',
            texto: 'Le play-in ne pardonne pas : la saison s\'arrête ici.'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: 'Fini dès le premier tour',
            texto: 'Atteindre les playoffs, c\'était déjà bien. On fera mieux l\'an prochain.'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: 'La route s\'arrête en demi-finale',
            texto: 'Vous étiez parmi les huit meilleurs. Il manque une marche.'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: 'À un pas des Finales',
            texto: 'La finale de conférence s\'échappe. Peu de défaites font aussi mal.'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: 'Si près de la bague',
            texto: 'Finales perdues. Cette équipe est passée tout près de tout gagner.'
          ),
      };

  @override
  String get porQueHasGanado =>
      'Pourquoi tu as gagné';
  @override
  String get porQueHasPerdido =>
      'Pourquoi tu as perdu';
  @override
  String get queHaPesado =>
      'Ce qui a pesé dans ces matchs';
  @override
  String get puntosDeCadaCosa =>
      'Points que chaque chose t\'a donnés ou coûtés';
  @override
  String get puntosPorPartido =>
      'Points que chaque chose te donne ou te coûte, en moyenne par match';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => 'Niveau de l\'effectif',
        FactorDePartido.bajas => 'Blessures',
        FactorDePartido.puestos => 'Joueurs hors de leur poste',
        FactorDePartido.cansancio => 'Fatigue',
        FactorDePartido.entrenador => 'Entraîneur',
        FactorDePartido.estilo => 'Style de jeu',
        FactorDePartido.campo => 'Avantage du terrain',
        FactorDePartido.aciertoPropio => 'Ton adresse',
        FactorDePartido.aciertoRival => 'L\'adresse de l\'adversaire',
        FactorDePartido.prorroga => 'Prolongation',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          'L\'adversaire a un meilleur effectif. Ça prend du temps : échanges, draft et agents libres.',
        FactorDePartido.bajas =>
          'Tes blessés te manquent. Un banc plus profond les remplacerait.',
        FactorDePartido.puestos =>
          'Certains ne jouent pas à leur poste. Vérifie ta composition.',
        FactorDePartido.cansancio =>
          'Ton équipe est plus fatiguée que l\'adversaire. Répartis les minutes : au-delà de 34, ça se ressent.',
        FactorDePartido.entrenador =>
          'L\'entraîneur adverse tire plus de son équipe. Un meilleur te donnerait des points chaque soir.',
        FactorDePartido.estilo =>
          'Ton style ne convient pas à tes joueurs. En automatique, le jeu choisit celui qui leur va le mieux.',
        _ => '',
      };
}
