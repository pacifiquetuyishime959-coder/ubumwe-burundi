class PeaceCourse {
  final int number;
  final String titleFr;
  final String titleRn;
  final String summaryFr;
  final String summaryRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const PeaceCourse({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.summaryFr,
    required this.summaryRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

class HistoryChapter {
  final String periodFr;
  final String periodRn;
  final String titleFr;
  final String titleRn;
  final String contentFr;
  final String contentRn;

  const HistoryChapter({
    required this.periodFr,
    required this.periodRn,
    required this.titleFr,
    required this.titleRn,
    required this.contentFr,
    required this.contentRn,
  });
}

class PrejudiceCase {
  final String id;
  final String statementFr;
  final String statementRn;
  final String analysisFr;
  final String analysisRn;
  final String responseFr;
  final String responseRn;

  const PrejudiceCase({
    required this.id,
    required this.statementFr,
    required this.statementRn,
    required this.analysisFr,
    required this.analysisRn,
    required this.responseFr,
    required this.responseRn,
  });
}

class PeaceDialogueTopic {
  final String id;
  final String titleFr;
  final String titleRn;
  final String questionFr;
  final String questionRn;
  final int reactions;

  const PeaceDialogueTopic({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.questionFr,
    required this.questionRn,
    required this.reactions,
  });
}

const List<PeaceCourse> peaceCoursesList = [
  PeaceCourse(
    number: 1,
    titleFr: 'Comprendre la paix',
    titleRn: 'Gutahura amahoro',
    summaryFr: 'La paix va au-delà de l’absence de guerre : c’est la confiance et le respect mutuel.',
    summaryRn: 'Amahoro ntabwo ari ukutabaho kw’intambara gusa, ni ukwizerana n’icubahiro.',
    pointsFr: [
      'La paix positive repose sur la justice, le dialogue et la solidarité.',
      'La confiance se construit par nos actions quotidiennes.',
      'Chaque jeune peut être un acteur de paix dans sa famille et son quartier.',
    ],
    pointsRn: [
      'Amahoro arambye ashingiye ku butungane, ikiyago n’ugufashanya.',
      'Ukwizerana kwubakwa n’ibikorwa vyiza vya buri musi.',
      'Buri murwaruka arashobora kuba umukozi w’amahoro.',
    ],
  ),
  PeaceCourse(
    number: 2,
    titleFr: 'Prévenir la transmission de la haine',
    titleRn: 'Gukinga urwanko',
    summaryFr: 'Ne pas répéter les généralisations et répondre avec calme.',
    summaryRn: 'Kutabwira abandi amajambo y’amacakubiri no kwishura mu mutekano.',
    pointsFr: [
      'L’identité ethnique ne détermine ni la valeur ni le caractère d’une personne.',
      'Ne répétez pas automatiquement un discours négatif entendu autour de vous.',
      'Favorisez la discussion respectueuse plutôt que la provocation.',
    ],
    pointsRn: [
      'Ubwoko ntibupima agaciro canke umutima w’umuntu.',
      'Ntukigane amajambo mabi wumvise adafise ishingiro.',
      'Shira imbere ikiyago c’icubahiro aho gutera umudugararo.',
    ],
  ),
  PeaceCourse(
    number: 3,
    titleFr: 'Résolution pacifique des conflits',
    titleRn: 'Gutorera inyishu amatati mu mahoro',
    summaryFr: 'Écoute active, communication non violente et médiation.',
    summaryRn: 'Gutega amatwi, kuvuga utekanye n’ugusabikanya.',
    pointsFr: [
      'Écoutez l’autre jusqu’au bout avant de répondre.',
      'Parlez des faits sans insulter ni accuser tout un groupe.',
      'Demandez l’aide d’un facilitateur formé en cas de tension durable.',
    ],
    pointsRn: [
      'Umva uwo muvugana imbere yo kwishura.',
      'Vuga ivyabaye utatutse umuntu canke umurwi.',
      'Saba imfashanyo y’umufasha w’amahoro igihe hari ingorane.',
    ],
  ),
];

const List<HistoryChapter> historyChaptersList = [
  HistoryChapter(
    periodFr: 'Fondements culturels',
    periodRn: 'Imico ya kera',
    titleFr: 'Solidarité et institutions traditionnelles',
    titleRn: 'Ubumwe n’imigenzo ya kera',
    contentFr: 'La société burundaise a longtemps valorisé la solidarité entre voisins, la médiation locale (Bashingantahe) et le respect des liens communautaires.',
    contentRn: 'Mu Burundi bwa kera, ubumwe, gufashanya hagati y’ababanyi n’ubushingantahe vyari bifise agaciro kanini.',
  ),
  HistoryChapter(
    periodFr: 'Mémoire & leçons du passé',
    periodRn: 'Igihe ca kera n’ivyigwa',
    titleFr: 'Comprendre sans culpabilité collective',
    titleRn: 'Gutahura tudashize iceyi ku murwi wose',
    contentFr: 'Les périodes de violences ont causé de profondes souffrances. Comprendre l’histoire avec rigueur permet d’honorer les victimes sans jamais attribuer une faute collective à toute une communauté.',
    contentRn: 'Ibihe vy’intambara vyazanye intimba nyinshi. Gutahura kahise neza bidufasha kwubaka amahoro tudashize ikosa ku bwoko bwose.',
  ),
  HistoryChapter(
    periodFr: 'Vers la réconciliation',
    periodRn: 'Kujana mu mahoro',
    titleFr: 'Construire un avenir commun',
    titleRn: 'Kwubaka kazoza hamwe',
    contentFr: 'La paix durable demande de reconnaître les faits, de refuser la manipulation identitaire et de coopérer autour de projets utiles à tous les Burundais.',
    contentRn: 'Amahoro arambye asaba kumenya ukuri, kwanka amacakubiri no gukorera hamwe ibikorwa vyiza.',
  ),
];

const List<PrejudiceCase> prejudiceCasesList = [
  PrejudiceCase(
    id: 'P1',
    statementFr: '« On ne peut pas faire confiance aux personnes de telle communauté. »',
    statementRn: '« Nta muntu w’ico gice dushobora kwizera. »',
    analysisFr: 'C’est un préjugé : une généralisation injuste qui juge des milliers de personnes sur une idée reçue plutôt que sur leurs actes individuels.',
    analysisRn: 'Ico ni iciyumviro kibi : ntushobora gucirira urubanza abantu benshi bivuye ku kinyoma canke igitekerezo kimwe.',
    responseFr: 'Réponse pacifique : « La confiance dépend du comportement de chaque personne, pas de son origine. »',
    responseRn: 'Inyishu nziza : « Ukwizerana gushingiye ku ngeso z’umuntu wese, atari ku bwoko. »',
  ),
  PrejudiceCase(
    id: 'P2',
    statementFr: 'Un message sur les réseaux sociaux accuse tout un groupe d’être responsable d’un problème.',
    statementRn: 'Ubutumwa ku mbuga ngurukanabumenyi bushira ikosa ku murwi wose.',
    analysisFr: 'C’est une manipulation : ce type de discours attise la peur et la méfiance entre les communautés.',
    analysisRn: 'Iryo ni irementanya ryo gutera ubwoba n’amacakubiri mu bantu.',
    responseFr: 'Action responsable : ne pas partager le message, vérifier les faits et signaler le contenu si nécessaire.',
    responseRn: 'Ico wokora : ntukurusangire n’abandi, suzuma ukuri kandi umenyeshe inzego zibishinzwe.',
  ),
];

const List<PeaceDialogueTopic> peaceDialogueTopicsList = [
  PeaceDialogueTopic(
    id: 'D1',
    titleFr: 'Construire la confiance entre jeunes',
    titleRn: 'Kwubaka ukwizerana mu rwaruka',
    questionFr: 'Quelles activités communes (sport, environnement, études) nous rapprochent le plus ?',
    questionRn: 'Ni ibihe bikorwa (inkino, ibidukikije, amashure) biduhuza kuruta ibindi ?',
    reactions: 29,
  ),
  PeaceDialogueTopic(
    id: 'D2',
    titleFr: 'Réagir face à un discours de haine',
    titleRn: 'Kwirinda amajambo y’urwanko',
    questionFr: 'Comment répondre calmement quand quelqu’un généralise sur une communauté ?',
    questionRn: 'Wokwishura gute utekanye igihe umuntu avuze amajambo y’amacakubiri ?',
    reactions: 42,
  ),
  PeaceDialogueTopic(
    id: 'D3',
    titleFr: 'Parler du passé sans haine',
    titleRn: 'Kuvuga kahise ata rwanko',
    questionFr: 'Comment transmettre les leçons de l’histoire aux plus jeunes pour éviter les divisions ?',
    questionRn: 'Twokwigisha gute abakiri bato ivyigwa vya kahise mu mahoro ?',
    reactions: 21,
  ),
];
