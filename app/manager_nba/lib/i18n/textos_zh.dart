part of 'textos.dart';

/// 简体中文 (chino simplificado).
///
/// Se usan los términos que emplea la prensa china de la NBA: 常规赛
/// (temporada regular), 季后赛 (playoffs), 自由球员 (agente libre),
/// 工资帽 (tope salarial), 主教练 (entrenador principal).
///
/// AVISO DE FUENTE: el juego se compila con `--no-web-resources-cdn` para
/// poder jugarse sin conexión, así que CanvasKit no puede descargarse las
/// fuentes CJK de Google al vuelo. Si estos caracteres salen como
/// cuadraditos en la web, hay que empaquetar una fuente con glifos chinos
/// (ver la nota en docs/plan.md). En Android e iOS los coge del sistema.
class TextosZh extends Textos {
  const TextosZh();

  @override
  TextosDeEventos get eventos => const EventosZh();

  @override
  Map<String, TextoContextoJugador> get eventosContextoJugador => contextoJugadorZh;

  @override
  String get aceptar => '确定';
  @override
  String get cancelar => '取消';
  @override
  String get cerrar => '关闭';
  @override
  String get guardar => '保存';
  @override
  String get continuar => '继续';
  @override
  String get si => '是';
  @override
  String get no => '否';
  @override
  String get cargando => '加载中…';

  @override
  String get nuevaPartida => '新游戏';
  @override
  String get ajustes => '设置';
  @override
  String get volverASurtres => '返回 Surtres Studios';
  @override
  String get elegirEquipo => '选择你的球队';
  @override
  String get sobrescribir => '覆盖';
  @override
  String get ranuraOcupada => '该存档位已有游戏进度';
  @override
  String get avisoSobrescribir => '如果继续，此处保存的进度将被删除。';

  @override
  String get modoOscuro => '深色模式';
  @override
  String get modoOscuroDetalle => '用灰色和黑色代替亮白色';
  @override
  String get idioma => '语言';
  @override
  String get idiomaDetalle => '整个游戏的语言';

  @override
  String get calendario => '赛程';
  @override
  String get calendarioDetalle => '查看赛季并模拟比赛';
  @override
  String get tuEquipo => '你的球队';
  @override
  String get tuEquipoDetalle => '阵容与首发';
  @override
  String get entrenador => '主教练';
  @override
  String get banquilloVacante => '你的教练席空缺';
  @override
  String get clasificacion => '排名';
  @override
  String get clasificacionDetalle => '球队与数据领跑者';
  @override
  String get mercado => '市场';
  @override
  String get traspasos => '交易';
  @override
  String get traspasosDetalle => '与联盟其他球队谈交易';
  @override
  String get ofertasRecibidas => '收到的报价';
  @override
  String get agenciaLibre => '自由球员市场';
  @override
  String get agenciaLibreDetalle => '无球队球员与薪资空间';
  @override
  String get competicion => '赛事';
  @override
  String get nbaCup => '联盟杯';
  @override
  String get allStar => '全明星';
  @override
  String get allStarDetalle => '投票、全明星赛与最有价值球员';
  @override
  String get resumenTemporada => '赛季总结';
  @override
  String get resumenTemporadaDetalle => '战绩、全部比赛与场均数据';
  @override
  String get playoffs => '季后赛';
  @override
  String get premios => '奖项';
  @override
  String get legado => '传承';

  @override
  String get record => '战绩';
  @override
  String get masaSalarial => '薪资总额';
  @override
  String get temporada => '赛季';

  @override
  String get sinEntrenador => '没有主教练';
  @override
  String get sinEntrenadorDetalle => '你的球队没有主教练。请从下面的名单中签一位。';
  @override
  String get despedir => '解雇';
  @override
  String get contratar => '签约';
  @override
  String get negociar => '谈判';
  @override
  String get ofrecer => '报价';
  @override
  String get sueldo => '年薪';
  @override
  String get duracion => '合同年限';
  @override
  String get ataque => '进攻';
  @override
  String get defensa => '防守';
  @override
  String get desarrollo => '培养';
  @override
  String get habilidadesDelEntrenador => '教练技能';
  @override
  String get modoEntrenadorOpcion => '教练模式';
  @override
  String get nombreEntrenadorUsuario => '教练姓名';
  @override
  String get puntosEntrenadorDisponibles => '可用点数';
  @override
  String get puntosEntrenadorLibres => '自由点数';
  @override
  String get grupoGestion => '管理';
  @override
  String get grupoDesarrollo => '培养';
  @override
  String get grupoAtaque => '进攻';
  @override
  String get grupoTactica => '战术';
  @override
  String get inicioEntrenadorLibre => '自由生涯';
  @override
  String get inicioEntrenadorLibreDetalle => '选择任意球队。';
  @override
  String get inicioEntrenadorRealista => '真实生涯';
  @override
  String get inicioEntrenadorRealistaDetalle => '从实力最弱的四支球队之一开始。';
  @override
  String get inicioEntrenadorRetos => '挑战';
  @override
  String get inicioEntrenadorRetosDetalle => '选择三支球队之一，在期限内完成重建目标。';
  @override
  String get inicioEntrenadorEmergencia => '救火教练';
  @override
  String get inicioEntrenadorEmergenciaDetalle => '等待赛季中有球队需要新教练。';
  @override
  String get objetivoVictoriasEntrenador => '胜场目标';
  @override
  String get plazoEntrenador => '赛季';
  @override
  String get busquedaEntrenador => '寻找执教机会';
  @override
  String get avanzarSemanaEntrenador => '推进一周';
  @override
  String get sinVacantesEntrenador => '目前没有空缺';
  @override
  String get perfilEntrenadorUsuario => '我的资料';
  @override
  String get ofertasVeranoEntrenador => '夏季执教邀约';
  @override
  String get continuidadEntrenador => '留在目前球队';
  @override
  String get buscarOtroBanquillo => '寻找其他执教机会';
  @override
  String get prestigioEntrenador => '声望';
  @override
  String get confianzaDirectivaEntrenador => '管理层信任';
  @override
  String get avisoUltimatumTecnico => "管理层要求改善战绩。你还有时间作出调整。";
  @override
  String get avisoDespidoTecnico => "管理层已终止你的合同。你可以寻找新的执教机会。";
  @override
  String get bandejaTecnico => "收件箱";
  @override
  String get vestuarioTecnico => "更衣室";
  @override
  String get satisfaccionTecnico => "满意度";
  @override
  String get relacionTecnico => "与教练关系";
  @override
  String get mensajesVaciosTecnico => "暂无消息。";
  @override
  String get marcarLeidoTecnico => "标记为已读";
  @override
  String get respuestaGuardadaTecnico => "回复已保存";
  @override
  String get mensajeArchivoTecnico => "已归档消息";
  @override
  String get mensajeNuevoTecnico => "新消息";
  @override
  String get bienvenidaTecnico => "管理层欢迎你加入球队。";
  @override
  String get cierreTraspasosTecnico => "交易截止日临近。是否需要寻找补强？";
  @override
  String get cierreAgenciaTecnico => "自由球员市场即将关闭。是否需要寻找补强？";
  @override
  String get pedirRefuerzoTecnico => "请求补强";
  @override
  String get mantenerPlantillaTecnico => "保留阵容";
  @override
  String get quejaMinutosTecnico => "认为自己在轮换中的角色不足。";
  @override
  String get peleaTecnico => "角色与战绩引发了更衣室争执。";
  @override
  String get criticaTecnico => "因战绩不佳而质疑球队打法。";
  @override
  String get prensaTecnico => "媒体询问球队的连胜表现。";
  @override
  String get revisarMinutosTecnico => "倾听并检查上场时间（关系提升）";
  @override
  String get mantenerRolTecnico => "维持角色（关系可能恶化）";
  @override
  String get mediarTecnico => "调解双方（关系提升）";
  @override
  String get apoyarPrimeroTecnico => "支持第一位球员（另一位可能不满）";
  @override
  String get escucharCriticaTecnico => "倾听并考虑调整（关系提升）";
  @override
  String get defenderSistemaTecnico => "坚持体系（可能引起不满）";
  @override
  String get repartirMeritoTecnico => "肯定球队（信任提升）";
  @override
  String get asumirMeritoTecnico => "强调个人工作（信任风险）";
  @override
  String get abrirBandejaTecnico => "打开收件箱";
  @override
  String get avisoMercadoTecnico => "管理层希望在市场关闭前听取你的意见。";
  @override
  String get avisoVestuarioTecnico => "更衣室出现需要处理的情况。";
  @override
  String get pausarMercadoTecnico => "市场截止前提醒";
  @override
  String get pausarGravesTecnico => "严重冲突提醒";
  @override
  String get directorDeportivoTecnico => "球队管理层";
  @override
  String get peticionesTecnico => "请求";
  @override
  String get solicitudFichajeTecnico => "请求签约球员";
  @override
  String get solicitudPuestoTecnico => "指定位置补强";
  @override
  String get solicitudSalidaTecnico => "建议送走球员";
  @override
  String get solicitudRenovarTecnico => "请求续约";
  @override
  String get solicitudImprescindibleTecnico => "标记核心球员";
  @override
  String get solicitudDraftTecnico => "选秀优先位置";
  @override
  String get buscarJugadorTecnico => "搜索球员";
  @override
  String get enviarPeticionTecnico => "发送请求";
  @override
  String get confirmarPeticionTecnico => "管理层将评估请求，并在可行时完成交易。";
  @override
  String get peticionRealizadaTecnico => "交易已完成";
  @override
  String get peticionPrioridadTecnico => "已接受优先要求";
  @override
  String get peticionPresupuestoTecnico => "预算不足";
  @override
  String get peticionAcuerdoTecnico => "没有可行交易";
  @override
  String get peticionNoPrioridadTecnico => "并非管理层优先事项";
  @override
  String get peticionMercadoCerradoTecnico => "市场已关闭";
  @override
  String get peticionPlantillaTecnico => "阵容已满";
  @override
  String get peticionJugadorTecnico => "该球员无法参与此交易";
  @override
  String get peticionProtegidoTecnico => "管理层已同意保留球员";
  @override
  String get peticionPendienteTecnico => "等待回复";
  @override
  String get sinPeticionesTecnico => "尚未发送请求。";
  @override
  String get peticionNoAprobadaTecnico => "管理层未批准你的请求。";
  @override
  String get entrenamientosTecnico => "训练";
  @override
  String get planGeneralTecnico => "全队训练计划";
  @override
  String get trabajoIndividualTecnico => "个人训练";
  @override
  String get focoEquilibradoTecnico => "均衡";
  @override
  String get focoAtaqueTecnico => "进攻";
  @override
  String get focoDefensaTecnico => "防守";
  @override
  String get focoTiroTecnico => "投篮";
  @override
  String get focoJuvenilTecnico => "青年培养";
  @override
  String get focoRecuperacionTecnico => "恢复";
  @override
  String get sinIndividualTecnico => "无个人训练";
  @override
  String get progresoEntrenoTecnico => "训练进度";
  @override
  String get mejorasEntrenoTecnico => "本赛季获得的属性点";
  @override
  String get entrenoLimiteTecnico => "最多三名球员进行个人训练，提升循序渐进。";
  @override
  String get entrenoDescRecuperacionTecnico => "恢复训练可改善比赛状态，但不会增加属性点。";
  @override
  String get autonomiaEntrenadorDetalle => "你可以建议阵容和上场时间，教练决定最终轮换、打法和角色。";
  @override
  String get sugerirRotacionEntrenador => "建议轮换";
  @override
  String get sugerenciaAceptadaEntrenador => "教练接受了你的阵容和上场时间建议。";
  @override
  String get sugerenciaAjustadaEntrenador => "教练根据球队需求调整了你的建议，请查看轮换结果。";
  @override
  String get rolesDecididosEntrenador => "教练决定的角色";
  @override
  String get diferenciaObjetivoEntrenador => '与目标的差距';
  @override
  String get negociarObjetivoEntrenador => '协商目标';
  @override
  String get margenObjetivoEntrenador => '额外薪资空间';
  @override
  String get objetivoPropuestoEntrenador => '建议目标';
  @override
  String get afinidadHistorica => '历史风格契合度';
  @override
  String get filosofiaHistorica => '球队历史理念';
  @override
  String get filosofiaFlexible => '灵活';
  @override
  String nombreHabilidadEntrenador(HabilidadEntrenador habilidad) =>
      switch (habilidad) {
        HabilidadEntrenador.labia => '管理层影响力',
        HabilidadEntrenador.liderazgo => '领导力',
        HabilidadEntrenador.preparacionFisica => '体能训练',
        HabilidadEntrenador.desarrolloJuvenil => '青年球员培养',
        HabilidadEntrenador.tecnicaIndividual => '投篮与个人技术',
        HabilidadEntrenador.entrenamientoDefensivo => '防守训练',
        HabilidadEntrenador.tiroExterior => '外线投篮',
        HabilidadEntrenador.juegoInterior => '内线进攻',
        HabilidadEntrenador.juegoColectivo => '团队进攻',
        HabilidadEntrenador.defensaExterior => '外线防守',
        HabilidadEntrenador.defensaInterior => '内线防守',
        HabilidadEntrenador.controlDelRitmo => '节奏控制',
      };
  @override
  String get equilibrado => '均衡型';
  @override
  String get especialistaAtaque => '进攻专家';
  @override
  String get especialistaDefensa => '防守专家';
  @override
  String get formadorDeJovenes => '青年培养型';
  @override
  String get loQuePuedesOfrecer => '你能提供的上限';
  @override
  String get topeDeLaFranquicia => '球队工资帽';
  @override
  String get finiquitos => '已解雇教练的买断费';
  @override
  String get aceptariaLaOferta => '他会接受这份报价。';
  @override
  String get todaviaNo => '还不行。更多的钱或更长的合同也许能让他改变主意。';
  @override
  String get noVaAAceptar => '他不会接受：你的球队离他的要求太远，钱也解决不了。';

