import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const SengokuSyncApp());
}

class SengokuSyncApp extends StatelessWidget {
  const SengokuSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sengoku Sync',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0C0A09), // stone-950
        fontFamily: 'serif',
        useMaterial3: true,
      ),
      home: const SengokuSyncScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// --- データモデル ---

class Option {
  final String text;
  final int score;
  final String type;

  const Option({required this.text, required this.score, required this.type});
}

class Question {
  final int id;
  final String text;
  final String target;
  final List<Option> options;

  const Question({
    required this.id,
    required this.text,
    required this.target,
    required this.options,
  });
}

class WarlordStats {
  final int lea; // 統率
  final int val; // 武勇
  final int pol; // 政治
  final int intl; // 知略

  const WarlordStats({
    required this.lea,
    required this.val,
    required this.pol,
    required this.intl,
  });
}

class WarlordItem {
  final String name;
  final String desc;

  const WarlordItem({required this.name, required this.desc});
}

class Warlord {
  final String name;
  final String title;
  final List<Color> colors;
  final String quote;
  final String desc;
  final WarlordStats stats;
  final String job;
  final String strategy;
  final List<String> tactics;
  final String ally;
  final String enemy;
  final WarlordItem item;

  const Warlord({
    required this.name,
    required this.title,
    required this.colors,
    required this.quote,
    required this.desc,
    required this.stats,
    required this.job,
    required this.strategy,
    required this.tactics,
    required this.ally,
    required this.enemy,
    required this.item,
  });
}

// --- データ定義 ---

