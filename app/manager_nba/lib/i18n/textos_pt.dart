part of 'textos.dart';

/// Português do Brasil, que é onde se joga basquete de verdade em
/// português. Por isso "basquete" e não "basquetebol", "técnico" e não
/// "treinador", e "elenco" e não "plantel".
class TextosPt extends Textos {
  const TextosPt();

  @override
  TextosDeEventos get eventos => const EventosPt();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorPt;

  @override
  String get aceptar => 'Aceitar';
  @override
  String get cancelar => 'Cancelar';
  @override
  String get cerrar => 'Fechar';
  @override
  String get guardar => 'Salvar';
  @override
  String get continuar => 'Continuar';
  @override
  String get si => 'Sim';
  @override
  String get no => 'Não';
  @override
  String get cargando => 'Carregando…';

  @override
  String get nuevaPartida => 'Novo jogo';
  @override
  String get ajustes => 'Configurações';
  @override
  String get volverASurtres => 'Voltar à Surtres Studios';
  @override
  String get elegirEquipo => 'Escolha seu time';
  @override
  String get sobrescribir => 'Sobrescrever';
  @override
  String get ranuraOcupada => 'Este espaço já tem um jogo salvo';
  @override
  String get avisoSobrescribir =>
      'Se continuar, o jogo salvo aqui será apagado.';

  @override
  String get modoOscuro => 'Modo escuro';
  @override
  String get modoOscuroDetalle => 'Cinzas e pretos em vez de brancos claros';
  @override
  String get idioma => 'Idioma';
  @override
  String get idiomaDetalle => 'O idioma de todo o jogo';

  @override
  String get calendario => 'Calendário';
  @override
  String get calendarioDetalle => 'Veja sua temporada e simule jogos';
  @override
  String get tuEquipo => 'Seu time';
  @override
  String get tuEquipoDetalle => 'Elenco e escalação';
  @override
  String get entrenador => 'Técnico';
  @override
  String get banquilloVacante => 'Seu banco está vago';
  @override
  String get clasificacion => 'Classificação';
  @override
  String get clasificacionDetalle => 'Times e líderes de estatísticas';
  @override
  String get mercado => 'Mercado';
  @override
  String get traspasos => 'Trocas';
  @override
  String get traspasosDetalle => 'Negocie trocas com o resto da liga';
  @override
  String get ofertasRecibidas => 'Propostas recebidas';
  @override
  String get agenciaLibre => 'Agência livre';
  @override
  String get agenciaLibreDetalle => 'Jogadores sem time e espaço salarial';
  @override
  String get competicion => 'Competição';
  @override
  String get nbaCup => 'Copa';
  @override
  String get allStar => 'All-Star';
  @override
  String get allStarDetalle => 'Votação, Jogo das Estrelas e MVP';
  @override
  String get resumenTemporada => 'Resumo da temporada';
  @override
  String get resumenTemporadaDetalle => 'Campanha, todos os jogos e médias';
  @override
  String get playoffs => 'Playoffs';
  @override
  String get premios => 'Prêmios';
  @override
  String get legado => 'Legado';

  @override
  String get record => 'Campanha';
  @override
  String get masaSalarial => 'Folha salarial';
  @override
  String get temporada => 'Temporada';

