part of 'textos.dart';

/// Castellano: el idioma en el que se escribió el juego, y el que se usa de
/// respaldo si un ajuste guardado trae un código raro.
class TextosEs extends Textos {
  const TextosEs();

  @override
  TextosDeEventos get eventos => const EventosEs();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorEs;

  @override
  String get aceptar => 'Aceptar';
  @override
  String get cancelar => 'Cancelar';
  @override
  String get cerrar => 'Cerrar';
  @override
  String get guardar => 'Guardar';
  @override
  String get continuar => 'Continuar';
  @override
  String get si => 'Sí';
  @override
  String get no => 'No';
  @override
  String get cargando => 'Cargando…';

  @override
  String get nuevaPartida => 'Nueva partida';
  @override
  String get ajustes => 'Ajustes';
  @override
  String get volverASurtres => 'Volver a Surtres Studios';
  @override
  String get elegirEquipo => 'Elige tu equipo';
  @override
  String get sobrescribir => 'Sobrescribir';
  @override
  String get ranuraOcupada => 'Esta ranura ya tiene una partida';
  @override
  String get avisoSobrescribir =>
      'Si sigues, se borrará la partida guardada aquí.';

  @override
  String get modoOscuro => 'Modo oscuro';
  @override
  String get modoOscuroDetalle => 'Grises y negros en vez de blancos claros';
  @override
  String get idioma => 'Idioma';
  @override
  String get idiomaDetalle => 'El idioma de todo el juego';

  @override
  String get calendario => 'Calendario';
  @override
  String get calendarioDetalle => 'Ve tu temporada y simula partidos';
  @override
  String get tuEquipo => 'Tu equipo';
  @override
  String get tuEquipoDetalle => 'Jugadores y alineación';
  @override
  String get entrenador => 'Entrenador';
  @override
  String get banquilloVacante => 'Tu banquillo está vacante';
  @override
  String get clasificacion => 'Clasificación';
  @override
  String get clasificacionDetalle => 'Equipos y líderes de estadísticas';
  @override
  String get mercado => 'Mercado';
  @override
  String get traspasos => 'Traspasos';
  @override
  String get traspasosDetalle => 'Negocia intercambios con el resto de la liga';
  @override
  String get ofertasRecibidas => 'Ofertas recibidas';
  @override
  String get agenciaLibre => 'Agencia libre';
  @override
  String get agenciaLibreDetalle => 'Jugadores sin equipo y espacio salarial';
  @override
  String get competicion => 'Competición';
  @override
  String get nbaCup => 'Copa';
  @override
  String get allStar => 'All-Star';
  @override
  String get allStarDetalle => 'Votación, partido de las estrellas y MVP';
  @override
  String get resumenTemporada => 'Resumen de la temporada';
  @override
  String get resumenTemporadaDetalle =>
      'Récord, todos tus partidos y promedios';
  @override
  String get playoffs => 'Playoffs';
  @override
  String get premios => 'Premios';
  @override
  String get legado => 'Legado';

  @override
  String get record => 'Récord';
  @override
  String get masaSalarial => 'Masa salarial';
  @override
  String get temporada => 'Temporada';