const List<Question> questions = [
  Question(
    id: 1,
    text: "軍議（会議）にて、殿から突然意見を求められた。",
    target: "EI",
    options: [
      Option(text: "好機！誰よりも先に、大声で己の策を提案する", score: 2, type: "E"),
      Option(text: "まずは周りの出方を待ち、最後にまとめて話す", score: 1, type: "E"),
      Option(text: "指名されるまでは黙って聞き役に徹する", score: 1, type: "I"),
      Option(text: "目立たぬよう気配を消し、心の中で策を練る", score: 2, type: "I"),
      Option(text: "某（それがし）には分からぬ…", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 2,
    text: "戦の合間の宴（飲み会）。あなたの過ごし方は？",
    target: "EI",
    options: [
      Option(text: "酒樽の真ん中で、多くの将と語らい踊る", score: 2, type: "E"),
      Option(text: "近くの席の者とだけ、じっくり語り合う", score: 1, type: "E"),
      Option(text: "少し離れた席で、酒の味を静かに楽しむ", score: 1, type: "I"),
      Option(text: "宴を抜け出し、一人月を愛でて英気を養う", score: 2, type: "I"),
      Option(text: "その時の気分による", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 3,
    text: "敵陣への密偵（リサーチ）を命じられた。",
    target: "SN",
    options: [
      Option(text: "敵兵に変装して潜り込み、五感で情報を得る", score: 2, type: "S"),
      Option(text: "確実な証拠や地図を持ち帰ることに専念する", score: 1, type: "S"),
      Option(text: "敵の動きから、裏にある「意図」を読み取る", score: 1, type: "N"),
      Option(text: "遠くから全体を俯瞰し、未来の戦況を予測する", score: 2, type: "N"),
      Option(text: "判断がつかぬ…", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 4,
    text: "南蛮から見たこともない「新兵器」が届いた。",
    target: "SN",
    options: [
      Option(text: "「怪しい」と警戒し、使い慣れた槍を信じる", score: 2, type: "S"),
      Option(text: "まずは構造を理解し、安全を確認してから使う", score: 1, type: "S"),
      Option(text: "「面白い！」と直感し、すぐに触ってみる", score: 1, type: "N"),
      Option(text: "「これで天下が変わる」と妄想し、即導入する", score: 2, type: "N"),
      Option(text: "興味がない", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 5,
    text: "部下が命令違反をしたが、結果的に敵将を討ち取った。",
    target: "TF",
    options: [
      Option(text: "軍律は絶対。泣いて馬謖を斬る（処罰する）", score: 2, type: "T"),
      Option(text: "功績は認めるが、秩序のために厳重注意する", score: 1, type: "T"),
      Option(text: "「よくやった！」と手放しで褒め称える", score: 1, type: "F"),
      Option(text: "部下の想いを汲み取り、共に涙を流して喜ぶ", score: 2, type: "F"),
      Option(text: "判断に迷う…", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 6,
    text: "同盟国が裏切るかもしれないという噂が流れた。",
    target: "TF",
    options: [
      Option(text: "「火のない所に煙は立たぬ」と先手を打つ", score: 2, type: "T"),
      Option(text: "利害関係を冷静に分析し、真偽を確かめる", score: 1, type: "T"),
      Option(text: "「彼らが裏切るはずがない」と信じて待つ", score: 1, type: "F"),
      Option(text: "直接会いに行き、相手の目を見て判断する", score: 2, type: "F"),
      Option(text: "分からぬ…", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 7,
    text: "明日は決戦の日（重要なプレゼン）。今夜はどうする？",
    target: "JP",
    options: [
      Option(text: "分刻みの工程表を再確認し、完璧に備える", score: 2, type: "J"),
      Option(text: "必要な準備だけ済ませ、早めに就寝する", score: 1, type: "J"),
      Option(text: "「なんとかなる」と開き直り、酒を飲む", score: 1, type: "P"),
      Option(text: "その場の閃きに賭け、何もせず天命を待つ", score: 2, type: "P"),
      Option(text: "決めていない", score: 0, type: "NONE"),
    ],
  ),
  Question(
    id: 8,
    text: "行軍中に突然の豪雨！道がぬかるんで進めない。",
    target: "JP",
    options: [
      Option(text: "工兵を呼び、即座に橋を架けて予定通り進む", score: 2, type: "J"),
      Option(text: "迂回路を探し、目的地への到着を最優先する", score: 1, type: "J"),
      Option(text: "「これも天命」と近くの村で雨宿りする", score: 1, type: "P"),
      Option(text: "予定を変更し、現地で宴（バーベキュー）を始める", score: 2, type: "P"),
      Option(text: "指示を待つ", score: 0, type: "NONE"),
    ],
  ),
];

const Map<String, Warlord> warlords = {
  "ENTJ": Warlord(
    name: "織田信長",
    title: "破壊と創造の革命児",
    colors: [Color(0xFF581C87), Color(0xFF7F1D1D)],
    quote: "「是非もなし」",
    desc: "古い慣習をぶっ壊すカリスマ。誰も思いつかないアイデアと実行力で、現代社会を最短距離で駆け上がる。",
    stats: WarlordStats(lea: 99, val: 88, pol: 94, intl: 92),
    job: "ベンチャー社長 / 外資系コンサル",
    strategy: "年功序列は無視せよ。実力主義の戦場でこそ輝く。",
    tactics: [
      "会議：結論から話せ。ダラダラした前置きは斬り捨てよ。",
      "メール：3行で済ませろ。",
      "弱点：部下の感情を無視しがち。「パワハラ」判定に注意せよ。",
    ],
    ally: "INTP",
    enemy: "ISFJ",
    item: WarlordItem(name: "最新iPad Pro", desc: "最新兵器で生産性を極限まで高めよ。"),
  ),
  "ISTJ": Warlord(
    name: "徳川家康",
    title: "忍耐の最終勝者",
    colors: [Color(0xFF14532D), Color(0xFF292524)],
    quote: "「人の一生は重荷を負うて遠き道を行くが如し」",
    desc: "派手さはないが、誰よりも緻密に計算しリスクを回避する。最後においしいところを持っていくのはあなただ。",
    stats: WarlordStats(lea: 95, val: 75, pol: 98, intl: 90),
    job: "公務員 / 経理 / 銀行員",
    strategy: "一発逆転は厳禁。積立投資のようにコツコツ信頼を貯めよ。",
    tactics: [
      "会議：議事録係を買って出よ。記録を支配する者が歴史を作る。",
      "メール：CCを駆使し、証拠を完璧に残せ。",
      "弱点：変化を恐れすぎる。たまにはリスクを取れ。",
    ],
    ally: "ESTP",
    enemy: "ENFP",
    item: WarlordItem(name: "高級革手帳 & 万年筆", desc: "信頼が命。見た目の堅実さに投資せよ。"),
  ),
  "ESFP": Warlord(
    name: "豊臣秀吉",
    title: "愛嬌とコミュ力の天才",
    colors: [Color(0xFFCA8A04), Color(0xFFC2410C)],
    quote: "「心配御無用！」",
    desc: "圧倒的な陽キャオーラと懐に入る上手さで出世街道を爆走する。",
    stats: WarlordStats(lea: 92, val: 80, pol: 95, intl: 88),
    job: "トップ営業 / 広告代理店 / YouTuber",
    strategy: "ロジックより情熱。飲みニケーションで天下を取れ。",
    tactics: [
      "会議：場の空気を読め。重い空気を笑いで変えるのが役目だ。",
      "メール：絵文字を使え。感情を乗せて相手を動かせ。",
      "弱点：長期計画が苦手。ノリだけで進むと足元をすくわれる。",
    ],
    ally: "ISFJ",
    enemy: "INTJ",
    item: WarlordItem(name: "最新スマートウォッチ", desc: "話のネタになるガジェットを持て。"),
  ),
  "INTJ": Warlord(
    name: "明智光秀",
    title: "孤高のストラテジスト",
    colors: [Color(0xFF1E3A8A), Color(0xFF1E293B)],
    quote: "「敵は本能寺にあり」",
    desc: "知略・教養はトップクラスだが、正論すぎて上司の怒りを買いやすい。",
    stats: WarlordStats(lea: 85, val: 78, pol: 90, intl: 99),
    job: "研究職 / 投資家 / 戦略家",
    strategy: "正論は刃物。あえて「バカなフリ」をする処世術を学べ。",
    tactics: [
      "会議：発言する前に深呼吸せよ。正解を言うのが正解とは限らない。",
      "メール：冷たく見えがちだ。冒頭に時候の挨拶を入れよ。",
      "弱点：完璧主義。他人のミスを許容する「遊び」を持て。",
    ],
    ally: "ENTP",
    enemy: "ESFP",
    item: WarlordItem(name: "ノイズキャンセリングイヤホン", desc: "誰にも邪魔されない思考の城を築け。"),
  ),
  "ENTP": Warlord(
    name: "伊達政宗",
    title: "早すぎた天才",
    colors: [Color(0xFF3730A3), Color(0xFF581C87)],
    quote: "「伊達者」",
    desc: "新しいもの好きで派手好き。常識に囚われない発想をするが、飽きっぽい。",
    stats: WarlordStats(lea: 88, val: 85, pol: 82, intl: 93),
    job: "起業家 / マーケター / クリエイター",
    strategy: "セルフブランディングが最強の武器になる。",
    tactics: [
      "会議：常識を疑う提案をせよ。ただし実行プランは部下に任せろ。",
      "メール：署名のデザインにこだわれ。",
      "弱点：風呂敷を広げすぎる。畳む人を確保せよ。",
    ],
    ally: "INTJ",
    enemy: "ISFJ",
    item: WarlordItem(name: "最新VRヘッドセット", desc: "未来の視界を手に入れろ。"),
  ),
  "ESTP": Warlord(
    name: "前田慶次",
    title: "戦場のフリーランス",
    colors: [Color(0xFFB91C1C), Color(0xFFEA580C)],
    quote: "「虎はなにゆえ強いと思う？」",
    desc: "スリルと行動が全て。考えるより先に体が動く。組織に縛られない。",
    stats: WarlordStats(lea: 70, val: 99, pol: 50, intl: 75),
    job: "フリーランス / イベントP",
    strategy: "現場百回。会議室より現場で輝く。",
    tactics: ["会議：出る必要なし。現場に行け。", "メール：電話で済ませろ。", "弱点：退屈恐怖症。ルーチンワークは外注せよ。"],
    ally: "ISTJ",
    enemy: "INFJ",
    item: WarlordItem(name: "GoPro / アクションカメラ", desc: "その瞬間の熱狂を記録せよ。"),
  ),
  "INFJ": Warlord(
    name: "上杉謙信",
    title: "義に生きる聖人",
    colors: [Color(0xFF334155), Color(0xFF312E81)],
    quote: "「我、毘沙門天なり」",
    desc: "私利私欲ではなく「義」のために戦う。直感力とカリスマ性がある。",
    stats: WarlordStats(lea: 96, val: 95, pol: 60, intl: 88),
    job: "NPO代表 / カウンセラー / 作家",
    strategy: "利益より理念。ストーリーを語れば人はついてくる。",
    tactics: [
      "会議：数字より「想い」を語れ。それが人を動かす。",
      "メール：長文になりがち。半分に削れ。",
      "弱点：理想が高すぎる。現実とのギャップに苦しむな。",
    ],
    ally: "ENFP",
    enemy: "ESTP",
    item: WarlordItem(name: "瞑想用アロマディフューザー", desc: "内なる声を聞く静寂を作れ。"),
  ),
  "INFP": Warlord(
    name: "千利休",
    title: "美学の探究者",
    colors: [Color(0xFF44403C), Color(0xFF14532D)],
    quote: "「一期一会」",
    desc: "独自の美学と世界観を持つ。世俗的な出世競争には興味がない。",
    stats: WarlordStats(lea: 40, val: 20, pol: 85, intl: 90),
    job: "デザイナー / アーティスト / 職人",
    strategy: "流行を追うな。自分の「好き」を極めればブランドになる。",
    tactics: [
      "会議：無理に発言せず、最後に核心を突く一言を放て。",
      "メール：美しい言葉を選べ。",
      "弱点：打たれ弱い。批判はスルーする技術を磨け。",
    ],
    ally: "ENFJ",
    enemy: "ESTJ",
    item: WarlordItem(name: "高級茶器セット / こだわりの文具", desc: "魂が震える道具を使え。"),
  ),
  "ENFJ": Warlord(
    name: "真田幸村",
    title: "愛される熱血リーダー",
    colors: [Color(0xFF991B1B), Color(0xFFBE123C)],
    quote: "「関東勢百万と候え、男は一人もなく候」",
    desc: "負け戦とわかっていても突っ込む情熱家。人々の心を動かす。",
    stats: WarlordStats(lea: 93, val: 94, pol: 70, intl: 80),
    job: "教師 / コーチ / 人事部長",
    strategy: "背中で語れ。君のためなら死ねるという仲間を作れ。",
    tactics: [
      "会議：誰よりも熱く語れ。ロジックは後からついてくる。",
      "メール：感謝の言葉を忘れるな。",
      "弱点：他人に尽くしすぎて自分が燃え尽きるな。",
    ],
    ally: "INFP",
    enemy: "ISTP",
    item: WarlordItem(name: "オーダーメイドスーツ", desc: "勝負服でカリスマ性を纏え。"),
  ),
  "ENFP": Warlord(
    name: "黒田官兵衛",
    title: "アイデアの泉",
    colors: [Color(0xFF0F766E), Color(0xFF065F46)],
    quote: "「水五則」",
    desc: "次から次へと策が湧き出る天才。一つの場所に留まることを嫌う。",
    stats: WarlordStats(lea: 80, val: 65, pol: 88, intl: 98),
    job: "プランナー / 放送作家 / 旅人",
    strategy: "二兎を追え。多動力こそが最強の武器だ。",
    tactics: [
      "会議：ブレインストーミングの王者になれ。",
      "メール：即レスせよ。熱が冷めないうちに。",
      "弱点：器用貧乏。完遂する力を養え。",
    ],
    ally: "INFJ",
    enemy: "ISTJ",
    item: WarlordItem(name: "MacBook Air", desc: "どこでも仕事ができる翼を持て。"),
  ),
  "ESTJ": Warlord(
    name: "北条氏康",
    title: "鉄壁の管理者",
    colors: [Color(0xFF1E3A8A), Color(0xFF164E63)],
    quote: "「禄寿応穏」",
    desc: "規律と伝統を重んじる。民（部下）を守るためのシステム作りが得意。",
    stats: WarlordStats(lea: 90, val: 80, pol: 95, intl: 85),
    job: "管理職 / 弁護士 / 警察官",
    strategy: "ルールを支配せよ。組織の論理を熟知した者が勝つ。",
    tactics: [
      "会議：時間を守れ。アジェンダ通りに進めよ。",
      "メール：形式（フォーマット）を統一させよ。",
      "弱点：融通が利かない。「例外」を認める余裕を持て。",
    ],
    ally: "ISFP",
    enemy: "INFP",
    item: WarlordItem(name: "スマートロック / セキュリティ製品", desc: "城（プライバシー）を鉄壁に守れ。"),
  ),
  "ESFJ": Warlord(
    name: "ねね（北政所）",
    title: "組織の潤滑油",
    colors: [Color(0xFFBE185D), Color(0xFF881337)],
    quote: "「内助の功」",
    desc: "細やかな気配りで組織を裏から支える。みんなが気持ちよく働ける環境を作る。",
    stats: WarlordStats(lea: 80, val: 60, pol: 92, intl: 85),
    job: "秘書 / 看護師 / ホテルマン",
    strategy: "貸しを作れ。感謝のネットワークがセーフティネットになる。",
    tactics: ["会議：根回しを完璧にせよ。", "メール：気遣いの言葉を添えよ。", "弱点：八方美人。全員にいい顔をして疲れるな。"],
    ally: "ISFP",
    enemy: "INTP",
    item: WarlordItem(name: "高級お取り寄せグルメ", desc: "差し入れで人の心を掴め。"),
  ),
  "ISTP": Warlord(
    name: "服部半蔵",
    title: "凄腕の職人",
    colors: [Color(0xFF111827), Color(0xFF000000)],
    quote: "「忍」",
    desc: "口数は少ないが、技術力は超一流。淡々と任務を遂行するプロフェッショナル。",
    stats: WarlordStats(lea: 60, val: 95, pol: 40, intl: 85),
    job: "エンジニア / 外科医 / パイロット",
    strategy: "スキルを磨け。会社が潰れても腕一本で食っていける。",
    tactics: ["会議：結論だけ言え。無駄話は斬れ。", "メール：必要最低限でよい。", "弱点：協調性の欠弱。たまにはチームランチに行け。"],
    ally: "ESTJ",
    enemy: "ENFJ",
    item: WarlordItem(name: "多機能ツール / 高級キーボード", desc: "相棒となる道具に妥協するな。"),
  ),
  "ISFP": Warlord(
    name: "宮本武蔵",
    title: "孤高のアーティスト",
    colors: [Color(0xFF475569), Color(0xFF78716C)],
    quote: "「五輪書」",
    desc: "組織に属さず、己の道を極める。感性に従って生きる。",
    stats: WarlordStats(lea: 50, val: 98, pol: 30, intl: 80),
    job: "クリエイター / ミュージシャン",
    strategy: "自分自身を商品化せよ。代わりの利かない存在になれ。",
    tactics: [
      "会議：言葉より成果物（作品）で見せろ。",
      "メール：返信は気分が乗った時でいい。",
      "弱点：計画性のなさ。締切だけは守れ。",
    ],
    ally: "ESFJ",
    enemy: "ENTJ",
    item: WarlordItem(name: "一眼レフカメラ", desc: "独自の視点を切り取れ。"),
  ),
  "INTP": Warlord(
    name: "竹中半兵衛",
    title: "深淵の分析家",
    colors: [Color(0xFF312E81), Color(0xFF4C1D95)],
    quote: "「知らぬ顔の半兵衛」",
    desc: "出世欲はないが、頭脳は明晰。複雑な問題をパズルのように解くのが好き。",
    stats: WarlordStats(lea: 70, val: 40, pol: 80, intl: 100),
    job: "プログラマー / 研究者 / データアナリスト",
    strategy: "自動化せよ。自分が動かずに成果が出る仕組みを作れ。",
    tactics: ["会議：論理的矛盾を指摘せよ。", "メール：自動返信を活用せよ。", "弱点：実行力の欠如。アイデアを行動に移せ。"],
    ally: "ENTJ",
    enemy: "ESFJ",
    item: WarlordItem(name: "全自動掃除機 / 乾燥機付き洗濯機", desc: "雑務を消し去り思考時間を確保せよ。"),
  ),
  "ISFJ": Warlord(
    name: "直江兼続",
    title: "献身的なサポーター",
    colors: [Color(0xFF075985), Color(0xFF1E3A8A)],
    quote: "「愛」",
    desc: "忠誠心と思いやりが深い。尊敬する誰かを支えることに喜びを感じる。",
    stats: WarlordStats(lea: 75, val: 70, pol: 90, intl: 85),
    job: "医療従事者 / 総務 / 保育士",
    strategy: "フォロワーシップを極めよ。No.2の地位が最も安定する。",
    tactics: [
      "会議：リーダーを補佐し、資料を完璧に揃えよ。",
      "メール：丁寧すぎるくらいで丁度いい。",
      "弱点：変化への弱さ。マニュアル人間になるな。",
    ],
    ally: "ESFP",
    enemy: "ENTP",
    item: WarlordItem(name: "高機能マッサージチェア", desc: "人を癒やす前に、己を癒やせ。"),
  ),
};

// --- アプリケーション状態 ---

enum AppStep { start, quiz, loading, result }

class SengokuSyncScreen extends StatefulWidget {
  const SengokuSyncScreen({super.key});

  @override
  State<SengokuSyncScreen> createState() => _SengokuSyncScreenState();
}

class _SengokuSyncScreenState extends State<SengokuSyncScreen>
    with SingleTickerProviderStateMixin {
  AppStep _step = AppStep.start;
  int _currentQuestionIndex = 0;
  Map<String, int> _scores = {
    'E': 0,
    'I': 0,
    'S': 0,
    'N': 0,
    'T': 0,
    'F': 0,
    'J': 0,
    'P': 0,
  };
  String? _resultType;

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _handleStart() {
    setState(() {
      _step = AppStep.quiz;
      _currentQuestionIndex = 0;
      _scores = {
        'E': 0,
        'I': 0,
        'S': 0,
        'N': 0,
        'T': 0,
        'F': 0,
        'J': 0,
        'P': 0,
      };
    });
  }

  void _handleAnswer(Option option) {
    if (option.type != 'NONE') {
      setState(() {
        _scores[option.type] = (_scores[option.type] ?? 0) + option.score;
      });
    }

    if (_currentQuestionIndex < questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _calculateResult();
    }
  }

  void _calculateResult() {
    setState(() {
      _step = AppStep.loading;
    });

    Future.delayed(const Duration(seconds: 2), () {
      final e = _scores['E']! >= _scores['I']! ? 'E' : 'I';
      final s = _scores['S']! >= _scores['N']! ? 'S' : 'N';
      final t = _scores['T']! >= _scores['F']! ? 'T' : 'F';
      final j = _scores['J']! >= _scores['P']! ? 'J' : 'P';

      setState(() {
        _resultType = '$e$s$t$j';
        _step = AppStep.result;
      });
    });
  }

  void _handleShare() {
    if (_resultType == null) return;
    final warlord = warlords[_resultType!];
    final text =
        '【Sengoku Sync 戦国武将診断】\n我は「${warlord!.name}」タイプなり。\n\n統率：${warlord.stats.lea} 武勇：${warlord.stats.val}\n知略：${warlord.stats.intl} 政治：${warlord.stats.pol}\n\nあなたの武将タイプは？\n#戦国武将診断\nhttps://your-app-url.com';

    // クリップボードにコピー（URLランチャーの代わり）
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('X(Twitter)用のテキストをクリップボードにコピーしました！'),
        backgroundColor: Color(0xFFD97706),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content;
    switch (_step) {
      case AppStep.start:
        content = _buildStartScreen();
        break;
      case AppStep.quiz:
        content = _buildQuizScreen();
        break;
      case AppStep.loading:
        content = _buildLoadingScreen();
        break;
      case AppStep.result:
        content = _buildResultScreen();
        break;
    }

    return Scaffold(
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: content,
        ),
      ),
    );
  }

  // --- スタート画面 ---
  Widget _buildStartScreen() {
    return Container(
      key: const ValueKey('start'),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [Color(0xFF1C1917), Color(0xFF0C0A09), Colors.black],
          radius: 1.0,
        ),
      ),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1917).withOpacity(0.8),
            border: const Border.symmetric(
              horizontal: BorderSide(color: Color(0x80B45309), width: 4),
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FadeTransition(
                opacity: Tween<double>(
                  begin: 0.5,
                  end: 1.0,
                ).animate(_pulseController),
                child: const WarlordAvatar(size: 80, color: Color(0xFFD97706)),
              ),
              const SizedBox(height: 24),
              const Text(
                'Sengoku\nSync',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                  color: Color(0xFFFBBF24),
                  letterSpacing: -2,
                  shadows: [
                    Shadow(
                      color: Colors.black54,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ー 戦国武将診断 ー',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFA8A29E), // stone-400
                  letterSpacing: 8.0,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 48),
              InkWell(
                onTap: _handleStart,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7F1D1D), Color(0xFF991B1B)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: const Color(0xFFDC2626),
                    ), // red-600
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x66991B1B), // red-800 with opacity
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'いざ、出陣',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- 質問画面 ---
  Widget _buildQuizScreen() {
    final question = questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / questions.length;

    return Container(
      key: const ValueKey('quiz'),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '第 ${_currentQuestionIndex + 1} 問',
                style: const TextStyle(
                  color: Color(0xFFD97706),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '全 ${questions.length} 問',
                style: const TextStyle(color: Color(0xFF78716C), fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1C1917), // stone-900
              boxShadow: const [
                BoxShadow(color: Color(0xFFD97706), blurRadius: 10),
              ],
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(color: const Color(0xFFD97706)),
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    constraints: const BoxConstraints(minHeight: 120),
                    alignment: Alignment.center,
                    child: Text(
                      question.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF5F5F4), // stone-100
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ...question.options.asMap().entries.map((entry) {
                    final index = entry.key;
                    final option = entry.value;
                    final isNone = option.type == 'NONE';

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: InkWell(
                        onTap: () => _handleAnswer(option),
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isNone
                                ? Colors.transparent
                                : const Color(0xFF1C1917),
                            border: Border.all(
                              color: isNone
                                  ? const Color(0xFF292524)
                                  : const Color(0xFF44403C),
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isNone
                                        ? const Color(0xFF44403C)
                                        : const Color(0xFF52525B),
                                  ),
                                ),
                                child: Text(
                                  index == 4 ? '？' : '${index + 1}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isNone
                                        ? const Color(0xFF78716C)
                                        : const Color(0xFFD97706),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  option.text,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: isNone
                                        ? const Color(0xFF78716C)
                                        : const Color(0xFFE7E5E4),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- ローディング画面 ---
  Widget _buildLoadingScreen() {
    return Container(
      key: const ValueKey('loading'),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFD97706)),
            strokeWidth: 4,
          ),
          const SizedBox(height: 32),
          FadeTransition(
            opacity: Tween<double>(
              begin: 0.5,
              end: 1.0,
            ).animate(_pulseController),
            child: const Text(
              '早馬を飛ばしております...',
              style: TextStyle(
                fontSize: 24,
                letterSpacing: 4,
                color: Color(0xFFE7E5E4),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '各国の忍びより情報を収集中',
            style: TextStyle(fontSize: 14, color: Color(0xFF78716C)),
          ),
        ],
      ),
    );
  }

  // --- 結果画面 ---
  Widget _buildResultScreen() {
    final warlord = warlords[_resultType!];
    if (warlord == null) return const SizedBox();

    final ally = warlords[warlord.ally];
    final enemy = warlords[warlord.enemy];

    return Container(
      key: const ValueKey('result'),
      width: double.infinity,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 80),
        child: Column(
          children: [
            // ヘッダー画像エリア
            Stack(
              children: [
                Container(
                  height: 350,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: warlord.colors,
                    ),
                  ),
                ),
                Container(height: 350, color: Colors.black.withOpacity(0.4)),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 120,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xFF0C0A09)],
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 350,
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      const WarlordAvatar(size: 60, color: Colors.white),
                      const SizedBox(height: 16),
                      Text(
                        warlord.title,
                        style: const TextStyle(
                          color: Color(0xFFFBBF24),
                          fontSize: 18,
                          letterSpacing: 4,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        warlord.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        warlord.quote,
                        style: const TextStyle(
                          color: Color(0xFFD6D3D1), // stone-300
                          fontSize: 20,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // コンテンツエリア
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth > 800;

                  Widget leftColumn = Column(
                    children: [
                      // ステータスボード
                      _buildSectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.only(bottom: 8),
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Color(0xFF292524)),
                                ),
                              ),
                              child: const Text(
                                '能力値（パラメータ）',
                                style: TextStyle(
                                  color: Color(0xFFD97706),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            StatBar(
                              label: "統率 (Leadership)",
                              value: warlord.stats.lea,
                              color: const Color(0xFFDC2626),
                            ),
                            StatBar(
                              label: "武勇 (Valor)",
                              value: warlord.stats.val,
                              color: const Color(0xFFEA580C),
                            ),
                            StatBar(
                              label: "知略 (Intelligence)",
                              value: warlord.stats.intl,
                              color: const Color(0xFF2563EB),
                            ),
                            StatBar(
                              label: "政治 (Politics)",
                              value: warlord.stats.pol,
                              color: const Color(0xFF16A34A),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 適職カード
                      _buildSectionCard(
                        opacity: 0.8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '現代の適職',
                              style: TextStyle(
                                color: Color(0xFFA8A29E),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              warlord.job,
                              style: const TextStyle(
                                color: Color(0xFFE7E5E4),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 相関図
                      _buildSectionCard(
                        opacity: 0.8,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Text(
                                  '🤝',
                                  style: TextStyle(fontSize: 24),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      '盟友',
                                      style: TextStyle(
                                        color: Color(0xFF60A5FA),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      ally?.name ?? '不明',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Divider(color: Color(0xFF292524), height: 32),
                            Row(
                              children: [
                                const Text(
                                  '⚔️',
                                  style: TextStyle(fontSize: 24),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      '宿敵',
                                      style: TextStyle(
                                        color: Color(0xFFF87171),
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      enemy?.name ?? '不明',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  );

                  Widget rightColumn = Column(
                    children: [
                      // 人物評
                      _buildSectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFB45309),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                '人物評',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              warlord.desc,
                              style: const TextStyle(
                                fontSize: 18,
                                height: 1.8,
                                color: Color(0xFFD6D3D1),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: const BoxDecoration(
                                color: Color(0xFF0C0A09), // stone-950
                                border: Border(
                                  left: BorderSide(
                                    color: Color(0xFFD97706),
                                    width: 4,
                                  ),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '生存戦略',
                                    style: TextStyle(
                                      color: Color(0xFFA8A29E),
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    warlord.strategy,
                                    style: const TextStyle(
                                      color: Color(0xFFF59E0B),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // アクションプラン
                      _buildSectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Text(
                                  '■',
                                  style: TextStyle(
                                    color: Color(0xFFD97706),
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  '現代の軍略（アクションプラン）',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            ...warlord.tactics
                                .map(
                                  (tactic) => Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          '➤',
                                          style: TextStyle(
                                            color: Color(0xFFD97706),
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            tactic,
                                            style: const TextStyle(
                                              color: Color(0xFFD6D3D1),
                                              fontSize: 16,
                                              height: 1.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 武器屋
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1C1917), Color(0xFF292524)],
                          ),
                          border: Border.all(color: const Color(0x8078350F)),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Flex(
                          direction: isDesktop
                              ? Axis.horizontal
                              : Axis.vertical,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: isDesktop
                              ? CrossAxisAlignment.center
                              : CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '軍師からの進言（推奨アイテム）',
                                    style: TextStyle(
                                      color: Color(0xFFF59E0B),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    warlord.item.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    warlord.item.desc,
                                    style: const TextStyle(
                                      color: Color(0xFFA8A29E),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (!isDesktop) const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(
                                  0xFFB45309,
                                ), // amber-700
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              child: const Text(
                                '武器屋（Amazon）へ',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );

                  return Column(
                    children: [
                      // デスクトップなら横並び、モバイルなら縦並び
                      if (isDesktop)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 1, child: leftColumn),
                            const SizedBox(width: 24),
                            Expanded(flex: 2, child: rightColumn),
                          ],
                        )
                      else
                        Column(
                          children: [
                            leftColumn,
                            const SizedBox(height: 16),
                            rightColumn,
                          ],
                        ),

                      const SizedBox(height: 48),
                      // フッターアクション
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          OutlinedButton(
                            onPressed: _handleShare,
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFF292524),
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFF52525B)),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            child: const Text('Xで檄文を飛ばす'),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _step = AppStep.start;
                              });
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF78716C),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 16,
                              ),
                            ),
                            child: const Text('最初に戻る'),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({required Widget child, double opacity = 1.0}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1917).withOpacity(opacity), // stone-900
        border: Border.all(color: const Color(0xFF44403C)), // stone-700
        borderRadius: BorderRadius.circular(4),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

// --- コンポーネント ---

class StatBar extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const StatBar({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFA8A29E),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$value',
                style: const TextStyle(
                  color: Color(0xFFF59E0B),
                  fontSize: 12,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Stack(
            children: [
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF292524), // stone-800
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
                height: 8,
                width:
                    MediaQuery.of(context).size.width *
                    (value / 100) *
                    0.8, // 簡易的な幅計算
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class WarlordAvatar extends StatelessWidget {
  final double size;
  final Color color;

  const WarlordAvatar({super.key, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    // 兜を模したカスタムペイント
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _HelmetPainter(color: color)),
    );
  }
}

class _HelmetPainter extends CustomPainter {
  final Color color;
  _HelmetPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paintMain = Paint()
      ..color = color.withOpacity(0.9)
      ..style = PaintingStyle.fill;
    final paintGold = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.fill; // ゴールド
    final paintLine = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // 中央の鉢（ヘルメット部分）
    final pathMain = Path()
      ..moveTo(w * 0.2, h * 0.55)
      ..quadraticBezierTo(w * 0.5, h * 0.15, w * 0.8, h * 0.55)
      ..lineTo(w * 0.85, h * 0.85)
      ..quadraticBezierTo(w * 0.5, h * 0.95, w * 0.15, h * 0.85)
      ..close();
    canvas.drawPath(pathMain, paintMain);

    // 左の角（鍬形）
    final pathLeftHorn = Path()
      ..moveTo(w * 0.3, h * 0.55)
      ..quadraticBezierTo(w * 0.1, h * 0.25, w * 0.2, h * 0.15)
      ..lineTo(w * 0.25, h * 0.2)
      ..quadraticBezierTo(w * 0.2, h * 0.3, w * 0.35, h * 0.55)
      ..close();
    canvas.drawPath(pathLeftHorn, paintGold);

    // 右の角（鍬形）
    final pathRightHorn = Path()
      ..moveTo(w * 0.7, h * 0.55)
      ..quadraticBezierTo(w * 0.9, h * 0.25, w * 0.8, h * 0.15)
      ..lineTo(w * 0.75, h * 0.2)
      ..quadraticBezierTo(w * 0.8, h * 0.3, w * 0.65, h * 0.55)
      ..close();
    canvas.drawPath(pathRightHorn, paintGold);

    // しころ（首を守る部分のライン）
    final pathLineL = Path()
      ..moveTo(w * 0.15, h * 0.85)
      ..quadraticBezierTo(w * 0.05, h * 0.75, w * 0.15, h * 0.65);
    final pathLineR = Path()
      ..moveTo(w * 0.85, h * 0.85)
      ..quadraticBezierTo(w * 0.95, h * 0.75, w * 0.85, h * 0.65);
    canvas.drawPath(pathLineL, paintLine);
    canvas.drawPath(pathLineR, paintLine);

    // 中央の飾り
    canvas.drawCircle(Offset(w * 0.5, h * 0.4), w * 0.08, paintGold);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