  @override
  String anios(int n) => '$n 个赛季';
  @override
  String alAnio(String importe) => '每年 $importe';

  @override
  String get pestanaEquipos => '球队';
  @override
  String get pestanaJugadores => '球员';
  @override
  String get conferenciaEste => '东部';
  @override
  String get conferenciaOeste => '西部';
  @override
  String get fronteraPlayIn => '附加赛';
  @override
  String get fronteraFueraDePlayoffs => '无缘季后赛';
  @override
  String get ordenPuntos => '得分';
  @override
  String get ordenAsistencias => '助攻';
  @override
  String get ordenRebotes => '篮板';
  @override
  String get sinPartidosJugados => '目前还没有比赛进行';
  @override
  String edadJugador(int n) => '$n岁';
  @override
  String mediaJugador(int n) => '综合评分$n';
  @override
  String get estaTemporada => '本赛季';
  @override
  String get todaviaNoHaJugado => '尚未出场';
  @override
  String get contrato => '合同';
  @override
  String get intentarTraspasar => '尝试交易';
  @override
  String traspasoCerradoCon(String equipo) => '已与$equipo完成交易。';
  @override
  String get fechaLimiteTraspasosPasada => '交易截止日期已过，本赛季无法再完成任何交易。';

  @override
  String get tituloConferenciaEste => '东部联盟';
  @override
  String get tituloConferenciaOeste => '西部联盟';

  @override
  String comoFicharA(String nombre) => '怎样签下$nombre？';
  @override
  String get sinConQueConvencerles =>
      '你现在拿不出有说服力的筹码：无论是阵容还是选秀权，都不足以在不伤筋动骨的情况下打动对方。';

  @override
  String get campeonesDeLaNba => '总冠军';
  @override
  String get campeonesDeLaCup => '联盟杯总冠军';
  @override
  String get exclamacionCampeones => '总冠军！';
  @override
  String seLlevaElTitulo(String nombre) => '$nombre夺得冠军。';
  @override
  String get enhorabuenaAnillo => '恭喜！你们做到了：冠军戒指到手了。下个赛季要开始卫冕了。';
  @override
  String get enhorabuenaCup => '恭喜！你们赢得了联盟杯。冠军戒指是另一回事——赛季还在继续。';
  @override
  String get aCelebrarlo => '庆祝一下！';
  @override
  String mvpDeLasFinales(String nombre) => '总决赛MVP·$nombre';
  @override
  String partidosDeSerie(int n) => '$n场';
  @override
  String get verEstadisticas => '查看数据';
  @override
  String get confirmarSimularTitulo => '模拟到这一天？';
  @override
  String get seJugaraProximoPartido => '将进行你的下一场比赛。';
  @override
  String seJugaranDeUnaVez(int partidos, int dia, int mes) =>
      '截至$mes月$dia日剩余的$partidos场比赛将一次性模拟完成。';
  @override
  String get simular => '模拟';
  @override
  String finalCupVs(String enfrentamiento) => '联盟杯决赛——$enfrentamiento';
  @override
  String get tituloEventoFinAgenciaLibre => '自由市场结束';
  @override
  String get tituloEventoFechaLimiteTraspasos => '交易截止日';
  @override
  String get tituloEventoAllStar => '全明星周末';
  @override
  String get descEventoFinAgenciaLibre => '从现在起，将无法再签下自由球员。';
  @override
  String get descEventoFechaLimiteTraspasos => '本赛季最后交易日。';
  @override
  String get descEventoAllStar => '本周末你没有比赛。趁这个机会看看联盟排名吧。';
  @override
  List<String> get nombresMeses => [
    '1月',
    '2月',
    '3月',
    '4月',
    '5月',
    '6月',
    '7月',
    '8月',
    '9月',
    '10月',
    '11月',
    '12月',
  ];
  @override
  List<String> get diasSemanaAbrev => ['一', '二', '三', '四', '五', '六', '日'];
  @override
  String get simularUnPartido => '模拟1场比赛';
  @override
  String get unaSemana => '1周';
  @override
  String get simularUnaSemana => '模拟1周';
  @override
  String get unMes => '1个月';
  @override
  String get simularUnMes => '模拟1个月';
  @override
  String get simularTemporadaEntera => '模拟整个赛季';
  @override
  String get verBracketCompleto => '查看完整对阵图';
  @override
  String get empezarSiguienteTemporada => '开始下个赛季';
  @override
  String get simularPartidoDePlayoffs => '模拟季后赛比赛';
  @override
  String get noClasificasteAPlayoffs => '本赛季你未能晋级季后赛。';
  @override
  String get simularRestoDePlayoffs =>
      '模拟剩余季后赛';
  @override
  String get eliminadoDeLosPlayoffs =>
      '你已被淘汰。可以模拟剩余比赛，看看谁能夺冠。';
  @override
  String get laLigaSeMueve =>
      '联盟正在变动……';
  @override
  String get dineroDisponible =>
      '可用资金';
  @override
  String elTopeSalarialEs(String tope) =>
      '工资帽为$tope。';
  @override
  String get serieDecididaFaltaResto =>
      '你的系列赛已经结束——还需要等对阵图的其余部分揭晓，才能知道你的下一个对手。';
  @override
  String get simularRestoDeRonda => '模拟本轮剩余比赛';

  @override
  String ofertaTitulo(int n) => n == 1 ? '你收到了一份报价' : '你有多份报价';
  @override
  String ofertaMensaje(int n) =>
      n == 1 ? '一支球队询问了你的一名球员，并提出了报价。' : '有$n支球队询问了你的球员。';
  @override
  String get masTarde => '稍后再看';
  @override
  String verOfertaBoton(int n) => '查看报价';
  @override
  String get preguntaSeguirSimulando => '你已经到达本赛季的这个截止日期。要继续模拟，还是暂停进行操作？';
  @override
  String get irAAgenciaLibre => '前往自由市场';
  @override
  String get irATraspasos => '前往交易';
  @override
  String get seguirSimulando => '继续模拟';
  @override
  String get allStarWeekendMayus => 'ALL STAR WEEKEND';
  @override
  String resultadoAllStar({
    required bool esteGana,
    required int local,
    required int visitante,
    String? mvp,
  }) =>
      '全明星赛已经结束。${esteGana ? "东部" : "西部"}以$local-$visitante赢得比赛。${mvp == null ? "" : "\n\n全场MVP：$mvp。"}';
  @override
  String get verFinDeSemana => '查看全明星周末';
  @override
  String finalCupProgramada(String fecha) => '你晋级联盟杯决赛了！比赛在$fecha进行：模拟到那一天即可。';
  @override
  String fechaCorta(int dia, int mes) => '${nombresMeses[mes - 1]}$dia日';

  @override
  String get sinPartidosTitulo => '没有比赛';
  @override
  String resumenPartidos(int n, int ganados, int perdidos) {
    final g = ganados;
    final p = perdidos;
    return '$n场比赛·$g胜$p负';
  }

  @override
  String get lesionesActivasAhora => '当前的伤病情况';
  @override
  String get verLosPremios => '查看奖项';

