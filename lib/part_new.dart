part of 'main.dart';

// ================= قراءة النصوص =================
class ReadPage extends StatelessWidget {
  final String title, text;
  const ReadPage(this.title, this.text, {super.key});
  @override
  Widget build(BuildContext c) => pg(c, title, ListView(padding: const EdgeInsets.all(14), children: [G(child: SelectableText(text, style: TextStyle(fontSize: S.i.f('fs', 22) - 2, height: 2.1)))]));
}

Widget lessonList(BuildContext c, String title, List<(String, String)> l, {Widget? top}) => pg(
    c,
    title,
    ListView(padding: const EdgeInsets.all(12), children: [
      if (top != null) top,
      for (var i = 0; i < l.length; i++)
        Fx(
            i < 8 ? i : 0,
            Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: G(
                    onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => ReadPage(l[i].$1, l[i].$2))),
                    child: Row(children: [
                      Expanded(child: Text(l[i].$1, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                      const Icon(Icons.menu_book_rounded, color: gold),
                    ])))),
    ]));

class LearnSalah extends StatelessWidget {
  const LearnSalah({super.key});
  @override
  Widget build(BuildContext c) => lessonList(c, 'تعليم الصلاة', salahLessons);
}

const kSahabaAudio = 'way2sona_20160319_2229';
String normAr(String x) => x.replaceAll(RegExp('[أإآ]'), 'ا');

class SahabaPage extends StatelessWidget {
  const SahabaPage({super.key});
  @override
  Widget build(BuildContext c) {
    void go(Widget w) => Navigator.push(c, MaterialPageRoute(builder: (_) => w));
    Widget tile(String t, IconData i, Widget w) => Padding(padding: const EdgeInsets.only(bottom: 10), child: G(onTap: () => go(w), child: Row(children: [Expanded(child: Text(t, style: const TextStyle(fontSize: 18))), Icon(i, color: gold)])));
    return DefaultTabController(
        length: 2,
        child: pg(
            c,
            'قصص الصحابة',
            Column(children: [
              const TabBar(tabs: [Tab(text: 'قراءة'), Tab(text: 'استماع')]),
              Expanded(
                  child: TabBarView(children: [
                ListView(padding: const EdgeInsets.all(12), children: [for (final x in sahaba) tile(x.$1, Icons.menu_book_rounded, SahabiPage(x.$1, x.$2))]),
                ListView(padding: const EdgeInsets.all(12), children: [
                  tile('شخصيات وعِبَر - نبيل العوضي', Icons.headphones_rounded, const ArchiveFiles(kSahabaAudio, 'شخصيات وعِبَر')),
                  tile('الخلفاء الراشدون - نبيل العوضي', Icons.headphones_rounded, const ArchiveFiles('Selselet_Kholafa2_A-Rachidin_Cheikh_Nabil_Al-awadi_up-by-muslem', 'الخلفاء الراشدون')),
                  tile('بحث عن تسجيلات أخرى', Icons.search, const ArchiveSearch('قصص الصحابة')),
                ]),
              ])),
            ])));
  }
}

class SahabiPage extends StatelessWidget {
  final String name, text;
  const SahabiPage(this.name, this.text, {super.key});
  @override
  Widget build(BuildContext c) => pg(
      c,
      name,
      ListView(padding: const EdgeInsets.all(14), children: [
        FilledButton.icon(
            onPressed: () => Navigator.push(c, MaterialPageRoute(builder: (_) => ArchiveFiles(kSahabaAudio, name, filter: name.startsWith('أبو بكر') ? 'بكر' : name.split(' ').first))),
            icon: const Icon(Icons.headphones_rounded),
            label: const Text('استمع للقصة')),
        const SizedBox(height: 12),
        G(child: SelectableText(text, style: TextStyle(fontSize: S.i.f('fs', 22) - 2, height: 2.1))),
      ]));
}