  @override
  String get sinEntrenador => 'Sem técnico';
  @override
  String get sinEntrenadorDetalle =>
      'Seu time está jogando sem técnico. Contrate alguém da lista abaixo.';
  @override
  String get despedir => 'Demitir';
  @override
  String get contratar => 'Contratar';
  @override
  String get negociar => 'Negociar';
  @override
  String get ofrecer => 'Propor';
  @override
  String get sueldo => 'Salário';
  @override
  String get duracion => 'Duração';
  @override
  String get ataque => 'Ataque';
  @override
  String get defensa => 'Defesa';
  @override
  String get desarrollo => 'Desenvolvimento';
  @override
  String get habilidadesDelEntrenador => 'Habilidades do treinador';
  @override
  String get modoEntrenadorOpcion => 'Modo Treinador';
  @override
  String get nombreEntrenadorUsuario => 'Nome do treinador';
  @override
  String get puntosEntrenadorDisponibles => 'Pontos disponíveis';
  @override
  String get puntosEntrenadorLibres => 'Pontos livres';
  @override
  String get grupoGestion => 'Gestão';
  @override
  String get grupoDesarrollo => 'Desenvolvimento';
  @override
  String get grupoAtaque => 'Ataque';
  @override
  String get grupoTactica => 'Tática';
  @override
  String get inicioEntrenadorLibre => 'Carreira livre';
  @override
  String get inicioEntrenadorLibreDetalle => 'Escolhe qualquer equipa.';
  @override
  String get inicioEntrenadorRealista => 'Realista';
  @override
  String get inicioEntrenadorRealistaDetalle => 'Começa numa das quatro equipas mais fracas.';
  @override
  String get inicioEntrenadorRetos => 'Desafios';
  @override
  String get inicioEntrenadorRetosDetalle => 'Reconstrói uma das três equipas com um objetivo e um prazo.';
  @override
  String get inicioEntrenadorEmergencia => 'Emergência';
  @override
  String get inicioEntrenadorEmergenciaDetalle => 'Espera que uma franquia precise de treinador durante a época.';
  @override
  String get objetivoVictoriasEntrenador => 'Meta de vitórias';
  @override
  String get plazoEntrenador => 'Épocas';
  @override
  String get busquedaEntrenador => 'À procura de emprego';
  @override
  String get avanzarSemanaEntrenador => 'Avançar uma semana';
  @override
  String get sinVacantesEntrenador => 'Ainda não há vagas';
  @override
  String get perfilEntrenadorUsuario => 'O meu perfil';
  @override
  String get ofertasVeranoEntrenador => 'Ofertas de verão';
  @override
  String get continuidadEntrenador => 'Continuar na equipa';
  @override
  String get buscarOtroBanquillo => 'Procurar outro clube';
  @override
  String get prestigioEntrenador => 'Prestígio';
  @override
  String get confianzaDirectivaEntrenador => 'Confiança da direção';
  @override
  String get avisoUltimatumTecnico => "A direção exige melhores resultados. Tens tempo para reagir.";
  @override
  String get avisoDespidoTecnico => "A direção terminou o teu contrato. Podes procurar outro clube.";
  @override
  String get bandejaTecnico => "Caixa de entrada";
  @override
  String get vestuarioTecnico => "Balneário";
  @override
  String get satisfaccionTecnico => "Satisfação";
  @override
  String get relacionTecnico => "Relação contigo";
  @override
  String get mensajesVaciosTecnico => "Sem mensagens.";
  @override
  String get marcarLeidoTecnico => "Marcar como lida";
  @override
  String get respuestaGuardadaTecnico => "Resposta guardada";
  @override
  String get mensajeArchivoTecnico => "Mensagem arquivada";
  @override
  String get mensajeNuevoTecnico => "Nova mensagem";
  @override
  String get bienvenidaTecnico => "A direção dá-te as boas-vindas.";
  @override
  String get cierreTraspasosTecnico => "O prazo de trocas aproxima-se. Devemos procurar reforços?";
  @override
  String get cierreAgenciaTecnico => "O mercado de agentes livres aproxima-se do fecho. Devemos procurar reforços?";
  @override
  String get pedirRefuerzoTecnico => "Pedir reforços";
  @override
  String get mantenerPlantillaTecnico => "Manter o plantel";
  @override
  String get quejaMinutosTecnico => "Considera insuficiente o seu papel na rotação.";
  @override
  String get peleaTecnico => "A tensão pelos papéis e resultados provocou uma discussão no balneário.";
  @override
  String get criticaTecnico => "Questiona a abordagem após os maus resultados.";
  @override
  String get prensaTecnico => "A imprensa pergunta pela boa série do clube.";
  @override
  String get revisarMinutosTecnico => "Ouvir e rever minutos (+ relação)";
  @override
  String get mantenerRolTecnico => "Manter o papel (relação pode piorar)";
  @override
  String get mediarTecnico => "Mediar entre ambos (+ relação)";
  @override
  String get apoyarPrimeroTecnico => "Apoiar o primeiro (o outro pode ficar descontente)";
  @override
  String get escucharCriticaTecnico => "Ouvir e considerar ajustes (+ relação)";
  @override
  String get defenderSistemaTecnico => "Defender o sistema (risco de descontentamento)";
  @override
  String get repartirMeritoTecnico => "Dar mérito à equipa (+ confiança)";
  @override
  String get asumirMeritoTecnico => "Destacar o teu trabalho (risco de confiança)";
  @override
  String get abrirBandejaTecnico => "Abrir caixa de entrada";
  @override
  String get avisoMercadoTecnico => "A direção quer a tua opinião antes do fecho do mercado.";
  @override
  String get avisoVestuarioTecnico => "Uma situação no balneário requer atenção.";
  @override
  String get pausarMercadoTecnico => "Avisar antes do fecho do mercado";
  @override
  String get pausarGravesTecnico => "Avisar sobre conflitos graves";
  @override
  String get directorDeportivoTecnico => "Direção desportiva";
  @override
  String get peticionesTecnico => "Pedidos";
  @override
  String get solicitudFichajeTecnico => "Pedir jogador";
  @override
  String get solicitudPuestoTecnico => "Reforçar posição";
  @override
  String get solicitudSalidaTecnico => "Sugerir saída";
  @override
  String get solicitudRenovarTecnico => "Pedir renovação";
  @override
  String get solicitudImprescindibleTecnico => "Marcar indispensável";
  @override
  String get solicitudDraftTecnico => "Prioridade no draft";
  @override
  String get buscarJugadorTecnico => "Procurar jogador";
  @override
  String get enviarPeticionTecnico => "Enviar pedido";
  @override
  String get confirmarPeticionTecnico => "A direção avaliará o pedido e poderá concluir um negócio viável.";
  @override
  String get peticionRealizadaTecnico => "Negócio concluído";
  @override
  String get peticionPrioridadTecnico => "Prioridade aceite";
  @override
  String get peticionPresupuestoTecnico => "Orçamento insuficiente";
  @override
  String get peticionAcuerdoTecnico => "Sem acordo viável";
  @override
  String get peticionNoPrioridadTecnico => "Não é prioridade da direção";
  @override
  String get peticionMercadoCerradoTecnico => "O mercado está fechado";
  @override
  String get peticionPlantillaTecnico => "O plantel está completo";
  @override
  String get peticionJugadorTecnico => "Jogador indisponível para este negócio";
  @override
  String get peticionProtegidoTecnico => "A direção concordou em manter o jogador";
  @override
  String get peticionPendienteTecnico => "A aguardar resposta";
  @override
  String get sinPeticionesTecnico => "Ainda sem pedidos.";
  @override
  String get peticionNoAprobadaTecnico => "A direção recusou o pedido.";
  @override
  String get entrenamientosTecnico => "Treinos";
  @override
  String get planGeneralTecnico => "Plano geral";
  @override
  String get trabajoIndividualTecnico => "Trabalho individual";
  @override
  String get focoEquilibradoTecnico => "Equilibrado";
  @override
  String get focoAtaqueTecnico => "Ataque";
  @override
  String get focoDefensaTecnico => "Defesa";
  @override
  String get focoTiroTecnico => "Lançamento";
  @override
  String get focoJuvenilTecnico => "Desenvolvimento juvenil";
  @override
  String get focoRecuperacionTecnico => "Recuperação";
  @override
  String get sinIndividualTecnico => "Sem treino individual";
  @override
  String get progresoEntrenoTecnico => "Progresso do treino";
  @override
  String get mejorasEntrenoTecnico => "Pontos de atributo ganhos na época";
  @override
  String get entrenoLimiteTecnico => "Até três tarefas individuais. As melhorias são graduais.";
  @override
  String get entrenoDescRecuperacionTecnico => "A recuperação melhora a condição, sem pontos de atributo.";
  @override
  String get autonomiaEntrenadorDetalle => "Sugere alinhamentos e minutos. O treinador decide rotação, estilo e funções.";
  @override
  String get sugerirRotacionEntrenador => "Sugerir rotação";
  @override
  String get sugerenciaAceptadaEntrenador => "O treinador aceita a sugestão de alinhamento e minutos.";
  @override
  String get sugerenciaAjustadaEntrenador => "O treinador ajustou a sugestão às necessidades da equipa. Consulta a rotação.";
  @override
  String get rolesDecididosEntrenador => "Funções decididas pelo treinador";
  @override
  String get diferenciaObjetivoEntrenador => 'Diferença para o objetivo';
  @override
  String get negociarObjetivoEntrenador => 'Negociar objetivo';
  @override
  String get margenObjetivoEntrenador => 'Margem salarial adicional';
  @override
  String get objetivoPropuestoEntrenador => 'Objetivo proposto';
  @override
  String get afinidadHistorica => 'Afinidade histórica';
  @override
  String get filosofiaHistorica => 'Filosofia histórica';
  @override
  String get filosofiaFlexible => 'Flexível';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => 'Influência na direção',
        HabilidadEntrenador.liderazgo => 'Liderança',
        HabilidadEntrenador.preparacionFisica => 'Preparação física',
        HabilidadEntrenador.desarrolloJuvenil => 'Desenvolvimento de jovens',
        HabilidadEntrenador.tecnicaIndividual => 'Arremesso e técnica individual',
        HabilidadEntrenador.entrenamientoDefensivo => 'Treino defensivo',
        HabilidadEntrenador.tiroExterior => 'Arremesso exterior',
        HabilidadEntrenador.juegoInterior => 'Jogo interior',
        HabilidadEntrenador.juegoColectivo => 'Jogo coletivo',
        HabilidadEntrenador.defensaExterior => 'Defesa exterior',
        HabilidadEntrenador.defensaInterior => 'Defesa interior',
        HabilidadEntrenador.controlDelRitmo => 'Controle do ritmo',
      };
  @override
  String get equilibrado => 'Equilibrado';
  @override
  String get especialistaAtaque => 'Especialista em ataque';
  @override
  String get especialistaDefensa => 'Especialista em defesa';
  @override
  String get formadorDeJovenes => 'Formador de jovens';
  @override
  String get loQuePuedesOfrecer => 'O que você pode oferecer';
  @override
  String get topeDeLaFranquicia => 'Teto da franquia';
  @override
  String get finiquitos => 'Rescisões de técnicos demitidos';
  @override
  String get aceptariaLaOferta => 'Ele aceitaria esta proposta.';
  @override
  String get todaviaNo =>
      'Ainda não. Com mais dinheiro ou mais anos ele pode mudar de ideia.';
  @override
  String get noVaAAceptar =>
      'Ele não vai aceitar: seu projeto está longe demais e dinheiro não resolve.';

  @override
  String anios(int n) => n == 1 ? '1 temporada' : '$n temporadas';
  @override
  String alAnio(String importe) => '$importe por ano';

  @override
  String get pestanaEquipos => 'Times';
  @override
  String get pestanaJugadores => 'Jogadores';
  @override
  String get conferenciaEste => 'Leste';
  @override
  String get conferenciaOeste => 'Oeste';
  @override
  String get fronteraPlayIn => 'Play-In';
  @override
  String get fronteraFueraDePlayoffs => 'Fora dos playoffs';
  @override
  String get ordenPuntos => 'Pontos';
  @override
  String get ordenAsistencias => 'Assistências';
  @override
  String get ordenRebotes => 'Rebotes';
  @override
  String get sinPartidosJugados => 'Ainda não foi disputada nenhuma partida';
  @override
  String edadJugador(int n) => '$n anos';
  @override
  String mediaJugador(int n) => 'Nível $n';
  @override
  String get estaTemporada => 'Esta temporada';
  @override
  String get todaviaNoHaJugado => 'Ainda não jogou';
  @override
  String get contrato => 'Contrato';
  @override
  String get intentarTraspasar => 'Tentar negociar';
  @override
  String traspasoCerradoCon(String equipo) => 'Negociação fechada com $equipo.';
  @override
  String get fechaLimiteTraspasosPasada =>
      'O prazo final de negociações já passou: não é possível fechar mais operações nesta temporada.';

  @override
  String get tituloConferenciaEste => 'CONFERÊNCIA LESTE';
  @override
  String get tituloConferenciaOeste => 'CONFERÊNCIA OESTE';

  @override
  String comoFicharA(String nombre) => 'Como contratar $nombre?';
  @override
  String get sinConQueConvencerles =>
      'Você não tem com que convencê-los agora: nem seu elenco nem suas escolhas bastam sem te deixar no vermelho.';

  @override
  String get campeonesDeLaNba => 'Campeões da liga';
  @override
  String get campeonesDeLaCup => 'Campeões da Copa';
  @override
  String get exclamacionCampeones => 'CAMPEÕES!';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre leva o título.';
  @override
  String get enhorabuenaAnillo =>
      'Parabéns! Você conseguiu: o anel é seu. Na próxima temporada é hora de defendê-lo.';
  @override
  String get enhorabuenaCup =>
      'Parabéns! Vocês venceram a Copa. O anel é outra história: a temporada continua.';
  @override
  String get aCelebrarlo => 'Hora de comemorar!';
  @override
  String mvpDeLasFinales(String nombre) => 'MVP das Finais · $nombre';
  @override
  String partidosDeSerie(int n) => n == 1 ? 'em 1 jogo' : 'em $n jogos';
  @override
  String get verEstadisticas => 'Ver estatísticas';
  @override
  String get confirmarSimularTitulo => 'Simular até este dia?';
  @override
  String get seJugaraProximoPartido => 'Sua próxima partida será disputada.';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      'Serão disputadas de uma vez as $partidos partidas que faltam até $dia/$mes.';
  @override
  String get simular => 'Simular';
  @override
  String finalCupVs(String enfrentamiento) =>
      'Final da Copa — $enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => 'Fim da agência livre';
  @override
  String get tituloEventoFechaLimiteTraspasos => 'Prazo final de negociações';
  @override
  String get tituloEventoAllStar => 'Fim de semana das estrelas';
  @override
  String get descEventoFinAgenciaLibre =>
      'A partir daqui, não é mais possível contratar agentes livres.';
  @override
  String get descEventoFechaLimiteTraspasos =>
      'Último dia para fazer negociações nesta temporada.';
  @override
  String get descEventoAllStar =>
      'Você não tem partida neste fim de semana. Aproveite para conferir a Classificação.';
  @override
  List<String> get nombresMeses => [
    'Janeiro',
    'Fevereiro',
    'Março',
    'Abril',
    'Maio',
    'Junho',
    'Julho',
    'Agosto',
    'Setembro',
    'Outubro',
    'Novembro',
    'Dezembro',
  ];
  @override
  List<String> get diasSemanaAbrev => ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
  @override
  String get simularUnPartido => 'Simular 1 partida';
  @override
  String get unaSemana => '1 semana';
  @override
  String get simularUnaSemana => 'Simular 1 semana';
  @override
  String get unMes => '1 mês';
  @override
  String get simularUnMes => 'Simular 1 mês';
  @override
  String get simularTemporadaEntera => 'Temporada inteira';
  @override
  String get verBracketCompleto => 'Ver chaveamento completo';
  @override
  String get empezarSiguienteTemporada => 'Começar a próxima temporada';
  @override
  String get simularPartidoDePlayoffs => 'Simular partida de playoffs';
  @override
  String get noClasificasteAPlayoffs =>
      'Você não se classificou para os playoffs nesta temporada.';
  @override
  String get simularRestoDePlayoffs =>
      'Simular o resto dos playoffs';
  @override
  String get eliminadoDeLosPlayoffs =>
      'Você foi eliminado. Simule o que falta e veja quem ganha o anel.';
  @override
  String get laLigaSeMueve =>
      'A liga está se movimentando…';
  @override
  String get dineroDisponible =>
      'Dinheiro disponível';
  @override
  String elTopeSalarialEs(String tope) =>
      'O teto salarial é de $tope.';
  @override
  String get serieDecididaFaltaResto =>
      'Sua série está decidida — falta o resto do chaveamento para saber seu próximo adversário.';
  @override
  String get simularRestoDeRonda => 'Simular o restante da rodada';

  @override
  String ofertaTitulo(int n) =>
      n == 1 ? 'Você recebeu uma oferta' : 'Você tem ofertas';
  @override
  String ofertaMensaje(int n) => n == 1
      ? 'Um time perguntou sobre um dos seus jogadores e colocou uma proposta na mesa.'
      : '$n times perguntaram sobre seus jogadores.';
  @override
  String get masTarde => 'Mais tarde';
  @override
  String verOfertaBoton(int n) => n == 1 ? 'Ver a oferta' : 'Ver as ofertas';
  @override
  String get preguntaSeguirSimulando =>
      'Você chegou a este prazo final da temporada. Continua simulando ou para para fazer movimentações?';
  @override
  String get irAAgenciaLibre => 'Ir para Agência livre';
  @override
  String get irATraspasos => 'Ir para Negociações';
  @override
  String get seguirSimulando => 'Continuar simulando';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      'O All-Star Game foi disputado. ${esteGana ? "O Leste" : "O Oeste"} vence a partida por $local-$visitante.${mvp == null ? "" : "\n\nMVP da partida: $mvp."}';
  @override
  String get verFinDeSemana => 'Ver o fim de semana';
  @override
  String finalCupProgramada(String fecha) =>
      'Você está na Final da Copa! Você joga em $fecha: simule até esse dia.';
  @override
  String fechaCorta(int dia, int mes) =>
      '$dia de ${nombresMeses[mes - 1].toLowerCase()}';

  @override
  String get sinPartidosTitulo => 'Nenhuma partida';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n partidas · $g-$p';
  }

  @override
  String get lesionesActivasAhora => 'Lesões ativas neste momento';
  @override
  String get verLosPremios => 'Ver os prêmios';

  @override
  String get playoffsSeSiembranAlTerminar =>
      'Os playoffs são definidos quando sua temporada regular (82 partidas) termina.';
  @override
  String get verCelebracion => 'Ver a comemoração';
  @override
  String get siguienteTemporadaBtn => 'Próxima temporada';
  @override
  String get resolverPlayIn => 'Resolver o Play-in';
  @override
  String get simularRondaCompleta => 'Simular rodada completa';
  @override
  String get bracketTitulo => 'Chaveamento';
  @override
  String get primeraRondaEsperaPlayIn =>
      'A primeira rodada só começa depois que o Play-in decidir quem é o 7º e o 8º.';
  @override
  String get playInGanadorEntra7 => 'O vencedor entra como 7º';
  @override
  String get playInPerdedorEliminado => 'O perdedor é eliminado';
  @override
  String get playInGanadorEntra8 => 'O vencedor entra como 8º';
  @override
  String get conferenciaOesteTitulo => 'Conferência Oeste';
  @override
  String get conferenciaEsteTitulo => 'Conferência Leste';
  @override
  String get sinPlayIn => 'Sem play-in';
  @override
  String get jugarBtn => 'Jogar';
  @override
  String get porJugar => 'A disputar';
  @override
  String get rondaPrimeraRonda => 'Primeira rodada';
  @override
  String get rondaSemifinalConferencia => 'Semifinal de conferência';
  @override
  String get rondaFinalConferencia => 'Final de conferência';
  @override
  String get rondaFinalNba => 'Finais';
  @override
  List<String> get nombresDeRondaBracket => [
    'Primeira\nrodada',
    'Semifinais',
    'Final\nOeste',
    'GRANDES\nFINAIS',
    'Final\nLeste',
    'Semifinais',
    'Primeira\nrodada',
  ];
  @override
  String get esperandoAlPlayIn => 'Aguardando o Play-in';
  @override
  String get porDefinir => 'A definir';

  @override
  String despedirConfirmacion(String nombre) => 'Demitir $nombre?';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      'Faltam $anios ${anios == 1 ? "temporada" : "temporadas"} de contrato e você tem que pagá-las de qualquer forma: $importe que você NÃO vai poder gastar com o substituto até elas terminarem.';
  @override
  String get despedirSinContrato =>
      'Ele ficará livre e poderá assinar com qualquer time. Até você contratar outro, seu time vai jogar sem técnico.';
  @override
  String get ficharPorElMinimoBtn => 'Contratar pelo mínimo';
  @override
  String get noHayEntrenadorSinEquipo => 'Não há nenhum técnico sem time';
  @override
  String get dirigiendoAOtroEquipo => 'Treinando outro time';
  @override
  String get sePuedeOfertarPeroTrabajo =>
      'Você pode fazer uma oferta, mas eles têm emprego: é preciso muito mais para convencê-los, e o time do qual você o tirar vai procurar um substituto na hora.';
  @override
  String get avisoObligatorioTexto =>
      'Você não pode jogar sem técnico. Contrate alguém para continuar: se ninguém te convencer ou o orçamento não permitir, você sempre pode contratar um pelo mínimo.';
  @override
  String mediaDeTuEquipoEs(int n) =>
      'A média do seu time é $n. Quanto melhor é um técnico, melhor projeto ele exige — e o dinheiro só cobre parte da diferença.';
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      'Pede $importe por ano e $anios temporadas.';
  @override
  String noLlegaMasaSalarial(String importe) =>
      'Sua folha salarial não é suficiente: você só pode oferecer $importe.';
  @override
  String get tuEntrenadorLabel => 'Seu técnico';
  @override
  String get masaSalarialConBanquillo =>
      'Folha salarial (com comissão técnica)';
  @override
  String get porEncimaDelTopeSoloMinimo =>
      'Você está acima do teto: só pode contratar pelo salário mínimo.';
  @override
  String get sueldoEntrenadorCuentaEnMasa =>
      'O salário do técnico conta na sua folha salarial: o que você gastar aqui não sobra para os jogadores.';
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio · contrato de $duracion';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      'Esta temporada: $victorias-$derrotas';
  @override
  String temporadasDirigiendo(int n) => '$n temporadas treinando';
  @override
  String anillos(int n) => n == 1 ? '1 anel' : '$n anéis';
  @override
  String entrenadorDelAnio(int n) =>
      n == 1 ? '1 vez Técnico do Ano' : '$n vezes Técnico do Ano';
  @override
  String dirigeAEquipo(String apodo) => 'Treina o $apodo';
  @override
  String pideImportePorAnios(String importe, int anios) =>
      'Pede $importe × $anios ${anios == 1 ? "ano" : "anos"}';
  @override
  String get noCabeEnPresupuesto =>
      'Não cabe no seu orçamento de comissão técnica';
  @override
  String get proyectoLeQuedaLejos => 'Seu projeto está longe do que ele quer';
  @override
  String get asuPrecioNo =>
      'No preço que ele pede, diria não; com mais dinheiro, talvez';
  @override
  String get volver => 'Voltar';
  @override
  String get elegirEsteEquipo => 'Escolher este time';

  @override
  String mediaDelEquipo(int n) => 'Média do time: $n';
  @override
  String get torneoDeMitadDeTemporada => 'Torneio de meio de temporada';
  @override
  String get campeonNba => 'Campeão da liga';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) =>
      esTitular ? 'titular de $nombrePosicion' : 'reserva de $nombrePosicion';
  @override
  String get tituloTitular => 'Titular';
  @override
  String get tituloSuplente => 'Reserva';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': 'Armador (PG)',
    'SG': 'Ala-armador (SG)',
    'SF': 'Ala (SF)',
    'PF': 'Ala-pivô (PF)',
    'C': 'Pivô (C)',
  };
  @override
  String get minutosTitularLabel => 'Minutos do titular: ';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      'Acima de $minutos min cansa-se: rende $porCiento% menos';

  @override
  String get porEncimaDelLimiteDeLujo => 'Limite de luxo ultrapassado';
  @override
  String fueraPorLesion(String nombres) => 'Fora por lesão: $nombres';
  @override
  String get alinearAutomaticamenteBtn => 'Escalar automaticamente';
  @override
  String get pestanaAlineacion => 'Escalação';
  @override
  String get pestanaEstadisticas => 'Estatísticas';
  @override
  String get tusPicksDeDraft => 'Suas escolhas de draft';
  @override
  String get empezarTemporadaBtn => 'Começar temporada';
  @override
  String get guardarRotacionBtn => 'Salvar escalação';
  @override
  String get elegirJugadorPlaceholder => '— escolher jogador —';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo ($partidos partidas) — volta em $fecha — o reserva vai jogar enquanto isso';
  @override
  String get fueraDeSusDosPosiciones =>
      'Fora das suas duas posições (vai render um pouco pior)';
  @override
  String get sinPartidosJugadosTemporada =>
      'Sem partidas disputadas nesta temporada';
  @override
  String get estrellaAtaqueLabel => 'Estrela do ataque';
  @override
  String get estrellaDefensaLabel => 'Estrela da defesa';
  @override
  String get sextoHombreLabel => 'Sexto homem';
  @override
  String get ningunaOpcion => 'Nenhuma';
  @override
  String get faltaAlineacionAviso =>
      "Completa o cinco: cada posição precisa de titular e suplente.";
  @override
  String get faltanRolesAviso =>
      "Falta escolher a estrela de ataque, a de defesa e o sexto homem.";
  @override
  String get sinPicksPropios =>
      'Você não tem mais nenhuma escolha própria: negociou todas.';
  @override
  String get traspasadoATiPorOtroEquipo => 'Negociado para você por outro time';
  @override
  String get quintetoInicial => 'Quinteto titular';
  @override
  String get rotacionCompleta => 'Rotação completa';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre ($posicion, nível $media)';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      'atualmente $descripcionHueco — eles vão trocar de lugar';
  @override
  String get tituloTusPicksDeDraft => 'Suas escolhas de draft';

  @override
  String lesionSimple(String motivo, String fecha) =>
      '$motivo, volta em $fecha';

  @override
  String get rechazar => 'Recusar';
  @override
  String get proponer => 'Propor';
  @override
  String get tituloAgenciaLibre => 'Agência livre';
  @override
  String get verTuPlantilla => 'Ver seu elenco';
  @override
  String get agenciaLibreCerrada =>
      'A agência livre fechou por esta temporada: o prazo já passou. Você pode continuar olhando o mercado, mas não pode contratar até o ano que vem.';
  @override
  String get completarConContratosMinimos => 'Completar com contratos mínimos';
  @override
  String get plantillaCompletada => 'Elenco completado.';
  @override
  String fichadosPorElMinimo(int n) => 'Contratados $n jogadores pelo mínimo.';
  @override
  String get quePuedaPagar => 'Acessível';
  @override
  String get noQuedaNadieEnMercado => 'Não sobrou ninguém no mercado.';
  @override
  String get nadieEncajaConFiltro =>
      'Ninguém no mercado combina com o que você pediu. Tente remover algum filtro.';
  @override
  String contadorAgentesLibres(int n) => '$n agentes livres';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '$visibles de $total agentes livres (há filtros aplicados)';
  @override
  String get empezarLaTemporadaBtn => 'Começar a temporada';
  @override
  String get completaLaPlantillaParaContinuar =>
      'Complete o elenco para continuar';
  @override
  String plantillaAlCompletoConN(int n) => 'Elenco completo: $n jogadores.';
  @override
  String plantillaDeMax(int n, int max) => 'Elenco: $n de $max jogadores.';
  @override
  String faltanFichajesParaMinimo(int n) =>
      'Faltam $n contratações para o mínimo.';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      'Os outros 29 times jogam com $max. Com $n você pode começar, mas está $atras atrás.';
  @override
  String sinRecambioEn(String lista) => 'Sem reserva em: $lista.';
  @override
  String get yaNoNegocia => 'Não negocia mais';
  @override
  String negociarConN(int n) => 'Negociar ($n)';
  @override
  String ofertaA(String nombre) => 'Oferta a $nombre';
  @override
  String pideAlAnio(String cantidad) => 'Pede $cantidad por ano';
  @override
  String sueldoLabel(String cantidad) => 'Salário: $cantidad';
  @override
  String get insultoOferta => 'Ele vai levar isso como um insulto.';
  @override
  String get ofertaImprobable =>
      'Muito improvável que ele aceite assim: o salário, os anos ou ambos estão curtos.';
  @override
  String get ofertaSePuedePensar =>
      'Ele pode pensar; não está totalmente convencido.';
  @override
  String get ofertaProbableAceptar => 'É provável que aceite.';
  @override
  String get ofertaSeguraAceptar => 'Praticamente certo que ele vai aceitar.';
  @override
  String get aniosLabelDosPuntos => 'Anos: ';
  @override
  String get tituloRenovaciones => 'Renovações';
  @override
  String get ningunContratoSeAcaba =>
      'Nenhum contrato está vencendo: seu elenco continua amarrado por mais um ano.';
  @override
  String continuarConNAgenciaLibre(int n) =>
      'Continuar ($n vão para a agência livre)';
  @override
  String get seAcaboLaNegociacion => 'A negociação\nacabou';
  @override
  String ofrecerConN(int n) => 'Oferecer ($n)';
  @override
  String get cerramosElTraspaso => 'Fechamos a troca?';
  @override
  String get tituloOfertasRecibidasScreen => 'Ofertas recebidas';
  @override
  String get nadieTePideNadaAhora =>
      'No momento ninguém te propôs nada. Continue simulando: as ofertas chegam durante a temporada.';
  @override
  String get ofertaAnterior => 'Oferta anterior';
  @override
  String get ofertaSiguiente => 'Próxima oferta';
  @override
  String ofertaNDeM(int n, int m) => 'Oferta $n de $m';
  @override
  String aniosDeContrato(int n) => n == 1 ? '1 ano' : '$n anos';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios · $millones por ano';
  @override
  String get tePiden => 'Pedem de você';
  @override
  String get teOfrecen => 'Oferecem a você';
  @override
  String get contraofertar => 'Contraproposta';
  @override
  String get mejorNo => 'Melhor não';
  @override
  String get traspasoCerradoSimple => 'Troca concluída.';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones =>
      'O prazo de trocas já passou: não é possível fechar mais negócios nesta temporada.';
  @override
  String quienSeLlevaA(String nombre) => 'Quem levaria $nombre?';
  @override
  String quienSeLlevaPaquete(int n) => 'Quem levaria o pacote de $n peças?';
  @override
  String get ningunEquipoTeDariaNada =>
      'Nenhum time te daria algo que valha a pena em troca.';
  @override
  String get noTienesConQueConvencer =>
      'Você não tem com o que convencê-los: nem seu elenco nem suas escolhas chegam lá sem te destruir.';
  @override
  String get tituloTraspasos => 'Trocas';
  @override
  String get fechaLimiteTraspasosBanner =>
      'O prazo de trocas já passou nesta temporada: você pode continuar olhando o mercado, mas não pode fechar nada até o ano que vem.';
  @override
  String get noCuadraMeteATercero => 'Não fecha? Coloque um terceiro time';
  @override
  String get cerrarTraspasoBtn => 'Fechar troca';
  @override
  String get tuEquipoLabel => 'Seu time';
  @override
  String get tercerEquipoLabel => 'Terceiro time';
  @override
  String get rivalLabel => 'Adversário';
  @override
  String get buscarQuienCompraria => 'Buscar quem compraria';
  @override
  String get buscarQueDarPorEl => 'Buscar o que seria preciso dar por ele';
  @override
  String anadirDe(String equipo) => 'Adicionar de $equipo';
  @override
  String get eleccionesDeDraft => 'Escolhas de draft';
  @override
  String get yaHasPuestoTodo =>
      'Você já colocou na mesa tudo que este time tinha disponível.';
  @override
  String get sacarDeLaOperacion => 'Tirar da negociação';
  @override
  String get noCuadraMeteATerceroLarga =>
      'Não fecha?\nColoque um terceiro time';
  @override
  String get anadirEquipoBtn => 'Adicionar time';
  @override
  String get tocaParaElegirJugadoresOPicks =>
      'Toque para escolher\njogadores ou picks';

  @override
  String get mercadoCerradoNoSeBuscan =>
      'O mercado está fechado: o prazo de trocas já passou. Não é possível buscar negócios até o ano que vem.';
  @override
  String get tituloLegado => 'Legado';
  @override
  String get explicacionPuntuacionCarreraTooltip =>
      'O que significa a pontuação de carreira';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => 'Camisas aposentadas';
  @override
  String get pestanaLideresHistoricos => 'Líderes históricos';
  @override
  String get camisetaRetiradaSingular => 'Camisa aposentada';
  @override
  String get unDorsalQueNoVolvera => 'Um número que nunca mais será usado';
  @override
  String get dorsalesQueNoVolveran => 'Números que nunca mais serão usados';
  @override
  String get tituloPartidosDeLaSerie => 'Jogos da série';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => 'Jogo $n: $local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof => 'Um novo nome entra no Hall of Fame.';
  @override
  String nNombresNuevosHof(int n) => '$n novos nomes entram no Hall of Fame.';
  @override
  String entroEnAnio(int anio) => 'Entrou em $anio';
  @override
  String get queEsPuntuacionCarrera => 'O que é a pontuação de carreira?';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      'Resume o que toda a carreira de um jogador rendeu, não um único número isolado:\n\n• Prêmios individuais (MVP, Melhor Defensor, quintetos, Novato do Ano, Mais Melhorou).\n• Anéis de campeão e títulos da Copa.\n• O pico de nível que chegou a alcançar.\n• Os pontos, assistências e rebotes que acumulou, conforme quantas temporadas jogou.\n\nÉ preciso pelo menos 6 temporadas jogadas e superar um limite para entrar: um titular sólido sem prêmios não basta, precisa ter sido realmente importante.';
  @override
  String get entendido => 'Entendi';
  @override
  String noSePudoCargarHof(String error) =>
      'Não foi possível carregar o Hall of Fame.\n$error';
  @override
  String get todaviaNadieEnHof =>
      'Ainda não há ninguém no Hall of Fame. Só entram jogadores já aposentados com uma carreira das grandes: prêmios, anéis e muitos anos em bom nível.';
  @override
  String get nuevoChip => 'NOVO';

  @override
  String get enActivoLeyenda => 'Em atividade: ainda pode subir posições';
  @override
  String get todaviaNoHayEstadisticas =>
      'Ainda não há estatísticas para mostrar.';
  @override
  String noSePudieronCargarCamisetas(String error) =>
      'Não foi possível carregar as camisas aposentadas.\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga =>
      'Ainda não há nenhuma camisa aposentada na liga. Quando uma lenda se aposentar, você poderá homenageá-la.';
  @override
  String get franquiciaLabel => 'Franquia';
  @override
  String get todaLaLigaOpcion => 'Toda a liga';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) =>
      '$equipo ainda não aposentou nenhuma camisa.';
  @override
  String get tuEquipoBadge => 'SEU TIME';
  @override
  String get retiradaRealDeLaFranquicia => 'Aposentadoria real da franquia';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      'Aposentada na $etiquetaTemporada';
  @override
  String nPartidos(int n) => n == 1 ? '1 jogo' : '$n jogos';
  @override
  String get enElVestuario => 'No vestiário';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => 'Melhor Defensor';
  @override
  String get premioRookieDelAno => 'Novato do Ano';
  @override
  String get premioMasMejorado => 'Jogador Mais Melhorou';
  @override
  String get premioPrimerQuinteto => 'Primeiro Quinteto';
  @override
  String get premioSegundoQuinteto => 'Segundo Quinteto';
  @override
  String get risingStars => 'Rising Stars';
  @override
  String premioMvpAllStar(String allStar) => 'MVP do $allStar';
  @override
  String premioMvpRisingStars(String risingStars) => 'MVP do $risingStars';
  @override
  String get tituloPremiosDeLaTemporada => 'Prêmios da temporada';
  @override
  String noSePudieronCargarPremios(String error) =>
      'Não foi possível carregar os prêmios.\n$error';
  @override
  String get verCalendarioBtn => 'Ver calendário';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '$pts pts, $ast ast, $reb reb';

  @override
  String temporadaN(int n) => 'Temporada $n';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      'Começa a temporada $n ($anioInicio-$anioFin)';
  @override
  String get plantillaHaCambiadoAviso =>
      'Seu elenco mudou: revise antes do primeiro jogo — uma escalação automática já foi feita.';
  @override
  String get tusEleccionesDelDraft => 'Suas escolhas de draft';
  @override
  String get seRetiranDeTuEquipo => 'Se aposentam do seu time';
  @override
  String cuelgaLasBotasCon(int edad, int media) =>
      'Pendura as chuteiras aos $edad anos, com nível $media';
  @override
  String get hanDadoUnPasoAdelante => 'Deram um passo à frente';
  @override
  String get empiezanABajar => 'Começam a cair';
  @override
  String get topDelDraft => 'Top do draft';
  @override
  String get movimientosEnLaLiga => 'Movimentações na liga';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA recebe $jugadorB ($posicionB)';
  @override
  String get tambienSeRetiran => 'Também se aposentam';
  @override
  String yNMas(int n) => 'e mais $n';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion · nível $media · ';

  @override
  String camisetaDeXRetirada(String nombre) => 'Camisa de $nombre aposentada.';
  @override
  String get tituloSeRetiran => 'Se aposentam';
  @override
  String get estaTemporadaNoSeRetiraNadie =>
      'Ninguém se aposenta nesta temporada.';
  @override
  String get restoDeLaLiga => 'Resto da liga';
  @override
  String get suCamisetaYaRetiradaSola =>
      ' · sua camisa já foi aposentada sozinha (lenda real)';
  @override
  String get camisetaRetiradaSufijo => ' · camisa aposentada';

  @override
  String get tituloResultadoPartido => 'Resultado do jogo';
  @override
  String get columnaTotal => 'Total';
  @override
  String get columnaJugador => 'Jogador';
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
  String get ordenMediaDesc => 'Nível ↓';
  @override
  String get ordenMediaAsc => 'Nível ↑';
  @override
  String get tituloDraft => 'Draft';
  @override
  String get eligiendoElRestoDeEquipos => 'Escolhendo o resto dos times...';
  @override
  String get queElijaLaCpuPorMi => 'Deixar a CPU escolher por mim';
  @override
  String get draftCompletado => 'Draft concluído';
  @override
  String eleccionNumero(int n) => 'Escolha número $n';
  @override
  String get teTocaElegir => 'Sua vez de escolher!';
  @override
  String get ordenarPorLabel => 'Ordenar por: ';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      'As quartas de final da $nbaCup são definidas assim que a fase de grupos de toda a liga termina.';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      'A Final é jogada a partir do calendário: se você for finalista, ela aparece marcada como mais um dia da sua temporada.';
  @override
  String get cuartosDeFinalLabel => 'Quartas de final';
  @override
  String get semifinalLabel => 'Semifinal';
  @override
  String finalDeLaCopaLabel(String nbaCup) => 'Final da $nbaCup';
  @override
  String get cuartosRondaLabel => 'Quartas';
  @override
  String get finalRondaLabel => 'Final';
  @override
  String get pendienteLabel => 'Pendente';

  @override
  String get tituloResumenDeLaTemporada => 'Resumo da temporada';
  @override
  String noSePudoCargarResumen(String error) =>
      'Não foi possível carregar o resumo.\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => 'Temporada $etiqueta';
  @override
  String get pestanaBalance => 'Balanço';
  @override
  String puestoEnConferencia(String conferencia) => 'Posição no $conferencia';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '#$puesto da liga';
  @override
  String get puntosPorPartidoLabel => 'Pontos por jogo';
  @override
  String encajadosLabel(String valor) => 'sofridos $valor';
  @override
  String get diferenciaLabel => 'Diferença';
  @override
  String get porPartidoLabel => 'por jogo';
  @override
  String get mejorRachaLabel => 'Melhor sequência';
  @override
  String get victoriasSeguidasLabel => 'vitórias seguidas';
  @override
  String get peorRachaLabel => 'Pior sequência';
  @override
  String get derrotasSeguidasLabel => 'derrotas seguidas';
  @override
  String get mejorVictoriaLabel => 'Melhor vitória';
  @override
  String get peorDerrotaLabel => 'Pior derrota';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos jogos · $pct% de vitórias';
  @override
  String get todaviaNoHayClasificacion => 'Ainda não há classificação.';
  @override
  String get columnaPJ => 'JJ';
  @override
  String posicionMedia(String posicion, int media) =>
      '$posicion · nível $media';

  @override
  String get allStarSubtituloPendiente =>
      'Acontece na pausa de fevereiro. Simule até o fim de semana das estrelas para ver.';
  @override
  String get risingStarsSubtituloPendiente =>
      'Os melhores calouros contra os de segundo ano, no mesmo fim de semana.';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      'A votação abre quando a bola rolar. Conforme você for jogando rodadas, vai vendo quem está ganhando a vaga e por quantos votos.';
  @override
  String get verEstadisticasBtn => 'Ver estatísticas';
  @override
  String mvpConNombre(String nombre) => 'MVP · $nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) =>
      '$pts pts · $ast ast · $reb reb';
  @override
  String escrutadoPorcentaje(int pct) => 'Apurados $pct% dos votos...';
  @override
  String get recuentoCerradoAviso =>
      'Apuração encerrada: estes foram os escolhidos.';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      'Votação aberta, com $pct% da temporada jogada. Continue simulando e os votos vão mudar.';
  @override
  String get votacionFinalLabel => 'Votação final';
  @override
  String get votacionDeAficionadosLabel => 'Votação dos torcedores';
  @override
  String conferenciaConNombre(String conferenciaLabel) =>
      'Conferência $conferenciaLabel';
  @override
  String get titularesLabel => 'Titulares';
  @override
  String get suplentesLabel => 'Reservas';
  @override
  String get seQuedanFueraLabel => 'Ficam de fora';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion · avaliação de $valoracion';

  @override
  String get noLlegoACompletarNingunaTemporada =>
      'Nunca completou uma temporada com você.';
  @override
  String get tituloTrayectoria => 'Trajetória';
  @override
  String get tituloPalmares => 'Títulos e prêmios';
  @override
  String get noRetirarElDorsal => 'Não aposentar o número';
  @override
  String get retirarSuCamiseta => 'Aposentar a camisa';
  @override
  String get mvpFinalesCorto => 'MVP das Finais';
  @override
  String get mvpDeLasFinalesLabel => 'MVP das Finais';
  @override
  String quintetosAllNba(int n) => '$n quintetos ideais';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n $etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => '$n $nbaCup${n == 1 ? '' : 's'}';
  @override
  String get premioCampeonDeLaNba => 'Campeão da liga';
  @override
  String get premioTercerQuinteto => 'Terceiro Quinteto';
  @override
  String get premioMaximoAnotador => 'Maior pontuador';
  @override
  String get premioMasMejoradoCorto => 'Mais Melhorou';
  @override
  String get sinTitulosNiPremiosCarreraNba =>
      'Sem títulos ou prêmios em sua carreira.';
  @override
  String get sinTitulosNiPremiosIndividuales =>
      'Sem títulos ou prêmios individuais.';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas temporadas · $posicion · $partidos jogos';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      'Totais: $pts pts · $ast ast · $reb reb';
  @override
  String temporadasPreviasAviso(int n) =>
      '$n delas antes de você assumir o comando: dessas não há estatísticas, as médias abaixo são da sua era.';
  @override
  String get antesDeTuPartidaTitulo => 'Antes da sua partida';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '$n ${n == 1 ? 'temporada' : 'temporadas'} já jogadas quando você assumiu o time.';
  @override
  String get produccionDeReferenciaAviso =>
      'A produção de referência dele ao começar a partida. Daqueles anos não há estatísticas jogo a jogo.';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      'De $nombre não há estatísticas de carreira: é de uma época anterior à coberta pelos dados do jogo. O lugar dele na história existe, os números não.';
  @override
  String get suCarreraEnLaNbaReal => 'Sua carreira na vida real';
  @override
  String conEquipoEnLaNbaReal(String equipo) => 'Com $equipo na vida real';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas temporadas · $partidos jogos';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde a $hasta · $partidos jogos';
  @override
  String rangoPartidos(String rango, int partidos) =>
      '$rango · $partidos jogos';
  @override
  String temporadaMinuscula(int n) => 'temporada $n';

  @override
  String get nadieTePropuestoNadaAhora =>
      'Ninguém propôs nada a você por enquanto';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores =>
      'Um time quer um dos seus jogadores';
  @override
  String nEquiposHanPreguntado(int n) =>
      '$n times perguntaram sobre seus jogadores';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) =>
      'Chaveamento e resultados da $nbaCup';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos =>
      'Desbloqueia ao terminar a fase de grupos';
  @override
  String get premiosDeFinDeTemporadaSubtitulo => 'Prêmios de fim de temporada';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular =>
      'Desbloqueia ao terminar a temporada regular';
  @override
  String get bracketDeEliminatorias => 'Chaveamento eliminatório';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame e $camisetas';
  @override
  String get salarialLabel => 'Salarial';

  @override
  String get sigueDondeLoDejaste => 'Continue de onde parou';
  @override
  String get empiezaTuCarrera => 'Comece sua carreira';
  @override
  String get enQueRanuraQuieresEmpezar => 'Em qual slot você quer começar?';
  @override
  String get eligeLaPartidaQueQuieresCargar =>
      'Escolha a partida que você quer carregar';
  @override
  String get nuevaPartidaBtn => 'Nova partida';
  @override
  String get cargarPartidaBtn => 'Carregar partida';
  @override
  String sobrescribirLaPartidaN(int n) => 'Sobrescrever a partida $n?';
  @override
  String get sePerderaEnteraAviso =>
      'Esse slot já tem uma carreira em andamento e ela será perdida por completo: elencos, calendário e títulos. Isso não pode ser desfeito.';
  @override
  String get sobrescribirBtn => 'Sobrescrever';
  @override
  String get eligeTuEquipoTitulo => 'Escolha seu time';
  @override
  String borrarLaPartidaN(int n) => 'Apagar a partida $n?';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      'Toda a carreira de $nombre será perdida: elencos, calendário, títulos, lendas e camisas aposentadas. Isso não pode ser desfeito.';
  @override
  String get borrarBtn => 'Apagar';
  @override
  String get lasTresRanurasOcupadasAviso =>
      'Os três slots estão ocupados: apague um para começar de novo, ou continue um dos que já tem.';
  @override
  String get ranuraDeVersionCompleta => 'Slot da versão completa';
  @override
  String partidaNumero(int n) => 'PARTIDA $n';
  @override
  String get borrarEstaPartidaTooltip => 'Apagar esta partida';
  @override
  String get ranuraVaciaLabel => 'Slot vazio';
  @override
  String get empezarBtn => 'Começar';

  @override
  String get lesionLabel => 'Lesão';
  @override
  String get recibesLabel => 'Você recebe';
  @override
  String get entregasLabel => 'Você entrega';
  @override
  String get traspasarBtn => 'Trocar';
  @override
  String get potencialElite => 'Elite';
  @override
  String get potencialMuyAlto => 'Muito alto';
  @override
  String get potencialAlto => 'Alto';
  @override
  String get potencialMedio => 'Médio';
  @override
  String get potencialBajo => 'Baixo';
  @override
  String potencialTooltip(String etiqueta) => 'Potencial: $etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => 'Voltar ao menu principal';
  @override
  String get volverAInicioTooltip => 'Voltar à tela inicial';

  @override
  String get margenSalarialEvento => 'Margem salarial';

  @override
  String get tuFranquiciaSeccion => 'A tua franquia';

  @override
  String get proximoPartidoTitulo => 'Próximo jogo';

  @override
  String get enCasaLabel => 'Em casa';

  @override
  String get fueraLabel => 'Fora';

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => 'Patrocinadores';
  @override
  String get explicacionPatrocinadores =>
      'Cada patrocínio tem várias propostas: quanto mais longo o contrato, menos paga por ano. O que assinares ocupa essa categoria até expirar.';
  @override
  String get patrocinioEstadioLabel => 'Patrocinador do ginásio';
  @override
  String get patrocinioCamisetaLabel => 'Patrocinador da camisa';
  @override
  String get patrocinioBebidaLabel => 'Patrocinador de alimentação e bebidas';
  @override
  String get patrocinioOcioLabel => 'Patrocinador de lazer';
  @override
  String fundadoEnAnio(int anio) => 'Fundada em $anio';
  @override
  String get alAnioSufijo => 'por ano';
  @override
  String sinPatrocinioFirmado(int ofertas) =>
      ofertas == 1 ? 'Sem assinar · 1 proposta' : 'Sem assinar · $ofertas propostas';
  @override
  String margenPatrocinio(String importe) => '+$importe de margem salarial';
  @override
  String get patrocinadoresBloqueados =>
      'Os patrocinadores são da versão completa. Vê um vídeo e ficas com os quatro durante esta temporada.';
  @override
  String get verVideoPatrocinadores => 'VER VÍDEO E DESBLOQUEAR';
  @override
  String get videoSinTerminar =>
      'O vídeo não foi visto até ao fim, por isso continuam bloqueados. Podes tentar outra vez.';

  @override
  String get modoFranquiciaOpcion => 'Modo Franquia';
  @override
  String get modoCarreraOpcion => 'Modo Jogador';

  @override
  String get crearJugadorTitulo => 'Crie seu jogador';
  @override
  String get apellidoLabel => 'Sobrenome';
  @override
  String get dorsalLabel => 'Número';
  @override
  String get posicionLabel => 'Posição';
  @override
  String get nacionalidadLabel => 'Nacionalidade';
  @override
  String get confirmarIdentidadBtn => 'Confirmar identidade';
  @override
  String get cadenciaLabel => 'A cada quanto tempo você decide?';
  @override
  String get cadenciaDescripcion =>
      'A carreira para com essa frequência para perguntar sobre eventos, '
      'ofertas de time, etc. Os anos no meio se resolvem sozinhos.';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => 'A cada ano',
        2 => 'A cada 2 anos',
        _ => 'A cada 3 anos',
      };

  @override
  String get ofertaJuvenilTitulo => 'Oferta de base';
  @override
  String get ofertaJuvenilDescripcion =>
      'Organizações de base do seu país querem te levar para o projeto delas. Escolha onde sua carreira começa.';
  @override
  String ficharPorBtn(String organizacion) => 'Assinar com $organizacion';

  @override
  String get avanzarTemporadaBtn => 'Avançar temporada';
  @override
  String get entrarAlDraftBtn => 'Entrar no draft';

  @override
  String get edadLabel => 'Idade';
  @override
  String get mediaLabel => 'Média';
  @override
  String get potencialLabel => 'Potencial';
  @override
  String get valorLabel => 'Valor';
  @override
  String get vitrinaVaciaLabel => 'Vitrine vazia';
  @override
  String get equipoActualLabel => 'Time';
  @override
  String get organizacionActualLabel => 'Organização';

  @override
  String get carreraRetiradaTitulo => 'Carreira encerrada';
  @override
  String get entraEnHallDeLaFamaMensaje => 'Você entra no Hall da Fama!';
  @override
  String get noEntraEnHallDeLaFamaMensaje =>
      'Você não entra no Hall da Fama.';
  @override
  String seRetiraMensaje(int edad) => 'Se aposenta aos $edad anos.';
  @override
  String cambioDeEquipoMensaje(String equipo) => 'Novo time: $equipo.';
  @override
  String get decisionDeEquipoTitulo => 'O que você faz nesta temporada?';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => 'Ficar no $equipo';

  @override
  String get comprarCompletaTitulo => 'Versão completa';
  @override
  String get comprarCompletaExplicacion =>
      'Um pagamento único desbloqueia o jogo inteiro para sempre nesta conta: suas três carreiras em paralelo, simular a temporada inteira de uma vez, patrocinadores sempre liberados e nenhum anúncio.';
  @override
  String get comprarCompletaColumnaGratis => 'Grátis';
  @override
  String get comprarCompletaColumnaCompleta => 'Completa';
  @override
  String get comprarCompletaFilaRanuras => 'Espaços de save';
  @override
  String get comprarCompletaFilaRanurasGratis => '1';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3';
  @override
  String get comprarCompletaFilaSimular => 'Simular a temporada inteira';
  @override
  String get comprarCompletaFilaSimularGratis => 'Não';
  @override
  String get comprarCompletaFilaSimularCompleta => 'Sim';
  @override
  String get comprarCompletaFilaPatrocinadores => 'Patrocinadores';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis =>
      'Um vídeo por temporada';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta =>
      'Sempre liberados';
  @override
  String get comprarCompletaFilaAnuncios => 'Anúncios';
  @override
  String get comprarCompletaFilaAnunciosGratis =>
      'A cada troca de temporada';
  @override
  String get comprarCompletaFilaAnunciosCompleta => 'Nenhum';
  @override
  String get comprarBtn => 'Comprar';
  @override
  String get restaurarCompraBtn => 'Restaurar compra';
  @override
  String get restaurarSinCompraPreviaMensaje =>
      'Nenhuma compra encontrada nesta conta.';
  @override
  String get avisoVersionCompletaTitulo => 'Isto é da versão completa';
  @override
  String get verVersionCompletaBtn => 'Ver a versão completa';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      'Este espaço é da versão completa: compre para levar suas três carreiras em paralelo.';
  @override
  String get premioMvpFinales => 'MVP das Finais';
  @override
  String get riesgoSegura => 'Segura';
  @override
  String get riesgoArriesgada => 'Arriscada';
  @override
  String get riesgoMuyArriesgada => 'Muito arriscada';
  @override
  String get situacionAspirante => 'Candidato ao título';
  @override
  String get situacionPlayoffs => 'Equipe de playoffs';
  @override
  String get verLogroJugador => 'Ver conquista';
  @override
  String get rolPrevistoJugadorLabel => 'Papel previsto';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => 'Estrela',
    RolPrevistoJugador.titular => 'Titular',
    RolPrevistoJugador.rotacion => 'Rotação',
    RolPrevistoJugador.suplente => 'Reserva',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '$minutos min/jogo previstos';
  @override
  String get situacionReconstruccion => 'Em reconstrução';
  @override
  String get convocatoriaTitulo => 'Convocação para a seleção';
  @override
  String get irConLaSeleccionBtn => 'Ir para a seleção';
  @override
  String get primasSeleccionJugador => 'Prêmios da seleção';
  @override
  String get primaCobradaSeleccionJugador => 'Prêmio recebido';
  @override
  String get descansarVeranoBtn => 'Recusar e descansar';
  @override
  String get retirarmeBtn => 'Me aposentar';
  @override
  String get retirarmeConfirmacion => 'Vai pendurar os tênis? Não tem volta.';
  @override
  String get seguirJugandoBtn => 'Continuar jogando';
  @override
  String get gananciasLabel => 'Ganhos';
  @override
  String get mejorMediaLabel => 'Melhor média';
  @override
  String get puestoDraftLabel => 'Draft';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      '$equipo escolheu você na posição $puesto do draft.';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias-$derrotas · $puestoº da conferência';
  @override
  String campeonDeLaLiga(String equipo) =>
      'Campeão: $equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '$puntos pontos por jogo nos playoffs';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      'Seu país conta com você: $torneo $anio. Se for, chegará mais cansado à temporada; se descansar, mais inteiro.';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas temporadas · $partidos jogos';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? 'Maior pontuador da história' : '$nº maior pontuador da história';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? 'Maior assistente da história' : '$nº maior assistente da história';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? 'Maior reboteiro da história' : '$nº maior reboteiro da história';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          'Fora dos playoffs',
        1 =>
          'Eliminados na primeira rodada',
        2 =>
          'Eliminados na semifinal de conferência',
        3 =>
          'Eliminados na final de conferência',
        4 =>
          'Vice-campeões',
        _ =>
          'Campeões da liga!',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          'Lesão leve: $partidos jogos fora',
        GravedadLesion.media =>
          'Lesão séria: $partidos jogos fora',
        GravedadLesion.grave =>
          'Lesão grave: $partidos jogos fora. Vai deixar marcas',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          'Uma lesão leve parou você por alguns dias',
        GravedadLesion.media =>
          'Uma lesão séria custou meses a você',
        GravedadLesion.grave =>
          'Uma lesão grave deixou você fora quase o ano todo',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          'Copa do Mundo',
        TorneoSeleccion.juegos =>
          'Torneio olímpico',
        TorneoSeleccion.eurobasket =>
          'EuroBasket',
        TorneoSeleccion.americup =>
          'AmeriCup',
        TorneoSeleccion.asiaCup =>
          'Copa da Ásia',
      };
  @override
  String nombreDePuesto(PuestoSeleccion puesto) => switch (puesto) {
        PuestoSeleccion.oro =>
          'Ouro',
        PuestoSeleccion.plata =>
          'Prata',
        PuestoSeleccion.bronce =>
          'Bronze',
        PuestoSeleccion.cuarto =>
          'Quarto lugar',
        PuestoSeleccion.cuartos =>
          'Eliminados nas quartas',
        PuestoSeleccion.grupos =>
          'Eliminados na fase de grupos',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          'Lenda da liga',
        VeredictoDeCarrera.estrella =>
          'Estrela da liga',
        VeredictoDeCarrera.titular =>
          'Titular de confiança',
        VeredictoDeCarrera.rotacion =>
          'Jogador de rotação',
        VeredictoDeCarrera.fondoDeArmario =>
          'A promessa que não vingou',
      };

  @override
  String get estiloDeJuego => 'Estilo de jogo';
  @override
  String get estiloAutomatico => 'Automático';
  @override
  String get estiloAutomaticoDetalle => 'O time joga do jeito que melhor combina com a sua escalação em cada partida.';
  @override
  String get mentalidad => 'Mentalidade';
  @override
  String get ritmo => 'Ritmo';
  @override
  String get encajaBien => 'Combina com o seu time';
  @override
  String get encajaNormal => 'Não ajuda nem atrapalha';
  @override
  String get encajaMal => 'Não combina com o seu time';
  @override
  String get tutorial => 'Tutorial';
  @override
  String get tutorialPregunta => 'Quer o tutorial?';
  @override
  String get tutorialPreguntaDetalle => 'Você joga uma temporada de verdade e cada tela é explicada na primeira vez que você entra.';
  @override
  String get tutorialSi => 'Sim, com tutorial';
  @override
  String get tutorialNo => 'Não precisa';
  @override
  String get tutorialDejar => 'Sair do tutorial';
  @override
  String get tutorialSiguiente => 'Tutorial · siga por aqui';
  @override
  String get tuTemporada => 'Sua temporada';
  @override
  String get resumenFinalGestion => "Resumo da carreira";
  @override
  String retiroPorLimite(int temporadas) => "Atingiste o limite de $temporadas temporadas. Chegou a hora de te retirares e celebrares o teu legado.";
  @override
  String get legadoRegistroAviso => "O histórico conta os jogos registados, sem estimar estatísticas anteriores a esta função.";
  @override
  String legadoTemporadas(int n) => "Temporadas: $n";
  @override
  String legadoPlantilla(int n) => "Jogadores na tua franquia: $n";
  @override
  String legadoTrofeos(int liga, int copa) => "Títulos: $liga · Taças: $copa";

  @override
  String get compartir => 'Compartilhar';
  @override
  String get noSePudoCompartir => 'Não foi possível compartilhar a imagem.';
  @override
  String get maximoAnotadorLabel => 'Cestinha';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Defensiva',
        Mentalidad.equilibrada => 'Equilibrada',
        Mentalidad.ofensiva => 'Ofensiva',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => 'Você sofre menos pontos, mas também faz menos. Para times que defendem melhor do que atacam.',
        Mentalidad.equilibrada => 'Nem fechado atrás nem todo aberto.',
        Mentalidad.ofensiva => 'Você faz mais pontos, mas também sofre mais. Para times que atacam melhor do que defendem.',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'Equilibrado',
        EstiloDeAtaque.triples => 'Bolas de três',
        EstiloDeAtaque.interior => 'Jogo interno',
        EstiloDeAtaque.estrella => 'Para a estrela',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => 'A bola roda sem procurar ninguém em especial.',
        EstiloDeAtaque.triples => 'Os arremessadores mandam. É preciso bom arremesso de fora em toda a rotação.',
        EstiloDeAtaque.interior => 'A bola vai para os alas-pivôs e pivôs. É preciso ter grandões que pontuem.',
        EstiloDeAtaque.estrella => 'Tudo passa pela sua estrela do ataque. Funciona se for muito melhor que o resto.',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Equilibrada',
        EstiloDeDefensa.perimetro => 'Perímetro',
        EstiloDeDefensa.interior => 'Garrafão',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => 'Defende igual fora e dentro.',
        EstiloDeDefensa.perimetro => 'Pressão nos arremessadores. É preciso ter bons defensores de perímetro.',
        EstiloDeDefensa.interior => 'O garrafão fica fechado. É preciso ter grandões que defendam.',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Lento',
        Ritmo.normal => 'Normal',
        Ritmo.rapido => 'Rápido',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => 'Menos posses e pernas mais descansadas. Bom para veteranos.',
        Ritmo.normal => 'O ritmo de sempre.',
        Ritmo.rapido => 'Mais posses e mais pontos para todos, mas os titulares cansam antes. Para times jovens.',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => 'Sem terminar',
        ResultadoEnPlayoffs.fuera => 'Fora dos playoffs',
        ResultadoEnPlayoffs.playIn => 'Eliminação no play-in',
        ResultadoEnPlayoffs.primeraRonda => 'Primeira rodada',
        ResultadoEnPlayoffs.semifinales => 'Semifinais de conferência',
        ResultadoEnPlayoffs.finalConferencia => 'Final de conferência',
        ResultadoEnPlayoffs.finalista => 'Vice-campeonato',
        ResultadoEnPlayoffs.campeon => 'Campeões',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      'Resultado: $victorias-$derrotas com $equipo em $temporada. Você faz melhor?';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: 'Escolha seu time',
            texto: 'A nota mostra a força de cada um. Com um time bom você briga pelo anel já; com um fraco terá que construir aos poucos. Aqui a presidência é sua: ninguém pode te demitir.'
          ),
        PasoTutorial.alineacion => (
            titulo: 'Sua escalação',
            texto: 'Cada posição tem um titular e um reserva. Use o botão de escalação automática para começar rápido e mude o que quiser. Depois de 34 minutos os jogadores cansam. Embaixo você escolhe suas estrelas e o sexto homem.'
          ),
        PasoTutorial.estilo => (
            titulo: 'Como seu time joga',
            texto: 'Nenhum estilo é melhor que outro: depende dos seus jogadores. A marca em cada opção diz se combina com o seu elenco. Se não quiser complicar, deixe em Automático.'
          ),
        PasoTutorial.patrocinadores => (
            titulo: 'Patrocinadores',
            texto: 'Todo verão você escolhe quem coloca dinheiro. O que derem se soma ao que você pode gastar em salários.'
          ),
        PasoTutorial.menu => (
            titulo: 'Seu escritório',
            texto: 'Daqui você comanda o time todo. Em cima vê como está indo e quanto paga em salários. Vou indicar por onde seguir, mas entre onde quiser: cada tela se explica na primeira vez.'
          ),
        PasoTutorial.entrenador => (
            titulo: 'O técnico',
            texto: 'Ajuda no ataque, na defesa ou no crescimento dos jovens. Você pode trocar, mas o salário sai do mesmo dinheiro dos jogadores.'
          ),
        PasoTutorial.clasificacion => (
            titulo: 'A classificação',
            texto: 'Os seis primeiros de cada conferência vão direto aos playoffs. Do sétimo ao décimo disputam as duas últimas vagas no play-in.'
          ),
        PasoTutorial.traspasos => (
            titulo: 'As trocas',
            texto: 'Escolha um time, o que dá e o que pede. Os salários precisam bater e cada time quer coisas diferentes: uns buscam jovens e escolhas do draft, outros querem ganhar já. O mercado fecha em fevereiro.'
          ),
        PasoTutorial.ofertas => (
            titulo: 'Ofertas recebidas',
            texto: 'Quando outro time quiser um dos seus jogadores, aparece aqui. Você pode aceitar, recusar ou pedir outra coisa em troca.'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: 'Agentes livres',
            texto: 'Aqui estão os jogadores sem time. Serve para tapar um buraco ou uma lesão longa, se ainda houver vaga e dinheiro para salários.'
          ),
        PasoTutorial.calendario => (
            titulo: 'O calendário',
            texto: 'É aqui que se joga. Vá jogo a jogo ou avance vários de uma vez. Se surgir algo importante, como uma lesão ou uma oferta, você recebe um aviso e decide.'
          ),
        PasoTutorial.nbaCup => (
            titulo: 'A copa',
            texto: 'Alguns jogos do começo da temporada também valem para a copa. Os melhores avançam ao mata-mata e disputam um título à parte.'
          ),
        PasoTutorial.allStar => (
            titulo: 'O All-Star',
            texto: 'Em fevereiro jogam os melhores de cada conferência. Aqui você acompanha a votação e, depois, o resultado do jogo.'
          ),
        PasoTutorial.resumen => (
            titulo: 'O resumo',
            texto: 'Seus números do ano: sequências, melhor e pior jogo e as estatísticas de cada jogador. Veja quem rende antes de renovar ou trocar.'
          ),
        PasoTutorial.premios => (
            titulo: 'Os prêmios',
            texto: 'O MVP e os outros prêmios da temporada regular. Dão prestígio, mas o que conta começa agora: os playoffs.'
          ),
        PasoTutorial.playoffs => (
            titulo: 'Os playoffs',
            texto: 'Séries melhor de sete: vence quem chegar primeiro a quatro. Você pode ir jogo a jogo. Antes de começar, confira a escalação por causa das lesões.'
          ),
        PasoTutorial.legado => (
            titulo: 'O legado',
            texto: 'A história do seu clube: lendas, camisas aposentadas e recordes. O que você ganhar fica aqui para sempre.'
          ),
        PasoTutorial.tarjeta => (
            titulo: 'Fim da temporada',
            texto: 'Este é o seu ano em uma imagem, pronta para mandar para quem quiser. Depois vem o verão: renovações, draft e contratações.'
          ),
        PasoTutorial.renovaciones => (
            titulo: 'As renovações',
            texto: 'O contrato destes jogadores está acabando. Quem não renovar sai de graça. Não precisa ficar com todos: guarde dinheiro para quem importa de verdade.'
          ),
        PasoTutorial.draft => (
            titulo: 'O draft',
            texto: 'Os melhores jovens, por turnos: os piores times escolhem antes. Olhe o potencial além da nota, porque eles levam alguns anos para chegar ao topo.'
          ),
        PasoTutorial.pretemporada => (
            titulo: 'Você já sabe jogar',
            texto: 'Assim fica seu time para o ano novo. O tutorial acaba aqui: agora é com você. Boa sorte!'
          ),
      };

  @override
  String get logros => 'Conquistas';

  @override
  String get logrosModoJugador => 'Conquistas de jogador';
  @override
  String get elegirModoPartida => 'Escolha o modo de jogo';
  @override
  String get logrosYLegadoJugador => 'Conquistas e legado';
  @override
  String get logrosGestion => 'Conquistas de gestão';
  @override
  String get salonFamaDetalleJugador => 'Os jogadores entram por mérito esportivo. Inaugure esta sala com o patrimônio das suas carreiras para exibir seus membros.';

  @override
  String get compararLeyendasJugador => 'Comparar lendas';

  @override
  String get partidosGaleriaJugador => 'Jogos disputados';

  @override
  String get patrimonioNetoJugador => 'Patrimônio líquido';

  @override
  String get asistenciasPorPartidoJugador => 'Assistências por jogo';

  @override
  String get rebotesPorPartidoJugador => 'Rebotes por jogo';

  @override
  String get equipoPersonalJugador => 'Equipe pessoal';

  @override
  String get equipoPersonalDetalleJugador => 'Um especialista para a próxima temporada. Sem renovação automática; cancele antes de avançar.';

  @override
  String get saldoCarreraJugador => 'Saldo da carreira';

  @override
  String get gastosPersonalJugador => 'Gasto com especialistas';

  @override
  String get reservaPersonalJugador => 'Reserva pendente';

  @override
  String get saldoLegadoJugador => 'Patrimônio líquido transferido ao legado';

  @override
  String get contratarJugador => 'Contratar';

  @override
  String get cancelarReservaJugador => 'Cancelar reserva';

  @override
  String get reservadoJugador => 'Reservado';

  @override
  String get ingresosBrutosJugador => 'Rendimentos totais';

  @override
  String get fisioterapiaJugador => 'Fisioterapia';

  @override
  String get fisioterapiaDetalleJugador => 'Reduz em 15% o risco base de lesão da temporada. Lesões ainda são possíveis.';

  @override
  String get preparacionJugador => 'Preparação técnica e física';

  @override
  String get preparacionDetalleJugador => 'Adiciona 1 ponto ao efeito de desenvolvimento anual, sem elevar o potencial oculto.';

  @override
  String get representacionJugador => 'Representação';

  @override
  String get representacionDetalleJugador => 'Melhora em 5% o valor de mercado para novos contratos, respeitando os limites salariais.';

  @override
  String get hazanasJugador => 'Feitos';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: 'Achado do draft', detalle: 'Entre no Hall da Fama após ser escolhido na segunda rodada.'),
    HazanaJugador.lealtad => (titulo: 'Uma só camisa', detalle: 'Aposente-se após 10 ou mais temporadas em uma única equipe.'),
    HazanaJugador.regreso => (titulo: 'De volta para casa', detalle: 'Volte à equipe da primeira temporada após jogar em outra.'),
    HazanaJugador.novatoCampeon => (titulo: 'Novato de ouro', detalle: 'Ganhe o campeonato na primeira temporada.'),
    HazanaJugador.dinastia => (titulo: 'Dinastia', detalle: 'Ganhe três campeonatos seguidos com a mesma equipe.'),
    HazanaJugador.tripleCorona => (titulo: 'Tríplice coroa', detalle: 'Ganhe o campeonato, MVP e MVP das Finais na mesma temporada.'),
    HazanaJugador.doblete => (titulo: 'Dobradinha', detalle: 'Ganhe a copa e o campeonato na mesma temporada.'),
    HazanaJugador.renacer => (titulo: 'Renascimento', detalle: 'Ganhe um campeonato ou MVP após uma temporada com lesão grave.'),
    HazanaJugador.oro => (titulo: 'Ouro nacional', detalle: 'Ganhe uma medalha de ouro com sua seleção.'),
    HazanaJugador.longevidad => (titulo: 'Incansável', detalle: 'Aposente-se aos 40 anos ou mais depois de jogar na liga.'),
    HazanaJugador.tripleDoble => (titulo: 'Triplo-duplo', detalle: 'Tenha médias de 10 pontos, 10 assistências e 10 rebotes em pelo menos 50 jogos.'),
    HazanaJugador.tresCoronas => (titulo: 'Três coroas', detalle: 'Ganhe campeonatos com três equipes diferentes.'),
  };

  @override
  String get museoJugador => 'Museu';

  @override
  String get museoSaldoJugador => 'Saldo disponível';

  @override
  String get museoSalasJugador => 'Salas abertas';

  @override
  String get museoNivelJugador => 'Nível';

  @override
  String get museoAbrirJugador => 'Inaugurar';

  @override
  String get museoAmpliarJugador => 'Ampliar';

  @override
  String get museoCompletoJugador => 'Nível máximo';

  @override
  String get museoSinPiezasJugador => 'Ainda não há peças para expor.';

  @override
  String get museoFondosJugador => 'Saldo insuficiente';

  @override
  String get museoPiezasJugador => 'Peças expostas';
  @override
  String get museoVitrinaBasicaJugador => 'Vitrine de bronze';
  @override
  String get museoVitrinaIluminadaJugador => 'Exposição iluminada';
  @override
  String get museoVitrinaMonumentalJugador => 'Exposição monumental';

  @override
  String get museoCampeonesJugador => 'Sala dos campeões';

  @override
  String get museoPremiosJugador => 'Prêmios individuais';

  @override
  String get museoFamaJugador => 'Hall da Fama';

  @override
  String get museoRecordsJugador => 'Sala de recordes';

  @override
  String get museoCamisetasJugador => 'Camisas lendárias';

  @override
  String get museoInternacionalJugador => 'Sala internacional';

  @override
  String get museoTemporadasJugador => 'Grandes temporadas';

  @override
  String get museoInmortalidadJugador => 'Salão da imortalidade';

  @override
  String get museoRequisitoEstatuaJugador => 'Hall da Fama e 5 títulos, 3 MVPs ou 30.000 pontos.';

  @override
  String get museoCopaJugador => 'Copa';

  @override
  String get logrosGlobalesJugador => 'Globais';

  @override
  String get logrosPorCarreraJugador => 'Por carreira';

  @override
  String get galeriaLeyendasJugador => 'Galeria de lendas';
  @override
  String get galeriaBasicaJugador => 'Galeria básica';
  @override
  String get galeriaCompletaJugador => 'Galeria completa';
  @override
  String get galeriaCompletaDetalleJugador => 'Desbloqueie fichas detalhadas, estatísticas, classificações e comparações de todas as suas lendas. Compra permanente com o património das carreiras.';

  @override
  String get carrerasCompletadasJugador => 'Carreiras concluídas';

  @override
  String get nacionalidadesCompletadasJugador => 'Nacionalidades concluídas';

  @override
  String get temporadasCompletadasJugador => 'Temporadas concluídas';

  @override
  String get sinCarrerasJugador => 'Ainda não há carreiras de jogador.';

  @override
  String get sinLeyendasJugador => 'Aposente um jogador para inaugurar a galeria.';

  @override
  String get campeonatosJugador => 'Campeonatos';

  @override
  String get elegirCarreraJugador => 'Escolher carreira';
  @override
  String get logrosDetalle => 'Medalhas pelo que você fizer em qualquer jogo salvo';
  @override
  String logroConseguido(int n) =>
      n == 1 ? 'Conquista desbloqueada!' : 'Conquistas desbloqueadas!';
  @override
  String nDeTotal(int llevas, int total) => '$llevas de $total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => 'Bronze',
        Medalla.plata => 'Prata',
        Medalla.oro => 'Ouro',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: 'Especialista em copas',
            texto: 'Ganhe a Copa'
          ),
        Logro.primerAnillo => (
            titulo: 'Primeiro anel',
            texto: 'Ganhe o anel'
          ),
        Logro.bicampeon => (
            titulo: 'Bicampeonato',
            texto: 'Ganhe dois anéis seguidos'
          ),
        Logro.doblete => (
            titulo: 'Dobradinha',
            texto: 'Ganhe o anel e a Copa no mesmo ano'
          ),
        Logro.dinastia => (
            titulo: 'Dinastia',
            texto: 'Ganhe três anéis seguidos'
          ),
        Logro.leyenda => (
            titulo: 'Lenda',
            texto: 'Ganhe dez anéis no mesmo jogo salvo'
          ),
        Logro.apisonadora => (
            titulo: 'Rolo compressor',
            texto: 'Vença 65 jogos de temporada regular'
          ),
        Logro.imparable => (
            titulo: 'Imparável',
            texto: 'Vença 15 jogos seguidos'
          ),
        Logro.paliza => (
            titulo: 'Goleada',
            texto: 'Vença um jogo por 40 pontos ou mais'
          ),
        Logro.historico => (
            titulo: 'Histórico',
            texto: 'Vença 74 jogos: ninguém fez isso na vida real'
          ),
        Logro.escoba => (
            titulo: 'Varrida',
            texto: 'Vença as Finais por 4-0'
          ),
        Logro.alLimite => (
            titulo: 'No limite',
            texto: 'Vença as Finais no jogo 7'
          ),
        Logro.remontada => (
            titulo: 'Virada',
            texto: 'Vença uma série que perdia por 3-1, como Cleveland em 2016'
          ),
        Logro.milagro => (
            titulo: 'Milagre',
            texto: 'Vença uma série que perdia por 3-0: ninguém fez isso na vida real'
          ),
        Logro.desdeElBarro => (
            titulo: 'Do fundo do poço',
            texto: 'Ganhe o anel entrando pelo play-in'
          ),
        Logro.numeroUno => (
            titulo: 'Número 1',
            texto: 'Faça a primeira escolha do draft'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'Fábrica de MVP',
            texto: 'Tenha o MVP da temporada no seu time'
          ),
        Logro.alTecho => (
            titulo: 'No teto do ginásio',
            texto: 'Aposente a camisa de alguém do seu time'
          ),
        Logro.hechoEnCasa => (
            titulo: 'Feito em casa',
            texto: 'Ganhe o anel com uma estrela que você escolheu no draft'
          ),
        Logro.roboDelDraft => (
            titulo: 'Roubo do draft',
            texto: 'Uma escolha sua de segunda rodada chega ao nível 85'
          ),
        Logro.llenoDePremios => (
            titulo: 'Estante cheia',
            texto: 'Ganhe três prêmios individuais no mesmo ano'
          ),
        Logro.ojoDeLeyenda => (
            titulo: 'Olho de lenda',
            texto: 'Alguém que você escolheu no draft entra no Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: 'Do fundo ao topo',
            texto: 'Ganhe o anel no máximo três anos depois de ficar entre os cinco piores'
          ),
        Logro.todaUnaVida => (
            titulo: 'Uma vida inteira',
            texto: 'Complete 20 temporadas com o mesmo time'
          ),
        Logro.sinTraspasos => (
            titulo: 'Sem trocas',
            texto: 'Ganhe o anel sem ter feito nenhuma troca no jogo salvo'
          ),
        Logro.ultimaBala => (
            titulo: 'Última bala',
            texto: 'Ganhe o anel com cinco titulares acima de 32 anos'
          ),
        Logro.sinEstrellas => (
            titulo: 'Sem estrelas',
            texto: 'Ganhe o anel sem ninguém acima do nível 88'
          ),
        Logro.guarderia => (
            titulo: 'Jardim de infância',
            texto: 'Ganhe o anel sem ninguém acima de 25 anos na rotação'
          ),
        Logro.ahorrador => (
            titulo: 'Mão fechada',
            texto: 'Ganhe o anel sem passar do teto salarial'
          ),
        Logro.soloCantera => (
            titulo: 'Só da casa',
            texto: 'Ganhe o anel com cinco titulares que você escolheu no draft'
          ),
        Logro.maestroTactico => (
            titulo: 'Mestre tático',
            texto: 'Ganhe um anel com cada estilo de ataque'
          ),
        Logro.reyDelEste => (
            titulo: 'Domínio do Leste',
            texto: 'Ganhe o anel com os 15 times do Leste'
          ),
        Logro.reyDelOeste => (
            titulo: 'Domínio do Oeste',
            texto: 'Ganhe o anel com os 15 times do Oeste'
          ),
        Logro.losTreinta => (
            titulo: 'Os 30',
            texto: 'Ganhe o anel e a Copa com os 30 times'
          ),
      };

  @override
  String eligesA(String nombre) => 'Escolher $nombre?';
  @override
  String get elegirBtn => 'Escolher';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo escolhe $nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: 'Ainda vivos!',
            texto: 'Falta um jogo para entrar nos playoffs.'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: 'Uma última chance',
            texto: 'Vocês perderam, mas há outro jogo pela última vaga. Se vencerem, estão dentro.'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: 'Nos playoffs!',
            texto: 'O play-in ficou para trás. Agora é melhor de sete.'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: 'Nas semifinais!',
            texto: 'Primeira rodada superada. Restam oito times.'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: 'Na final de conferência!',
            texto: 'Só restam quatro times.'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: 'Nas Finais!',
            texto: 'O título da conferência é de vocês. Falta o último passo: o anel.'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: 'Fora por um jogo',
            texto: 'O play-in não perdoa: a temporada acaba aqui.'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: 'Acabou na primeira rodada',
            texto: 'Chegar aos playoffs já foi algo. Ano que vem tem mais.'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: 'O caminho acaba nas semifinais',
            texto: 'Vocês estavam entre os oito melhores. Falta mais um passo.'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: 'A um passo das Finais',
            texto: 'A final de conferência escapa. Poucas derrotas doem tanto.'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: 'Tão perto do anel',
            texto: 'Finais perdidas. Este time ficou a um triz de ganhar tudo.'
          ),
      };

  @override
  String get porQueHasGanado =>
      'Por que você venceu';
  @override
  String get porQueHasPerdido =>
      'Por que você perdeu';
  @override
  String get queHaPesado =>
      'O que pesou nestes jogos';
  @override
  String get puntosDeCadaCosa =>
      'Pontos que cada coisa deu ou tirou de você';
  @override
  String get puntosPorPartido =>
      'Pontos que cada coisa dá ou tira de você, em média por jogo';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => 'Nível do elenco',
        FactorDePartido.bajas => 'Lesões',
        FactorDePartido.puestos => 'Jogadores fora de posição',
        FactorDePartido.cansancio => 'Cansaço',
        FactorDePartido.entrenador => 'Treinador',
        FactorDePartido.estilo => 'Estilo de jogo',
        FactorDePartido.campo => 'Fator casa',
        FactorDePartido.aciertoPropio => 'Sua pontaria',
        FactorDePartido.aciertoRival => 'A pontaria do rival',
        FactorDePartido.prorroga => 'Prorrogação',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          'O rival tem um elenco melhor. Isso leva tempo: trocas, draft e agentes livres.',
        FactorDePartido.bajas =>
          'Os lesionados fazem falta. Um banco mais forte cobriria a ausência.',
        FactorDePartido.puestos =>
          'Há jogadores fora de posição. Revise as posições na escalação.',
        FactorDePartido.cansancio =>
          'Seu time está mais cansado que o rival. Divida os minutos: a partir de 34 começa a pesar.',
        FactorDePartido.entrenador =>
          'O treinador rival tira mais do time dele. Um melhor daria pontos a você toda noite.',
        FactorDePartido.estilo =>
          'Seu estilo não combina com seus jogadores. No automático, é escolhido o que melhor combina.',
        _ => '',
      };
}