  @override
  String get playoffsSeSiembranAlTerminar => '常规赛（82场）结束后将生成季后赛对阵。';
  @override
  String get verCelebracion => '查看庆祝';
  @override
  String get siguienteTemporadaBtn => '下个赛季';
  @override
  String get resolverPlayIn => '完成附加赛';
  @override
  String get simularRondaCompleta => '模拟整轮比赛';
  @override
  String get bracketTitulo => '对阵图';
  @override
  String get primeraRondaEsperaPlayIn => '附加赛决出7号种子和8号种子之前，第一轮不会开始。';
  @override
  String get playInGanadorEntra7 => '胜者获得7号种子';
  @override
  String get playInPerdedorEliminado => '负者被淘汰';
  @override
  String get playInGanadorEntra8 => '胜者获得8号种子';
  @override
  String get conferenciaOesteTitulo => '西部联盟';
  @override
  String get conferenciaEsteTitulo => '东部联盟';
  @override
  String get sinPlayIn => '无附加赛';
  @override
  String get jugarBtn => '开始';
  @override
  String get porJugar => '待进行';
  @override
  String get rondaPrimeraRonda => '第一轮';
  @override
  String get rondaSemifinalConferencia => '联盟半决赛';
  @override
  String get rondaFinalConferencia => '联盟决赛';
  @override
  String get rondaFinalNba => '总决赛';
  @override
  List<String> get nombresDeRondaBracket => [
    '第一\n轮',
    '半决赛',
    '西部\n决赛',
    '联盟\n总决赛',
    '东部\n决赛',
    '半决赛',
    '第一\n轮',
  ];
  @override
  String get esperandoAlPlayIn => '等待附加赛结果';
  @override
  String get porDefinir => '待定';

  @override
  String despedirConfirmacion(String nombre) => '解雇$nombre？';
  @override
  String despedirConTiempoRestante(int anios, String importe) =>
      '他的合同还剩$anios个赛季，这笔钱你必须照付：$importe在合同到期前都无法用来签下他的继任者。';
  @override
  String get despedirSinContrato => '他将成为自由身，可以与任何球队签约。在你找到新教练之前，你的球队将没有教练执教。';
  @override
  String get ficharPorElMinimoBtn => '以底薪签约';
  @override
  String get noHayEntrenadorSinEquipo => '目前没有无球队的教练';
  @override
  String get dirigiendoAOtroEquipo => '正在执教其他球队';
  @override
  String get sePuedeOfertarPeroTrabajo =>
      '你可以向他们发出报价，但他们已有工作在身：需要开出更有诚意的条件才能说服他们，而且你挖走教练的球队会立刻寻找替代人选。';
  @override
  String get avisoObligatorioTexto =>
      '没有教练无法继续比赛。请签下一位教练：如果没有中意的人选或预算不够，你随时可以以底薪签下一位。';
  @override
  String mediaDeTuEquipoEs(int n) =>
      '你球队的平均能力值是$n。教练越出色，对球队前景的要求就越高——金钱只能弥补部分差距。';
  @override
  String pideAlAnioYTemporadas(String importe, int anios) =>
      '要求年薪$importe，合同$anios个赛季。';
  @override
  String noLlegaMasaSalarial(String importe) => '你的薪资空间不够：最多只能提供$importe。';
  @override
  String get tuEntrenadorLabel => '你的教练';
  @override
  String get masaSalarialConBanquillo => '薪资总额（含教练组）';
  @override
  String get porEncimaDelTopeSoloMinimo => '你已经超过薪资帽：只能以底薪签约。';
  @override
  String get sueldoEntrenadorCuentaEnMasa => '教练的薪水计入你的薪资总额：在这里花掉的钱就不能用来签球员了。';
  @override
  String contratoResumen(String importeAlAnio, String duracion) =>
      '$importeAlAnio·合同$duracion';
  @override
  String trayectoriaEstaTemporada(int victorias, int derrotas) =>
      '本赛季：$victorias胜$derrotas负';
  @override
  String temporadasDirigiendo(int n) => '执教$n个赛季';
  @override
  String anillos(int n) => '$n枚戒指';
  @override
  String entrenadorDelAnio(int n) => '$n次最佳教练';
  @override
  String dirigeAEquipo(String apodo) => '正在执教$apodo';
  @override
  String pideImportePorAnios(String importe, int anios) => '要求$importe×$anios年';
  @override
  String get noCabeEnPresupuesto => '超出你的教练组预算';
  @override
  String get proyectoLeQuedaLejos => '你的球队前景与他的期望相差太远';
  @override
  String get asuPrecioNo => '按他要的价钱他会拒绝；给更多钱也许有机会';
  @override
  String get volver => '返回';
  @override
  String get elegirEsteEquipo => '选择这支球队';

  @override
  String mediaDelEquipo(int n) => '球队平均值：$n';
  @override
  String get torneoDeMitadDeTemporada => '赛季中期锦标赛';
  @override
  String get campeonNba => '总冠军';

  @override
  String descripcionHueco(bool esTitular, String nombrePosicion) =>
      esTitular ? '$nombrePosicion首发' : '$nombrePosicion替补';
  @override
  String get tituloTitular => '首发';
  @override
  String get tituloSuplente => '替补';
  @override
  Map<String, String> get nombresDePosiciones => {
    'PG': '控球后卫 (PG)',
    'SG': '得分后卫 (SG)',
    'SF': '小前锋 (SF)',
    'PF': '大前锋 (PF)',
    'C': '中锋 (C)',
  };
  @override
  String get minutosTitularLabel => '首发时间：';

  @override
  String avisoCansancio(int minutos, int porCiento) =>
      '超过$minutos分钟会疲劳：表现下降$porCiento%';

  @override
  String get porEncimaDelLimiteDeLujo => '超过奢侈线';
  @override
  String fueraPorLesion(String nombres) => '因伤缺阵：$nombres';
  @override
  String get alinearAutomaticamenteBtn => '自动排阵';
  @override
  String get pestanaAlineacion => '阵容';
  @override
  String get pestanaEstadisticas => '数据统计';
  @override
  String get tusPicksDeDraft => '你的选秀权';
  @override
  String get empezarTemporadaBtn => '开始赛季';
  @override
  String get guardarRotacionBtn => '保存阵容';
  @override
  String get elegirJugadorPlaceholder => '——选择球员——';
  @override
  String lesionConDetalle(String motivo, int partidos, String fecha) =>
      '$motivo（$partidos场）——预计$fecha复出——期间由替补出场';
  @override
  String get fueraDeSusDosPosiciones => '不在其擅长的两个位置（表现会略差）';
  @override
  String get sinPartidosJugadosTemporada => '本赛季尚未出场';
  @override
  String get estrellaAtaqueLabel => '进攻核心';
  @override
  String get estrellaDefensaLabel => '防守核心';
  @override
  String get sextoHombreLabel => '第六人';
  @override
  String get ningunaOpcion => '无';
  @override
  String get faltaAlineacionAviso => "请补齐阵容：每个位置都需要首发和替补。";
  @override
  String get faltanRolesAviso => "还需要选出进攻核心、防守核心和第六人。";
  @override
  String get sinPicksPropios => '你没有属于自己的选秀权了：全部交易出去了。';
  @override
  String get traspasadoATiPorOtroEquipo => '由其他球队交易而来';
  @override
  String get quintetoInicial => '首发五人';
  @override
  String get rotacionCompleta => '完整轮换';

  @override
  String nombreConPosicionYMedia(String nombre, String posicion, int media) =>
      '$nombre（$posicion，综合评分$media）';
  @override
  String yaAsignadoIntercambio(String descripcionHueco) =>
      '目前是$descripcionHueco——将互换位置';
  @override
  String get tituloTusPicksDeDraft => '你的选秀权';

  @override
  String lesionSimple(String motivo, String fecha) => '$motivo，预计$fecha复出';

  @override
  String get rechazar => '拒绝';
  @override
  String get proponer => '提出方案';
  @override
  String get tituloAgenciaLibre => '自由市场';
  @override
  String get verTuPlantilla => '查看你的阵容';
  @override
  String get agenciaLibreCerrada => '本赛季自由市场已关闭：截止日期已过。你还能继续浏览市场，但要到明年才能签约。';
  @override
  String get completarConContratosMinimos => '用底薪合同补齐阵容';
  @override
  String get plantillaCompletada => '阵容已补齐。';
  @override
  String fichadosPorElMinimo(int n) => '已签下$n名底薪球员。';
  @override
  String get quePuedaPagar => '可负担';
  @override
  String get noQuedaNadieEnMercado => '市场上已经没有球员了。';
  @override
  String get nadieEncajaConFiltro => '市场上没有符合你筛选条件的球员，试试去掉某个筛选项。';
  @override
  String contadorAgentesLibres(int n) => '$n名自由球员';
  @override
  String contadorAgentesLibresFiltrado(int visibles, int total) =>
      '共$total名自由球员中的$visibles名（已应用筛选）';
  @override
  String get empezarLaTemporadaBtn => '开始赛季';
  @override
  String get completaLaPlantillaParaContinuar => '请先补齐阵容才能继续';
  @override
  String plantillaAlCompletoConN(int n) => '阵容已满：共$n名球员。';
  @override
  String plantillaDeMax(int n, int max) => '阵容：共$max人中的$n人。';
  @override
  String faltanFichajesParaMinimo(int n) => '还差$n名球员才达到最低人数。';
  @override
  String otrosEquiposJuegan(int max, int n, int atras) =>
      '其他29支球队都有$max人。你有$n人也能开始，但少了$atras人。';
  @override
  String sinRecambioEn(String lista) => '以下位置无替补：$lista。';
  @override
  String get yaNoNegocia => '已停止谈判';
  @override
  String negociarConN(int n) => '谈判（$n）';
  @override
  String ofertaA(String nombre) => '向$nombre报价';
  @override
  String pideAlAnio(String cantidad) => '要价$cantidad/年';
  @override
  String sueldoLabel(String cantidad) => '薪水：$cantidad';
  @override
  String get insultoOferta => '他会把这当作一种侮辱。';
  @override
  String get ofertaImprobable => '他基本不会接受：薪水、年限或两者都不够。';
  @override
  String get ofertaSePuedePensar => '他可能会考虑一下，但还不太确定。';
  @override
  String get ofertaProbableAceptar => '他很可能会接受。';
  @override
  String get ofertaSeguraAceptar => '他几乎肯定会同意。';
  @override
  String get aniosLabelDosPuntos => '年限：';
  @override
  String get tituloRenovaciones => '续约';
  @override
  String get ningunContratoSeAcaba => '没有合同到期：你的阵容还会再锁定一年。';
  @override
  String continuarConNAgenciaLibre(int n) => '继续（$n人将进入自由市场）';
  @override
  String get seAcaboLaNegociacion => '谈判\n已结束';
  @override
  String ofrecerConN(int n) => '报价（$n）';
  @override
  String get cerramosElTraspaso => '确认成交？';
  @override
  String get tituloOfertasRecibidasScreen => '收到的报价';
  @override
  String get nadieTePideNadaAhora => '目前还没有人向你提出报价。继续模拟比赛，报价会在赛季中出现。';
  @override
  String get ofertaAnterior => '上一个报价';
  @override
  String get ofertaSiguiente => '下一个报价';
  @override
  String ofertaNDeM(int n, int m) => '第$n个报价（共$m个）';
  @override
  String aniosDeContrato(int n) => '$n年';
  @override
  String contratoAnioMillones(String anios, String millones) =>
      '$anios·$millones/年';
  @override
  String get tePiden => '对方索要';
  @override
  String get teOfrecen => '对方提供';
  @override
  String get contraofertar => '还价';
  @override
  String get mejorNo => '还是算了';
  @override
  String get traspasoCerradoSimple => '交易已完成。';
  @override
  String get fechaLimiteTraspasosNoMasOperaciones => '交易截止日期已过：本赛季无法再完成任何交易。';
  @override
  String quienSeLlevaA(String nombre) => '谁会想要$nombre？';
  @override
  String quienSeLlevaPaquete(int n) => '谁会想要这个包含$n项的方案？';
  @override
  String get ningunEquipoTeDariaNada => '没有球队愿意给出值得的回报。';
  @override
  String get noTienesConQueConvencer => '你没有足够的筹码说服对方：无论是阵容还是选秀权，都不够，除非掏空自己。';
  @override
  String get tituloTraspasos => '交易';
  @override
  String get fechaLimiteTraspasosBanner =>
      '本赛季交易截止日期已过：你还能继续浏览市场，但要到明年才能完成任何交易。';
  @override
  String get noCuadraMeteATercero => '凑不齐？加入第三支球队';
  @override
  String get cerrarTraspasoBtn => '完成交易';
  @override
  String get tuEquipoLabel => '你的球队';
  @override
  String get tercerEquipoLabel => '第三方球队';
  @override
  String get rivalLabel => '对方球队';
  @override
  String get buscarQuienCompraria => '查找谁会想要他';
  @override
  String get buscarQueDarPorEl => '查找得到他需要付出什么';
  @override
  String anadirDe(String equipo) => '从$equipo添加';
  @override
  String get eleccionesDeDraft => '选秀权';
  @override
  String get yaHasPuestoTodo => '你已经把这支球队所有可用的资产都放到桌面上了。';
  @override
  String get sacarDeLaOperacion => '从交易中移除';
  @override
  String get noCuadraMeteATerceroLarga => '凑不齐？\n加入第三支球队';
  @override
  String get anadirEquipoBtn => '添加球队';
  @override
  String get tocaParaElegirJugadoresOPicks => '点击选择\n球员或选秀权';