const salahLessons = <(String, String)>[
  ('١. الوضوء', 'النية في القلب ثم: بسم الله.\nاغسل الكفين ثلاثًا.\nتمضمض واستنشق ثلاثًا.\nاغسل الوجه ثلاثًا.\nاغسل اليدين إلى المرفقين ثلاثًا، اليمنى ثم اليسرى.\nامسح الرأس والأذنين مرة.\nاغسل الرجلين إلى الكعبين ثلاثًا.\nثم قل: أشهد أن لا إله إلا الله وحده لا شريك له، وأشهد أن محمدًا عبده ورسوله.\nنواقضه: الخارج من السبيلين، والنوم المستغرق، وزوال العقل، وأكل لحم الإبل ومس الفرج على خلاف بين العلماء.'),
  ('٢. قبل الدخول في الصلاة', 'تأكد من دخول الوقت والطهارة وستر العورة واستقبال القبلة.\nردد مع المؤذن، وقل عند الحيعلتين: لا حول ولا قوة إلا بالله، ثم صل على النبي ﷺ وقل: اللهم رب هذه الدعوة التامة والصلاة القائمة آت محمدًا الوسيلة والفضيلة وابعثه مقامًا محمودًا الذي وعدته.\nاتخذ سترة، وانو الصلاة بقلبك.'),
  ('شروط الصلاة', 'الإسلام والعقل والتمييز.\nدخول الوقت.\nالطهارة من الحدث (الوضوء أو الغسل).\nطهارة البدن والثوب والمكان.\nستر العورة.\nاستقبال القبلة.\nالنية، ومحلها القلب.'),
  ('عدد الركعات', 'الفجر: ركعتان، جهرية.\nالظهر: أربع، سرية.\nالعصر: أربع، سرية.\nالمغرب: ثلاث، يجهر في الأوليين.\nالعشاء: أربع، يجهر في الأوليين.\nالجمعة: ركعتان بعد الخطبة.\nالسنن المؤكدة: ركعتان قبل الفجر، وأربع قبل الظهر واثنتان بعده، واثنتان بعد المغرب، واثنتان بعد العشاء.'),
  ('الركعة خطوة بخطوة', '١. كبّر قائلًا: الله أكبر، ارفع يديك وضع اليمنى على اليسرى.\n٢. دعاء الاستفتاح (سنة في الأولى): سبحانك اللهم وبحمدك، وتبارك اسمك، وتعالى جدك، ولا إله غيرك.\n٣. استعذ وبسمل واقرأ الفاتحة، ثم سورة أو آيات في الركعتين الأوليين.\n٤. كبّر واركع وقل: سبحان ربي العظيم (ثلاثًا).\n٥. ارفع قائلًا: سمع الله لمن حمده، ثم: ربنا ولك الحمد.\n٦. كبّر واسجد على الجبهة مع الأنف والكفين والركبتين وأطراف القدمين، وقل: سبحان ربي الأعلى (ثلاثًا).\n٧. كبّر واجلس وقل: رب اغفر لي، رب اغفر لي.\n٨. اسجد السجدة الثانية كالأولى، ثم قم للركعة التالية مكبرًا.'),
  ('التشهد والتسليم', 'بعد الركعة الثانية: التحيات لله والصلوات والطيبات، السلام عليك أيها النبي ورحمة الله وبركاته، السلام علينا وعلى عباد الله الصالحين، أشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله.\nوفي التشهد الأخير تزيد: اللهم صل على محمد وعلى آل محمد كما صليت على إبراهيم وعلى آل إبراهيم إنك حميد مجيد، اللهم بارك على محمد وعلى آل محمد كما باركت على إبراهيم وعلى آل إبراهيم إنك حميد مجيد.\nثم تستعيذ من عذاب جهنم وعذاب القبر وفتنة المحيا والممات وفتنة المسيح الدجال.\nثم تسلم يمينًا ويسارًا: السلام عليكم ورحمة الله.'),
  ('الفجر بالترتيب', 'سنة الفجر ركعتان أولًا.\nالفرض: تكبيرة الإحرام، الاستفتاح، الفاتحة وسورة جهرًا، ركوع، رفع، سجدتان.\nالركعة الثانية: الفاتحة وسورة، ركوع، رفع، سجدتان، ثم التشهد كاملًا مع الصلاة الإبراهيمية، ثم التسليم.'),
  ('الظهر والعصر والعشاء بالترتيب', 'الركعة ١: تكبيرة الإحرام، استفتاح، فاتحة وسورة، ركوع، رفع، سجدتان.\nالركعة ٢: فاتحة وسورة، ركوع، رفع، سجدتان، التشهد الأول.\nالركعة ٣: قم مكبرًا، الفاتحة، ركوع، رفع، سجدتان.\nالركعة ٤: الفاتحة، ركوع، رفع، سجدتان، التشهد الأخير، التسليم.\nالعشاء يجهر في أولييها، والظهر والعصر سرًا.'),
  ('المغرب بالترتيب', 'ركعتان كالسابق جهرًا ثم التشهد الأول، ثم ركعة ثالثة بالفاتحة سرًا، ثم التشهد الأخير والتسليم. وبعدها ركعتان سنة.'),
  ('أذكار بعد الصلاة', 'أستغفر الله (ثلاثًا).\nاللهم أنت السلام ومنك السلام تباركت يا ذا الجلال والإكرام.\nسبحان الله (٣٣)، الحمد لله (٣٣)، الله أكبر (٣٣)، وتمام المئة: لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير.\nآية الكرسي، ثم الإخلاص والمعوذتان.'),
  ('الوتر والجمعة والمسافر والمريض', 'الوتر: بعد العشاء إلى الفجر، أقله ركعة، ويشرع فيه القنوت.\nالجمعة: خطبتان ثم ركعتان جهرًا، وتنصت للخطبة.\nالمسافر: يقصر الرباعية ركعتين، وله الجمع عند الحاجة.\nالمريض: يصلي قائمًا، فإن لم يستطع فقاعدًا، فإن لم يستطع فعلى جنب.'),
  ('أركان الصلاة', 'القيام مع القدرة، وتكبيرة الإحرام، والفاتحة، والركوع، والرفع منه، والسجود، والجلوس بين السجدتين، والطمأنينة، والتشهد الأخير وجلوسه، والتسليم، والترتيب.\nمن ترك ركنًا لزمه الإتيان به، ولا يجبره سجود السهو وحده.'),
  ('مبطلات الصلاة', 'انتقاض الوضوء.\nالكلام عمدًا.\nالأكل أو الشرب عمدًا.\nالضحك بصوت (القهقهة).\nالحركة الكثيرة المتوالية لغير ضرورة.\nترك ركن أو شرط عمدًا، أو زيادة ركوع أو سجود عمدًا.\nكشف العورة مع القدرة على سترها.\nالانحراف عن القبلة بلا عذر.\nقطع النية.'),
  ('المكروهات وسجود السهو', 'يكره: الالتفات بلا حاجة، والعبث، ورفع البصر إلى السماء، والصلاة مع مدافعة البول أو بحضرة طعام تشتهيه. وهي لا تبطل الصلاة.\nسجود السهو: سجدتان عند الزيادة أو النقص أو الشك. إن شككت في العدد فابنِ على الأقل. ويكون قبل السلام أو بعده على تفصيل بين المذاهب.\nوفي تفاصيل الأحكام خلاف بين المذاهب، فاسأل أهل العلم فيما يشكل عليك.'),
];

