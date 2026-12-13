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

class SahabaPage extends StatelessWidget {
  const SahabaPage({super.key});
  @override
  Widget build(BuildContext c) => lessonList(c, 'قصص الصحابة', sahaba,
      top: Padding(padding: const EdgeInsets.only(bottom: 12), child: FilledButton.icon(onPressed: () => launchUrl(Uri.parse('https://midad.com/collection/53872'), mode: LaunchMode.externalApplication), icon: const Icon(Icons.headphones_rounded), label: const Text('استماع بأصوات المشايخ (موقع مداد)'))));
}

const salahLessons = <(String, String)>[
  ('شروط الصلاة', 'الإسلام والعقل والتمييز.\nدخول الوقت.\nالطهارة من الحدث (الوضوء أو الغسل).\nطهارة البدن والثوب والمكان.\nستر العورة.\nاستقبال القبلة.\nالنية، ومحلها القلب.'),
  ('عدد الركعات', 'الفجر: ركعتان، جهرية.\nالظهر: أربع، سرية.\nالعصر: أربع، سرية.\nالمغرب: ثلاث، يجهر في الأوليين.\nالعشاء: أربع، يجهر في الأوليين.\nالجمعة: ركعتان بعد الخطبة.\nالسنن المؤكدة: ركعتان قبل الفجر، وأربع قبل الظهر واثنتان بعده، واثنتان بعد المغرب، واثنتان بعد العشاء.'),
  ('الركعة خطوة بخطوة', '١. كبّر قائلًا: الله أكبر، ارفع يديك وضع اليمنى على اليسرى.\n٢. دعاء الاستفتاح (سنة في الأولى): سبحانك اللهم وبحمدك، وتبارك اسمك، وتعالى جدك، ولا إله غيرك.\n٣. استعذ وبسمل واقرأ الفاتحة، ثم سورة أو آيات في الركعتين الأوليين.\n٤. كبّر واركع وقل: سبحان ربي العظيم (ثلاثًا).\n٥. ارفع قائلًا: سمع الله لمن حمده، ثم: ربنا ولك الحمد.\n٦. كبّر واسجد على الجبهة مع الأنف والكفين والركبتين وأطراف القدمين، وقل: سبحان ربي الأعلى (ثلاثًا).\n٧. كبّر واجلس وقل: رب اغفر لي، رب اغفر لي.\n٨. اسجد السجدة الثانية كالأولى، ثم قم للركعة التالية مكبرًا.'),
  ('التشهد والتسليم', 'بعد الركعة الثانية: التحيات لله والصلوات والطيبات، السلام عليك أيها النبي ورحمة الله وبركاته، السلام علينا وعلى عباد الله الصالحين، أشهد أن لا إله إلا الله وأشهد أن محمدًا عبده ورسوله.\nوفي التشهد الأخير تزيد: اللهم صل على محمد وعلى آل محمد كما صليت على إبراهيم وعلى آل إبراهيم إنك حميد مجيد، اللهم بارك على محمد وعلى آل محمد كما باركت على إبراهيم وعلى آل إبراهيم إنك حميد مجيد.\nثم تستعيذ من عذاب جهنم وعذاب القبر وفتنة المحيا والممات وفتنة المسيح الدجال.\nثم تسلم يمينًا ويسارًا: السلام عليكم ورحمة الله.'),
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
    final every = S.i.n('zkEvery', 0);
    return pg(
        c,
        'ذكّرني بالله',
        ListView(padding: const EdgeInsets.all(16), children: [
          const Text('كل كم دقيقة تريد سماع الصلاة على النبي ﷺ والذكر؟', style: TextStyle(fontSize: 18)),
          Wrap(spacing: 8, children: [
            for (final v in [0, 5, 10, 15, 30, 60, 120, 180]) ChoiceChip(label: Text(v == 0 ? 'إيقاف' : '$v'), selected: every == v, onSelected: (_) => set('zkEvery', v)),
          ]),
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
    ('zikr_3', 'سبحان الله وبحمده'),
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