  @override
  String get mercadoCerradoNoSeBuscan => '市场已关闭：交易截止日期已过。要到明年才能查找交易方案。';
  @override
  String get tituloLegado => '传承';
  @override
  String get explicacionPuntuacionCarreraTooltip => '生涯评分代表什么';
  @override
  String get hallOfFame => 'Hall of Fame';
  @override
  String get pestanaCamisetasRetiradas => '退役球衣';
  @override
  String get pestanaLideresHistoricos => '历史数据榜';
  @override
  String get camisetaRetiradaSingular => '退役球衣';
  @override
  String get unDorsalQueNoVolvera => '一个永远不会再被穿上的号码';
  @override
  String get dorsalesQueNoVolveran => '这些号码永远不会再被穿上';
  @override
  String get tituloPartidosDeLaSerie => '系列赛比赛';
  @override
  String partidoNMarcador(
    int n,
    String local,
    int marcadorLocal,
    int marcadorVisitante,
    String visitante,
  ) => '第$n场：$local $marcadorLocal - $marcadorVisitante $visitante';
  @override
  String get unNuevoNombreHof => '一位新成员入选名人堂。';
  @override
  String nNombresNuevosHof(int n) => '$n位新成员入选名人堂。';
  @override
  String entroEnAnio(int anio) => '$anio年入选';
  @override
  String get queEsPuntuacionCarrera => '什么是生涯评分？';
  @override
  String get explicacionPuntuacionCarreraTexto =>
      '概括球员的整个职业生涯，而不是单一的孤立数字：\n\n• 个人荣誉（MVP、最佳防守球员、最佳阵容、最佳新秀、进步最快球员）。\n• 总冠军戒指和联盟杯冠军头衔。\n• 曾经达到的巅峰水平。\n• 根据出场赛季数累积的得分、助攻和篮板。\n\n至少需要打满6个赛季并超过某个门槛才能入选：一个没有荣誉的稳定首发是不够的，必须真正举足轻重。';
  @override
  String get entendido => '知道了';
  @override
  String noSePudoCargarHof(String error) => '无法加载名人堂。\n$error';
  @override
  String get todaviaNadieEnHof =>
      '名人堂目前还没有成员。只有已退役、拥有伟大生涯的球员才能入选：荣誉、戒指和多年的高水准表现。';
  @override
  String get nuevoChip => '新';

  @override
  String get enActivoLeyenda => '现役：排名仍有可能上升';
  @override
  String get todaviaNoHayEstadisticas => '暂时还没有数据可以显示。';
  @override
  String noSePudieronCargarCamisetas(String error) => '无法加载退役球衣。\n$error';
  @override
  String get todaviaNoHayCamisetaEnLiga => '联盟中还没有球衣退役。当一位传奇球员退役时，你就可以向他致敬了。';
  @override
  String get franquiciaLabel => '球队';
  @override
  String get todaLaLigaOpcion => '整个联盟';
  @override
  String equipoTodaviaNoHaRetirado(String equipo) => '$equipo还没有退役任何球衣。';
  @override
  String get tuEquipoBadge => '你的球队';
  @override
  String get retiradaRealDeLaFranquicia => '球队真实退役记录';
  @override
  String retiradaEnLaTemporada(String etiquetaTemporada) =>
      '$etiquetaTemporada退役';
  @override
  String nPartidos(int n) => '$n场比赛';
  @override
  String get enElVestuario => '更衣室动态';

  @override
  String get premioMvp => 'MVP';
  @override
  String get premioMejorDefensor => '最佳防守球员';
  @override
  String get premioRookieDelAno => '最佳新秀';
  @override
  String get premioMasMejorado => '进步最快球员';
  @override
  String get premioPrimerQuinteto => '最佳阵容一阵';
  @override
  String get premioSegundoQuinteto => '最佳阵容二阵';
  @override
  String get risingStars => '菜鸟精英赛';
  @override
  String premioMvpAllStar(String allStar) => '$allStar MVP';
  @override
  String premioMvpRisingStars(String risingStars) => '$risingStars MVP';
  @override
  String get tituloPremiosDeLaTemporada => '赛季荣誉';
  @override
  String noSePudieronCargarPremios(String error) => '无法加载荣誉信息。\n$error';
  @override
  String get verCalendarioBtn => '查看赛程';
  @override
  String statsPremioLinea(String pts, String ast, String reb) =>
      '场均$pts分, $ast助攻, $reb篮板';

  @override
  String temporadaN(int n) => '第$n赛季';
  @override
  String arrancaLaTemporada(int n, int anioInicio, int anioFin) =>
      '第$n赛季开幕（$anioInicio-$anioFin）';
  @override
  String get plantillaHaCambiadoAviso =>
      '你的阵容发生了变化：请在第一场比赛前检查一下——系统已经自动生成了一套首发阵容。';
  @override
  String get tusEleccionesDelDraft => '你的选秀权';
  @override
  String get seRetiranDeTuEquipo => '从你的球队退役';
  @override
  String cuelgaLasBotasCon(int edad, int media) => '以$edad岁、综合评分$media的状态挂靴';
  @override
  String get hanDadoUnPasoAdelante => '实现了进步';
  @override
  String get empiezanABajar => '开始走下坡路';
  @override
  String get topDelDraft => '选秀亮点';
  @override
  String get movimientosEnLaLiga => '联盟动态';
  @override
  String recibeA(String equipoA, String jugadorB, String posicionB) =>
      '$equipoA得到$jugadorB（$posicionB）';
  @override
  String get tambienSeRetiran => '同时退役的还有';
  @override
  String yNMas(int n) => '另外还有$n人';
  @override
  String posicionMediaSeparador(String posicion, int media) =>
      '$posicion·综合评分$media· ';

  @override
  String camisetaDeXRetirada(String nombre) => '$nombre的球衣已退役。';
  @override
  String get tituloSeRetiran => '退役球员';
  @override
  String get estaTemporadaNoSeRetiraNadie => '本赛季没有球员退役。';
  @override
  String get restoDeLaLiga => '联盟其他球队';
  @override
  String get suCamisetaYaRetiradaSola => ' · 该球衣已自动退役（真实传奇球员）';
  @override
  String get camisetaRetiradaSufijo => ' · 球衣已退役';

  @override
  String get tituloResultadoPartido => '比赛结果';
  @override
  String get columnaTotal => '总计';
  @override
  String get columnaJugador => '球员';
  @override
  String get columnaMin => '分钟';
  @override
  String get columnaPts => '得分';
  @override
  String get columnaAst => '助攻';
  @override
  String get columnaReb => '篮板';
  @override
  String get prefijoCuarto => 'Q';
  @override
  String get prefijoProrroga => '加';

  @override
  String get ordenPotencial => '潜力';
  @override
  String get ordenMediaDesc => '评分 ↓';
  @override
  String get ordenMediaAsc => '评分 ↑';
  @override
  String get tituloDraft => '选秀';
  @override
  String get eligiendoElRestoDeEquipos => '其他球队正在选人……';
  @override
  String get queElijaLaCpuPorMi => '让电脑替我选择';
  @override
  String get draftCompletado => '选秀结束';
  @override
  String eleccionNumero(int n) => '第$n顺位';
  @override
  String get teTocaElegir => '轮到你选择了！';
  @override
  String get ordenarPorLabel => '排序方式：';

  @override
  String cuartosCopaSeSiembranAviso(String nbaCup) =>
      '当全联盟的小组赛阶段结束后，$nbaCup八强对阵就会确定。';
  @override
  String get finalSeJuegaDesdeCalendarioAviso =>
      '决赛需要在赛程中进行：如果你晋级决赛，它会像赛季中的普通一天一样标注出来。';
  @override
  String get cuartosDeFinalLabel => '四分之一决赛';
  @override
  String get semifinalLabel => '半决赛';
  @override
  String finalDeLaCopaLabel(String nbaCup) => '$nbaCup决赛';
  @override
  String get cuartosRondaLabel => '八强';
  @override
  String get finalRondaLabel => '决赛';
  @override
  String get pendienteLabel => '待定';

  @override
  String get tituloResumenDeLaTemporada => '赛季总结';
  @override
  String noSePudoCargarResumen(String error) => '无法加载总结。\n$error';
  @override
  String temporadaConEtiqueta(String etiqueta) => '$etiqueta赛季';
  @override
  String get pestanaBalance => '概览';
  @override
  String puestoEnConferencia(String conferencia) => '$conferencia排名';
  @override
  String puestoValor(int puesto) => '#$puesto';
  @override
  String puestoEnLaLigaNota(int puesto) => '联盟第#$puesto';
  @override
  String get puntosPorPartidoLabel => '场均得分';
  @override
  String encajadosLabel(String valor) => '失分$valor';
  @override
  String get diferenciaLabel => '净胜分';
  @override
  String get porPartidoLabel => '场均';
  @override
  String get mejorRachaLabel => '最长连胜';
  @override
  String get victoriasSeguidasLabel => '连胜';
  @override
  String get peorRachaLabel => '最长连败';
  @override
  String get derrotasSeguidasLabel => '连败';
  @override
  String get mejorVictoriaLabel => '最佳胜利';
  @override
  String get peorDerrotaLabel => '最差失利';
  @override
  String partidosJugadosVictoriasPct(int partidos, int pct) =>
      '$partidos场比赛·胜率$pct%';
  @override
  String get todaviaNoHayClasificacion => '暂无排名。';
  @override
  String get columnaPJ => '场次';
  @override
  String posicionMedia(String posicion, int media) => '$posicion·综合评分$media';