const sahaba = <(String, String)>[
  ('أبو بكر الصديق', 'أول من أسلم من الرجال، وصاحب النبي ﷺ في الغار والهجرة. أنفق ماله في سبيل الله وأعتق بلالًا. ولي الخلافة بعد النبي ﷺ فثبّت المسلمين وأمر بجمع القرآن.'),
  ('عمر بن الخطاب', 'كان إسلامه عزًّا للمسلمين، ولقب بالفاروق. اشتهر بالعدل وتفقد الرعية ليلًا. فتحت في خلافته الشام ومصر وفارس، واستشهد وهو يصلي الفجر.'),
  ('عثمان بن عفان', 'ذو النورين، تزوج ابنتي النبي ﷺ رقية ثم أم كلثوم. جهز جيش العسرة، واشترى بئر رومة للمسلمين، ونسخ المصاحف وأرسلها إلى الأمصار. استشهد وهو يقرأ القرآن.'),
  ('علي بن أبي طالب', 'ابن عم النبي ﷺ وزوج فاطمة، وأول من أسلم من الصبيان. نام في فراش النبي ليلة الهجرة، وأعطاه الراية يوم خيبر. عرف بالشجاعة والعلم، وكان رابع الخلفاء.'),
  ('بلال بن رباح', 'عذبه أمية بن خلف في رمضاء مكة فكان يقول: أحد أحد. اشتراه أبو بكر وأعتقه، وصار مؤذن رسول الله ﷺ، وأذن فوق الكعبة يوم الفتح.'),
  ('مصعب بن عمير', 'كان من أنعم شباب مكة، فترك النعيم لأجل الإسلام. أرسله النبي ﷺ إلى المدينة معلمًا فأسلم على يديه كثيرون. استشهد يوم أحد حاملًا اللواء ولم يجدوا ما يكفي لتكفينه.'),
  ('سلمان الفارسي', 'خرج من فارس يبحث عن الدين الحق وتنقل بين الرهبان حتى بيع رقيقًا إلى المدينة، فعرف علامات النبوة وأسلم. وهو صاحب مشورة حفر الخندق.'),
  ('خالد بن الوليد', 'أسلم قبل فتح مكة، ولقبه النبي ﷺ سيف الله. أنقذ الجيش يوم مؤتة، وقاد معارك الردة واليرموك. ومات على فراشه بعد حياة كلها جهاد.'),
];