  @override
  String get sinEntrenador => 'Sin entrenador';
  @override
  String get sinEntrenadorDetalle =>
      'Tu equipo juega sin banquillo. Ficha a alguien de la lista de abajo.';
  @override
  String get despedir => 'Despedir';
  @override
  String get contratar => 'Contratar';
  @override
  String get negociar => 'Negociar';
  @override
  String get ofrecer => 'Ofrecer';
  @override
  String get sueldo => 'Sueldo';
  @override
  String get duracion => 'Duración';
  @override
  String get ataque => 'Ataque';
  @override
  String get defensa => 'Defensa';
  @override
  String get desarrollo => 'Desarrollo';
  @override
  String get habilidadesDelEntrenador => 'Habilidades del entrenador';
  @override
  String get modoEntrenadorOpcion => 'Modo Entrenador';
  @override
  String get nombreEntrenadorUsuario => 'Nombre del entrenador';
  @override
  String get puntosEntrenadorDisponibles => 'Puntos disponibles';
  @override
  String get puntosEntrenadorLibres => 'Puntos libres';
  @override
  String get grupoGestion => 'Gestión';
  @override
  String get grupoDesarrollo => 'Desarrollo';
  @override
  String get grupoAtaque => 'Ataque';
  @override
  String get grupoTactica => 'Táctica';
  @override
  String get inicioEntrenadorLibre => 'Libre';
  @override
  String get inicioEntrenadorLibreDetalle => 'Elige cualquiera de los equipos.';
  @override
  String get inicioEntrenadorRealista => 'Realista';
  @override
  String get inicioEntrenadorRealistaDetalle => 'Empieza en uno de los cuatro equipos más débiles.';
  @override
  String get inicioEntrenadorRetos => 'Retos';
  @override
  String get inicioEntrenadorRetosDetalle => 'Reconstruye uno de los tres equipos con un objetivo y un plazo.';
  @override
  String get inicioEntrenadorEmergencia => 'Emergencia';
  @override
  String get inicioEntrenadorEmergenciaDetalle => 'Espera a que una franquicia necesite entrenador durante la temporada.';
  @override
  String get objetivoVictoriasEntrenador => 'Objetivo de victorias';
  @override
  String get plazoEntrenador => 'Temporadas';
  @override
  String get busquedaEntrenador => 'Buscando banquillo';
  @override
  String get avanzarSemanaEntrenador => 'Avanzar una semana';
  @override
  String get sinVacantesEntrenador => 'Aún no hay vacantes';
  @override
  String get perfilEntrenadorUsuario => 'Mi perfil';
  @override
  String get ofertasVeranoEntrenador => 'Ofertas de verano';
  @override
  String get continuidadEntrenador => 'Seguir en tu equipo';
  @override
  String get buscarOtroBanquillo => 'Buscar otro banquillo';
  @override
  String get prestigioEntrenador => 'Prestigio';
  @override
  String get confianzaDirectivaEntrenador => 'Confianza de la directiva';
  @override
  String get avisoUltimatumTecnico => "La directiva exige mejorar los resultados. Tendrás tiempo para reaccionar.";
  @override
  String get avisoDespidoTecnico => "La directiva ha decidido terminar tu contrato. Puedes buscar otro banquillo.";
  @override
  String get bandejaTecnico => "Bandeja de entrada";
  @override
  String get vestuarioTecnico => "Vestuario";
  @override
  String get satisfaccionTecnico => "Satisfacción";
  @override
  String get relacionTecnico => "Relación contigo";
  @override
  String get mensajesVaciosTecnico => "No hay mensajes.";
  @override
  String get marcarLeidoTecnico => "Marcar como leído";
  @override
  String get respuestaGuardadaTecnico => "Respuesta guardada";
  @override
  String get mensajeArchivoTecnico => "Mensaje archivado";
  @override
  String get mensajeNuevoTecnico => "Nuevo mensaje";
  @override
  String get bienvenidaTecnico => "La directiva te da la bienvenida al proyecto.";
  @override
  String get cierreTraspasosTecnico => "Se acerca el cierre de traspasos. ¿Quieres que busquemos refuerzos?";
  @override
  String get cierreAgenciaTecnico => "Se acerca el cierre de la agencia libre. ¿Quieres que busquemos refuerzos?";
  @override
  String get pedirRefuerzoTecnico => "Solicitar refuerzos";
  @override
  String get mantenerPlantillaTecnico => "Mantener la plantilla";
  @override
  String get quejaMinutosTecnico => "Considera insuficiente su papel en la rotación.";
  @override
  String get peleaTecnico => "La tensión por los roles y los resultados ha provocado una discusión en el vestuario.";
  @override
  String get criticaTecnico => "Cuestiona el planteamiento del equipo tras los malos resultados.";
  @override
  String get prensaTecnico => "La prensa pregunta por la buena racha del equipo.";
  @override
  String get revisarMinutosTecnico => "Escuchar y revisar sus minutos (+ relación)";
  @override
  String get mantenerRolTecnico => "Mantener el rol (puede empeorar la relación)";
  @override
  String get mediarTecnico => "Mediar entre ambos (+ relación)";
  @override
  String get apoyarPrimeroTecnico => "Respaldar al primero (el otro puede molestarse)";
  @override
  String get escucharCriticaTecnico => "Escuchar y valorar ajustes (+ relación)";
  @override
  String get defenderSistemaTecnico => "Defender el sistema (riesgo de malestar)";
  @override
  String get repartirMeritoTecnico => "Dar mérito al equipo (+ confianza)";
  @override
  String get asumirMeritoTecnico => "Destacar tu propio trabajo (riesgo de confianza)";
  @override
  String get abrirBandejaTecnico => "Ver bandeja";
  @override
  String get avisoMercadoTecnico => "La directiva solicita tu opinión antes del cierre del mercado.";
  @override
  String get avisoVestuarioTecnico => "Hay una situación de vestuario que debes valorar.";
  @override
  String get pausarMercadoTecnico => "Avisar antes del cierre de mercado";
  @override
  String get pausarGravesTecnico => "Avisar de conflictos graves";
  @override
  String get directorDeportivoTecnico => "Dirección deportiva";
  @override
  String get peticionesTecnico => "Peticiones";
  @override
  String get solicitudFichajeTecnico => "Solicitar fichaje";
  @override
  String get solicitudPuestoTecnico => "Refuerzo por posición";
  @override
  String get solicitudSalidaTecnico => "Sugerir salida";
  @override
  String get solicitudRenovarTecnico => "Solicitar renovación";
  @override
  String get solicitudImprescindibleTecnico => "Marcar imprescindible";
  @override
  String get solicitudDraftTecnico => "Prioridad para el draft";
  @override
  String get buscarJugadorTecnico => "Buscar jugador";
  @override
  String get enviarPeticionTecnico => "Enviar petición";
  @override
  String get confirmarPeticionTecnico => "La directiva estudiará la petición y podrá cerrar una operación si es viable.";
  @override
  String get peticionRealizadaTecnico => "Operación realizada";
  @override
  String get peticionPrioridadTecnico => "Prioridad aceptada";
  @override
  String get peticionPresupuestoTecnico => "No hay presupuesto suficiente";
  @override
  String get peticionAcuerdoTecnico => "No hay un acuerdo viable";
  @override
  String get peticionNoPrioridadTecnico => "No es una prioridad de la directiva";
  @override
  String get peticionMercadoCerradoTecnico => "El mercado está cerrado";
  @override
  String get peticionPlantillaTecnico => "La plantilla está completa";
  @override
  String get peticionJugadorTecnico => "El jugador no está disponible para esta operación";
  @override
  String get peticionProtegidoTecnico => "La directiva acordó conservar al jugador";
  @override
  String get peticionPendienteTecnico => "Pendiente de respuesta";
  @override
  String get sinPeticionesTecnico => "Aún no has enviado peticiones.";
  @override
  String get peticionNoAprobadaTecnico => "La directiva no ha aprobado tu petición.";
  @override
  String get entrenamientosTecnico => "Entrenamientos";
  @override
  String get planGeneralTecnico => "Plan general";
  @override
  String get trabajoIndividualTecnico => "Trabajo individual";
  @override
  String get focoEquilibradoTecnico => "Equilibrado";
  @override
  String get focoAtaqueTecnico => "Ataque";
  @override
  String get focoDefensaTecnico => "Defensa";
  @override
  String get focoTiroTecnico => "Tiro";
  @override
  String get focoJuvenilTecnico => "Desarrollo juvenil";
  @override
  String get focoRecuperacionTecnico => "Recuperación";
  @override
  String get sinIndividualTecnico => "Sin trabajo individual";
  @override
  String get progresoEntrenoTecnico => "Progreso de entrenamiento";
  @override
  String get mejorasEntrenoTecnico => "Puntos de atributo ganados esta temporada";
  @override
  String get entrenoLimiteTecnico => "Hasta tres jugadores con trabajo individual. Las mejoras son graduales.";
  @override
  String get entrenoDescRecuperacionTecnico => "La recuperación mejora la condición para jugar, pero no da puntos de atributo.";
  @override
  String get autonomiaEntrenadorDetalle => "Puedes sugerir alineaciones y minutos. El entrenador decide la rotación final, el estilo y los roles.";
  @override
  String get sugerirRotacionEntrenador => "Sugerir rotación";
  @override
  String get sugerenciaAceptadaEntrenador => "El entrenador acepta tu sugerencia de alineación y minutos.";
  @override
  String get sugerenciaAjustadaEntrenador => "El entrenador ha ajustado tu sugerencia según las necesidades del equipo. Consulta la rotación para ver su decisión.";
  @override
  String get rolesDecididosEntrenador => "Roles decididos por el entrenador";
  @override
  String get diferenciaObjetivoEntrenador => 'Diferencia respecto al objetivo';
  @override
  String get negociarObjetivoEntrenador => 'Negociar objetivo';
  @override
  String get margenObjetivoEntrenador => 'Margen salarial adicional';
  @override
  String get objetivoPropuestoEntrenador => 'Objetivo propuesto';
  @override
  String get afinidadHistorica => 'Afinidad histórica';
  @override
  String get filosofiaHistorica => 'Filosofía histórica';
  @override
  String get filosofiaFlexible => 'Flexible';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => 'Labia con la directiva',
        HabilidadEntrenador.liderazgo => 'Liderazgo',
        HabilidadEntrenador.preparacionFisica => 'Preparación física',
        HabilidadEntrenador.desarrolloJuvenil => 'Desarrollo juvenil',
        HabilidadEntrenador.tecnicaIndividual => 'Tiro y técnica individual',
        HabilidadEntrenador.entrenamientoDefensivo => 'Entrenamiento defensivo',
        HabilidadEntrenador.tiroExterior => 'Tiro exterior',
        HabilidadEntrenador.juegoInterior => 'Juego interior',
        HabilidadEntrenador.juegoColectivo => 'Juego colectivo',
        HabilidadEntrenador.defensaExterior => 'Defensa exterior',
        HabilidadEntrenador.defensaInterior => 'Defensa interior',
        HabilidadEntrenador.controlDelRitmo => 'Control del ritmo',
      };
  @override
  String get equilibrado => 'Equilibrado';
  @override
  String get especialistaAtaque => 'Especialista en ataque';
  @override
  String get especialistaDefensa => 'Especialista en defensa';
  @override
  String get formadorDeJovenes => 'Formador de jóvenes';
  @override
  String get loQuePuedesOfrecer => 'Lo que puedes ofrecer';
  @override
  String get topeDeLaFranquicia => 'Tope de la franquicia';
  @override
  String get finiquitos => 'Finiquitos de despedidos';
  @override
  String get aceptariaLaOferta => 'Aceptaría esta oferta.';
  @override
  String get todaviaNo =>
      'Todavía no. Con más dinero o más años puede cambiar de idea.';
  @override
  String get noVaAAceptar =>
      'No va a aceptar: tu proyecto le queda lejos y el dinero no lo arregla.';

  @override
  String anios(int n) => n == 1 ? '1 temporada' : '$n temporadas';
  @override
  String alAnio(String importe) => '$importe al año';

  @override
  String get pestanaEquipos => 'Equipos';
  @override
  String get pestanaJugadores => 'Jugadores';
  @override
  String get conferenciaEste => 'Este';
  @override
  String get conferenciaOeste => 'Oeste';
  @override
  String get fronteraPlayIn => 'Play-In';
  @override
  String get fronteraFueraDePlayoffs => 'Fuera de playoffs';
  @override
  String get ordenPuntos => 'Puntos';
  @override
  String get ordenAsistencias => 'Asistencias';
  @override
  String get ordenRebotes => 'Rebotes';
  @override
  String get sinPartidosJugados => 'Todavía no se ha jugado ningún partido';
  @override
  String edadJugador(int n) => '$n años';
  @override
  String mediaJugador(int n) => 'Media $n';
  @override
  String get estaTemporada => 'Esta temporada';
  @override
  String get todaviaNoHaJugado => 'Todavía no ha jugado';
  @override
  String get contrato => 'Contrato';
  @override
  String get intentarTraspasar => 'Intentar traspasar';
  @override
  String traspasoCerradoCon(String equipo) => 'Traspaso cerrado con $equipo.';
  @override
  String get fechaLimiteTraspasosPasada =>
      'Ya ha pasado la fecha límite de traspasos: no se pueden cerrar más operaciones esta temporada.';

  @override
  String get tituloConferenciaEste => 'CONFERENCIA ESTE';
  @override
  String get tituloConferenciaOeste => 'CONFERENCIA OESTE';

  @override
  String comoFicharA(String nombre) => '¿Cómo fichar a $nombre?';
  @override
  String get sinConQueConvencerles =>
      'No tienes con qué convencerles ahora mismo: ni tu plantilla ni tus picks les llegan sin dejarte roto.';

  @override
  String get campeonesDeLaNba => 'Campeones de la liga';
  @override
  String get campeonesDeLaCup => 'Campeones de la Copa';
  @override
  String get exclamacionCampeones => '¡CAMPEONES!';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre se lleva el título.';
  @override
  String get enhorabuenaAnillo =>
      '¡Enhorabuena! Lo has conseguido: el anillo es vuestro. La próxima temporada toca defenderlo.';
  @override
  String get enhorabuenaCup =>
      '¡Enhorabuena! Habéis ganado la Copa. El anillo es otra historia: la temporada sigue.';
  @override
  String get aCelebrarlo => '¡A celebrarlo!';
  @override
  String mvpDeLasFinales(String nombre) => 'MVP de las Finales · $nombre';
  @override
  String partidosDeSerie(int n) => n == 1 ? 'en 1 partido' : 'en $n partidos';
  @override
  String get verEstadisticas => 'Ver estadísticas';
  @override
  String get confirmarSimularTitulo => '¿Simular hasta este día?';
  @override
  String get seJugaraProximoPartido => 'Se jugará tu próximo partido.';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      'Se jugarán de una vez los $partidos partidos que te quedan hasta el $dia/$mes.';
  @override
  String get simular => 'Simular';
  @override
  String finalCupVs(String enfrentamiento) => 'Final de la Copa — $enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => 'Fin de la agencia libre';
  @override
  String get tituloEventoFechaLimiteTraspasos => 'Fecha límite de traspasos';
  @override
  String get tituloEventoAllStar => 'Fin de semana de las estrellas';
  @override
  String get descEventoFinAgenciaLibre =>
      'A partir de aquí ya no se puede fichar agentes libres.';
  @override
  String get descEventoFechaLimiteTraspasos =>
      'Último día para hacer traspasos esta temporada.';
  @override
  String get descEventoAllStar =>
      'No hay partido tuyo este fin de semana. Aprovecha para revisar la Clasificación.';
  @override
  List<String> get nombresMeses => [
    'Enero',
    'Febrero',
    'Marzo',
    'Abril',
    'Mayo',
    'Junio',
    'Julio',
    'Agosto',
    'Septiembre',
    'Octubre',
    'Noviembre',
    'Diciembre',
  ];
  @override
  List<String> get diasSemanaAbrev => ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  @override
  String get simularUnPartido => 'Simular 1 partido';
  @override
  String get unaSemana => '1 semana';
  @override
  String get simularUnaSemana => 'Simular 1 semana';
  @override
  String get unMes => '1 mes';
  @override
  String get simularUnMes => 'Simular 1 mes';
  @override
  String get simularTemporadaEntera => 'Temporada entera';
  @override
  String get verBracketCompleto => 'Ver bracket completo';
  @override
  String get empezarSiguienteTemporada => 'Empezar la siguiente temporada';
  @override
  String get simularPartidoDePlayoffs => 'Simular partido de playoffs';
  @override
  String get noClasificasteAPlayoffs =>
      'No clasificaste a los playoffs esta temporada.';
  @override
  String get simularRestoDePlayoffs =>
      'Simular el resto de los playoffs';
  @override
  String get eliminadoDeLosPlayoffs =>
      'Te han eliminado. Puedes simular lo que queda y ver quién gana el anillo.';
  @override
  String get laLigaSeMueve =>
      'La liga se está moviendo…';
  @override
  String get dineroDisponible =>
      'Dinero disponible';
  @override
  String elTopeSalarialEs(String tope) =>
      'El tope salarial es de $tope.';
  @override
  String get serieDecididaFaltaResto =>
      'Tu serie está decidida — falta el resto del bracket para saber tu próximo rival.';
  @override
  String get simularRestoDeRonda => 'Simular el resto de la ronda';

  @override
  String ofertaTitulo(int n) =>
      n == 1 ? 'Te ha llegado una oferta' : 'Tienes ofertas';
  @override
  String ofertaMensaje(int n) => n == 1
      ? 'Un equipo ha preguntado por uno de tus jugadores y te ha puesto una propuesta sobre la mesa.'
      : 'Hay $n equipos que han preguntado por jugadores tuyos.';
  @override
  String get masTarde => 'Más tarde';
  @override
  String verOfertaBoton(int n) => n == 1 ? 'Ver la oferta' : 'Ver las ofertas';
  @override
  String get preguntaSeguirSimulando =>
      'Has llegado a esta fecha límite de la temporada. ¿Sigues simulando o paras para hacer movimientos?';
  @override
  String get irAAgenciaLibre => 'Ir a Agencia libre';
  @override
  String get irATraspasos => 'Ir a Traspasos';
  @override
  String get seguirSimulando => 'Seguir simulando';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      'Se ha jugado el All-Star. ${esteGana ? "El Este" : "El Oeste"} se lleva el partido por $local-$visitante.${mvp == null ? "" : "\n\nMVP del partido: $mvp."}';
  @override
  String get verFinDeSemana => 'Ver el fin de semana';
  @override
  String finalCupProgramada(String fecha) =>
      '¡A la Final de la Copa! La juegas el $fecha: simula hasta ese día.';
  @override
  String fechaCorta(int dia, int mes) =>
      '$dia de ${nombresMeses[mes - 1].toLowerCase()}';

  @override
  String get sinPartidosTitulo => 'Sin partidos';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n partidos · $g-$p';
  }

  @override
  String get lesionesActivasAhora => 'Lesiones activas ahora mismo';
  @override
  String get verLosPremios => 'Ver los premios';

  @override
  String get playoffsSeSiembranAlTerminar =>
      'Los playoffs se siembran al terminar tu temporada regular (82 partidos).';
  @override
  String get verCelebracion => 'Ver celebración';
  @override
  String get siguienteTemporadaBtn => 'Siguiente temporada';
  @override
  String get resolverPlayIn => 'Resolver el Play-In';
  @override
  String get simularRondaCompleta => 'Simular ronda completa';
  @override
  String get bracketTitulo => 'Bracket';
  @override
  String get primeraRondaEsperaPlayIn =>
      'La primera ronda no empieza hasta que el Play-In decida quién es el 7 y el 8.';
  @override
  String get playInGanadorEntra7 => 'El ganador entra como 7';
  @override
  String get playInPerdedorEliminado => 'El perdedor queda eliminado';
  @override
  String get playInGanadorEntra8 => 'El ganador entra como 8';
  @override
  String get conferenciaOesteTitulo => 'Conferencia Oeste';
  @override
  String get conferenciaEsteTitulo => 'Conferencia Este';
  @override
  String get sinPlayIn => 'Sin play-in';
  @override
  String get jugarBtn => 'Jugar';
  @override
  String get porJugar => 'Por jugar';
  @override
  String get rondaPrimeraRonda => 'Primera ronda';
  @override
  String get rondaSemifinalConferencia => 'Semifinal de conferencia';
  @override
  String get rondaFinalConferencia => 'Final de conferencia';
  @override
  String get rondaFinalNba => 'Finales';
  @override
  List<String> get nombresDeRondaBracket => [
    'Primera\nronda',
    'Semifinales',
    'Final\nOeste',
    'GRAN\nFINAL',
    'Final\nEste',
    'Semifinales',
    'Primera\nronda',
  ];
  @override
  String get esperandoAlPlayIn => 'Esperando al Play-In';
  @override
  String get porDefinir => 'Por definir';

  @override
  String despedirConfirmacion(String nombre) => '¿Despedir a $nombre?';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      'Le quedan $anios ${anios == 1 ? "temporada" : "temporadas"} de contrato y hay que pagárselas igual: $importe que NO podrás gastarte en su sustituto hasta que se cumplan.';
  @override
  String get despedirSinContrato =>
      'Se quedará libre y podrá firmar por cualquier equipo. Hasta que fiches a otro, tu equipo jugará sin entrenador.';
  @override
  String get ficharPorElMinimoBtn => 'Fichar por el mínimo';
  @override
  String get noHayEntrenadorSinEquipo => 'No hay ningún entrenador sin equipo';
  @override
  String get dirigiendoAOtroEquipo => 'Dirigiendo a otro equipo';
  @override
  String get sePuedeOfertarPeroTrabajo =>
      'Se les puede hacer una oferta, pero tienen trabajo: hace falta bastante más para convencerles, y el equipo al que se lo quites buscará sustituto en el acto.';
  @override
  String get avisoObligatorioTexto =>
      'No puedes jugar sin entrenador. Ficha a alguien para seguir: si no te convence nadie o no te llega el presupuesto, siempre puedes firmar a uno por el mínimo.';
  @override
  String mediaDeTuEquipoEs(int n) =>
      'La media de tu equipo es $n. Cuanto mejor es un entrenador, mejor proyecto pide — y el dinero solo tapa parte de la diferencia.';
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      'Pide $importe al año y $anios temporadas.';
  @override
  String noLlegaMasaSalarial(String importe) =>
      'No te llega la masa salarial: solo puedes ofrecer $importe.';
  @override
  String get tuEntrenadorLabel => 'Tu entrenador';
  @override
  String get masaSalarialConBanquillo => 'Masa salarial (con banquillo)';
  @override
  String get porEncimaDelTopeSoloMinimo =>
      'Estás por encima del tope: solo puedes firmar por el sueldo mínimo.';
  @override
  String get sueldoEntrenadorCuentaEnMasa =>
      'El sueldo del entrenador cuenta en tu masa salarial: lo que gastes aquí no lo tienes para jugadores.';
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio · $duracion de contrato';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      'Esta temporada: $victorias-$derrotas';
  @override
  String temporadasDirigiendo(int n) => '$n temporadas dirigiendo';
  @override
  String anillos(int n) => n == 1 ? '1 anillo' : '$n anillos';
  @override
  String entrenadorDelAnio(int n) =>
      n == 1 ? '1 Entrenador del Año' : '$n veces Entrenador del Año';
  @override
  String dirigeAEquipo(String apodo) => 'Dirige a $apodo';
  @override
  String pideImportePorAnios(String importe, int anios) =>
      'Pide $importe × $anios ${anios == 1 ? "año" : "años"}';
  @override
  String get noCabeEnPresupuesto => 'No te cabe en el presupuesto de banquillo';
  @override
  String get proyectoLeQuedaLejos => 'Tu proyecto le queda lejos';
  @override
  String get asuPrecioNo => 'A su precio diría que no; con más dinero, quizá';
  @override
  String get volver => 'Volver';
  @override
  String get elegirEsteEquipo => 'Elegir este equipo';

  @override
  String mediaDelEquipo(int n) => 'Media del equipo: $n';
  @override
  String get torneoDeMitadDeTemporada => 'Torneo de mitad de temporada';
  @override
  String get campeonNba => 'Campeón de la liga';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) =>
      esTitular ? 'titular de $nombrePosicion' : 'suplente de $nombrePosicion';
  @override
  String get tituloTitular => 'Titular';
  @override
  String get tituloSuplente => 'Suplente';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': 'Base (PG)',
    'SG': 'Escolta (SG)',
    'SF': 'Alero (SF)',
    'PF': 'Ala-pívot (PF)',
    'C': 'Pívot (C)',
  };
  @override
  String get minutosTitularLabel => 'Minutos titular: ';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      'Con más de $minutos min se cansa: rinde un $porCiento% menos';

  @override
  String get porEncimaDelLimiteDeLujo => 'Límite de lujo superado';
  @override
  String fueraPorLesion(String nombres) => 'Fuera por lesión: $nombres';
  @override
  String get alinearAutomaticamenteBtn => 'Alinear automáticamente';
  @override
  String get pestanaAlineacion => 'Alineación';
  @override
  String get pestanaEstadisticas => 'Estadísticas';
  @override
  String get tusPicksDeDraft => 'Tus picks de draft';
  @override
  String get empezarTemporadaBtn => 'Empezar temporada';
  @override
  String get guardarRotacionBtn => 'Guardar rotación';
  @override
  String get elegirJugadorPlaceholder => '— elegir jugador —';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo ($partidos partidos) — vuelve el $fecha — jugará el suplente mientras tanto';
  @override
  String get fueraDeSusDosPosiciones =>
      'Fuera de sus dos posiciones (rendirá algo peor)';
  @override
  String get sinPartidosJugadosTemporada =>
      'Sin partidos jugados esta temporada';
  @override
  String get estrellaAtaqueLabel => 'Estrella ataque';
  @override
  String get estrellaDefensaLabel => 'Estrella defensa';
  @override
  String get sextoHombreLabel => 'Sexto hombre';
  @override
  String get ningunaOpcion => 'Ninguna';
  @override
  String get faltaAlineacionAviso =>
      "Completa la alineación: cada puesto necesita titular y suplente.";
  @override
  String get faltanRolesAviso =>
      "Te falta elegir la estrella de ataque, la de defensa y el sexto hombre.";
  @override
  String get sinPicksPropios =>
      'No te queda ninguna elección propia: las has traspasado todas.';
  @override
  String get traspasadoATiPorOtroEquipo => 'Traspasado a ti por otro equipo';
  @override
  String get quintetoInicial => 'Quinteto inicial';
  @override
  String get rotacionCompleta => 'Rotación completa';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre ($posicion, media $media)';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      'ahora $descripcionHueco — se intercambian';
  @override
  String get tituloTusPicksDeDraft => 'Tus picks de draft';

  @override
  String lesionSimple(String motivo, String fecha) =>
      '$motivo, vuelve el $fecha';

  @override
  String get rechazar => 'Rechazar';
  @override
  String get proponer => 'Proponer';
  @override
  String get tituloAgenciaLibre => 'Agencia libre';
  @override
  String get verTuPlantilla => 'Ver tu plantilla';
  @override
  String get agenciaLibreCerrada =>
      'La agencia libre ha cerrado por esta temporada: ya se pasó la fecha límite. Puedes seguir mirando el mercado, pero no fichar hasta el año que viene.';
  @override
  String get completarConContratosMinimos => 'Completar con contratos mínimos';
  @override
  String get plantillaCompletada => 'Plantilla completada.';
  @override
  String fichadosPorElMinimo(int n) => 'Fichados $n jugadores por el mínimo.';
  @override
  String get quePuedaPagar => 'Asequible';
  @override
  String get noQuedaNadieEnMercado => 'No queda nadie en el mercado.';
  @override
  String get nadieEncajaConFiltro =>
      'Nadie del mercado encaja con lo que has pedido. Prueba a quitar algún filtro.';
  @override
  String contadorAgentesLibres(int n) => '$n agentes libres';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '$visibles de $total agentes libres (hay filtros puestos)';
  @override
  String get empezarLaTemporadaBtn => 'Empezar la temporada';
  @override
  String get completaLaPlantillaParaContinuar =>
      'Completa la plantilla para continuar';
  @override
  String plantillaAlCompletoConN(int n) =>
      'Plantilla al completo: $n jugadores.';
  @override
  String plantillaDeMax(int n, int max) => 'Plantilla: $n de $max jugadores.';
  @override
  String faltanFichajesParaMinimo(int n) =>
      'Faltan $n fichajes para el mínimo.';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      'Los otros 29 equipos juegan con $max. Con $n puedes empezar, pero vas $atras por detrás.';
  @override
  String sinRecambioEn(String lista) => 'Sin recambio en: $lista.';
  @override
  String get yaNoNegocia => 'Ya no negocia';
  @override
  String negociarConN(int n) => 'Negociar ($n)';
  @override
  String ofertaA(String nombre) => 'Oferta a $nombre';
  @override
  String pideAlAnio(String cantidad) => 'Pide $cantidad al año';
  @override
  String sueldoLabel(String cantidad) => 'Sueldo: $cantidad';
  @override
  String get insultoOferta => 'Se lo va a tomar como un insulto.';
  @override
  String get ofertaImprobable =>
      'Muy improbable que la acepte así: el sueldo, los años o ambos se quedan cortos.';
  @override
  String get ofertaSePuedePensar =>
      'Se lo puede pensar; no las tiene todas consigo.';
  @override
  String get ofertaProbableAceptar => 'Es probable que acepte.';
  @override
  String get ofertaSeguraAceptar => 'Prácticamente seguro que dice que sí.';
  @override
  String get aniosLabelDosPuntos => 'Años: ';
  @override
  String get tituloRenovaciones => 'Renovaciones';
  @override
  String get ningunContratoSeAcaba =>
      'No se te acaba ningún contrato: la plantilla sigue atada un año más.';
  @override
  String continuarConNAgenciaLibre(int n) =>
      'Continuar ($n se van a la agencia libre)';
  @override
  String get seAcaboLaNegociacion => 'Se acabó\nla negociación';
  @override
  String ofrecerConN(int n) => 'Ofrecer ($n)';
  @override
  String get cerramosElTraspaso => '¿Cerramos el traspaso?';
  @override
  String get tituloOfertasRecibidasScreen => 'Ofertas recibidas';
  @override
  String get nadieTePideNadaAhora =>
      'Ahora mismo nadie te ha pedido nada. Sigue simulando: las ofertas llegan durante la temporada.';
  @override
  String get ofertaAnterior => 'Oferta anterior';
  @override
  String get ofertaSiguiente => 'Oferta siguiente';
  @override
  String ofertaNDeM(int n, int m) => 'Oferta $n de $m';
  @override
  String aniosDeContrato(int n) => n == 1 ? '1 año' : '$n años';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios · $millones al año';
  @override
  String get tePiden => 'Te piden';
  @override
  String get teOfrecen => 'Te ofrecen';
  @override
  String get contraofertar => 'Contraofertar';
  @override
  String get mejorNo => 'Mejor no';
  @override
  String get traspasoCerradoSimple => 'Traspaso cerrado.';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones =>
      'Ya ha pasado la fecha límite de traspasos: no se pueden cerrar más operaciones esta temporada.';
  @override
  String quienSeLlevaA(String nombre) => '¿Quién se lleva a $nombre?';
  @override
  String quienSeLlevaPaquete(int n) =>
      '¿Quién se lleva el paquete de $n piezas?';
  @override
  String get ningunEquipoTeDariaNada =>
      'Ningún equipo te daría a cambio nada que merezca la pena.';
  @override
  String get noTienesConQueConvencer =>
      'No tienes con qué convencerles: ni tu plantilla ni tus picks les llegan sin dejarte roto.';
  @override
  String get tituloTraspasos => 'Traspasos';
  @override
  String get fechaLimiteTraspasosBanner =>
      'La fecha límite de traspasos ya ha pasado esta temporada: puedes seguir mirando el mercado, pero no cerrar nada hasta el año que viene.';
  @override
  String get noCuadraMeteATercero => '¿No cuadra? Mete a un tercero';
  @override
  String get cerrarTraspasoBtn => 'Cerrar traspaso';
  @override
  String get tuEquipoLabel => 'Tu equipo';
  @override
  String get tercerEquipoLabel => 'Tercer equipo';
  @override
  String get rivalLabel => 'Rival';
  @override
  String get buscarQuienCompraria => 'Buscar quién te lo compraría';
  @override
  String get buscarQueDarPorEl => 'Buscar qué tendrías que dar por él';
  @override
  String anadirDe(String equipo) => 'Añadir de $equipo';
  @override
  String get eleccionesDeDraft => 'Elecciones de draft';
  @override
  String get yaHasPuestoTodo =>
      'Ya has puesto sobre la mesa todo lo que este equipo tenía disponible.';
  @override
  String get sacarDeLaOperacion => 'Sacar de la operación';
  @override
  String get noCuadraMeteATerceroLarga => '¿No cuadra?\nMete a un tercero';
  @override
  String get anadirEquipoBtn => 'Añadir equipo';
  @override
  String get tocaParaElegirJugadoresOPicks =>
      'Toca para elegir\njugadores o picks';

  @override
  String get mercadoCerradoNoSeBuscan =>
      'El mercado está cerrado: ya pasó la fecha límite de traspasos. No se pueden buscar operaciones hasta el año que viene.';
  @override
  String get tituloLegado => 'Legado';
  @override
  String get explicacionPuntuacionCarreraTooltip =>
      'Qué significa la puntuación de carrera';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => 'Camisetas retiradas';
  @override
  String get pestanaLideresHistoricos => 'Líderes históricos';
  @override
  String get camisetaRetiradaSingular => 'Camiseta retirada';
  @override
  String get unDorsalQueNoVolvera => 'Un dorsal que ya no volverá a jugarse';
  @override
  String get dorsalesQueNoVolveran => 'Dorsales que ya no volverán a jugarse';
  @override
  String get tituloPartidosDeLaSerie => 'Partidos de la serie';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => 'Partido $n: $local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof => 'Un nuevo nombre entra en el Hall of Fame.';
  @override
  String nNombresNuevosHof(int n) =>
      '$n nombres nuevos entran en el Hall of Fame.';
  @override
  String entroEnAnio(int anio) => 'Entró en $anio';
  @override
  String get queEsPuntuacionCarrera => '¿Qué es la puntuación de carrera?';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      'Resume lo que ha dado de sí toda la carrera de un jugador, no un solo número aislado:\n\n• Trofeos individuales (MVP, Mejor Defensor, quintetos, Rookie del Año, Más Mejorado).\n• Anillos de campeón y títulos de la Copa.\n• El pico de nivel que llegó a alcanzar.\n• Los puntos, asistencias y rebotes que acumuló, según cuántas temporadas jugó.\n\nHace falta al menos 6 temporadas jugadas y superar un umbral para entrar: un titular sólido sin premios no basta, tiene que haber sido importante de verdad.';
  @override
  String get entendido => 'Entendido';
  @override
  String noSePudoCargarHof(String error) =>
      'No se ha podido cargar el Hall of Fame.\n$error';
  @override
  String get todaviaNadieEnHof =>
      'Todavía no hay nadie en el Hall of Fame. Solo entran jugadores ya retirados con una carrera de las grandes: premios, anillos y muchos años a buen nivel.';
  @override
  String get nuevoChip => 'NUEVO';

  @override
  String get enActivoLeyenda => 'En activo: todavía puede subir puestos';
  @override
  String get todaviaNoHayEstadisticas =>
      'Todavía no hay estadísticas que mostrar.';
  @override
  String noSePudieronCargarCamisetas(String error) =>
      'No se han podido cargar las camisetas retiradas.\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga =>
      'Todavía no hay ninguna camiseta retirada en la liga. Cuando se retire una leyenda podrás honrarla.';
  @override
  String get franquiciaLabel => 'Franquicia';
  @override
  String get todaLaLigaOpcion => 'Toda la liga';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) =>
      '$equipo todavía no ha retirado ninguna camiseta.';
  @override
  String get tuEquipoBadge => 'TU EQUIPO';
  @override
  String get retiradaRealDeLaFranquicia => 'Retirada real de la franquicia';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      'Retirada en la $etiquetaTemporada';
  @override
  String nPartidos(int n) => n == 1 ? '1 partido' : '$n partidos';
  @override
  String get enElVestuario => 'En el vestuario';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => 'Mejor Defensor';
  @override
  String get premioRookieDelAno => 'Rookie del Año';
  @override
  String get premioMasMejorado => 'Jugador Más Mejorado';
  @override
  String get premioPrimerQuinteto => 'Primer Quinteto';
  @override
  String get premioSegundoQuinteto => 'Segundo Quinteto';
  @override
  String get risingStars => 'Rising Stars';
  @override
  String premioMvpAllStar(String allStar) => 'MVP del $allStar';
  @override
  String premioMvpRisingStars(String risingStars) => 'MVP del $risingStars';
  @override
  String get tituloPremiosDeLaTemporada => 'Premios de la temporada';
  @override
  String noSePudieronCargarPremios(String error) =>
      'No se han podido cargar los premios.\n$error';
  @override
  String get verCalendarioBtn => 'Ver calendario';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '$pts pts, $ast ast, $reb reb';

  @override
  String temporadaN(int n) => 'Temporada $n';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      'Arranca la temporada $n ($anioInicio-$anioFin)';
  @override
  String get plantillaHaCambiadoAviso =>
      'Tu plantilla ha cambiado: revísala antes del primer partido — se ha dejado una alineación automática hecha.';
  @override
  String get tusEleccionesDelDraft => 'Tus elecciones del draft';
  @override
  String get seRetiranDeTuEquipo => 'Se retiran de tu equipo';
  @override
  String cuelgaLasBotasCon(int edad, int media) =>
      'Cuelga las botas con $edad años y media $media';
  @override
  String get hanDadoUnPasoAdelante => 'Han dado un paso adelante';
  @override
  String get empiezanABajar => 'Empiezan a bajar';
  @override
  String get topDelDraft => 'Top del draft';
  @override
  String get movimientosEnLaLiga => 'Movimientos en la liga';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA recibe a $jugadorB ($posicionB)';
  @override
  String get tambienSeRetiran => 'También se retiran';
  @override
  String yNMas(int n) => 'y $n más';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion · media $media · ';

  @override
  String camisetaDeXRetirada(String nombre) => 'Camiseta de $nombre retirada.';
  @override
  String get tituloSeRetiran => 'Se retiran';
  @override
  String get estaTemporadaNoSeRetiraNadie =>
      'Esta temporada no se retira nadie.';
  @override
  String get restoDeLaLiga => 'Resto de la liga';
  @override
  String get suCamisetaYaRetiradaSola =>
      ' · su camiseta ya se ha retirado sola (leyenda real)';
  @override
  String get camisetaRetiradaSufijo => ' · camiseta retirada';

  @override
  String get tituloResultadoPartido => 'Resultado del partido';
  @override
  String get columnaTotal => 'Total';
  @override
  String get columnaJugador => 'Jugador';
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
  String get prefijoProrroga => 'P';

  @override
  String get ordenPotencial => 'Potencial';
  @override
  String get ordenMediaDesc => 'Media ↓';
  @override
  String get ordenMediaAsc => 'Media ↑';
  @override
  String get tituloDraft => 'Draft';
  @override
  String get eligiendoElRestoDeEquipos => 'Eligiendo el resto de equipos...';
  @override
  String get queElijaLaCpuPorMi => 'Que elija la CPU por mí';
  @override
  String get draftCompletado => 'Draft completado';
  @override
  String eleccionNumero(int n) => 'Elección número $n';
  @override
  String get teTocaElegir => '¡Te toca elegir!';
  @override
  String get ordenarPorLabel => 'Ordenar por: ';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      'Los cuartos de la $nbaCup se siembran en cuanto termina la fase de grupos de toda la liga.';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      'La Final se juega desde el calendario: si eres finalista la tienes marcada como un día más de tu temporada.';
  @override
  String get cuartosDeFinalLabel => 'Cuartos de final';
  @override
  String get semifinalLabel => 'Semifinal';
  @override
  String finalDeLaCopaLabel(String nbaCup) => 'Final de la $nbaCup';
  @override
  String get cuartosRondaLabel => 'Cuartos';
  @override
  String get finalRondaLabel => 'Final';
  @override
  String get pendienteLabel => 'Pendiente';

  @override
  String get tituloResumenDeLaTemporada => 'Resumen de la temporada';
  @override
  String noSePudoCargarResumen(String error) =>
      'No se ha podido cargar el resumen.\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => 'Temporada $etiqueta';
  @override
  String get pestanaBalance => 'Balance';
  @override
  String puestoEnConferencia(String conferencia) => 'Puesto en el $conferencia';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '#$puesto de la liga';
  @override
  String get puntosPorPartidoLabel => 'Puntos por partido';
  @override
  String encajadosLabel(String valor) => 'encajados $valor';
  @override
  String get diferenciaLabel => 'Diferencia';
  @override
  String get porPartidoLabel => 'por partido';
  @override
  String get mejorRachaLabel => 'Mejor racha';
  @override
  String get victoriasSeguidasLabel => 'victorias seguidas';
  @override
  String get peorRachaLabel => 'Peor racha';
  @override
  String get derrotasSeguidasLabel => 'derrotas seguidas';
  @override
  String get mejorVictoriaLabel => 'Mejor victoria';
  @override
  String get peorDerrotaLabel => 'Peor derrota';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos partidos · $pct% de victorias';
  @override
  String get todaviaNoHayClasificacion => 'Todavía no hay clasificación.';
  @override
  String get columnaPJ => 'PJ';
  @override
  String posicionMedia(String posicion, int media) =>
      '$posicion · media $media';

  @override
  String get allStarSubtituloPendiente =>
      'Se juega en el descanso de febrero. Simula hasta el fin de semana de las estrellas para verlo.';
  @override
  String get risingStarsSubtituloPendiente =>
      'Los mejores rookies contra los de segundo año, el mismo fin de semana.';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      'La votación abre cuando ruede el balón. Según vayas jugando jornadas irás viendo quién se está ganando el puesto y por cuántos votos.';
  @override
  String get verEstadisticasBtn => 'Ver estadísticas';
  @override
  String mvpConNombre(String nombre) => 'MVP · $nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) =>
      '$pts pts · $ast ast · $reb reb';
  @override
  String escrutadoPorcentaje(int pct) => 'Escrutado el $pct% de los votos...';
  @override
  String get recuentoCerradoAviso =>
      'Recuento cerrado: estos fueron los elegidos.';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      'Votación abierta, con el $pct% de la temporada jugado. Sigue simulando y los votos se moverán.';
  @override
  String get votacionFinalLabel => 'Votación final';
  @override
  String get votacionDeAficionadosLabel => 'Votación de aficionados';
  @override
  String conferenciaConNombre(String conferenciaLabel) =>
      'Conferencia $conferenciaLabel';
  @override
  String get titularesLabel => 'Titulares';
  @override
  String get suplentesLabel => 'Suplentes';
  @override
  String get seQuedanFueraLabel => 'Se quedan fuera';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion · $valoracion de valoración';

  @override
  String get noLlegoACompletarNingunaTemporada =>
      'No llegó a completar ninguna temporada contigo.';
  @override
  String get tituloTrayectoria => 'Trayectoria';
  @override
  String get tituloPalmares => 'Palmarés';
  @override
  String get noRetirarElDorsal => 'No retirar el dorsal';
  @override
  String get retirarSuCamiseta => 'Retirar su camiseta';
  @override
  String get mvpFinalesCorto => 'MVP de Finales';
  @override
  String get mvpDeLasFinalesLabel => 'MVP de las Finales';
  @override
  String quintetosAllNba(int n) => '$n quintetos ideales';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n $etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => '$n $nbaCup${n == 1 ? '' : 's'}';
  @override
  String get premioCampeonDeLaNba => 'Campeón de la liga';
  @override
  String get premioTercerQuinteto => 'Tercer quinteto';
  @override
  String get premioMaximoAnotador => 'Máximo anotador';
  @override
  String get premioMasMejoradoCorto => 'Más Mejorado';
  @override
  String get sinTitulosNiPremiosCarreraNba =>
      'Sin títulos ni premios en su carrera.';
  @override
  String get sinTitulosNiPremiosIndividuales =>
      'Sin títulos ni premios individuales.';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas temporadas · $posicion · $partidos partidos';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      'Totales: $pts pts · $ast ast · $reb reb';
  @override
  String temporadasPreviasAviso(int n) =>
      '$n de ellas antes de que cogieras el mando: de esas no hay estadísticas, las medias de abajo son las de tu era.';
  @override
  String get antesDeTuPartidaTitulo => 'Antes de tu partida';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '$n ${n == 1 ? 'temporada' : 'temporadas'} ya jugadas cuando cogiste el equipo.';
  @override
  String get produccionDeReferenciaAviso =>
      'Su producción de referencia al empezar la partida. De aquellos años no hay estadísticas partido a partido.';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      'De $nombre no hay estadísticas de carrera: es de una época anterior a la que cubren los datos del juego. Su sitio en la historia está, los números no.';
  @override
  String get suCarreraEnLaNbaReal => 'Su carrera en la realidad';
  @override
  String conEquipoEnLaNbaReal(String equipo) => 'Con $equipo en la realidad';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas temporadas · $partidos partidos';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde a $hasta · $partidos partidos';
  @override
  String rangoPartidos(String rango, int partidos) =>
      '$rango · $partidos partidos';
  @override
  String temporadaMinuscula(int n) => 'temporada $n';

  @override
  String get nadieTePropuestoNadaAhora =>
      'Nadie te ha propuesto nada por ahora';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores =>
      'Un equipo quiere a uno de tus jugadores';
  @override
  String nEquiposHanPreguntado(int n) =>
      '$n equipos han preguntado por jugadores tuyos';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) =>
      'Cuadro y resultados de la $nbaCup';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos =>
      'Se desbloquea al terminar la fase de grupos';
  @override
  String get premiosDeFinDeTemporadaSubtitulo => 'Premios de fin de temporada';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular =>
      'Se desbloquea al terminar la temporada regular';
  @override
  String get bracketDeEliminatorias => 'Bracket de eliminatorias';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame y $camisetas';
  @override
  String get salarialLabel => 'Salarial';

  @override
  String get sigueDondeLoDejaste => 'Sigue donde lo dejaste';
  @override
  String get empiezaTuCarrera => 'Empieza tu carrera';
  @override
  String get enQueRanuraQuieresEmpezar => '¿En qué ranura quieres empezar?';
  @override
  String get eligeLaPartidaQueQuieresCargar =>
      'Elige la partida que quieres cargar';
  @override
  String get nuevaPartidaBtn => 'Nueva partida';
  @override
  String get cargarPartidaBtn => 'Cargar partida';
  @override
  String sobrescribirLaPartidaN(int n) => '¿Sobrescribir la partida $n?';
  @override
  String get sePerderaEnteraAviso =>
      'Esa ranura ya tiene una carrera en marcha y se perderá entera: plantillas, calendario y palmarés. Esto no se puede deshacer.';
  @override
  String get sobrescribirBtn => 'Sobrescribir';
  @override
  String get eligeTuEquipoTitulo => 'Elige tu equipo';
  @override
  String borrarLaPartidaN(int n) => '¿Borrar la partida $n?';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      'Se pierde toda la carrera de $nombre: plantillas, calendario, palmarés, leyendas y camisetas retiradas. Esto no se puede deshacer.';
  @override
  String get borrarBtn => 'Borrar';
  @override
  String get lasTresRanurasOcupadasAviso =>
      'Las tres ranuras están ocupadas: borra una para empezar de nuevo, o continúa una de las que ya tienes.';
  @override
  String get ranuraDeVersionCompleta => 'Ranura de la versión completa';
  @override
  String partidaNumero(int n) => 'PARTIDA $n';
  @override
  String get borrarEstaPartidaTooltip => 'Borrar esta partida';
  @override
  String get ranuraVaciaLabel => 'Ranura vacía';
  @override
  String get empezarBtn => 'Empezar';

  @override
  String get lesionLabel => 'Lesión';
  @override
  String get recibesLabel => 'Recibes';
  @override
  String get entregasLabel => 'Entregas';
  @override
  String get traspasarBtn => 'Traspasar';
  @override
  String get potencialElite => 'Elite';
  @override
  String get potencialMuyAlto => 'Muy alto';
  @override
  String get potencialAlto => 'Alto';
  @override
  String get potencialMedio => 'Medio';
  @override
  String get potencialBajo => 'Bajo';
  @override
  String potencialTooltip(String etiqueta) => 'Potencial: $etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => 'Volver al menú principal';
  @override
  String get volverAInicioTooltip => 'Salir a la pantalla de inicio';

  @override
  String get margenSalarialEvento => 'Margen salarial';

  @override
  String get tuFranquiciaSeccion => 'Tu franquicia';

  @override
  String get proximoPartidoTitulo => 'Próximo partido';

  @override
  String get enCasaLabel => 'En casa';

  @override
  String get fueraLabel => 'Fuera';

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => 'Patrocinadores';
  @override
  String get explicacionPatrocinadores =>
      'Cada patrocinio tiene varias ofertas: cuanto más largo el contrato, menos paga al año. Lo que firmes ocupa esa categoría hasta que caduque.';
  @override
  String get patrocinioEstadioLabel => 'Patrocinador del pabellón';
  @override
  String get patrocinioCamisetaLabel => 'Patrocinador de la camiseta';
  @override
  String get patrocinioBebidaLabel => 'Patrocinador de comida y bebida';
  @override
  String get patrocinioOcioLabel => 'Patrocinador de ocio';
  @override
  String fundadoEnAnio(int anio) => 'Fundado en $anio';
  @override
  String get alAnioSufijo => 'al año';
  @override
  String sinPatrocinioFirmado(int ofertas) =>
      ofertas == 1 ? 'Sin firmar · 1 oferta' : 'Sin firmar · $ofertas ofertas';
  @override
  String margenPatrocinio(String importe) => '+$importe de margen salarial';
  @override
  String get patrocinadoresBloqueados =>
      'Los patrocinadores son de la versión completa. Mira un vídeo y los tienes los cuatro durante esta temporada.';
  @override
  String get verVideoPatrocinadores => 'VER VÍDEO Y DESBLOQUEAR';
  @override
  String get videoSinTerminar =>
      'El vídeo no se vio entero, así que siguen bloqueados. Puedes intentarlo otra vez.';

  @override
  String get modoFranquiciaOpcion => 'Modo Franquicia';
  @override
  String get modoCarreraOpcion => 'Modo Jugador';

  @override
  String get crearJugadorTitulo => 'Crea tu jugador';
  @override
  String get apellidoLabel => 'Apellido';
  @override
  String get dorsalLabel => 'Dorsal';
  @override
  String get posicionLabel => 'Posición';
  @override
  String get nacionalidadLabel => 'Nacionalidad';
  @override
  String get confirmarIdentidadBtn => 'Confirmar identidad';
  @override
  String get cadenciaLabel => '¿Cada cuánto decides?';
  @override
  String get cadenciaDescripcion =>
      'Cada tanto se para la carrera para preguntarte por eventos, '
      'ofertas de equipo, etc. Los años de en medio se resuelven solos.';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => 'Cada año',
        2 => 'Cada 2 años',
        _ => 'Cada 3 años',
      };

  @override
  String get ofertaJuvenilTitulo => 'Oferta de cantera';
  @override
  String get ofertaJuvenilDescripcion =>
      'Organizaciones juveniles de tu país quieren sumarte a su proyecto. Elige dónde empieza tu carrera.';
  @override
  String ficharPorBtn(String organizacion) => 'Fichar por $organizacion';

  @override
  String get avanzarTemporadaBtn => 'Avanzar temporada';
  @override
  String get entrarAlDraftBtn => 'Entrar al draft';

  @override
  String get edadLabel => 'Edad';
  @override
  String get mediaLabel => 'Media';
  @override
  String get potencialLabel => 'Potencial';
  @override
  String get valorLabel => 'Valor';
  @override
  String get vitrinaVaciaLabel => 'Vitrina vacía';
  @override
  String get equipoActualLabel => 'Equipo';
  @override
  String get organizacionActualLabel => 'Organización';

  @override
  String get carreraRetiradaTitulo => 'Carrera terminada';
  @override
  String get entraEnHallDeLaFamaMensaje => '¡Entra en el Salón de la Fama!';
  @override
  String get noEntraEnHallDeLaFamaMensaje => 'No llega al Salón de la Fama.';
  @override
  String seRetiraMensaje(int edad) => 'Se retira a los $edad años.';
  @override
  String cambioDeEquipoMensaje(String equipo) => 'Nuevo equipo: $equipo.';
  @override
  String get decisionDeEquipoTitulo => '¿Qué haces esta temporada?';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => 'Quedarme en $equipo';

  @override
  String get comprarCompletaTitulo => 'Versión completa';
  @override
  String get comprarCompletaExplicacion =>
      'Un pago único desbloquea el juego entero para siempre en esta cuenta: tus tres carreras en paralelo, simular la temporada entera de golpe, los patrocinadores siempre abiertos y ni un anuncio.';
  @override
  String get comprarCompletaColumnaGratis => 'Gratis';
  @override
  String get comprarCompletaColumnaCompleta => 'Completa';
  @override
  String get comprarCompletaFilaRanuras => 'Ranuras de guardado';
  @override
  String get comprarCompletaFilaRanurasGratis => '1';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3';
  @override
  String get comprarCompletaFilaSimular => 'Simular la temporada entera';
  @override
  String get comprarCompletaFilaSimularGratis => 'No';
  @override
  String get comprarCompletaFilaSimularCompleta => 'Sí';
  @override
  String get comprarCompletaFilaPatrocinadores => 'Patrocinadores';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis =>
      'Un vídeo por temporada';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta =>
      'Siempre desbloqueados';
  @override
  String get comprarCompletaFilaAnuncios => 'Anuncios';
  @override
  String get comprarCompletaFilaAnunciosGratis => 'Al pasar de temporada';
  @override
  String get comprarCompletaFilaAnunciosCompleta => 'Ninguno';
  @override
  String get comprarBtn => 'Comprar';
  @override
  String get restaurarCompraBtn => 'Restaurar compra';
  @override
  String get restaurarSinCompraPreviaMensaje =>
      'No se ha encontrado ninguna compra en esta cuenta.';
  @override
  String get avisoVersionCompletaTitulo => 'Esto es de la versión completa';
  @override
  String get verVersionCompletaBtn => 'Ver la versión completa';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      'Esta ranura es de la versión completa: cómprala para llevar tus tres carreras en paralelo.';
  @override
  String get premioMvpFinales => 'MVP de las Finales';
  @override
  String get riesgoSegura => 'Segura';
  @override
  String get riesgoArriesgada => 'Arriesgada';
  @override
  String get riesgoMuyArriesgada => 'Muy arriesgada';
  @override
  String get situacionAspirante => 'Aspira al anillo';
  @override
  String get situacionPlayoffs => 'Equipo de playoffs';
  @override
  String get verLogroJugador => 'Ver logro';
  @override
  String get rolPrevistoJugadorLabel => 'Papel previsto';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => 'Estrella',
    RolPrevistoJugador.titular => 'Titular',
    RolPrevistoJugador.rotacion => 'Rotación',
    RolPrevistoJugador.suplente => 'Suplente',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '$minutos min/partido previstos';
  @override
  String get situacionReconstruccion => 'En reconstrucción';
  @override
  String get convocatoriaTitulo => 'Te llama la selección';
  @override
  String get irConLaSeleccionBtn => 'Ir con la selección';
  @override
  String get primasSeleccionJugador => 'Primas de selección';
  @override
  String get primaCobradaSeleccionJugador => 'Prima cobrada';
  @override
  String get descansarVeranoBtn => 'Renunciar y descansar';
  @override
  String get retirarmeBtn => 'Retirarme';
  @override
  String get retirarmeConfirmacion => '¿Cuelgas las botas? No hay vuelta atrás.';
  @override
  String get seguirJugandoBtn => 'Seguir jugando';
  @override
  String get gananciasLabel => 'Ganado';
  @override
  String get mejorMediaLabel => 'Mejor media';
  @override
  String get puestoDraftLabel => 'Draft';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      'Te ha elegido $equipo en el puesto $puesto del draft.';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias-$derrotas · $puestoº de la conferencia';
  @override
  String campeonDeLaLiga(String equipo) =>
      'Campeón: $equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '$puntos puntos por partido en playoffs';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      'Tu país cuenta contigo para el $torneo de $anio. Si vas, llegarás más cargado a la temporada; si descansas, más fresco.';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas temporadas · $partidos partidos';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? 'Máximo anotador de la historia' : '$n.º máximo anotador de la historia';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? 'Máximo asistente de la historia' : '$n.º máximo asistente de la historia';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? 'Máximo reboteador de la historia' : '$n.º máximo reboteador de la historia';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          'Fuera de los playoffs',
        1 =>
          'Eliminados en primera ronda',
        2 =>
          'Eliminados en semifinales de conferencia',
        3 =>
          'Eliminados en la final de conferencia',
        4 =>
          'Finales perdidas',
        _ =>
          '¡Campeones de la liga!',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          'Lesión leve: $partidos partidos fuera',
        GravedadLesion.media =>
          'Lesión seria: $partidos partidos fuera',
        GravedadLesion.grave =>
          'Lesión grave: $partidos partidos fuera. Dejará huella',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          'Una lesión leve te ha tenido parado unos días',
        GravedadLesion.media =>
          'Una lesión seria te ha costado meses',
        GravedadLesion.grave =>
          'Una lesión grave te ha dejado casi todo el año fuera',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          'Mundial',
        TorneoSeleccion.juegos =>
          'torneo olímpico',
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
          'Oro',
        PuestoSeleccion.plata =>
          'Plata',
        PuestoSeleccion.bronce =>
          'Bronce',
        PuestoSeleccion.cuarto =>
          'Cuarto puesto',
        PuestoSeleccion.cuartos =>
          'Eliminados en cuartos',
        PuestoSeleccion.grupos =>
          'Eliminados en la fase de grupos',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          'Leyenda de la liga',
        VeredictoDeCarrera.estrella =>
          'Estrella de la liga',
        VeredictoDeCarrera.titular =>
          'Titular de garantías',
        VeredictoDeCarrera.rotacion =>
          'Jugador de rotación',
        VeredictoDeCarrera.fondoDeArmario =>
          'La promesa que no cuajó',
      };

  @override
  String get estiloDeJuego => 'Estilo de juego';
  @override
  String get estiloAutomatico => 'Automático';
  @override
  String get estiloAutomaticoDetalle => 'Se juega a lo que mejor le va a tu alineación en cada partido.';
  @override
  String get mentalidad => 'Mentalidad';
  @override
  String get ritmo => 'Ritmo';
  @override
  String get encajaBien => 'Le va bien a tu equipo';
  @override
  String get encajaNormal => 'Ni ayuda ni estorba';
  @override
  String get encajaMal => 'No le pega a tu equipo';
  @override
  String get tutorial => 'Tutorial';
  @override
  String get tutorialPregunta => '¿Quieres el tutorial?';
  @override
  String get tutorialPreguntaDetalle => 'Juegas una temporada de verdad y te voy explicando cada pantalla la primera vez que entras.';
  @override
  String get tutorialSi => 'Sí, con tutorial';
  @override
  String get tutorialNo => 'No hace falta';
  @override
  String get tutorialDejar => 'Dejar el tutorial';
  @override
  String get tutorialSiguiente => 'Tutorial · sigue por aquí';
  @override
  String get tuTemporada => 'Tu temporada';
  @override
  String get resumenFinalGestion => "Resumen final";
  @override
  String retiroPorLimite(int temporadas) => "Has alcanzado el límite de $temporadas temporadas. Ha llegado el momento de retirarte y celebrar tu legado.";
  @override
  String get legadoRegistroAviso => "El legado contabiliza los partidos registrados, sin estimar estadísticas anteriores a esta función.";
  @override
  String legadoTemporadas(int n) => "Temporadas: $n";
  @override
  String legadoPlantilla(int n) => "Jugadores en tu franquicia: $n";
  @override
  String legadoTrofeos(int liga, int copa) => "Títulos: $liga · Copas: $copa";

  @override
  String get compartir => 'Compartir';
  @override
  String get noSePudoCompartir => 'No se ha podido compartir la imagen.';
  @override
  String get maximoAnotadorLabel => 'Máximo anotador';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Defensiva',
        Mentalidad.equilibrada => 'Equilibrada',
        Mentalidad.ofensiva => 'Ofensiva',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Encajas menos puntos, pero también metes menos. Para equipos que defienden mejor de lo que atacan.',
        Mentalidad.equilibrada => 'Ni encerrados atrás ni a pecho descubierto.',
        Mentalidad.ofensiva => 'Metes más puntos, pero también encajas más. Para equipos que atacan mejor de lo que defienden.',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Equilibrado',
        EstiloDeAtaque.triples => 'Triples',
        EstiloDeAtaque.interior => 'Juego interior',
        EstiloDeAtaque.estrella => 'Para la estrella',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'El balón se reparte sin buscar a nadie en especial.',
        EstiloDeAtaque.triples => 'Mandan los tiradores. Hace falta tiro exterior en toda la rotación.',
        EstiloDeAtaque.interior => 'El balón va a los ala-pívots y pívots. Hacen falta grandes que anoten.',
        EstiloDeAtaque.estrella => 'Todo pasa por tu estrella de ataque. Funciona si es mucho mejor que el resto.',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Equilibrada',
        EstiloDeDefensa.perimetro => 'Perímetro',
        EstiloDeDefensa.interior => 'Interior',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Se defiende igual fuera que dentro.',
        EstiloDeDefensa.perimetro => 'Se aprieta a los tiradores. Hacen falta buenos defensores exteriores.',
        EstiloDeDefensa.interior => 'Se cierra la zona. Hacen falta grandes que defiendan.',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Lento',
        Ritmo.normal => 'Normal',
        Ritmo.rapido => 'Rápido',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Menos posesiones y piernas más frescas. Les va bien a los veteranos.',
        Ritmo.normal => 'El ritmo de siempre.',
        Ritmo.rapido => 'Más posesiones y más puntos para todos, pero los titulares se cansan antes. Para equipos jóvenes.',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => 'Sin terminar',
        ResultadoEnPlayoffs.fuera => 'Fuera de los playoffs',
        ResultadoEnPlayoffs.playIn => 'Eliminación en el play-in',
        ResultadoEnPlayoffs.primeraRonda => 'Primera ronda',
        ResultadoEnPlayoffs.semifinales => 'Semifinales de conferencia',
        ResultadoEnPlayoffs.finalConferencia => 'Final de conferencia',
        ResultadoEnPlayoffs.finalista => 'Subcampeonato',
        ResultadoEnPlayoffs.campeon => 'Campeones',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      'Resultado: $victorias-$derrotas con $equipo en $temporada. ¿Lo mejoras?';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: 'Elige tu equipo',
            texto: 'La media te dice lo fuerte que es cada uno. Con uno bueno pelearás por el anillo ya; con uno flojo tendrás que construirlo poco a poco. Aquí eres el presidente: nadie te puede echar.'
          ),
        PasoTutorial.alineacion => (
            titulo: 'Tu alineación',
            texto: 'Cada puesto tiene un titular y un suplente. Pulsa ALINEAR AUTOMÁTICAMENTE para empezar rápido y cambia lo que quieras. A partir de 34 minutos los jugadores se cansan. Abajo eliges a tus estrellas y al sexto hombre.'
          ),
        PasoTutorial.estilo => (
            titulo: 'Cómo juega tu equipo',
            texto: 'No hay un estilo mejor que otro: depende de tus jugadores. La marca de cada opción te dice si le va bien a tu plantilla. Si no quieres complicarte, déjalo en Automático.'
          ),
        PasoTutorial.patrocinadores => (
            titulo: 'Patrocinadores',
            texto: 'Cada verano eliges quién pone dinero. Lo que te den se suma a lo que puedes gastar en sueldos.'
          ),
        PasoTutorial.menu => (
            titulo: 'Tu despacho',
            texto: 'Desde aquí llevas todo el equipo. Arriba ves cómo vas y cuánto pagas en sueldos. Te iré marcando por dónde seguir, pero puedes entrar donde quieras: cada pantalla se explica sola la primera vez.'
          ),
        PasoTutorial.entrenador => (
            titulo: 'El entrenador',
            texto: 'Suma puntos en ataque, en defensa o ayuda a que los jóvenes crezcan. Puedes cambiarlo, pero su sueldo sale del mismo dinero que el de los jugadores.'
          ),
        PasoTutorial.clasificacion => (
            titulo: 'La clasificación',
            texto: 'Los seis primeros de cada conferencia van directos a los playoffs. Del séptimo al décimo se juegan las dos últimas plazas en el play-in.'
          ),
        PasoTutorial.traspasos => (
            titulo: 'Los traspasos',
            texto: 'Elige un equipo, qué das y qué pides. Los sueldos tienen que cuadrar y cada equipo quiere cosas distintas: unos buscan jóvenes y elecciones del draft, otros ganar ya. En febrero se cierra el mercado.'
          ),
        PasoTutorial.ofertas => (
            titulo: 'Ofertas recibidas',
            texto: 'Cuando otro equipo quiera a uno de tus jugadores lo verás aquí. Puedes aceptar, rechazar o pedir otra cosa a cambio.'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: 'La agencia libre',
            texto: 'Aquí están los jugadores sin equipo. Sirve para tapar un hueco o una lesión larga, siempre que te quede sitio y dinero para sueldos.'
          ),
        PasoTutorial.calendario => (
            titulo: 'El calendario',
            texto: 'Aquí se juega. Puedes ir partido a partido o avanzar varios de golpe. Si hay algo importante, como una lesión o una oferta, te aviso y decides.'
          ),
        PasoTutorial.nbaCup => (
            titulo: 'La copa',
            texto: 'Unos cuantos partidos del principio de temporada cuentan también para la copa. Los mejores pasan a las eliminatorias y se llevan un título aparte.'
          ),
        PasoTutorial.allStar => (
            titulo: 'El All-Star',
            texto: 'En febrero juegan los mejores de cada conferencia. Aquí ves cómo va la votación y, después, cómo quedó el partido.'
          ),
        PasoTutorial.resumen => (
            titulo: 'El resumen',
            texto: 'Tus números del año: rachas, mejor y peor partido y las estadísticas de cada jugador. Mira quién rinde antes de renovar o traspasar.'
          ),
        PasoTutorial.premios => (
            titulo: 'Los premios',
            texto: 'El MVP y los demás premios de la temporada regular. Tener premiados da prestigio, pero lo que cuenta empieza ahora: los playoffs.'
          ),
        PasoTutorial.playoffs => (
            titulo: 'Los playoffs',
            texto: 'Eliminatorias al mejor de siete: gana quien llegue antes a cuatro. Puedes ir partido a partido. Antes de empezar, repasa la alineación por si hay lesionados.'
          ),
        PasoTutorial.legado => (
            titulo: 'El legado',
            texto: 'La historia de tu club: leyendas, camisetas retiradas y récords. Lo que ganes se queda aquí para siempre.'
          ),
        PasoTutorial.tarjeta => (
            titulo: 'Fin de la temporada',
            texto: 'Este es tu año en una imagen, lista para mandársela a quien quieras. Después llega el verano: renovaciones, draft y fichajes.'
          ),
        PasoTutorial.renovaciones => (
            titulo: 'Las renovaciones',
            texto: 'A estos jugadores se les acaba el contrato. Si no renuevas a alguien, se va gratis. No hace falta quedarse con todos: guarda dinero para quien de verdad importa.'
          ),
        PasoTutorial.draft => (
            titulo: 'El draft',
            texto: 'Los mejores jóvenes, por turnos: los peores equipos eligen antes. Fíjate en el potencial además de en la media, porque tardan unos años en llegar arriba.'
          ),
        PasoTutorial.pretemporada => (
            titulo: 'Ya sabes jugar',
            texto: 'Así queda tu equipo para el año nuevo. Hasta aquí el tutorial: a partir de ahora es todo tuyo. ¡Suerte!'
          ),
      };

  @override
  String get logros => 'Logros';

  @override
  String get logrosModoJugador => 'Logros de jugador';
  @override
  String get elegirModoPartida => 'Elige el modo de juego';
  @override
  String get logrosYLegadoJugador => 'Logros y legado';
  @override
  String get logrosGestion => 'Logros de gestión';
  @override
  String get salonFamaDetalleJugador => 'La entrada de un jugador se gana por sus méritos deportivos. Para exponer a tus miembros, debes inaugurar esta sala con el patrimonio de tus carreras.';

  @override
  String get compararLeyendasJugador => 'Comparar leyendas';

  @override
  String get partidosGaleriaJugador => 'Partidos jugados';

  @override
  String get patrimonioNetoJugador => 'Patrimonio neto';

  @override
  String get asistenciasPorPartidoJugador => 'Asistencias por partido';

  @override
  String get rebotesPorPartidoJugador => 'Rebotes por partido';

  @override
  String get equipoPersonalJugador => 'Equipo personal';

  @override
  String get equipoPersonalDetalleJugador => 'Un especialista para la próxima temporada. Sin renovación automática; puedes cancelar antes de avanzar.';

  @override
  String get saldoCarreraJugador => 'Saldo de la carrera';

  @override
  String get gastosPersonalJugador => 'Gastado en especialistas';

  @override
  String get reservaPersonalJugador => 'Reserva pendiente';

  @override
  String get saldoLegadoJugador => 'Patrimonio que pasa al legado';

  @override
  String get contratarJugador => 'Contratar';

  @override
  String get cancelarReservaJugador => 'Cancelar reserva';

  @override
  String get reservadoJugador => 'Reservado';

  @override
  String get ingresosBrutosJugador => 'Ingresos totales';

  @override
  String get fisioterapiaJugador => 'Fisioterapia';

  @override
  String get fisioterapiaDetalleJugador => 'Reduce un 15% el riesgo base de lesión de esa temporada. No elimina las lesiones.';

  @override
  String get preparacionJugador => 'Preparación técnica y física';

  @override
  String get preparacionDetalleJugador => 'Añade 1 punto al efecto de desarrollo anual, sin subir el potencial oculto.';

  @override
  String get representacionJugador => 'Representación';

  @override
  String get representacionDetalleJugador => 'Mejora un 5% el valor de mercado para contratos nuevos, respetando los límites salariales.';

  @override
  String get hazanasJugador => 'Hazañas';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: 'Robo del draft', detalle: 'Llega al Hall of Fame tras ser elegido en segunda ronda.'),
    HazanaJugador.lealtad => (titulo: 'Una sola camiseta', detalle: 'Retírate tras 10 o más temporadas con un único equipo.'),
    HazanaJugador.regreso => (titulo: 'De vuelta a casa', detalle: 'Regresa al equipo de tu primera temporada tras jugar en otro.'),
    HazanaJugador.novatoCampeon => (titulo: 'Novato de oro', detalle: 'Gana el campeonato en tu primera temporada.'),
    HazanaJugador.dinastia => (titulo: 'Dinastía', detalle: 'Gana tres campeonatos consecutivos con el mismo equipo.'),
    HazanaJugador.tripleCorona => (titulo: 'Triple corona', detalle: 'Gana campeonato, MVP y MVP de las Finales en la misma temporada.'),
    HazanaJugador.doblete => (titulo: 'Doblete', detalle: 'Gana la copa y el campeonato en la misma temporada.'),
    HazanaJugador.renacer => (titulo: 'Renacer', detalle: 'Gana un campeonato o MVP después de una temporada con una lesión grave.'),
    HazanaJugador.oro => (titulo: 'Oro nacional', detalle: 'Consigue una medalla de oro con tu selección.'),
    HazanaJugador.longevidad => (titulo: 'Incombustible', detalle: 'Retírate con 40 años o más tras jugar en la liga.'),
    HazanaJugador.tripleDoble => (titulo: 'Triple doble', detalle: 'Promedia 10 puntos, 10 asistencias y 10 rebotes en una temporada de al menos 50 partidos.'),
    HazanaJugador.tresCoronas => (titulo: 'Tres coronas', detalle: 'Gana campeonatos con tres equipos diferentes.'),
  };

  @override
  String get museoJugador => 'Museo';

  @override
  String get museoSaldoJugador => 'Saldo disponible';

  @override
  String get museoSalasJugador => 'Salas abiertas';

  @override
  String get museoNivelJugador => 'Nivel';

  @override
  String get museoAbrirJugador => 'Inaugurar';

  @override
  String get museoAmpliarJugador => 'Ampliar';

  @override
  String get museoCompletoJugador => 'Nivel máximo';

  @override
  String get museoSinPiezasJugador => 'Aún no hay piezas para exponer.';

  @override
  String get museoFondosJugador => 'Saldo insuficiente';

  @override
  String get museoPiezasJugador => 'Piezas expuestas';
  @override
  String get museoVitrinaBasicaJugador => 'Vitrina de bronce';
  @override
  String get museoVitrinaIluminadaJugador => 'Exposición iluminada';
  @override
  String get museoVitrinaMonumentalJugador => 'Exposición monumental';

  @override
  String get museoCampeonesJugador => 'Sala de campeones';

  @override
  String get museoPremiosJugador => 'Premios individuales';

  @override
  String get museoFamaJugador => 'Salón de la Fama';

  @override
  String get museoRecordsJugador => 'Sala de récords';

  @override
  String get museoCamisetasJugador => 'Camisetas legendarias';

  @override
  String get museoInternacionalJugador => 'Sala internacional';

  @override
  String get museoTemporadasJugador => 'Grandes temporadas';

  @override
  String get museoInmortalidadJugador => 'Salón de la inmortalidad';

  @override
  String get museoRequisitoEstatuaJugador => 'Hall of Fame y 5 anillos, 3 MVP o 30.000 puntos.';

  @override
  String get museoCopaJugador => 'Copa';

  @override
  String get logrosGlobalesJugador => 'Globales';

  @override
  String get logrosPorCarreraJugador => 'Por carrera';

  @override
  String get galeriaLeyendasJugador => 'Galería de leyendas';
  @override
  String get galeriaBasicaJugador => 'Galería básica';
  @override
  String get galeriaCompletaJugador => 'Galería completa';
  @override
  String get galeriaCompletaDetalleJugador => 'Desbloquea fichas detalladas, estadísticas, clasificaciones y comparaciones de todas tus leyendas. Compra permanente con el patrimonio de tus carreras.';

  @override
  String get carrerasCompletadasJugador => 'Carreras completadas';

  @override
  String get nacionalidadesCompletadasJugador => 'Nacionalidades completadas';

  @override
  String get temporadasCompletadasJugador => 'Temporadas completadas';

  @override
  String get sinCarrerasJugador => 'Todavía no hay carreras de jugador.';

  @override
  String get sinLeyendasJugador => 'Retira a un jugador para inaugurar la galería.';

  @override
  String get campeonatosJugador => 'Campeonatos';

  @override
  String get elegirCarreraJugador => 'Elegir carrera';
  @override
  String get logrosDetalle => 'Medallas por lo que consigas en cualquier partida';
  @override
  String logroConseguido(int n) =>
      n == 1 ? '¡Logro conseguido!' : '¡Logros conseguidos!';
  @override
  String nDeTotal(int llevas, int total) => '$llevas de $total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => 'Bronce',
        Medalla.plata => 'Plata',
        Medalla.oro => 'Oro',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: 'Especialista en copas',
            texto: 'Gana la Copa'
          ),
        Logro.primerAnillo => (
            titulo: 'Primer anillo',
            texto: 'Gana el anillo'
          ),
        Logro.bicampeon => (
            titulo: 'Bicampeonato',
            texto: 'Gana dos anillos seguidos'
          ),
        Logro.doblete => (
            titulo: 'Doblete',
            texto: 'Gana el anillo y la Copa el mismo año'
          ),
        Logro.dinastia => (
            titulo: 'Dinastía',
            texto: 'Gana tres anillos seguidos'
          ),
        Logro.leyenda => (
            titulo: 'Leyenda',
            texto: 'Gana diez anillos en la misma partida'
          ),
        Logro.apisonadora => (
            titulo: 'Apisonadora',
            texto: 'Gana 65 partidos de temporada regular'
          ),
        Logro.imparable => (
            titulo: 'Imparable',
            texto: 'Gana 15 partidos seguidos'
          ),
        Logro.paliza => (
            titulo: 'Paliza',
            texto: 'Gana un partido por 40 puntos o más'
          ),
        Logro.historico => (
            titulo: 'Histórico',
            texto: 'Gana 74 partidos: nadie lo ha hecho en la realidad'
          ),
        Logro.escoba => (
            titulo: 'Escoba',
            texto: 'Gana las Finales por 4-0'
          ),
        Logro.alLimite => (
            titulo: 'Al límite',
            texto: 'Gana las Finales en el séptimo partido'
          ),
        Logro.remontada => (
            titulo: 'Remontada',
            texto: 'Gana una serie que perdías 3-1, como Cleveland en 2016'
          ),
        Logro.milagro => (
            titulo: 'Milagro',
            texto: 'Gana una serie que perdías 3-0: nadie lo ha hecho en la realidad'
          ),
        Logro.desdeElBarro => (
            titulo: 'Desde el barro',
            texto: 'Gana el anillo entrando por el play-in'
          ),
        Logro.numeroUno => (
            titulo: 'Número 1',
            texto: 'Elige el número 1 del draft'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'Fábrica de MVP',
            texto: 'Ten al MVP de la temporada en tu equipo'
          ),
        Logro.alTecho => (
            titulo: 'Al techo',
            texto: 'Retira la camiseta de alguien de tu equipo'
          ),
        Logro.hechoEnCasa => (
            titulo: 'Hecho en casa',
            texto: 'Gana el anillo con una estrella que elegiste en el draft'
          ),
        Logro.roboDelDraft => (
            titulo: 'Robo del draft',
            texto: 'Una elección tuya de segunda ronda llega a 85 de media'
          ),
        Logro.llenoDePremios => (
            titulo: 'Lleno de premios',
            texto: 'Gana tres premios individuales el mismo año'
          ),
        Logro.ojoDeLeyenda => (
            titulo: 'Ojo de leyenda',
            texto: 'Alguien que elegiste en el draft entra en el Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: 'Del fondo a la cima',
            texto: 'Gana el anillo como mucho tres años después de acabar entre los cinco peores'
          ),
        Logro.todaUnaVida => (
            titulo: 'Toda una vida',
            texto: 'Completa 20 temporadas con el mismo equipo'
          ),
        Logro.sinTraspasos => (
            titulo: 'Sin traspasos',
            texto: 'Gana el anillo sin haber hecho ni un traspaso en la partida'
          ),
        Logro.ultimaBala => (
            titulo: 'Última bala',
            texto: 'Gana el anillo con cinco titulares de más de 32 años'
          ),
        Logro.sinEstrellas => (
            titulo: 'Sin estrellas',
            texto: 'Gana el anillo sin nadie por encima de 88 de media'
          ),
        Logro.guarderia => (
            titulo: 'Guardería',
            texto: 'Gana el anillo sin nadie de más de 25 años en tu rotación'
          ),
        Logro.ahorrador => (
            titulo: 'Ahorrador',
            texto: 'Gana el anillo sin pasarte del tope salarial'
          ),
        Logro.soloCantera => (
            titulo: 'Solo cantera',
            texto: 'Gana el anillo con cinco titulares que elegiste en el draft'
          ),
        Logro.maestroTactico => (
            titulo: 'Maestro táctico',
            texto: 'Gana un anillo con cada estilo de ataque'
          ),
        Logro.reyDelEste => (
            titulo: 'Dominio del Este',
            texto: 'Gana el anillo con los 15 equipos del Este'
          ),
        Logro.reyDelOeste => (
            titulo: 'Dominio del Oeste',
            texto: 'Gana el anillo con los 15 equipos del Oeste'
          ),
        Logro.losTreinta => (
            titulo: 'Los 30',
            texto: 'Gana el anillo y la Copa con los 30 equipos'
          ),
      };

  @override
  String eligesA(String nombre) => '¿Eliges a $nombre?';
  @override
  String get elegirBtn => 'Elegir';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo elige a $nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: '¡Seguís vivos!',
            texto: 'Falta un partido más para entrar en los playoffs.'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: 'Queda una bala',
            texto: 'Habéis perdido, pero hay otro partido por el último puesto. Si lo ganáis, estáis dentro.'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: '¡A los playoffs!',
            texto: 'El play-in está superado. Ahora, al mejor de siete.'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: '¡A semifinales!',
            texto: 'Primera ronda superada. Quedan ocho equipos.'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: '¡A la final de conferencia!',
            texto: 'Ya solo quedan cuatro equipos.'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: '¡A las Finales!',
            texto: 'El título de conferencia es vuestro. Queda el último paso: el anillo.'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: 'Fuera por un partido',
            texto: 'El play-in no perdona: la temporada se acaba aquí.'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: 'Se acabó en primera ronda',
            texto: 'Entrar en los playoffs ya era algo. El año que viene, más.'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: 'Fin del camino en semifinales',
            texto: 'Estabais entre los ocho mejores. Falta un paso más.'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: 'A un paso de las Finales',
            texto: 'La final de conferencia se escapa. Pocas derrotas duelen tanto.'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: 'Tan cerca del anillo',
            texto: 'Finales perdidas. Este equipo ha estado a nada de ganarlo todo.'
          ),
      };

  @override
  String get porQueHasGanado =>
      'Por qué has ganado';
  @override
  String get porQueHasPerdido =>
      'Por qué has perdido';
  @override
  String get queHaPesado =>
      'Qué ha pesado en estos partidos';
  @override
  String get puntosDeCadaCosa =>
      'Puntos que te ha dado o quitado cada cosa';
  @override
  String get puntosPorPartido =>
      'De media por partido, puntos que te da o te quita cada cosa';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => 'Nivel de la plantilla',
        FactorDePartido.bajas => 'Bajas por lesión',
        FactorDePartido.puestos => 'Jugadores fuera de su puesto',
        FactorDePartido.cansancio => 'Cansancio',
        FactorDePartido.entrenador => 'Entrenador',
        FactorDePartido.estilo => 'Estilo de juego',
        FactorDePartido.campo => 'Factor cancha',
        FactorDePartido.aciertoPropio => 'Tu acierto',
        FactorDePartido.aciertoRival => 'El acierto del rival',
        FactorDePartido.prorroga => 'Prórroga',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          'El rival tiene mejor plantilla. Se arregla con el tiempo: traspasos, draft y agentes libres.',
        FactorDePartido.bajas =>
          'Echas de menos a los lesionados. Un banquillo más largo te cubriría.',
        FactorDePartido.puestos =>
          'Tienes gente jugando donde no rinde. Revisa los puestos en la alineación.',
        FactorDePartido.cansancio =>
          'Los tuyos llegan más cansados que el rival. Reparte minutos: a partir de 34 se empieza a notar.',
        FactorDePartido.entrenador =>
          'El entrenador rival saca más de los suyos. Uno mejor te daría puntos cada noche.',
        FactorDePartido.estilo =>
          'Tu estilo no encaja con tus jugadores. En automático se elige el que mejor les va.',
        _ => '',
      };
}