  @override
  String get allStarSubtituloPendiente => '在二月的全明星周末休赛期举行。继续模拟到全明星周末即可看到。';
  @override
  String get risingStarsSubtituloPendiente => '最佳新秀对阵二年级球员，同一个周末举行。';
  @override
  String get votacionAbreCuandoRuedeBalonAviso =>
      '投票会在赛季开打后开启。随着你模拟比赛，你会看到谁正在凭借多少票数赢得名额。';
  @override
  String get verEstadisticasBtn => '查看数据';
  @override
  String mvpConNombre(String nombre) => 'MVP·$nombre';
  @override
  String lineaMvpPtsAstReb(int pts, int ast, int reb) => '$pts分·$ast助攻·$reb篮板';
  @override
  String escrutadoPorcentaje(int pct) => '已统计$pct%的选票……';
  @override
  String get recuentoCerradoAviso => '投票已结束：以下是最终当选名单。';
  @override
  String votacionAbiertaConPorcentaje(int pct) =>
      '投票进行中，本赛季已完成$pct%。继续模拟，票数还会变化。';
  @override
  String get votacionFinalLabel => '最终投票结果';
  @override
  String get votacionDeAficionadosLabel => '球迷投票';
  @override
  String conferenciaConNombre(String conferenciaLabel) => '$conferenciaLabel联盟';
  @override
  String get titularesLabel => '首发';
  @override
  String get suplentesLabel => '替补';
  @override
  String get seQuedanFueraLabel => '落选球员';
  @override
  String posicionValoracion(String posicion, String valoracion) =>
      '$posicion·评分$valoracion';

  @override
  String get noLlegoACompletarNingunaTemporada => '从未在你手下完整效力过一个赛季。';
  @override
  String get tituloTrayectoria => '生涯轨迹';
  @override
  String get tituloPalmares => '荣誉';
  @override
  String get noRetirarElDorsal => '不退役该号码';
  @override
  String get retirarSuCamiseta => '退役球衣';
  @override
  String get mvpFinalesCorto => '总决赛MVP';
  @override
  String get mvpDeLasFinalesLabel => '总决赛MVP';
  @override
  String quintetosAllNba(int n) => '$n次最佳阵容';
  @override
  String vecesConEtiqueta(int n, String etiqueta) => '$n次$etiqueta';
  @override
  String copasGanadas(int n, String nbaCup) => '$n次$nbaCup';
  @override
  String get premioCampeonDeLaNba => '总冠军';
  @override
  String get premioTercerQuinteto => '最佳阵容三阵';
  @override
  String get premioMaximoAnotador => '得分王';
  @override
  String get premioMasMejoradoCorto => '进步最快';
  @override
  String get sinTitulosNiPremiosCarreraNba => '职业生涯没有获得任何冠军或荣誉。';
  @override
  String get sinTitulosNiPremiosIndividuales => '没有冠军或个人荣誉。';
  @override
  String resumenCarreraTotales(int temporadas, String posicion, int partidos) =>
      '$temporadas个赛季·$posicion·$partidos场比赛';
  @override
  String totalesCarreraLinea(String pts, String ast, String reb) =>
      '总计：$pts分·$ast助攻·$reb篮板';
  @override
  String temporadasPreviasAviso(int n) =>
      '其中$n个赛季是在你接手之前：那些赛季没有数据记录，下面的平均数据是你执教以来的。';
  @override
  String get antesDeTuPartidaTitulo => '在你的存档之前';
  @override
  String temporadasYaJugadasCuandoCogisteElEquipo(int n) =>
      '在你接手球队之前，他已经打了$n个赛季。';
  @override
  String get produccionDeReferenciaAviso => '存档开始时他的参考数据。那些赛季没有逐场比赛的数据记录。';
  @override
  String sinEstadisticasDeCarreraAviso(String nombre) =>
      '$nombre没有生涯数据记录：他所处的年代早于游戏数据覆盖的范围。他在历史上的地位是真实的，只是没有具体数字。';
  @override
  String get suCarreraEnLaNbaReal => '他的真实生涯';
  @override
  String conEquipoEnLaNbaReal(String equipo) => '在现实中效力$equipo期间';
  @override
  String temporadasPartidos(int temporadas, int partidos) =>
      '$temporadas个赛季·$partidos场比赛';
  @override
  String rangoTemporadasPartidos(String desde, String hasta, int partidos) =>
      '$desde至$hasta·$partidos场比赛';
  @override
  String rangoPartidos(String rango, int partidos) => '$rango·$partidos场比赛';
  @override
  String temporadaMinuscula(int n) => '第$n赛季';

  @override
  String get nadieTePropuestoNadaAhora => '目前还没有人向你提出方案';
  @override
  String get unEquipoQuiereAUnoDeTusJugadores => '有一支球队想要你的一名球员';
  @override
  String nEquiposHanPreguntado(int n) => '有$n支球队询问了你的球员';
  @override
  String cuadroYResultadosDeLaCopa(String nbaCup) => '$nbaCup对阵表和战绩';
  @override
  String get seDesbloqueaAlTerminarFaseDeGrupos => '小组赛阶段结束后解锁';
  @override
  String get premiosDeFinDeTemporadaSubtitulo => '赛季末荣誉';
  @override
  String get seDesbloqueaAlTerminarTemporadaRegular => '常规赛结束后解锁';
  @override
  String get bracketDeEliminatorias => '季后赛对阵表';
  @override
  String hallOfFameYCamisetasRetiradasSubtitulo(
    String hallOfFame,
    String camisetas,
  ) => '$hallOfFame和$camisetas';
  @override
  String get salarialLabel => '薪资';

  @override
  String get sigueDondeLoDejaste => '从你离开的地方继续';
  @override
  String get empiezaTuCarrera => '开启你的生涯';
  @override
  String get enQueRanuraQuieresEmpezar => '你想在哪个存档位开始？';
  @override
  String get eligeLaPartidaQueQuieresCargar => '选择要读取的存档';
  @override
  String get nuevaPartidaBtn => '新存档';
  @override
  String get cargarPartidaBtn => '读取存档';
  @override
  String sobrescribirLaPartidaN(int n) => '覆盖存档$n？';
  @override
  String get sePerderaEnteraAviso =>
      '该存档位已经有一段正在进行的生涯，将会被完全清除：阵容、赛程和荣誉。此操作无法撤销。';
  @override
  String get sobrescribirBtn => '覆盖';
  @override
  String get eligeTuEquipoTitulo => '选择你的球队';
  @override
  String borrarLaPartidaN(int n) => '删除存档$n？';
  @override
  String sePierdeCarreraDeAviso(String nombre) =>
      '$nombre的整段生涯都会消失：阵容、赛程、荣誉、传奇球员和退役球衣。此操作无法撤销。';
  @override
  String get borrarBtn => '删除';
  @override
  String get lasTresRanurasOcupadasAviso => '三个存档位都已占满：删除一个才能重新开始，或者继续你已有的存档。';
  @override
  String get ranuraDeVersionCompleta => '完整版存档位';
  @override
  String partidaNumero(int n) => '存档$n';
  @override
  String get borrarEstaPartidaTooltip => '删除此存档';
  @override
  String get ranuraVaciaLabel => '空存档位';
  @override
  String get empezarBtn => '开始';

  @override
  String get lesionLabel => '伤病';
  @override
  String get recibesLabel => '获得';
  @override
  String get entregasLabel => '送出';
  @override
  String get traspasarBtn => '完成交易';
  @override
  String get potencialElite => '顶级';
  @override
  String get potencialMuyAlto => '很高';
  @override
  String get potencialAlto => '高';
  @override
  String get potencialMedio => '中等';
  @override
  String get potencialBajo => '低';
  @override
  String potencialTooltip(String etiqueta) => '潜力：$etiqueta';
  @override
  String get volverAlMenuPrincipalTooltip => '返回主菜单';
  @override
  String get volverAInicioTooltip => '返回开始界面';

  @override
  String get margenSalarialEvento => '工资空间';

  @override
  String get tuFranquiciaSeccion => '你的球队';

  @override
  String get proximoPartidoTitulo => '下一场比赛';

  @override
  String get enCasaLabel => '主场';

  @override
  String get fueraLabel => '客场';

  @override
  String get vsAbreviatura => 'VS';

  @override
  String get tituloPatrocinadores => '赞助商';
  @override
  String get explicacionPatrocinadores =>
      '每类赞助都有多份报价：合同越长，年收入越低。签下之后，该类别会一直占用到合同到期。';
  @override
  String get patrocinioEstadioLabel => '主场馆赞助商';
  @override
  String get patrocinioCamisetaLabel => '球衣赞助商';
  @override
  String get patrocinioBebidaLabel => '餐饮赞助商';
  @override
  String get patrocinioOcioLabel => '社区赞助商';
  @override
  String fundadoEnAnio(int anio) => '创立于$anio年';
  @override
  String get alAnioSufijo => '每年';
  @override
  String sinPatrocinioFirmado(int ofertas) => '未签约 · $ofertas份报价';
  @override
  String margenPatrocinio(String importe) => '+$importe 薪资空间';
  @override
  String get patrocinadoresBloqueados => '赞助商属于完整版。观看一段视频，本赛季四个赞助商全部解锁。';
  @override
  String get verVideoPatrocinadores => '观看视频解锁';
  @override
  String get videoSinTerminar => '视频没有看完，赞助商仍处于锁定状态。可以再试一次。';

  @override
  String get modoFranquiciaOpcion => '球队经理模式';
  @override
  String get modoCarreraOpcion => '球员模式';

  @override
  String get crearJugadorTitulo => '创建你的球员';
  @override
  String get apellidoLabel => '姓氏';
  @override
  String get dorsalLabel => '球衣号码';
  @override
  String get posicionLabel => '位置';
  @override
  String get nacionalidadLabel => '国籍';
  @override
  String get confirmarIdentidadBtn => '确认身份';
  @override
  String get cadenciaLabel => '多久做一次决定？';
  @override
  String get cadenciaDescripcion => '职业生涯会按这个频率暂停，询问事件、球队报价等。中间的年份会自动处理。';
  @override
  String cadenciaOpcion(int n) => switch (n) {
        1 => '每年',
        2 => '每2年',
        _ => '每3年',
      };

  @override
  String get ofertaJuvenilTitulo => '青训报价';
  @override
  String get ofertaJuvenilDescripcion => '你所在国家的青训机构想邀请你加入。选择你生涯开始的地方。';
  @override
  String ficharPorBtn(String organizacion) => '加盟$organizacion';