// ================= ذكّرني بالله =================
class ZikrSettings extends StatefulWidget {
  const ZikrSettings({super.key});
  @override
  State<ZikrSettings> createState() => _ZkS();
}

class _ZkS extends State<ZikrSettings> {
  void set(String k, Object v) {
    S.i.set(k, v);
    setState(() {});
    reschedule();
  }

  @override
  Widget build(BuildContext c) {
    const names = ['صلِّ على النبي ﷺ', 'اذكر الله', 'لا إله إلا الله', 'سبحان الله', 'أستغفر الله'];
    return pg(
        c,
        'ذكّرني بالله',
        ListView(padding: const EdgeInsets.all(16), children: [
          for (var i = 0; i < 5; i++) ...[
            Text(names[i], style: const TextStyle(fontSize: 18, color: gold)),
            Wrap(spacing: 8, children: [
              for (final v in [0, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 20, 30, 45, 60, 120, 180]) ChoiceChip(label: Text(v == 0 ? 'إيقاف' : '$v د'), selected: S.i.n('zkEvery_$i', 0) == v, onSelected: (_) => set('zkEvery_$i', v)),
            ]),
            const SizedBox(height: 10),
          ],
          SwitchListTile(title: const Text('هدوء من ١١ مساءً إلى ٦ صباحًا'), value: S.i.b('zkQuiet', true), onChanged: (v) => set('zkQuiet', v)),
        ]));
  }
}

// ================= أصوات التنبيهات =================
class VoicePage extends StatefulWidget {
  const VoicePage({super.key});
  @override
  State<VoicePage> createState() => _VoiceS();
}

class _VoiceS extends State<VoicePage> {
  final pl = AudioPlayer();
  Directory? dir;
  final keys = <(String, String)>[
    for (var i = 0; i < 5; i++) ...[
      ('soon_$i', 'اقتربت صلاة ${prayerNames[i]}'),
      ('remind_$i', 'هل صليت ${prayerNames[i]}؟'),
      ('missed_$i', 'فاتتك صلاة ${prayerNames[i]}'),
    ],
    ('fast', 'تذكير الصيام'),
    ('sadaqa', 'تذكير الصدقة'),
    ('qada', 'صلوات القضاء'),
    ('zikr_0', 'صلِّ على النبي ﷺ'),
    ('zikr_1', 'اذكر الله'),
    ('zikr_2', 'لا إله إلا الله'),
    ('zikr_3', 'سبحان الله'),
    ('zikr_4', 'أستغفر الله'),
  ];

  @override
  void initState() {
    super.initState();
    getApplicationDocumentsDirectory().then((d) async {
      final v = await Directory('${d.path}/voice').create(recursive: true);
      if (mounted) setState(() => dir = v);
    });
  }

  @override
  void dispose() {
    pl.dispose();
    super.dispose();
  }

  File own(String k) => File('${dir!.path}/$k');

  @override
  Widget build(BuildContext c) => pg(
      c,
      'أصوات التنبيهات',
      dir == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.all(12), children: [
              const Text('سجّل الجملة بصوتك أو نزّل تسجيلًا، ثم اختره من زر المجلد. بدونه يعمل الصوت الافتراضي من الأذان.', textAlign: TextAlign.center),
              FilledButton.icon(onPressed: () async { await Navigator.push(c, MaterialPageRoute(builder: (_) => const ArchiveSearch('تنبيه الصلاة'))); if (mounted) setState(() {}); }, icon: const Icon(Icons.search), label: const Text('ابحث وحمّل أصواتًا من الإنترنت')),
              for (final k in keys)
                ListTile(
                  title: Text(k.$2),
                  subtitle: Text(own(k.$1).existsSync() ? 'صوتك' : 'افتراضي'),
                  leading: IconButton(icon: const Icon(Icons.play_circle_fill_rounded, color: gold), onPressed: () => pl.play(own(k.$1).existsSync() ? DeviceFileSource(own(k.$1).path) : AssetSource('alerts/${k.$1}.mp3'))),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                        icon: const Icon(Icons.folder_open_rounded),
                        onPressed: () async {
                          final src = (await FilePicker.platform.pickFiles(type: FileType.audio))?.files.single.path;
                          if (src == null) return;
                          await File(src).copy(own(k.$1).path);
                          if (mounted) setState(() {});
                        }),
                    IconButton(
                        icon: const Icon(Icons.restore_rounded),
                        onPressed: () async {
                          if (own(k.$1).existsSync()) await own(k.$1).delete();
                          if (mounted) setState(() {});
                        }),
                  ]),
                ),
            ]));
}

// ================= مكتبة صوتية من archive.org =================
Future<Map<String, dynamic>> getJson(Uri u) async {
  final h = HttpClient()..connectionTimeout = const Duration(seconds: 20);
  try {
    final r = await (await h.getUrl(u)).close();
    return jsonDecode(await r.transform(utf8.decoder).join()) as Map<String, dynamic>;
  } finally {
    h.close();
  }
}

class ArchiveSearch extends StatefulWidget {
  final String q;
  const ArchiveSearch(this.q, {super.key});
  @override
  State<ArchiveSearch> createState() => _ArS();
}

class _ArS extends State<ArchiveSearch> {
  late final t = TextEditingController(text: widget.q);
  late Future<Map<String, dynamic>> f = find();
  Future<Map<String, dynamic>> find() => getJson(Uri.https('archive.org', '/advancedsearch.php', {'q': '(${t.text}) AND mediatype:audio', 'fl[]': 'identifier,title', 'sort[]': 'downloads desc', 'rows': '30', 'output': 'json'}));
  @override
  Widget build(BuildContext c) => pg(
      c,
      'بحث صوتي',
      Column(children: [
        Padding(padding: const EdgeInsets.all(12), child: TextField(controller: t, textInputAction: TextInputAction.search, onSubmitted: (_) => setState(() => f = find()))),
        Expanded(
            child: FutureBuilder<Map<String, dynamic>>(
                future: f,
                builder: (_, s) {
                  if (s.hasError) return const Center(child: Text('تأكد من الإنترنت'));
                  if (s.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
                  final l = s.data!['response']['docs'] as List;
                  return ListView(children: [
                    for (final d in l) ListTile(title: Text('${d['title']}'), onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => ArchiveFiles('${d['identifier']}', '${d['title']}')))),
                  ]);
                })),
      ]));
}