  @override
  String get avanzarTemporadaBtn => '进入下一赛季';
  @override
  String get entrarAlDraftBtn => '参加选秀';

  @override
  String get edadLabel => '年龄';
  @override
  String get mediaLabel => '综合评分';
  @override
  String get potencialLabel => '潜力';
  @override
  String get valorLabel => '身价';
  @override
  String get vitrinaVaciaLabel => '荣誉柜空空如也';
  @override
  String get equipoActualLabel => '球队';
  @override
  String get organizacionActualLabel => '所属机构';

  @override
  String get carreraRetiradaTitulo => '生涯结束';
  @override
  String get entraEnHallDeLaFamaMensaje => '你入选名人堂！';
  @override
  String get noEntraEnHallDeLaFamaMensaje => '你未能入选名人堂。';
  @override
  String seRetiraMensaje(int edad) => '$edad岁退役。';
  @override
  String cambioDeEquipoMensaje(String equipo) => '新球队：$equipo。';
  @override
  String get decisionDeEquipoTitulo => '这赛季你要怎么做？';
  @override
  String quedarmeEnMiEquipoBtn(String equipo) => '留在$equipo';

  @override
  String get comprarCompletaTitulo => '完整版';
  @override
  String get comprarCompletaExplicacion =>
      '一次性付款即可永久解锁本账号中的完整游戏：三条职业生涯并行、一键模拟整个赛季、赞助商始终开放，且没有任何广告。';
  @override
  String get comprarCompletaColumnaGratis => '免费版';
  @override
  String get comprarCompletaColumnaCompleta => '完整版';
  @override
  String get comprarCompletaFilaRanuras => '存档位';
  @override
  String get comprarCompletaFilaRanurasGratis => '1个';
  @override
  String get comprarCompletaFilaRanurasCompleta => '3个';
  @override
  String get comprarCompletaFilaSimular => '一键模拟整个赛季';
  @override
  String get comprarCompletaFilaSimularGratis => '否';
  @override
  String get comprarCompletaFilaSimularCompleta => '是';
  @override
  String get comprarCompletaFilaPatrocinadores => '赞助商';
  @override
  String get comprarCompletaFilaPatrocinadoresGratis => '每赛季一段视频';
  @override
  String get comprarCompletaFilaPatrocinadoresCompleta => '始终解锁';
  @override
  String get comprarCompletaFilaAnuncios => '广告';
  @override
  String get comprarCompletaFilaAnunciosGratis => '每次切换赛季时';
  @override
  String get comprarCompletaFilaAnunciosCompleta => '无';
  @override
  String get comprarBtn => '购买';
  @override
  String get restaurarCompraBtn => '恢复购买';
  @override
  String get restaurarSinCompraPreviaMensaje => '此账号未找到任何购买记录。';
  @override
  String get avisoVersionCompletaTitulo => '这是完整版内容';
  @override
  String get verVersionCompletaBtn => '查看完整版';
  @override
  String get avisoRanuraBloqueadaMensaje =>
      '此存档位属于完整版：购买后即可同时进行三条职业生涯。';
  @override
  String get premioMvpFinales => '总决赛最有价值球员';
  @override
  String get riesgoSegura => '稳妥';
  @override
  String get riesgoArriesgada => '有风险';
  @override
  String get riesgoMuyArriesgada => '风险极高';
  @override
  String get situacionAspirante => '争冠球队';
  @override
  String get situacionPlayoffs => '季后赛球队';
  @override
  String get verLogroJugador => '查看成就';
  @override
  String get rolPrevistoJugadorLabel => '预计角色';
  @override
  String rolPrevistoJugador(RolPrevistoJugador rol) => switch (rol) {
    RolPrevistoJugador.estrella => '核心球星',
    RolPrevistoJugador.titular => '首发',
    RolPrevistoJugador.rotacion => '轮换',
    RolPrevistoJugador.suplente => '替补',
  };
  @override
  String minutosPrevistosJugador(int minutos) => '预计每场 $minutos 分钟';
  @override
  String get situacionReconstruccion => '重建中';
  @override
  String get convocatoriaTitulo => '国家队征召';
  @override
  String get irConLaSeleccionBtn => '加入国家队';
  @override
  String get primasSeleccionJugador => '国家队奖金';
  @override
  String get primaCobradaSeleccionJugador => '已获得奖金';
  @override
  String get descansarVeranoBtn => '婉拒并休息';
  @override
  String get retirarmeBtn => '退役';
  @override
  String get retirarmeConfirmacion => '确定退役吗？此操作无法撤销。';
  @override
  String get seguirJugandoBtn => '继续打球';
  @override
  String get gananciasLabel => '总收入';
  @override
  String get mejorMediaLabel => '巅峰能力';
  @override
  String get puestoDraftLabel => '选秀';
  @override
  String draftPuestoMensaje(int puesto, String equipo) =>
      '$equipo在选秀第$puesto顺位选中了你。';
  @override
  String recordYPuesto(int victorias, int derrotas, int puesto) =>
      '$victorias胜$derrotas负 · 分区第$puesto';
  @override
  String campeonDeLaLiga(String equipo) =>
      '总冠军：$equipo';
  @override
  String ptsEnPlayoffs(String puntos) =>
      '季后赛场均$puntos分';
  @override
  String convocatoriaMensaje(String torneo, int anio) =>
      '国家队希望你参加$anio年$torneo。参赛会让你更疲惫地迎接新赛季，休息则状态更好。';
  @override
  String temporadasYPartidos(int temporadas, int partidos) =>
      '$temporadas个赛季 · $partidos场比赛';
  @override
  String puestoEnPuntos(int n) =>
      n == 1 ? '历史得分王' : '历史得分榜第$n位';
  @override
  String puestoEnAsistencias(int n) =>
      n == 1 ? '历史助攻王' : '历史助攻榜第$n位';
  @override
  String puestoEnRebotes(int n) =>
      n == 1 ? '历史篮板王' : '历史篮板榜第$n位';
  @override
  String resultadoPlayoffs(int ronda) => switch (ronda) {
        0 =>
          '无缘季后赛',
        1 =>
          '首轮出局',
        2 =>
          '分区半决赛出局',
        3 =>
          '分区决赛出局',
        4 =>
          '总决赛落败',
        _ =>
          '总冠军！',
      };
  @override
  String lesionDeCarrera(GravedadLesion gravedad, int partidos) => switch (gravedad) {
        GravedadLesion.leve =>
          '轻伤：缺席$partidos场',
        GravedadLesion.media =>
          '较重伤病：缺席$partidos场',
        GravedadLesion.grave =>
          '重伤：缺席$partidos场，将留下后遗症',
      };
  @override
  String lesionJuvenil(GravedadLesion gravedad) => switch (gravedad) {
        GravedadLesion.leve =>
          '轻伤让你休息了几天',
        GravedadLesion.media =>
          '较重伤病让你缺席数月',
        GravedadLesion.grave =>
          '重伤让你几乎整年缺阵',
      };
  @override
  String nombreDeTorneo(TorneoSeleccion torneo) => switch (torneo) {
        TorneoSeleccion.mundial =>
          '世界杯',
        TorneoSeleccion.juegos =>
          '奥运会',
        TorneoSeleccion.eurobasket =>
          '欧锦赛',
        TorneoSeleccion.americup =>
          '美洲杯',
        TorneoSeleccion.asiaCup =>
          '亚洲杯',
      };
  @override
  String nombreDePuesto(PuestoSeleccion puesto) => switch (puesto) {
        PuestoSeleccion.oro =>
          '金牌',
        PuestoSeleccion.plata =>
          '银牌',
        PuestoSeleccion.bronce =>
          '铜牌',
        PuestoSeleccion.cuarto =>
          '第四名',
        PuestoSeleccion.cuartos =>
          '八强出局',
        PuestoSeleccion.grupos =>
          '小组赛出局',
      };
  @override
  String nombreDeVeredicto(VeredictoDeCarrera veredicto) => switch (veredicto) {
        VeredictoDeCarrera.leyenda =>
          '联盟传奇',
        VeredictoDeCarrera.estrella =>
          '联盟球星',
        VeredictoDeCarrera.titular =>
          '可靠首发',
        VeredictoDeCarrera.rotacion =>
          '轮换球员',
        VeredictoDeCarrera.fondoDeArmario =>
          '未能兑现的天赋',
      };

  @override
  String get estiloDeJuego => '比赛风格';
  @override
  String get estiloAutomatico => '自动';
  @override
  String get estiloAutomaticoDetalle => '每场比赛都采用最适合你阵容的打法。';
  @override
  String get mentalidad => '战术倾向';
  @override
  String get ritmo => '节奏';
  @override
  String get encajaBien => '适合你的球队';
  @override
  String get encajaNormal => '没有明显影响';
  @override
  String get encajaMal => '不适合你的球队';
  @override
  String get tutorial => '新手教程';
  @override
  String get tutorialPregunta => '需要新手教程吗？';
  @override
  String get tutorialPreguntaDetalle => '你会打一个真实的赛季，每个页面第一次打开时都会有说明。';
  @override
  String get tutorialSi => '好的，开始教程';
  @override
  String get tutorialNo => '不需要';
  @override
  String get tutorialDejar => '退出教程';
  @override
  String get tutorialSiguiente => '教程 · 下一步';
  @override
  String get tuTemporada => '你的赛季';
  @override
  String get resumenFinalGestion => "生涯总结";
  @override
  String retiroPorLimite(int temporadas) => "你已达到$temporadas个赛季的上限。是时候退役并庆祝你的生涯成就了。";
  @override
  String get legadoRegistroAviso => "生涯记录仅统计已记录的比赛，不估算本功能推出前的数据。";
  @override
  String legadoTemporadas(int n) => "赛季：$n";
  @override
  String legadoPlantilla(int n) => "效力过球队的球员：$n";
  @override
  String legadoTrofeos(int liga, int copa) => "联赛冠军：$liga · 杯赛冠军：$copa";