class ArchiveFiles extends StatefulWidget {
  final String id, title, filter;
  const ArchiveFiles(this.id, this.title, {super.key, this.filter = ''});
  @override
  State<ArchiveFiles> createState() => _ArF();
}

class _ArF extends State<ArchiveFiles> {
  final pl = AudioPlayer();
  late final f = getJson(Uri.https('archive.org', '/metadata/${widget.id}'));
  List<String> names = [];
  int cur = -1;

  @override
  void initState() {
    super.initState();
    pl.onPlayerComplete.listen((_) {
      if (cur + 1 < names.length) play(cur + 1);
    });
  }

  @override
  void dispose() {
    pl.dispose();
    super.dispose();
  }

  Uri url(String n) => Uri(scheme: 'https', host: 'archive.org', pathSegments: ['download', widget.id, ...n.split('/')]);

  Future<void> play(int i) async {
    if (i == cur) {
      await pl.stop();
      setState(() => cur = -1);
      return;
    }
    setState(() => cur = i);
    await pl.play(UrlSource(url(names[i]).toString()));
  }

  // تحميل الملف كصوت لتنبيه يختاره المستخدم
  Future<void> save(String n) async {
    const keys = {'soon': 'اقتربت', 'remind': 'هل صليت', 'missed': 'فاتتك'};
    final opts = <(String, String)>[
      for (var i = 0; i < 5; i++) for (final k in keys.entries) ('${k.key}_$i', '${k.value} ${prayerNames[i]}'),
      ('fast', 'الصيام'),
      for (var i = 0; i < 5; i++) ('zikr_$i', ['الصلاة على النبي', 'اذكر الله', 'لا إله إلا الله', 'سبحان الله', 'أستغفر الله'][i]),
    ];
    final k = await showDialog<String>(context: context, builder: (c) => SimpleDialog(title: const Text('استخدمه لـ'), children: [for (final o in opts) SimpleDialogOption(onPressed: () => Navigator.pop(c, o.$1), child: Text(o.$2))]));
    if (k == null || !mounted) return;
    var ok = true;
    final h = HttpClient();
    try {
      final d = await Directory('${(await getApplicationDocumentsDirectory()).path}/voice').create(recursive: true);
      final r = await (await h.getUrl(url(n))).close();
      if (r.statusCode != 200) throw Exception();
      await r.pipe(File('${d.path}/$k.part').openWrite());
      await File('${d.path}/$k.part').rename('${d.path}/$k');
    } catch (_) {
      ok = false;
    } finally {
      h.close();
    }
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'تم الحفظ' : 'تعذّر التحميل')));
  }

  @override
  Widget build(BuildContext c) => pg(
      c,
      widget.title,
      FutureBuilder<Map<String, dynamic>>(
          future: f,
          builder: (_, s) {
            if (s.hasError) return const Center(child: Text('تأكد من الإنترنت'));
            if (!s.hasData) return const Center(child: CircularProgressIndicator());
            names = [for (final x in (s.data!['files'] as List? ?? [])) if ('${x['name']}'.toLowerCase().endsWith('.mp3') && normAr('${x['name']}').contains(normAr(widget.filter))) '${x['name']}'];
            names.sort((a, b) => a.replaceAllMapped(RegExp(r'\d+'), (m) => m[0]!.padLeft(4, '0')).compareTo(b.replaceAllMapped(RegExp(r'\d+'), (m) => m[0]!.padLeft(4, '0'))));
            return ListView.builder(
                itemCount: names.length,
                itemBuilder: (_, i) => ListTile(
                    leading: IconButton(icon: Icon(cur == i ? Icons.stop_circle : Icons.play_circle, color: gold), onPressed: () => play(i)),
                    title: Text(names[i].replaceAll('.mp3', '')),
                    trailing: IconButton(icon: const Icon(Icons.download), onPressed: () => save(names[i]))));
          }));
}