  @override
  String get compartir => '分享';
  @override
  String get noSePudoCompartir => '无法分享图片。';
  @override
  String get maximoAnotadorLabel => '得分王';
  @override
  String nombreMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => '防守',
        Mentalidad.equilibrada => '均衡',
        Mentalidad.ofensiva => '进攻',
      };
  @override
  String detalleMentalidad(Mentalidad valor) => switch (valor) {
        Mentalidad.defensiva => '失分更少，但得分也更少。适合防守强于进攻的球队。',
        Mentalidad.equilibrada => '攻守兼顾，不走极端。',
        Mentalidad.ofensiva => '得分更多，但失分也更多。适合进攻强于防守的球队。',
      };
  @override
  String nombreEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => '均衡',
        EstiloDeAtaque.triples => '三分',
        EstiloDeAtaque.interior => '内线',
        EstiloDeAtaque.estrella => '围绕球星',
      };
  @override
  String detalleEstiloAtaque(EstiloDeAtaque valor) => switch (valor) {
        EstiloDeAtaque.equilibrado => '球自由传导，不特别寻找某个人。',
        EstiloDeAtaque.triples => '以射手为主。需要整个轮换都有外线投射。',
        EstiloDeAtaque.interior => '把球交给大前锋和中锋。需要能得分的内线球员。',
        EstiloDeAtaque.estrella => '一切围绕你的进攻核心。他必须远强于队友才有效。',
      };
  @override
  String nombreEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => '均衡',
        EstiloDeDefensa.perimetro => '外线',
        EstiloDeDefensa.interior => '内线',
      };
  @override
  String detalleEstiloDefensa(EstiloDeDefensa valor) => switch (valor) {
        EstiloDeDefensa.equilibrada => '内外线防守力度相同。',
        EstiloDeDefensa.perimetro => '紧逼射手。需要优秀的外线防守者。',
        EstiloDeDefensa.interior => '封锁禁区。需要会防守的内线球员。',
      };
  @override
  String nombreRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => '慢',
        Ritmo.normal => '正常',
        Ritmo.rapido => '快',
      };
  @override
  String detalleRitmo(Ritmo valor) => switch (valor) {
        Ritmo.lento => '回合更少，体力更充沛。适合老将。',
        Ritmo.normal => '平常的节奏。',
        Ritmo.rapido => '双方回合和得分都更多，但首发更快疲劳。适合年轻球队。',
      };
  @override
  String resultadoEnPlayoffsTexto(ResultadoEnPlayoffs valor) => switch (valor) {
        ResultadoEnPlayoffs.pendiente => '尚未结束',
        ResultadoEnPlayoffs.fuera => '无缘季后赛',
        ResultadoEnPlayoffs.playIn => '附加赛出局',
        ResultadoEnPlayoffs.primeraRonda => '首轮',
        ResultadoEnPlayoffs.semifinales => '分区半决赛',
        ResultadoEnPlayoffs.finalConferencia => '分区决赛',
        ResultadoEnPlayoffs.finalista => '亚军',
        ResultadoEnPlayoffs.campeon => '总冠军',
      };
  @override
  String compartirTemporadaTexto(
          String equipo, String temporada, int victorias, int derrotas) =>
      '战绩：$victorias-$derrotas，$equipo，$temporada赛季。你能做得更好吗？';
  @override
  ({String titulo, String texto}) consejo(PasoTutorial paso) => switch (paso) {
        PasoTutorial.elegirEquipo => (
            titulo: '选择你的球队',
            texto: '能力值表示球队强弱。选强队可以马上争冠，选弱队就要慢慢建设。在这里你是老板，没有人能解雇你。'
          ),
        PasoTutorial.alineacion => (
            titulo: '你的阵容',
            texto: '每个位置有一名首发和一名替补。点击自动排阵可以快速开始，然后随意调整。出场超过34分钟球员会疲劳。在下方选择你的核心球员和第六人。'
          ),
        PasoTutorial.estilo => (
            titulo: '球队怎么打',
            texto: '没有哪种风格最好，要看你的球员。每个选项的提示会告诉你是否适合球队。不想费心就保持自动。'
          ),
        PasoTutorial.patrocinadores => (
            titulo: '赞助商',
            texto: '每年夏天由你选择谁来出钱。他们给的钱会加到你可用于薪水的额度里。'
          ),
        PasoTutorial.menu => (
            titulo: '你的办公室',
            texto: '在这里管理整支球队。上方显示战绩和薪资总额。我会提示下一步去哪里，但你可以随意进入：每个页面第一次打开都会有说明。'
          ),
        PasoTutorial.entrenador => (
            titulo: '主教练',
            texto: '能提升进攻、防守，或帮助年轻球员成长。你可以换教练，但他的薪水和球员用的是同一笔钱。'
          ),
        PasoTutorial.clasificacion => (
            titulo: '排名',
            texto: '每个分区前六名直接进入季后赛。第七到第十名在附加赛中争夺最后两个名额。'
          ),
        PasoTutorial.traspasos => (
            titulo: '交易',
            texto: '选择球队、你给出什么、想要什么。薪水必须匹配，而且每支球队需求不同：有的要年轻人和选秀权，有的想马上赢球。二月交易市场关闭。'
          ),
        PasoTutorial.ofertas => (
            titulo: '收到的报价',
            texto: '其他球队想要你的球员时会显示在这里。你可以接受、拒绝或要求别的条件。'
          ),
        PasoTutorial.agenciaLibre => (
            titulo: '自由市场',
            texto: '这里是没有球队的球员。只要还有名额和薪资空间，就可以用来补位或顶替长期伤员。'
          ),
        PasoTutorial.calendario => (
            titulo: '赛程',
            texto: '在这里比赛。可以一场一场打，也可以一次推进多场。如果有伤病或报价等重要事情，会通知你来决定。'
          ),
        PasoTutorial.nbaCup => (
            titulo: '杯赛',
            texto: '赛季初的一些比赛也计入杯赛。成绩最好的球队进入淘汰赛，争夺另一座奖杯。'
          ),
        PasoTutorial.allStar => (
            titulo: '全明星',
            texto: '二月由各分区最好的球员对决。这里可以看投票情况，赛后可以看结果。'
          ),
        PasoTutorial.resumen => (
            titulo: '赛季总结',
            texto: '你的年度数据：连胜、最好和最差的比赛，以及每名球员的统计。续约或交易前先看看谁表现好。'
          ),
        PasoTutorial.premios => (
            titulo: '奖项',
            texto: '常规赛的MVP和其他奖项。获奖很有面子，但真正重要的现在才开始：季后赛。'
          ),
        PasoTutorial.playoffs => (
            titulo: '季后赛',
            texto: '七场四胜制的系列赛。你可以一场一场打。开始前先检查阵容里有没有伤员。'
          ),
        PasoTutorial.legado => (
            titulo: '球队传承',
            texto: '你俱乐部的历史：传奇、退役球衣和纪录。你赢得的一切都会永远留在这里。'
          ),
        PasoTutorial.tarjeta => (
            titulo: '赛季结束',
            texto: '这是你这一年的总结图，可以发给任何人。接下来是夏天：续约、选秀和签约。'
          ),
        PasoTutorial.renovaciones => (
            titulo: '续约',
            texto: '这些球员的合同即将到期。不续约他们就会免费离开。不必留下所有人：把钱留给真正重要的球员。'
          ),
        PasoTutorial.draft => (
            titulo: '选秀',
            texto: '最好的年轻球员，轮流挑选：成绩差的球队先选。除了能力值也要看潜力，他们需要几年才能成长到顶峰。'
          ),
        PasoTutorial.pretemporada => (
            titulo: '你已经会玩了',
            texto: '这就是你新赛季的球队。教程到此结束，从现在起全靠你了。祝你好运！'
          ),
      };

  @override
  String get logros => '成就';

  @override
  String get logrosModoJugador => '球员成就';
  @override
  String get elegirModoPartida => '选择游戏模式';
  @override
  String get logrosYLegadoJugador => '成就与传承';
  @override
  String get logrosGestion => '管理成就';
  @override
  String get salonFamaDetalleJugador => '球员凭借职业成就入选名人堂。使用职业生涯累计财富开启本展厅，才能展示入选成员。';

  @override
  String get compararLeyendasJugador => '比较传奇';

  @override
  String get partidosGaleriaJugador => '出场次数';

  @override
  String get patrimonioNetoJugador => '净财富';

  @override
  String get asistenciasPorPartidoJugador => '场均助攻';

  @override
  String get rebotesPorPartidoJugador => '场均篮板';

  @override
  String get equipoPersonalJugador => '个人团队';

  @override
  String get equipoPersonalDetalleJugador => '为下一赛季选择一名专家。不会自动续约；推进赛季前可取消。';

  @override
  String get saldoCarreraJugador => '生涯余额';

  @override
  String get gastosPersonalJugador => '专家支出';

  @override
  String get reservaPersonalJugador => '待使用预约';

  @override
  String get saldoLegadoJugador => '转入传奇资产的净财富';

  @override
  String get contratarJugador => '聘请';

  @override
  String get cancelarReservaJugador => '取消预约';

  @override
  String get reservadoJugador => '已预约';

  @override
  String get ingresosBrutosJugador => '总收入';

  @override
  String get fisioterapiaJugador => '物理治疗';

  @override
  String get fisioterapiaDetalleJugador => '将赛季基础受伤风险降低15%，仍可能受伤。';

  @override
  String get preparacionJugador => '技术与体能训练';

  @override
  String get preparacionDetalleJugador => '年度发展效果增加1点，不提高隐藏潜力。';

  @override
  String get representacionJugador => '经纪人';

  @override
  String get representacionDetalleJugador => '新合同的市场价值提高5%，遵守薪资上限。';

  @override
  String get hazanasJugador => '传奇成就';

  @override
  ({String titulo, String detalle}) hazanaJugador(HazanaJugador hazana) => switch (hazana) {
    HazanaJugador.roboDraft => (titulo: '选秀遗珠', detalle: '次轮被选中后进入名人堂。'),
    HazanaJugador.lealtad => (titulo: '一人一城', detalle: '只效力一支球队至少10个赛季后退役。'),
    HazanaJugador.regreso => (titulo: '回归故里', detalle: '效力其他球队后回到首个赛季的球队。'),
    HazanaJugador.novatoCampeon => (titulo: '冠军新秀', detalle: '在首个赛季赢得总冠军。'),
    HazanaJugador.dinastia => (titulo: '王朝', detalle: '在同一球队连续赢得三次总冠军。'),
    HazanaJugador.tripleCorona => (titulo: '三冠王', detalle: '同一赛季赢得总冠军、MVP和总决赛MVP。'),
    HazanaJugador.doblete => (titulo: '双冠王', detalle: '同一赛季赢得杯赛和总冠军。'),
    HazanaJugador.renacer => (titulo: '涅槃重生', detalle: '经历严重伤病赛季后赢得总冠军或MVP。'),
    HazanaJugador.oro => (titulo: '国家队金牌', detalle: '代表国家队获得金牌。'),
    HazanaJugador.longevidad => (titulo: '不老传奇', detalle: '在联盟效力后年满40岁退役。'),
    HazanaJugador.tripleDoble => (titulo: '场均三双', detalle: '至少出战50场的赛季场均得到10分、10助攻和10篮板。'),
    HazanaJugador.tresCoronas => (titulo: '三支冠军球队', detalle: '随三支不同球队赢得总冠军。'),
  };

  @override
  String get museoJugador => '博物馆';

  @override
  String get museoSaldoJugador => '可用余额';

  @override
  String get museoSalasJugador => '已开放展厅';

  @override
  String get museoNivelJugador => '等级';

  @override
  String get museoAbrirJugador => '开放展厅';

  @override
  String get museoAmpliarJugador => '扩建';

  @override
  String get museoCompletoJugador => '最高等级';

  @override
  String get museoSinPiezasJugador => '暂无展品。';

  @override
  String get museoFondosJugador => '余额不足';

  @override
  String get museoPiezasJugador => '展出藏品';
  @override
  String get museoVitrinaBasicaJugador => '青铜展柜';
  @override
  String get museoVitrinaIluminadaJugador => '灯光展览';
  @override
  String get museoVitrinaMonumentalJugador => '纪念级展览';

  @override
  String get museoCampeonesJugador => '冠军展厅';

  @override
  String get museoPremiosJugador => '个人荣誉';

  @override
  String get museoFamaJugador => '名人堂';

  @override
  String get museoRecordsJugador => '纪录展厅';

  @override
  String get museoCamisetasJugador => '传奇球衣';

  @override
  String get museoInternacionalJugador => '国际展厅';

  @override
  String get museoTemporadasJugador => '伟大赛季';

  @override
  String get museoInmortalidadJugador => '不朽传奇大厅';

  @override
  String get museoRequisitoEstatuaJugador => '入选名人堂，并获得5次冠军、3次MVP或30,000分。';

  @override
  String get museoCopaJugador => '杯赛';

  @override
  String get logrosGlobalesJugador => '全局';

  @override
  String get logrosPorCarreraJugador => '单次生涯';

  @override
  String get galeriaLeyendasJugador => '传奇名人堂';
  @override
  String get galeriaBasicaJugador => '基础展廊';
  @override
  String get galeriaCompletaJugador => '完整展廊';
  @override
  String get galeriaCompletaDetalleJugador => '解锁所有传奇球员的详细档案、统计数据、排名和对比。使用生涯积累的财富永久购买。';

  @override
  String get carrerasCompletadasJugador => '已完成生涯';

  @override
  String get nacionalidadesCompletadasJugador => '已完成的国籍';

  @override
  String get temporadasCompletadasJugador => '已完成赛季';

  @override
  String get sinCarrerasJugador => '暂无球员生涯。';

  @override
  String get sinLeyendasJugador => '让一名球员退役以开启传奇名人堂。';

  @override
  String get campeonatosJugador => '总冠军';

  @override
  String get elegirCarreraJugador => '选择生涯';
  @override
  String get logrosDetalle => '在任何存档中达成目标都能获得奖牌';
  @override
  String logroConseguido(int n) =>
      n == 1 ? '达成成就！' : '达成多项成就！';
  @override
  String nDeTotal(int llevas, int total) => '$llevas/$total';
  @override
  String medalla(Medalla medalla) => switch (medalla) {
        Medalla.bronce => '铜牌',
        Medalla.plata => '银牌',
        Medalla.oro => '金牌',
      };
  @override
  ({String titulo, String texto}) logro(Logro logro) => switch (logro) {
        Logro.copero => (
            titulo: '杯赛专家',
            texto: '赢得联盟杯'
          ),
        Logro.primerAnillo => (
            titulo: '首枚戒指',
            texto: '赢得总冠军'
          ),
        Logro.bicampeon => (
            titulo: '两连冠',
            texto: '连续赢得两枚戒指'
          ),
        Logro.doblete => (
            titulo: '双冠王',
            texto: '同一年赢得总冠军和联盟杯'
          ),
        Logro.dinastia => (
            titulo: '王朝',
            texto: '连续赢得三枚戒指'
          ),
        Logro.leyenda => (
            titulo: '传奇',
            texto: '在同一存档中赢得十枚戒指'
          ),
        Logro.apisonadora => (
            titulo: '压路机',
            texto: '常规赛赢下65场'
          ),
        Logro.imparable => (
            titulo: '势不可挡',
            texto: '连胜15场'
          ),
        Logro.paliza => (
            titulo: '大胜',
            texto: '单场赢40分或以上'
          ),
        Logro.historico => (
            titulo: '创造历史',
            texto: '赢下74场：现实中无人做到'
          ),
        Logro.escoba => (
            titulo: '横扫',
            texto: '以4-0赢得总决赛'
          ),
        Logro.alLimite => (
            titulo: '极限',
            texto: '在第七场赢得总决赛'
          ),
        Logro.remontada => (
            titulo: '逆转',
            texto: '在1-3落后时赢下系列赛，就像2016年的克利夫兰'
          ),
        Logro.milagro => (
            titulo: '奇迹',
            texto: '在0-3落后时赢下系列赛：现实中无人做到'
          ),
        Logro.desdeElBarro => (
            titulo: '绝地而起',
            texto: '从附加赛一路赢得戒指'
          ),
        Logro.numeroUno => (
            titulo: '状元签',
            texto: '用状元签选人'
          ),
        Logro.fabricaDeMvp => (
            titulo: 'MVP工厂',
            texto: '让赛季MVP出自你的球队'
          ),
        Logro.alTecho => (
            titulo: '高悬球馆',
            texto: '退役你队中一名球员的球衣'
          ),
        Logro.hechoEnCasa => (
            titulo: '自家培养',
            texto: '带着自己选中的球星赢得戒指'
          ),
        Logro.roboDelDraft => (
            titulo: '选秀抢断',
            texto: '你的一名二轮秀综合评分达到85'
          ),
        Logro.llenoDePremios => (
            titulo: '奖杯满柜',
            texto: '同一年赢得三项个人奖项'
          ),
        Logro.ojoDeLeyenda => (
            titulo: '慧眼识传奇',
            texto: '你选中的球员入选Hall of Fame'
          ),
        Logro.delFondoALaCima => (
            titulo: '从谷底到巅峰',
            texto: '排名倒数前五后的三年内赢得戒指'
          ),
        Logro.todaUnaVida => (
            titulo: '一生一队',
            texto: '与同一支球队完成20个赛季'
          ),
        Logro.sinTraspasos => (
            titulo: '零交易',
            texto: '整个存档不做任何交易并赢得戒指'
          ),
        Logro.ultimaBala => (
            titulo: '最后一搏',
            texto: '以五名32岁以上的首发赢得戒指'
          ),
        Logro.sinEstrellas => (
            titulo: '没有球星',
            texto: '全队无人综合评分超过88并赢得戒指'
          ),
        Logro.guarderia => (
            titulo: '幼儿园',
            texto: '轮换阵容无人超过25岁并赢得戒指'
          ),
        Logro.ahorrador => (
            titulo: '精打细算',
            texto: '不超过工资帽并赢得戒指'
          ),
        Logro.soloCantera => (
            titulo: '全是自家人',
            texto: '以五名自己选中的首发赢得戒指'
          ),
        Logro.maestroTactico => (
            titulo: '战术大师',
            texto: '用每种进攻风格各赢得一枚戒指'
          ),
        Logro.reyDelEste => (
            titulo: '称霸东部',
            texto: '用东部全部15支球队各赢得戒指'
          ),
        Logro.reyDelOeste => (
            titulo: '称霸西部',
            texto: '用西部全部15支球队各赢得戒指'
          ),
        Logro.losTreinta => (
            titulo: '全部30队',
            texto: '用全部30支球队赢得总冠军和联盟杯'
          ),
      };

  @override
  String eligesA(String nombre) => '选择$nombre？';
  @override
  String get elegirBtn => '选择';
  @override
  String equipoEligeA(String equipo, String nombre) =>
      '$equipo选中$nombre';
  @override
  ({String titulo, String texto}) momento(MomentoDePlayoffs momento) =>
      switch (momento) {
        MomentoDePlayoffs.sigueVivo => (
            titulo: '仍有希望！',
            texto: '再赢一场就能进入季后赛。'
          ),
        MomentoDePlayoffs.otraOportunidad => (
            titulo: '最后的机会',
            texto: '虽然输了，但还有一场争夺最后席位的比赛。赢下它就能晋级。'
          ),
        MomentoDePlayoffs.clasificado => (
            titulo: '进入季后赛！',
            texto: '附加赛已经闯过。接下来是七场四胜。'
          ),
        MomentoDePlayoffs.aSemifinales => (
            titulo: '晋级半决赛！',
            texto: '首轮过关。还剩八支球队。'
          ),
        MomentoDePlayoffs.aFinalDeConferencia => (
            titulo: '晋级分区决赛！',
            texto: '只剩四支球队了。'
          ),
        MomentoDePlayoffs.aLaFinal => (
            titulo: '晋级总决赛！',
            texto: '你们赢得了分区冠军。只差最后一步：戒指。'
          ),
        MomentoDePlayoffs.caeEnPlayIn => (
            titulo: '一场之差出局',
            texto: '附加赛毫不留情：赛季到此结束。'
          ),
        MomentoDePlayoffs.caeEnPrimeraRonda => (
            titulo: '止步首轮',
            texto: '能进季后赛已经不错。明年再来。'
          ),
        MomentoDePlayoffs.caeEnSemifinales => (
            titulo: '止步半决赛',
            texto: '你们跻身八强。还差一步。'
          ),
        MomentoDePlayoffs.caeEnFinalDeConferencia => (
            titulo: '距总决赛一步之遥',
            texto: '分区决赛失利。很少有失败如此痛心。'
          ),
        MomentoDePlayoffs.pierdeLaFinal => (
            titulo: '离戒指如此之近',
            texto: '总决赛失利。这支球队差一点就赢得了一切。'
          ),
      };

  @override
  String get porQueHasGanado =>
      '你为什么赢了';
  @override
  String get porQueHasPerdido =>
      '你为什么输了';
  @override
  String get queHaPesado =>
      '这些比赛的关键因素';
  @override
  String get puntosDeCadaCosa =>
      '每个因素为你带来或损失的分数';
  @override
  String get puntosPorPartido =>
      '每个因素平均每场为你带来或损失的分数';
  @override
  String factorDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla => '阵容实力',
        FactorDePartido.bajas => '伤病缺阵',
        FactorDePartido.puestos => '球员错位',
        FactorDePartido.cansancio => '疲劳',
        FactorDePartido.entrenador => '教练',
        FactorDePartido.estilo => '比赛风格',
        FactorDePartido.campo => '主场优势',
        FactorDePartido.aciertoPropio => '你的手感',
        FactorDePartido.aciertoRival => '对手的手感',
        FactorDePartido.prorroga => '加时赛',
      };
  @override
  String consejoDePartido(FactorDePartido factor) => switch (factor) {
        FactorDePartido.plantilla =>
          '对手的阵容更强。这需要时间：交易、选秀和自由球员。',
        FactorDePartido.bajas =>
          '你缺少受伤的球员。更深的替补席可以弥补。',
        FactorDePartido.puestos =>
          '有球员打错了位置。请检查阵容中的位置。',
        FactorDePartido.cansancio =>
          '你的球员比对手更疲劳。分配好上场时间：超过34分钟就会有影响。',
        FactorDePartido.entrenador =>
          '对手的教练更能发挥球队实力。更好的教练每晚都能为你带来分数。',
        FactorDePartido.estilo =>
          '你的风格不适合你的球员。自动模式会选择最适合他们的风格。',
        _ => '',
      };
}
