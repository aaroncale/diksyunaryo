# =====================================================================
# DIKSIYONARYO NG MGA BAGONG SALITA  -  R + Shiny (Upgraded Edition)
# Batay sa Panuto ng WIKA 1: Pagbuo ng Diksiyonaryo (Option A: Digital Lexicon)
#
# PAANO PATAKBUHIN ANG APP:
# 1. Siguraduhing naka-install ang 'shiny' package: install.packages("shiny")
# 2. Buksan ang file na ito sa RStudio at pindutin ang "Run App" sa itaas,
#    O i-type sa R Console: shiny::runApp("app.R")
# =====================================================================

library(shiny)

# =====================================================================
# [BAHAGI 1] PANGALAN NG WEBSITE, LOGO, AT MGA MAY-AKDA
# =====================================================================
SITE_NAME   <- "Aklat-Salita"
SITE_TAG    <- "Diksiyonaryo ng mga Bagong Salita ng Pilipino"
LOGO_IMG    <- NULL   # <- Kung may logo file (hal. "logo.png"), ilagay sa "www/" at palitan ang NULL ng "logo.png"
LOGO_EMOJI  <- "📖"
AUTHOR      <- "Cale, Aaron Cohen | Sta. Romana, Maria Mikaella | Aggabao, May Richie / WIKA 1 - B1"
YEAR        <- format(Sys.Date(), "%Y")

# =====================================================================
# [BAHAGI 2] DATOS NG 20 SALITA
# =====================================================================
W <- function(salita, pantig, ipa, bahagi, kategorya, kahulugan, english,
              halimbawa, syn = character(), ant = character(), etimolohiya, kultura, img = NULL) {
  list(
    salita = salita, pantig = pantig, ipa = ipa, bahagi = bahagi, kategorya = kategorya,
    kahulugan = kahulugan, english = english, halimbawa = halimbawa,
    syn = syn, ant = ant, etimolohiya = etimolohiya, kultura = kultura, img = img
  )
}

WORDS <- list(
  # --- SALITA #1 ---
  W("marites", "ma·ri·tes", "/maˈɾites/", "Pangngalan (Noun)", "Social Media",
    c("Isang tao na mahilig sumagap at magkalat ng mga balita o usap-usapan tungkol sa ibang tao o pangyayari."),
    c("A person fond of gathering and spreading gossip."),
    "Sa kulturang Pilipino, ang terminong marites ay naging simbolo ng mabilis na pagdaloy ng impormal na balita sa loob ng isang komunidad.",
    c("tsismosa", "tsismoso"), c("tahimik"),
    "Pinagsamang pangalan ('Mare, ano ang latest?') na madalas ikabit sa mga tsismosa; naging tanyag sa social media noong pandemya.",
    "Sinasalamin nito ang hilig ng mga Pilipino sa pakikipagkapwa-tao, ngunit sa isang distortadong paraan na pinalala ng bilis ng impormasyon sa internet.",
    img = "marites.png"),
  
  # --- SALITA #2 ---
  W("budol", "bu·dol", "/ˈbudol/", "Pangngalan / Pandiwa", "Pananalapi",
    c("Panloloko o panghihikayat na bumili ng bagay na hindi naman kailangan.",
      "Impulsibong pagbili dahil sa panghihikayat."),
    c("A scam; or an impulse purchase driven by persuasion."),
    "Naibili ako ng bag; na-budol ako ng online seller.",
    c("loko", "lansi"), c("tapat"),
    "Mula sa 'budol-budol gang'; muling sumikat sa online selling at 'budol finds'.",
    "Nagpapakita ng impluwensiya ng online shopping at ng bahagyang pagtanggap sa pagkonsumo bilang libangan.",
    img = NULL),
  
  # --- SALITA #3 ---
  W("ghosting", "gho·sting", "/ˈɡoʊstɪŋ/", "Pangngalan (Noun)", "Relasyon",
    c("Biglang pagputol ng komunikasyon nang walang paliwanag."),
    c("Suddenly ending all communication with someone without explanation."),
    "Na-ghosting siya ng kausap niya sa dating app.",
    c("pagtalikod", "pag-iwas"), c("pakikipag-usap"),
    "Hiram mula sa Ingles na 'ghost' (multo); inangkop bilang 'na-ghost' at 'nag-ghost'.",
    "Naglalarawan ng bagong anyo ng pakikipagrelasyon sa digital na panahon.",
    img = NULL),
  
  # --- SALITA #4 ---
  W("flex", "flex", "/flɛks/", "Pandiwa (Verb)", "Social Media",
    c("Ipagmalaki o ipakita ang tagumpay o ari-arian."),
    c("To show off one's possessions or achievements."),
    "Nag-flex siya ng bagong sapatos sa kaniyang story.",
    c("magyabang", "ipagmalaki"), c("magpakumbaba"),
    "Mula sa Ingles na 'flex' (pag-igting ng kalamnan).",
    "Nagpapakita ng kultura ng pagpapakitang-gilas sa social media.",
    img = NULL),
  
  # --- SALITA #5 ---
  W("alt-account", "alt-ak·awnt", "/ɔlt əˈkaʊnt/", "Pangngalan (Noun)", "Social Media",
    c("Pangalawang account na ginagamit nang hiwalay sa pangunahing pagkakakilanlan."),
    c("A secondary social media account used apart from one's main identity."),
    "May alt-account siya para malayang magpahayag ng saloobin.",
    c("alt", "second account"), c("main account"),
    "Pinaikling 'alternate account'; pinaikli pa bilang 'alt'.",
    "Sinasalamin ang pangangailangan sa privacy at pagpapahayag nang malaya.",
    img = NULL),
  
  # --- SALITA #6 ---
  W("hugot", "hu·got", "/ˈhuɡot/", "Pangngalan (Noun)", "Relasyon",
    c("Madamdaming pahayag tungkol sa pag-ibig o buhay, madalas may halong biro."),
    c("An emotional, often witty line about love or life."),
    "Ang lakas ng hugot ng post niya tungkol sa breakup.",
    c("damdamin"), c(),
    "Lumang salita na 'hugot' (bunot) na nagkaroon ng bagong kahulugan sa pop culture.",
    "Nagpapakita ng hilig ng Pilipino sa pagpapahayag ng damdamin sa pamamagitan ng biro.",
    img = NULL),
  
  # --- SALITA #7 ---
  W("jowa", "jo·wa", "/ˈdʒowa/", "Pangngalan (Noun)", "Relasyon",
    c("Kasintahan o karelasyon."),
    c("Boyfriend, girlfriend, or partner."),
    "Ipapakilala ko na ang jowa ko sa pamilya.",
    c("kasintahan", "nobyo", "nobya"), c(),
    "Karaniwang iniuugnay sa 'asawa' sa salitang bakla/Taglish.",
    "Nagpapakita ng impluwensiya ng salitang kalye at ng wika ng LGBTQ+ sa popular na wika.",
    img = NULL),
  
  # --- SALITA #8 ---
  W("charot", "cha·rot", "/tʃaˈɾot/", "Pandamdam (Interjection)", "Social Media",
    c("Pahiwatig na biro lamang ang sinabi."),
    c("An interjection meaning 'just kidding'."),
    "Ako ang pinakamaganda, charot!",
    c("biro lang"), c("seryoso"),
    "Mula sa swardspeak; hango sa 'charing'.",
    "Salamin ng malikhaing wika ng pamayanang LGBTQ+ na tinanggap ng karamihan.",
    img = NULL),
  
  # --- SALITA #9 ---
  W("awit", "a·wit", "/ˈawɪt/", "Pandamdam (Interjection)", "Social Media",
    c("Ekspresyon ng panghihinayang, pagkadismaya, o pagkabigla sa hindi inaasahang pangyayari."),
    c("An exclamation expressing disappointment, sympathy, or disbelief (from 'aw, sakit')."),
    "Awit, hindi umabot ang sagot ko bago mag-close ang submission!",
    c("sayang", "aray"), c("yehey"),
    "Pinagsamang katagang 'aw' at 'sakit' na pinaikli bilang 'awit' sa gaming at internet slang.",
    "Ipinapakita kung paano ginagawang magaan at mapagbiro ng kabataan ang pagharap sa kabiguan o stress.",
    img = NULL),
  
  # --- SALITA #10 ---
  W("bardagulan", "bar·da·gu·lan", "/baɾdaˈɡulan/", "Pangngalan / Pandiwa", "Social Media",
    c("Matinding sagutan, asaran, o palitan ng maaanghang na salita online o sa personal."),
    c("A heated online argument, intense banter, or verbal clash."),
    "Nagsimula na naman ang bardagulan sa comment section ng post.",
    c("bangayan", "sagutan"), c("pagkakasundo"),
    "Hango sa salitang balbal na 'bardagol' (malaki o marahas na galaw) na nilapian ng '-an'.",
    "Sinasalamin nito ang kultura ng mainit ngunit madalas ay mapaglarong diskurso ng mga Pilipino sa social media.",
    img = NULL),
  
  # --- SALITA #11 ---
  W("bet", "bet", "/bɛt/", "Pang-uri / Pandiwa", "Kultura",
    c("Gusto, type, o sinasang-ayunan; maaari ring tumukoy sa taong hinahangaan."),
    c("Something or someone one likes, favors, or approves of."),
    "Bet ko iyong disenyo ng poster na ginawa mo para sa exhibit.",
    c("gusto", "type"), c("ayaw"),
    "Mula sa Ingles na 'bet' (pusta); pinalawak ang kahulugan sa swardspeak bilang pagpili o pagkagusto.",
    "Nagpapakita ng malikhaing pag-aangkop ng mga hiram na salitang Ingles sa pang-araw-araw na pagpapahayag ng panlasa.",
    img = NULL),
  
  # --- SALITA #12 ---
  W("chika", "chi·ka", "/ˈtʃika/", "Pangngalan / Pandiwa", "Kultura",
    c("Kuwento, balita, o kaswal na kuwentuhan sa pagitan ng magkakaibigan."),
    c("Casual chat, news, or lighthearted gossip."),
    "Magkita tayo mamaya sa kapihan, marami akong chika sa iyo!",
    c("kuwento", "balita"), c("lihim"),
    "Mula sa Kastilang 'chica' (batang babae) na nagbago ng anyo sa swardspeak bilang pagkukuwento.",
    "Nagpapatunay na ang kuwentuhan ay mahalagang bahagi ng pagpapatibay ng samahan ng mga Pilipino.",
    img = NULL),
  
  # --- SALITA #13 ---
  W("cramming", "cram·ming", "/ˈkɾamɪŋ/", "Pangngalan / Pandiwa", "Pag-aaral",
    c("Pagmamadaling pag-aaral o paggawa ng proyekto ilang oras bago ang takdang oras."),
    c("Rushing to study or finish academic work right before a deadline."),
    "Halos hindi na kami natulog dahil sa cramming ng aming final paper.",
    c("pagmamadali", "habol-oras"), c("paghahanda nang maaga"),
    "Hiram mula mula sa Ingles na 'cram' (pagsisiksik ng impormasyon sa isip).",
    "Inilalarawan nito ang karaniwang karanasan at presyur na kinakaharap ng mga mag-aaral sa kasalukuyang sistema ng edukasyon.",
    img = NULL),
  
  # --- SALITA #14 ---
  W("delulu", "de·lu·lu", "/dɛˈlulu/", "Pang-uri (Adjective)", "Social Media",
    c("Pagkakaroon ng labis na pantasya o hindi makatotohanang pag-asa, lalo na sa pag-ibig o idolo."),
    c("Delusional; holding onto unrealistic fantasies or daydreams."),
    "Masyado na akong delulu sa kakaisip na mapapansin ako ng paborito kong artista.",
    c("ilusyonada", "mapantasya"), c("makatotohanan"),
    "Pinaikli at pina-cute na anyo ng Ingles na 'delusional' mula sa K-pop fan culture at TikTok.",
    "Nagpapakita ng kamalayan ng kabataan sa sarili nilang pagpapantasya bilang paraan ng pagtakas sa stress.",
    img = NULL),
  
  # --- SALITA #15 ---
  W("lodi", "lo·di", "/ˈlodi/", "Pangngalan / Pang-uri", "Kultura",
    c("Taong hinahangaan dahil sa galing, talino, o husay sa isang larangan."),
    c("An idol; someone admired for their skill, talent, or achievement."),
    "Lodi talaga kita pagdating sa pagbuo ng mga program sa computer!",
    c("idolo", "huwaran"), c("basher"),
    "Binaligtad na pantig ng salitang 'idol' (i-dol -> lo-di), isang tradisyonal na estilo ng pagbubuo ng salitang balbal.",
    "Buhay na patunay na nagpapatuloy pa rin ang klasikong tadbaliks (pagbabaligtad ng pantig) ng dekada '70 sa makabagong panahon.",
    img = NULL),
  
  # --- SALITA #16 ---
  W("petmalu", "pet·ma·lu", "/pɛtˈmalu/", "Pang-uri (Adjective)", "Kultura",
    c("Kamangha-mangha, napakahusay, o lubhang kahanga-hanga."),
    c("Amazing, awesome, or extraordinarily impressive."),
    "Petmalu ang naging pagtatanghal ng grupo nila sa patimpalak.",
    c("malupit", "astig", "kahanga-hanga"), c("karaniwan"),
    "Binaligtad na mga pantig ng salitang 'malupit' (ma-lu-pit -> pet-ma-lu).",
    "Ipinapakita kung paano binabago ng kabataan ang negatibong salita ('malupit') tungo sa isang positibong papuri.",
    img = NULL),
  
  # --- SALITA #17 ---
  W("sana all", "sa·na all", "/ˈsana ɔl/", "Pandamdam (Interjection)", "Social Media",
    c("Pahayag ng paghanga o banayad na inggit na sana ay maranasan din ng lahat ang suwerte ng iba."),
    c("An expression wishing that everyone could share the same good fortune."),
    "May libreng bakasyon na naman sila—sana all!",
    c("kainggit"), c(),
    "Pinagsamang Tagalog na 'sana' at Ingles na 'all' (lahat), na sumikat sa mga meme sa Facebook.",
    "Sinasalamin nito ang pagpapahalaga ng mga Pilipino sa pagkakapantay-pantay at ang magaan na pagtanggap sa tagumpay ng kapwa.",
    img = NULL),
  
  # --- SALITA #18 ---
  W("sawi", "sa·wi", "/saˈwiʔ/", "Pang-uri (Adjective)", "Relasyon",
    c("Bigo sa pag-ibig o dumaranas ng matinding lungkot dahil sa paghihiwalay."),
    c("Heartbroken or unlucky in love."),
    "Puro malulungkot na kanta ang pinapakinggan niya dahil sawi siya ngayon.",
    c("bigo", "luhaan"), c("masaya", "mapalad"),
    "Lumang salitang Tagalog na 'sawi' (malas/bigo) na muling pinasikat ng hugot culture sa internet.",
    "Nagpapakita ng muling pagkabuhay ng mga malalalim na salitang Tagalog sa pamamagitan ng makabagong kultura ng pag-ibig.",
    img = NULL),
  
  # --- SALITA #19 ---
  W("shuta", "shu·ta", "/ˈʃuta/", "Pandamdam / Pangngalan", "Social Media",
    c("Banayad na bulalas ng pagkagulat, inis, o pagkamangha; tawag din sa malapit na kaibigan."),
    c("A euphemistic exclamation of shock or frustration; also used affectionately among friends."),
    "Shuta, nakalimutan kong dalhin ang ID ko sa campus!",
    c("naku", "besh"), c(),
    "Pinalambot na anyo ng isang mura sa Filipino upang maging katanggap-tanggap sa pampublikong usapan.",
    "Ipinapakita nito ang pagiging malikhain ng mga Pilipino sa paglikha ng eupemismo upang makaiwas sa bulgar na pananalita.",
    img = NULL),
  
  # --- SALITA #20 ---
  W("umay", "u·may", "/ˈumaj/", "Pang-uri / Pandamdam", "Kultura",
    c("Pagkasawa o pagkapagod sa paulit-ulit na nakikita, naririnig, o nararanasan."),
    c("Feeling tired, bored, or fed up with something repetitive."),
    "Nakaka-umay nang makita ang pare-parehong balita sa newsfeed araw-araw.",
    c("sawa", "yamot"), c("sabik", "ganado"),
    "Mula sa salitang Tagalog na 'umay' (pagkasawa sa mamantika o matamis na pagkain) na inilapat sa media at emosyon.",
    "Naglalarawan ng pagkapagod ng mga mamamayan sa labis na impormasyon (information overload) sa digital age.",
    img = NULL)
)

# Awtomatikong pag-aayos ng listahan
names(WORDS) <- vapply(WORDS, function(w) tolower(w$salita), "")
ALL_WORDS <- sort(names(WORDS))
BAHAGI    <- sort(unique(unlist(lapply(WORDS, `[[`, "bahagi"))))
KATEGORYA <- sort(unique(unlist(lapply(WORDS, `[[`, "kategorya"))))

VIEWS <- new.env()
for (n in ALL_WORDS) assign(n, 0L, envir = VIEWS)

# =====================================================================
# [BAHAGI 3] MGA TULONG NA FUNCTION AT DISENYO (CSS & JAVASCRIPT)
# =====================================================================
go <- function(id, val) {
  sprintf("Shiny.setInputValue('%s', '%s', {priority: 'event'}); return false;", id, val)
}

wlink <- function(w, cls = "wlink") {
  tags$a(
    href = paste0("#salita-", gsub("[^a-z0-9]+", "-", tolower(w))),
    class = cls,
    `aria-label` = paste("Buksan ang kahulugan ng salitang", w),
    onclick = go("open", w),
    w
  )
}

chip <- function(label, val, aria_prefix = "Salain ayon sa") {
  tags$button(
    type = "button",
    class = "chip",
    `aria-label` = paste(aria_prefix, label),
    onclick = go("flt", val),
    label
  )
}

word_media <- function(e, thumb = FALSE) {
  fname <- paste0(gsub("[^a-z0-9]+", "_", tolower(e$salita)), ".jpg")
  if (!is.null(e$img) && nzchar(e$img)) {
    div(
      class = if (thumb) "w-thumb" else "w-imgbox",
      tags$img(src = e$img, alt = paste("Ilustrasyon para sa salitang", e$salita), loading = "lazy")
    )
  } else {
    div(
      class = if (thumb) "w-thumb placeholder" else "w-imgbox placeholder",
      role = "img",
      `aria-label` = paste("Walang nakatakdang larawan para sa", e$salita),
      span(`aria-hidden` = "true", "🖼️"),
      div(strong("Larawan: "), e$salita),
      if (!thumb) {
        tags$small(paste0("Ilagay ang larawan sa www/", fname, " at itakda ang img = \"", fname, "\""))
      }
    )
  }
}

CSS <- "
/* =====================================================================
   DESIGN SYSTEM: AKLAT-SALITA (Editorial Lexicon + WCAG 2.2 AA/AAA)
   ===================================================================== */
:root {
  --wood-deep: #1e1008;
  --wood: #2d180d;
  --wood2: #472716;
  --parch: #faf3e3;
  --parch-elev: #fffaf0;
  --parch-tint: #f0e2c4;
  --ink: #241409;
  --ink-muted: #5c4028;
  --accent: #9a5b13;
  --gold: #c8903a;
  --gold-soft: rgba(200, 144, 58, 0.22);
  --border: rgba(138, 86, 32, 0.35);
  --focus-ring: #d97706;
  --shadow-sm: 0 2px 8px rgba(24, 12, 4, 0.14);
  --shadow-md: 0 10px 28px rgba(18, 9, 3, 0.32);
  --radius-sm: 8px;
  --radius-md: 12px;
  --radius-lg: 18px;
  --fs: 16px;
  --font-serif: 'Newsreader', Georgia, 'Times New Roman', serif;
  --font-sans: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  --font-mono: 'JetBrains Mono', 'Lucida Sans Unicode', monospace;
  --safe-bottom: env(safe-area-inset-bottom, 0px);
}

body.dark {
  --wood-deep: #0c0603;
  --wood: #160c07;
  --wood2: #28160d;
  --parch: #21140d;
  --parch-elev: #2b1b12;
  --parch-tint: #362217;
  --ink: #f5ead4;
  --ink-muted: #cbb48e;
  --accent: #e5a94c;
  --gold: #d69d45;
  --gold-soft: rgba(214, 157, 69, 0.18);
  --border: rgba(214, 157, 69, 0.32);
  --focus-ring: #fbbf24;
}

*, *::before, *::after {
  box-sizing: border-box;
}

html {
  font-size: var(--fs);
  scroll-behavior: smooth;
  -webkit-text-size-adjust: 100%;
}

body {
  margin: 0;
  background: radial-gradient(circle at top center, var(--wood2) 0%, var(--wood) 65%, var(--wood-deep) 100%);
  color: var(--ink);
  font-family: var(--font-sans);
  line-height: 1.65;
  min-height: 100vh;
}

/* Override Bootstrap / Shiny fluidPage padding */
.container-fluid {
  padding-left: 0 !important;
  padding-right: 0 !important;
  max-width: 100% !important;
}

/* Accessibility: Skip Link & Keyboard Focus */
.skip-link {
  position: absolute;
  top: -100px;
  left: 16px;
  background: var(--gold);
  color: #1a0d06;
  font-weight: 700;
  padding: 12px 18px;
  border-radius: var(--radius-sm);
  z-index: 9999;
  text-decoration: none;
  transition: top 0.15s ease;
}
.skip-link:focus {
  top: 12px;
}

a:focus-visible,
button:focus-visible,
input:focus-visible,
[tabindex]:focus-visible {
  outline: 3px solid var(--focus-ring);
  outline-offset: 2px;
}

/* Shell Visibility States (Prevents Shiny DOM teardown on tab switches) */
body.app-entered #cover-view { display: none; }
body:not(.app-entered) #main-shell { display: none; }

/* =====================================================================
   WELCOME / COVER SCREEN
   ===================================================================== */
.cover {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  padding: clamp(16px, 4vw, 32px);
  color: #fff5de;
  background-color: #160a04;
  background-image:
    radial-gradient(circle at center, rgba(26, 13, 6, 0.35) 0%, rgba(12, 6, 2, 0.90) 100%),
    url(\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='360' height='220' viewBox='0 0 360 220'%3E%3Crect width='360' height='220' fill='%23160a04'/%3E%3Cg stroke='%230e0602' stroke-width='1.5'%3E%3Crect x='8' y='34' width='26' height='166' rx='2' fill='%23591f18'/%3E%3Crect x='11' y='52' width='20' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='11' y='175' width='20' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='35' y='24' width='30' height='176' rx='2' fill='%23233b28'/%3E%3Crect x='38' y='44' width='24' height='4' fill='%23c8903a' stroke='none'/%3E%3Crect x='38' y='52' width='24' height='2' fill='%23c8903a' stroke='none'/%3E%3Crect x='38' y='178' width='24' height='4' fill='%23c8903a' stroke='none'/%3E%3Crect x='66' y='40' width='24' height='160' rx='2' fill='%2378461c'/%3E%3Crect x='69' y='60' width='18' height='3' fill='%23e8cf9d' stroke='none'/%3E%3Crect x='91' y='28' width='32' height='172' rx='2' fill='%231e2c3d'/%3E%3Crect x='95' y='48' width='24' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='95' y='176' width='24' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='124' y='36' width='25' height='164' rx='2' fill='%234a2815'/%3E%3Crect x='127' y='54' width='19' height='3' fill='%23c8903a' stroke='none'/%3E%3Cg transform='rotate(-7 166 200)'%3E%3Crect x='154' y='34' width='25' height='166' rx='2' fill='%236b2c1a'/%3E%3Crect x='157' y='52' width='19' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='157' y='174' width='19' height='3' fill='%23c8903a' stroke='none'/%3E%3C/g%3E%3Crect x='194' y='22' width='28' height='178' rx='2' fill='%238c683a'/%3E%3Crect x='198' y='42' width='20' height='3' fill='%232e1a10' stroke='none'/%3E%3Crect x='198' y='178' width='20' height='3' fill='%232e1a10' stroke='none'/%3E%3Crect x='223' y='38' width='26' height='162' rx='2' fill='%23421e2b'/%3E%3Crect x='226' y='56' width='20' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='250' y='30' width='30' height='170' rx='2' fill='%23333b1e'/%3E%3Crect x='254' y='50' width='22' height='4' fill='%23c8903a' stroke='none'/%3E%3Crect x='254' y='176' width='22' height='4' fill='%23c8903a' stroke='none'/%3E%3Crect x='281' y='35' width='27' height='165' rx='2' fill='%235c3118'/%3E%3Crect x='284' y='55' width='21' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='309' y='26' width='24' height='174' rx='2' fill='%232b3036'/%3E%3Crect x='312' y='46' width='18' height='3' fill='%23c8903a' stroke='none'/%3E%3Crect x='334' y='40' width='22' height='160' rx='2' fill='%236e3219'/%3E%3C/g%3E%3Crect x='0' y='194' width='360' height='6' fill='rgba(0,0,0,0.65)'/%3E%3Crect x='0' y='200' width='360' height='20' fill='%233d2010'/%3E%3Crect x='0' y='200' width='360' height='3' fill='%236b3e20'/%3E%3Crect x='0' y='216' width='360' height='4' fill='%231a0d06'/%3E%3C/svg%3E\");
  background-repeat: repeat;
  background-size: 360px 220px;
}

.cover-box {
  width: 100%;
  max-width: 640px;
  padding: clamp(32px, 6vw, 56px) clamp(22px, 5vw, 48px);
  border: 3px double var(--gold);
  border-radius: var(--radius-lg);
  background: rgba(24, 12, 5, 0.92);
  backdrop-filter: blur(8px);
  box-shadow: 0 24px 60px rgba(0, 0, 0, 0.9), inset 0 0 28px rgba(200, 144, 58, 0.14);
}

.cover-kicker {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: #e8be72;
  margin-bottom: 14px;
}

.cover-logo {
  font-size: clamp(3.5rem, 10vw, 5rem);
  margin-bottom: 10px;
  line-height: 1;
}

.cover-logo img {
  max-height: 120px;
  margin-bottom: 10px;
}

.cover-title {
  font-family: var(--font-serif);
  font-size: clamp(2.2rem, 7vw, 3.6rem);
  font-weight: 700;
  letter-spacing: 1px;
  margin: 0 0 10px;
  color: #fff6e0;
  line-height: 1.1;
}

.cover-sub {
  font-size: clamp(0.95rem, 2.5vw, 1.12rem);
  color: #e6cfa3;
  margin: 0 auto 28px;
  max-width: 46ch;
}

.btn-enter {
  min-height: 52px;
  background: var(--gold);
  color: #1a0d06;
  border: 2px solid #fff5de;
  padding: 14px 36px;
  font-size: 1.1rem;
  font-family: var(--font-sans);
  font-weight: 700;
  border-radius: 10px;
  cursor: pointer;
  letter-spacing: 0.5px;
  transition: transform 0.15s ease, background-color 0.15s ease, box-shadow 0.15s ease;
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.45);
}

.btn-enter:hover {
  background: #e2aa4d;
  transform: translateY(-2px);
}

/* =====================================================================
   STICKY HEADER & NAVIGATION (Desktop Wrap + Mobile Horizontal Rail)
   ===================================================================== */
.top {
  position: sticky;
  top: 0;
  z-index: 100;
  background: var(--parch-elev);
  border-bottom: 2px solid var(--gold);
  box-shadow: 0 4px 16px rgba(18, 9, 3, 0.25);
  color: var(--ink);
}

.top-inner {
  max-width: 1240px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 18px;
  gap: 12px;
}

.logo {
  font-family: var(--font-serif);
  font-size: 1.35rem;
  font-weight: 700;
  text-decoration: none;
  color: var(--ink);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  min-height: 44px;
  white-space: nowrap;
}

.logo img {
  height: 34px;
}

.nav {
  display: flex;
  align-items: center;
  gap: 4px;
  overflow-x: auto;
  scrollbar-width: none;
  -ms-overflow-style: none;
  padding-bottom: 2px;
}
.nav::-webkit-scrollbar { display: none; }

.nav a {
  display: inline-flex;
  align-items: center;
  min-height: 44px;
  padding: 6px 12px;
  text-decoration: none;
  color: var(--ink);
  font-weight: 600;
  font-size: 0.86rem;
  border-radius: 8px;
  white-space: nowrap;
  border: 1px solid transparent;
  transition: background-color 0.15s ease, border-color 0.15s ease;
}

.nav a:hover {
  background: var(--gold-soft);
}

.nav a.active {
  background: var(--gold);
  color: #1a0d06;
  font-weight: 700;
}

@media (max-width: 960px) {
  .top-inner {
    flex-direction: column;
    align-items: stretch;
    padding: 8px 14px 10px;
    gap: 6px;
  }
  .top-brand-row {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }
  .nav {
    width: 100%;
    padding-top: 4px;
    border-top: 1px solid var(--border);
  }
}

/* =====================================================================
   HERO & SEARCH
   ===================================================================== */
.hero {
  text-align: center;
  padding: clamp(24px, 4vw, 38px) 16px clamp(20px, 3.5vw, 30px);
  background: repeating-linear-gradient(90deg, #3b2012 0 38px, #4b2916 38px 74px, #2c170d 74px 110px, #583018 110px 140px);
  border-bottom: 4px solid #140904;
  box-shadow: inset 0 -36px 56px rgba(0, 0, 0, 0.58);
}

.hero h1 {
  font-family: var(--font-serif);
  color: #fff6e0;
  font-size: clamp(1.85rem, 5vw, 2.75rem);
  font-weight: 700;
  letter-spacing: 0.5px;
  margin: 0;
  text-shadow: 0 2px 10px rgba(0, 0, 0, 0.8);
}

.hero p {
  color: #edd7ad;
  margin: 4px 0 18px;
  font-size: clamp(0.92rem, 2.4vw, 1.05rem);
}

.searchbox {
  max-width: 720px;
  margin: 0 auto;
  background: var(--parch-elev);
  border: 2px solid var(--gold);
  border-radius: var(--radius-md);
  padding: 14px 16px 10px;
  color: var(--ink);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.45);
  text-align: left;
}

.searchbox .form-group { margin-bottom: 6px; }
.searchbox .control-label { display: none; }

.selectize-input {
  font-family: var(--font-sans) !important;
  font-size: 1rem !important;
  min-height: 46px !important;
  padding: 10px 14px !important;
  border-radius: 8px !important;
  border: 1.5px solid var(--border) !important;
  background: var(--parch) !important;
  color: var(--ink) !important;
  box-shadow: none !important;
}

.selectize-input input {
  color: var(--ink) !important;
  font-size: 16px !important; /* Prevents iOS Safari auto-zoom on focus */
}

.selectize-dropdown {
  background: var(--parch-elev) !important;
  color: var(--ink) !important;
  border: 1.5px solid var(--gold) !important;
  border-radius: 8px !important;
  font-size: 1rem !important;
}

.selectize-dropdown .active {
  background: var(--gold) !important;
  color: #1a0d06 !important;
}

.search-meta-row {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  margin-top: 4px;
}

.searchbox .shiny-options-group {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.searchbox .radio-inline {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  min-height: 36px;
  margin: 0;
  padding-left: 0;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
}

.searchbox .radio-inline input[type='radio'] {
  position: static;
  margin: 0;
  width: 18px;
  height: 18px;
  accent-color: var(--accent);
}

.kbd-hint {
  font-size: 0.78rem;
  color: var(--ink-muted);
}

.kbd-hint kbd {
  background: var(--parch-tint);
  color: var(--ink);
  border: 1px solid var(--border);
  border-radius: 4px;
  padding: 1px 6px;
  font-family: var(--font-mono);
  font-size: 0.75rem;
}

@media (max-width: 768px) {
  .kbd-hint { display: none; }
}

/* =====================================================================
   MAIN GRID LAYOUT & CARDS
   ===================================================================== */
.wrap {
  max-width: 1240px;
  margin: 22px auto 32px;
  padding: 0 16px;
  display: grid;
  grid-template-columns: minmax(0, 1fr) 300px;
  gap: 22px;
  align-items: start;
}

@media (max-width: 920px) {
  .wrap {
    grid-template-columns: minmax(0, 1fr);
    margin-top: 16px;
  }
}

.card {
  background: var(--parch-elev);
  color: var(--ink);
  border: 1.5px solid var(--border);
  border-top: 3px solid var(--gold);
  border-radius: var(--radius-md);
  padding: clamp(18px, 3.5vw, 28px);
  margin-bottom: 20px;
  box-shadow: var(--shadow-md);
}

.card h2 {
  font-family: var(--font-serif);
  font-size: clamp(1.35rem, 3.2vw, 1.75rem);
  font-weight: 700;
  margin-top: 0;
  margin-bottom: 14px;
  border-bottom: 1px solid var(--border);
  padding-bottom: 8px;
  color: var(--ink);
}

.card h3 {
  font-family: var(--font-serif);
  font-size: 1.15rem;
  font-weight: 700;
  margin: 18px 0 6px;
  color: var(--ink);
}

.sec-tag {
  font-size: 0.76rem;
  text-transform: uppercase;
  letter-spacing: 1.6px;
  color: var(--accent);
  font-weight: 700;
  margin-bottom: 4px;
}

/* Word of the Day Card */
.wotd-inner {
  background: var(--parch);
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  padding: 16px;
}

.wotd-grid {
  display: grid;
  grid-template-columns: 150px minmax(0, 1fr);
  gap: 18px;
  align-items: center;
}

@media (max-width: 600px) {
  .wotd-grid {
    grid-template-columns: 1fr;
  }
}

.wotd .big {
  font-family: var(--font-serif);
  font-size: clamp(1.75rem, 5vw, 2.3rem);
  font-weight: 700;
  line-height: 1.15;
  margin-bottom: 6px;
}

/* =====================================================================
   MEDIA & PLACEHOLDERS
   ===================================================================== */
.w-imgbox {
  margin: 16px 0;
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  overflow: hidden;
  background: var(--parch);
  text-align: center;
}

.w-imgbox img {
  width: 100%;
  max-height: 360px;
  object-fit: cover;
  display: block;
}

.w-imgbox.placeholder {
  border-style: dashed;
  padding: 26px 16px;
  color: var(--ink-muted);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 6px;
}

.w-imgbox.placeholder span { font-size: 2rem; }

.w-thumb {
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  overflow: hidden;
  height: 135px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  background: var(--parch-tint);
}

.w-thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

.w-thumb.placeholder {
  border-style: dashed;
  padding: 10px;
  font-size: 0.82rem;
  color: var(--ink-muted);
  gap: 4px;
}

.w-thumb.placeholder span { font-size: 1.5rem; }

/* =====================================================================
   CONTROLS, TOUCH TARGETS (44px+ WCAG 2.2), & ENTRY TYPOGRAPHY
   ===================================================================== */
.az {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin: 14px 0 18px;
}

@media (max-width: 640px) {
  .az {
    flex-wrap: nowrap;
    overflow-x: auto;
    padding-bottom: 8px;
    scrollbar-width: thin;
  }
}

.az a {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 44px;
  min-height: 44px;
  padding: 0 8px;
  background: var(--wood2);
  color: #f8edd6;
  border-radius: 8px;
  text-decoration: none;
  font-weight: 700;
  font-size: 0.95rem;
  flex-shrink: 0;
  transition: background-color 0.15s ease, transform 0.1s ease;
}

.az a:hover,
.az a.on {
  background: var(--gold);
  color: #1a0d06;
}

.az a.off {
  opacity: 0.38;
}

.chip-group {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.chip {
  display: inline-flex;
  align-items: center;
  min-height: 40px;
  padding: 6px 14px;
  background: var(--parch);
  color: var(--ink);
  border: 1.5px solid var(--gold);
  border-radius: 999px;
  text-decoration: none;
  font-family: var(--font-sans);
  font-size: 0.88rem;
  font-weight: 600;
  cursor: pointer;
  transition: background-color 0.15s ease, color 0.15s ease;
}

.chip:hover {
  background: var(--gold);
  color: #1a0d06;
}

.wlink {
  font-weight: 700;
  color: var(--accent);
  text-decoration: underline;
  text-decoration-style: dotted;
  text-underline-offset: 3px;
}

.wlink:hover {
  text-decoration-style: solid;
}

.word-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  gap: 10px;
}

.word-list-item {
  background: var(--parch);
  border: 1px solid var(--border);
  border-radius: var(--radius-sm);
  padding: 12px 14px;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.word-list-head {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
}

.word-list-head .wlink {
  font-family: var(--font-serif);
  font-size: 1.18rem;
}

.btn-w {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  min-height: 44px;
  background: var(--gold);
  color: #1a0d06;
  border: 1px solid rgba(26, 13, 6, 0.15);
  padding: 8px 16px;
  border-radius: 8px;
  cursor: pointer;
  font-family: var(--font-sans);
  font-size: 0.9rem;
  font-weight: 700;
  text-decoration: none;
  transition: background-color 0.15s ease, transform 0.1s ease;
}

.btn-w:hover {
  background: #dfa447;
  color: #1a0d06;
  text-decoration: none;
}

.btn-w.secondary {
  background: var(--parch);
  color: var(--ink);
  border: 1.5px solid var(--gold);
}

.btn-w.secondary:hover {
  background: var(--gold-soft);
}

.btn-group {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin: 10px 0;
}

/* Entry Headword Block */
.entry-header {
  border-bottom: 1.5px solid var(--border);
  padding-bottom: 14px;
  margin-bottom: 16px;
}

.hw {
  font-family: var(--font-serif);
  font-size: clamp(2.1rem, 6vw, 3.1rem);
  font-weight: 700;
  line-height: 1.1;
  margin: 12px 0 4px;
}

.syl {
  color: var(--ink-muted);
  font-size: 1.15rem;
  font-weight: 500;
  letter-spacing: 0.5px;
}

.ipa {
  font-family: var(--font-mono);
  font-size: 1rem;
  background: var(--parch);
  padding: 4px 10px;
  border-radius: 6px;
  border: 1px solid var(--border);
}

.pos {
  display: inline-flex;
  align-items: center;
  background: var(--wood2);
  color: #f8edd6;
  padding: 4px 12px;
  border-radius: 6px;
  font-style: italic;
  font-size: 0.86rem;
  font-weight: 600;
}

.ex {
  background: var(--parch);
  border-left: 4px solid var(--gold);
  border-radius: 0 8px 8px 0;
  padding: 12px 16px;
  font-family: var(--font-serif);
  font-size: 1.08rem;
  font-style: italic;
  margin: 8px 0;
}

/* Sidebar */
.side .card h3 {
  margin-top: 0;
  font-size: 1.05rem;
  border-bottom: 1px solid var(--border);
  padding-bottom: 6px;
}

.side-stack {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.side-stack .btn-w {
  width: 100%;
  justify-content: flex-start;
}

.dark-toggle-label {
  display: flex;
  align-items: center;
  gap: 10px;
  min-height: 44px;
  cursor: pointer;
  font-weight: 600;
}

.dark-toggle-label input {
  width: 20px;
  height: 20px;
  accent-color: var(--accent);
}

/* Responsive Data Table (Transforms into stacked cards on mobile) */
.dict-tbl {
  width: 100%;
  border-collapse: collapse;
  margin-top: 14px;
  font-size: 0.92rem;
}

.dict-tbl th,
.dict-tbl td {
  border: 1px solid var(--border);
  padding: 10px 12px;
  text-align: left;
  vertical-align: top;
}

.dict-tbl th {
  background: var(--wood2);
  color: #f8edd6;
  font-weight: 700;
}

.dict-tbl tbody tr:nth-child(even) {
  background: var(--parch);
}

@media (max-width: 760px) {
  .dict-tbl,
  .dict-tbl thead,
  .dict-tbl tbody,
  .dict-tbl th,
  .dict-tbl td,
  .dict-tbl tr {
    display: block;
  }
  .dict-tbl thead {
    position: absolute;
    width: 1px;
    height: 1px;
    overflow: hidden;
    clip: rect(0, 0, 0, 0);
  }
  .dict-tbl tr {
    background: var(--parch) !important;
    border: 1.5px solid var(--gold);
    border-radius: var(--radius-sm);
    margin-bottom: 14px;
    padding: 10px 12px;
  }
  .dict-tbl td {
    border: none;
    border-bottom: 1px dashed var(--border);
    padding: 8px 0;
  }
  .dict-tbl td:last-child {
    border-bottom: none;
  }
  .dict-tbl td::before {
    content: attr(data-label);
    display: block;
    font-size: 0.74rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.8px;
    color: var(--accent);
    margin-bottom: 2px;
  }
}

.apa-list li {
  margin-bottom: 12px;
  padding-left: 2em;
  text-indent: -2em;
}

.guide-note {
  background: var(--gold-soft);
  border-left: 4px solid var(--gold);
  border-radius: 0 8px 8px 0;
  padding: 12px 16px;
  margin-bottom: 16px;
  font-size: 0.92rem;
}

/* =====================================================================
   MOBILE BOTTOM QUICK-ACTION BAR (Hidden on Desktop)
   ===================================================================== */
.mobile-dock {
  display: none;
}

@media (max-width: 920px) {
  .mobile-dock {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 120;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    background: var(--parch-elev);
    border-top: 2px solid var(--gold);
    padding: 4px 6px calc(4px + var(--safe-bottom));
    box-shadow: 0 -4px 18px rgba(0, 0, 0, 0.35);
  }
  .mobile-dock button {
    background: transparent;
    border: none;
    color: var(--ink);
    min-height: 48px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 2px;
    font-family: var(--font-sans);
    font-size: 0.72rem;
    font-weight: 700;
    cursor: pointer;
    border-radius: 8px;
  }
  .mobile-dock button:active {
    background: var(--gold-soft);
  }
  .mobile-dock .dock-ico {
    font-size: 1.15rem;
    line-height: 1;
  }
  .foot {
    padding-bottom: calc(78px + var(--safe-bottom));
  }
}

/* =====================================================================
   FOOTER
   ===================================================================== */
.foot {
  background: var(--wood-deep);
  color: #e6cfa3;
  padding: 28px 18px;
  text-align: center;
  border-top: 3px solid var(--gold);
  font-size: 0.9rem;
}

.foot-links {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 8px 14px;
  margin-bottom: 12px;
}

.foot a {
  color: #fff3d6;
  text-decoration: none;
  padding: 4px 6px;
}

.foot a:hover {
  text-decoration: underline;
}

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
"

JS <- "
// 1. Speech Synthesis (Filipino / Tagalog Pronunciation)
function bigkas(t) {
  if (!('speechSynthesis' in window)) {
    alert('Paumanhin, hindi sinusuportahan ng iyong browser ang audio pronunciation.');
    return;
  }
  window.speechSynthesis.cancel();
  var u = new SpeechSynthesisUtterance(t);
  u.lang = 'fil-PH';
  u.rate = 0.85;

  var voices = window.speechSynthesis.getVoices();
  var filVoice = voices.find(function(v) {
    var l = v.lang.toLowerCase();
    var n = v.name.toLowerCase();
    return l.indexOf('fil') !== -1 || l.indexOf('tl') !== -1 ||
           n.indexOf('filipino') !== -1 || n.indexOf('tagalog') !== -1;
  });
  if (filVoice) {
    u.voice = filVoice;
  }
  window.speechSynthesis.speak(u);
}

if ('speechSynthesis' in window) {
  window.speechSynthesis.onvoiceschanged = function() {
    window.speechSynthesis.getVoices();
  };
}

// 2. Font Scale & Dark Mode Persistence via localStorage
function fs(d) {
  var s = parseFloat(getComputedStyle(document.documentElement).getPropertyValue('--fs')) || 16;
  var next = Math.min(22, Math.max(13, s + d));
  document.documentElement.style.setProperty('--fs', next + 'px');
  try { localStorage.setItem('aklat_fs', next); } catch (e) {}
}

function toggleDark(isDark) {
  document.body.classList.toggle('dark', isDark);
  var cb = document.getElementById('dark-toggle');
  if (cb) cb.checked = isDark;
  try { localStorage.setItem('aklat_dark', isDark ? '1' : '0'); } catch (e) {}
}

// 3. Keyboard Shortcuts ('/' to search, 'Escape' to go back)
document.addEventListener('keydown', function(e) {
  if (!document.body.classList.contains('app-entered')) return;
  var tag = (e.target && e.target.tagName) ? e.target.tagName.toLowerCase() : '';
  var isInput = (tag === 'input' || tag === 'textarea' || e.target.isContentEditable);

  if (e.key === '/' && !isInput) {
    e.preventDefault();
    var sel = document.querySelector('#q-selectized');
    if (sel) sel.focus();
  } else if (e.key === 'Escape' && isInput) {
    e.target.blur();
  }
});

// 4. Shiny Custom Message Handlers (Shell Toggle, Active Nav, Scroll Top)
Shiny.addCustomMessageHandler('setEntered', function(val) {
  document.body.classList.toggle('app-entered', !!val);
  window.scrollTo({ top: 0, behavior: 'smooth' });
});

Shiny.addCustomMessageHandler('setActiveNav', function(page) {
  document.querySelectorAll('.nav a[data-nav]').forEach(function(el) {
    var active = el.getAttribute('data-nav') === page;
    el.classList.toggle('active', active);
    if (active) el.setAttribute('aria-current', 'page');
    else el.removeAttribute('aria-current');
  });
  var mainEl = document.getElementById('main-content');
  if (mainEl) mainEl.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
});

// Restore saved user preferences on load
document.addEventListener('DOMContentLoaded', function() {
  try {
    var savedFs = localStorage.getItem('aklat_fs');
    if (savedFs) document.documentElement.style.setProperty('--fs', savedFs + 'px');
    var savedDark = localStorage.getItem('aklat_dark') === '1';
    if (savedDark) toggleDark(true);
  } catch (e) {}
});
"

# Helper for navigation links
nav_links <- function() {
  items <- list(
    c("intro",      "I. Introduksyon"),
    c("metodo",     "II. Metodolohiya"),
    c("dict",       "III. Ang Diksiyonaryo"),
    c("kultural",   "IV. Suring-Kultural"),
    c("konklusyon", "V. Konklusyon"),
    c("apendiks",   "VI. Apendiks"),
    c("sanggunian", "VII. Sanggunian")
  )
  lapply(items, function(it) {
    tags$a(
      href = paste0("#", it[1]),
      `data-nav` = it[1],
      onclick = go("nav", it[1]),
      it[2]
    )
  })
}

# =====================================================================
# [BAHAGI 4] USER INTERFACE (UI)
# =====================================================================
ui <- fluidPage(
  title = SITE_NAME,
  lang = "tl",
  tags$head(
    tags$meta(name = "viewport", content = "width=device-width, initial-scale=1, viewport-fit=cover"),
    tags$meta(name = "description", content = paste0(SITE_NAME, " — ", SITE_TAG)),
    tags$link(rel = "preconnect", href = "https://fonts.googleapis.com"),
    tags$link(rel = "preconnect", href = "https://fonts.gstatic.com", crossorigin = "anonymous"),
    tags$link(
      rel = "stylesheet",
      href = "https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;600&family=Newsreader:ital,opsz,wght@0,6..72,600;0,6..72,700;1,6..72,400&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap"
    ),
    tags$style(HTML(CSS)),
    tags$script(HTML(JS))
  ),
  
  # Keyboard Skip Link
  tags$a(href = "#main-content", class = "skip-link", "Lumaktaw patungo sa nilalaman"),
  
  # 1. WELCOME / COVER SCREEN
  div(
    id = "cover-view",
    class = "cover",
    role = "region",
    `aria-label` = "Pambungad na Pahina",
    div(
      class = "cover-box",
      div(class = "cover-kicker", "WIKA 1 • Digital Lexicon"),
      div(
        class = "cover-logo",
        if (is.null(LOGO_IMG)) span(`aria-hidden` = "true", LOGO_EMOJI) else tags$img(src = LOGO_IMG, alt = SITE_NAME)
      ),
      h1(class = "cover-title", SITE_NAME),
      p(class = "cover-sub", SITE_TAG),
      tags$button(
        type = "button",
        class = "btn-enter",
        onclick = go("enter_app", "1"),
        "Magpatuloy sa Diksiyonaryo →"
      )
    )
  ),
  
  # 2. MAIN INTERACTIVE SHELL (Static DOM so inputs never lose focus)
  div(
    id = "main-shell",
    tags$header(
      class = "top",
      div(
        class = "top-inner",
        div(
          class = "top-brand-row",
          tags$a(
            class = "logo",
            href = "#cover",
            `aria-label` = paste(SITE_NAME, "— Bumalik sa pabalat"),
            onclick = go("back_cover", "1"),
            if (is.null(LOGO_IMG)) span(`aria-hidden` = "true", LOGO_EMOJI) else tags$img(src = LOGO_IMG, alt = ""),
            SITE_NAME
          )
        ),
        tags$nav(class = "nav", `aria-label` = "Pangunahing Nabigasyon", nav_links())
      )
    ),
    
    tags$section(
      class = "hero",
      `aria-label` = "Paghahanap ng Salita",
      h1(SITE_NAME),
      p(SITE_TAG),
      div(
        class = "searchbox",
        selectizeInput(
          "q",
          label = "Maghanap ng salita o kahulugan",
          choices = ALL_WORDS,
          selected = "",
          width = "100%",
          options = list(
            placeholder = "Maghanap ng salita o kahulugan…",
            create = TRUE,
            maxOptions = 8,
            openOnFocus = FALSE
          )
        ),
        div(
          class = "search-meta-row",
          radioButtons(
            "mode",
            label = "Paraan ng paghahanap",
            inline = TRUE,
            c("Eksaktong salita" = "exact", "Hanapin sa kahulugan" = "meaning")
          ),
          span(class = "kbd-hint", "Pindutin ang ", tags$kbd("/"), " upang maghanap")
        )
      )
    ),
    
    div(
      class = "wrap",
      tags$main(id = "main-content", tabindex = "-1", `aria-live` = "polite", uiOutput("main")),
      tags$aside(
        class = "side",
        `aria-label` = "Mga Karagdagang Kasangkapan",
        div(
          class = "card",
          h3("📚 Mabilisang Pagtingin"),
          div(
            class = "side-stack",
            tags$button(type = "button", class = "btn-w", onclick = go("nav", "dict"), "Lahat ng Salita"),
            tags$button(type = "button", class = "btn-w secondary", onclick = go("nav", "table"), "Anyong Talahanayan"),
            tags$button(type = "button", class = "btn-w secondary", onclick = go("nav", "random"), "🎲 Random na Salita")
          )
        ),
        div(class = "card", h3("🕑 Mga Huling Hinanap"), uiOutput("recent")),
        div(class = "card", h3("⭐ Mga Paborito"), uiOutput("favs")),
        div(
          class = "card",
          h3("🎨 Pagbasa at Hitsura"),
          tags$label(
            class = "dark-toggle-label",
            `for` = "dark-toggle",
            tags$input(id = "dark-toggle", type = "checkbox", onchange = "toggleDark(this.checked)"),
            "Madilim na Mode (Dark Mode)"
          ),
          div(
            style = "margin-top: 10px;",
            div(style = "font-size: 0.88rem; font-weight: 600; margin-bottom: 6px;", "Laki ng Titik:"),
            div(
              class = "btn-group",
              tags$button(type = "button", class = "btn-w secondary", `aria-label` = "Paliitin ang titik", onclick = "fs(-1)", "A−"),
              tags$button(type = "button", class = "btn-w secondary", `aria-label` = "Palakihin ang titik", onclick = "fs(1)", "A+")
            )
          )
        )
      )
    ),
    
    # Mobile Bottom Quick-Action Bar
    tags$nav(
      class = "mobile-dock",
      `aria-label` = "Mabilisang Aksyon sa Mobile",
      tags$button(type = "button", onclick = go("nav", "dict"), span(class = "dock-ico", "📖"), "Salita"),
      tags$button(type = "button", onclick = go("nav", "table"), span(class = "dock-ico", "📋"), "Talahanayan"),
      tags$button(type = "button", onclick = go("nav", "random"), span(class = "dock-ico", "🎲"), "Random"),
      tags$button(type = "button", onclick = "toggleDark(!document.body.classList.contains('dark'))", span(class = "dock-ico", "🌓"), "Tema")
    ),
    
    tags$footer(
      class = "foot",
      div(class = "foot-links", nav_links()),
      p("Proyekto sa WIKA 1: Pagbuo ng Diksiyonaryo ng mga Neologismo (Option A: Ang Digital Lexicon)."),
      p(paste0("© ", YEAR, " ", AUTHOR, ". Lahat ng karapatan ay nakalaan."))
    )
  )
)

# =====================================================================
# [BAHAGI 5] SERVER AT MGA NILALAMAN NG BAWAT TAB
# =====================================================================
server <- function(input, output, session) {
  entered <- reactiveVal(FALSE)
  page    <- reactiveVal("dict")
  cur     <- reactiveVal(NULL)
  flt     <- reactiveVal(NULL)
  letter  <- reactiveVal(substr(ALL_WORDS[1], 1, 1))
  results <- reactiveVal(character())
  recent  <- reactiveVal(character())
  favs    <- reactiveVal(character())
  
  observeEvent(input$enter_app, {
    entered(TRUE)
    page("dict")
    session$sendCustomMessage("setEntered", TRUE)
    session$sendCustomMessage("setActiveNav", "dict")
  })
  
  observeEvent(input$back_cover, {
    entered(FALSE)
    session$sendCustomMessage("setEntered", FALSE)
  })
  
  observeEvent(page(), {
    p <- page()
    nav_target <- if (p %in% c("table", "az", "list", "entry")) "dict" else p
    session$sendCustomMessage("setActiveNav", nav_target)
  })
  
  open_word <- function(w) {
    w <- tolower(w)
    if (!w %in% ALL_WORDS) return()
    assign(w, get(w, envir = VIEWS) + 1L, envir = VIEWS)
    recent(head(unique(c(w, recent())), 8))
    cur(w)
    page("entry")
  }
  
  show_list <- function(ws, title) {
    results(ws)
    flt(title)
    page("list")
  }
  
  observeEvent(input$nav, {
    p <- input$nav
    if (p == "random") open_word(sample(ALL_WORDS, 1)) else page(p)
  })
  
  observeEvent(input$open, open_word(input$open))
  
  observeEvent(input$letter, {
    letter(input$letter)
    page("az")
  })
  
  observeEvent(input$flt, {
    kind <- sub(":.*", "", input$flt)
    val  <- sub("^[^:]*:", "", input$flt)
    ws <- Filter(function(w) {
      if (kind == "pos") grepl(val, w$bahagi, fixed = TRUE) else w$kategorya == val
    }, WORDS)
    show_list(names(ws), val)
  })
  
  observeEvent(input$q, {
    q <- tolower(trimws(input$q))
    if (!nzchar(q)) return()
    if (input$mode == "exact" && q %in% ALL_WORDS) {
      open_word(q)
    } else {
      hit <- Filter(function(w) {
        txt <- if (input$mode == "meaning") paste(w$kahulugan, w$english, collapse = " ") else w$salita
        grepl(q, tolower(txt), fixed = TRUE)
      }, WORDS)
      show_list(names(hit), paste0("Resulta para sa \"", q, "\""))
    }
    updateSelectizeInput(session, "q", selected = "")
  }, ignoreInit = TRUE)
  
  observeEvent(input$fav, {
    w <- cur()
    if (is.null(w)) return()
    favs(if (w %in% favs()) setdiff(favs(), w) else c(favs(), w))
  })
  
  wotd <- function() ALL_WORDS[(as.integer(Sys.Date()) %% length(ALL_WORDS)) + 1]
  
  wcard <- function(w, big = FALSE) {
    e <- WORDS[[w]]
    div(
      class = "wotd-inner wotd",
      div(
        class = "wotd-grid",
        word_media(e, thumb = TRUE),
        div(
          div(class = if (big) "big" else "", e$salita),
          div(
            style = "display:flex; flex-wrap:wrap; gap:8px; align-items:center; margin-bottom:8px;",
            span(class = "pos", e$bahagi),
            chip(e$kategorya, paste0("cat:", e$kategorya))
          ),
          p(style = "margin: 0 0 12px;", e$kahulugan[1]),
          tags$a(
            href = paste0("#salita-", gsub("[^a-z0-9]+", "-", tolower(w))),
            class = "btn-w",
            onclick = go("open", w),
            "Basahin ang Buong Pagsusuri →"
          )
        )
      )
    )
  }
  
  azbar <- function(active_letter = NULL) {
    has <- unique(toupper(substr(ALL_WORDS, 1, 1)))
    tags$nav(
      class = "az",
      `aria-label` = "Alpabetikong Indeks",
      lapply(LETTERS, function(L) {
        is_on <- !is.null(active_letter) && toupper(active_letter) == L
        cls <- trimws(paste(if (L %in% has) "" else "off", if (is_on) "on" else ""))
        tags$a(
          href = paste0("#letra-", L),
          class = cls,
          `aria-label` = paste("Mga salitang nagsisimula sa letrang", L),
          onclick = go("letter", L),
          L
        )
      })
    )
  }
  
  wordlist <- function(ws) {
    if (!length(ws)) {
      p(em("Walang nahanap na salita para sa hinahanap na ito."))
    } else {
      tags$ul(
        class = "word-list",
        lapply(ws, function(w) {
          e <- WORDS[[w]]
          tags$li(
            class = "word-list-item",
            div(
              class = "word-list-head",
              wlink(w),
              span(class = "pos", e$bahagi),
              span(style = "font-size: 0.82rem; color: var(--ink-muted);", paste0("• ", e$kategorya))
            ),
            div(style = "font-size: 0.95rem;", e$kahulugan[1])
          )
        })
      )
    }
  }
  
  output$recent <- renderUI({
    if (!length(recent())) {
      em(style = "color: var(--ink-muted); font-size: 0.9rem;", "Wala pang binubuksang salita.")
    } else {
      div(class = "chip-group", lapply(recent(), function(w) wlink(w, "chip")))
    }
  })
  
  output$favs <- renderUI({
    if (!length(favs())) {
      em(style = "color: var(--ink-muted); font-size: 0.9rem;", "Wala pang paborito.")
    } else {
      div(class = "chip-group", lapply(favs(), function(w) wlink(w, "chip")))
    }
  })
  
  # ---------- NILALAMAN NG BAWAT TAB ----------
  output$main <- renderUI({
    switch(
      page(),
      intro = div(
        class = "card",
        div(class = "sec-tag", "Unang Bahagi"),
        h2("Introduksyon"),
        div(
          class = "guide-note",
          strong("Panuto sa Nilalaman: "),
          "Introduksyon tungkol sa wika at kahalagahan ng pagtatala ng mga salita sa isang lipunan (500 o higit pang salita)."
        ),
        p("Ang wika ay isang buhay at dinamikong panlipunang penomenon na patuloy na nagbabago kasabay ng pag-unlad ng teknolohiya, kultura, at karanasan ng mga taong gumagamit nito. Sa konteksto ng makabagong panahon, ang mabilis na daloy ng impormasyon sa social media at internet ay nagbunsod ng pagsibol ng mga neologismo—mga bagong likhang salita, mga hiram na salitang inangkop sa ortograpiya at ponolohiyang Filipino, at mga lumang salitang binigyan ng panibagong kahulugan."),
        p("[Idagdag dito ang ikalawang talata ng Introduksyon...]"),
        p("[Idagdag dito ang ikatlong talata ng Introduksyon...]")
      ),
      
      metodo = div(
        class = "card",
        div(class = "sec-tag", "Ikalawang Bahagi"),
        h2("Metodolohiya"),
        div(
          class = "guide-note",
          strong("Panuto sa Nilalaman: "),
          "Ipaliwanag kung paano kinalap ang mga salita at kung sino o ano ang inyong mga pinagkunan / sources (200 o higit pang salita)."
        ),
        p("[Ilagay rito ang pambungad na talata ng Metodolohiya...]"),
        tags$ul(
          tags$li(
            strong("1. Pangangalap ng Datos (Crowdsourcing / Archival): "),
            "Paggamit ng Google Forms, online polls (X/Twitter, Facebook Groups), at pagmamasid sa mga plataporma ng social media upang makakalap ng mga salitang madalas gamitin ng mga mag-aaral at komunidad."
          ),
          tags$li(
            strong("2. Pagpili at Pagsusuri (Linguistic Analysis): "),
            "Mula sa mga nakalap, pumili ng 20 pinakamahalagang salita at sinuri ang mga ito gamit ang lente ng Wika (pagbabago sa baybay/estruktura, pinagmulan, bahagi ng pananalita) at Kaugnayan sa Kultura at Lipunan."
          ),
          tags$li(
            strong("3. Presentasyon (Digital Lexicon): "),
            "Inayos ang mga nakalap na salita sa isang interaktibong website gamit ang R Shiny."
          )
        )
      ),
      
      dict = tagList(
        div(
          class = "card",
          div(class = "sec-tag", "Ikatlong Bahagi"),
          h2("Ang Diksiyonaryo: Maikling Introduksyon"),
          div(
            class = "guide-note",
            strong("Panuto sa Nilalaman: "),
            "Maikling introduksyon sa pagbuo ng diksiyonaryo bago i-present ang 20 nakalap na salita (100 o higit pang salita)."
          ),
          p("Ang bahaging ito ay naglalaman ng kalipunan ng mga neologismong nakalap at sinuri ng aming pangkat. Bawat salita ay nilapatan ng masusing pagsusuring lingguwistiko at kultural—kabilang ang bahagi ng pananalita, etimolohiya, kahulugan sa Filipino at Ingles, suring-kultural, at aktwal na gamit sa pangungusap—upang higit na maunawaan ang konteksto ng paggamit nito sa kasalukuyang lipunang Pilipino."),
          p("[Maaaring dagdagan pa ng isang maikling talata upang umabot sa 100 o higit pang salita...]")
        ),
        div(class = "card", h2("Salita ng Araw"), wcard(wotd(), TRUE)),
        div(
          class = "card",
          div(
            style = "display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px; margin-bottom:8px;",
            h2(style = "border:none; margin:0;", paste0("Talaan ng mga Salita (", length(ALL_WORDS), "/20)")),
            tags$a(href = "#talahanayan", class = "btn-w secondary", onclick = go("nav", "table"), "Tingnan sa Anyong Talahanayan →")
          ),
          azbar(),
          wordlist(ALL_WORDS)
        ),
        div(
          class = "card",
          h2("Salain Ayon sa Uri ng Salita"),
          div(class = "chip-group", lapply(BAHAGI, function(b) chip(b, paste0("pos:", b), "Salain ayon sa uri ng salita:")))
        ),
        div(
          class = "card",
          h2("Salain Ayon sa Kategorya / Larangan"),
          div(class = "chip-group", lapply(KATEGORYA, function(k) chip(k, paste0("cat:", k), "Salain ayon sa kategorya:")))
        )
      ),
      
      table = div(
        class = "card",
        div(class = "sec-tag", "Ikatlong Bahagi — Anyong Talahanayan"),
        h2("Buong Listahan ng mga Salita"),
        div(
          class = "btn-group",
          tags$a(href = "#dict", class = "btn-w secondary", onclick = go("nav", "dict"), "← Bumalik sa Karaniwang Tanawin")
        ),
        tags$table(
          class = "dict-tbl",
          tags$thead(tags$tr(
            tags$th("Salita"),
            tags$th("Bahagi ng Pananalita"),
            tags$th("Etimolohiya"),
            tags$th("Kahulugan"),
            tags$th("Suring-Kultural"),
            tags$th("Gamit sa Pangungusap")
          )),
          tags$tbody(lapply(ALL_WORDS, function(w) {
            e <- WORDS[[w]]
            tags$tr(
              tags$td(`data-label` = "Salita", wlink(w)),
              tags$td(`data-label` = "Bahagi ng Pananalita", e$bahagi),
              tags$td(`data-label` = "Etimolohiya", e$etimolohiya),
              tags$td(`data-label` = "Kahulugan", paste(e$kahulugan, collapse = " ")),
              tags$td(`data-label` = "Suring-Kultural", e$kultura),
              tags$td(`data-label` = "Gamit sa Pangungusap", em(e$halimbawa))
            )
          }))
        )
      ),
      
      az = div(
        class = "card",
        div(
          class = "btn-group",
          tags$a(href = "#dict", class = "btn-w secondary", onclick = go("nav", "dict"), "← Lahat ng Salita")
        ),
        h2(paste("Mga salitang nagsisimula sa", toupper(letter()))),
        azbar(letter()),
        wordlist(ALL_WORDS[toupper(substr(ALL_WORDS, 1, 1)) == toupper(letter())])
      ),
      
      list = div(
        class = "card",
        div(
          class = "btn-group",
          tags$a(href = "#dict", class = "btn-w secondary", onclick = go("nav", "dict"), "← Bumalik sa Diksiyonaryo")
        ),
        h2(flt()),
        wordlist(results())
      ),
      
      entry = {
        e <- WORDS[[cur()]]
        safe_w <- gsub("'", "\\\\'", e$salita)
        is_fav <- cur() %in% favs()
        div(
          class = "card",
          div(
            class = "entry-header",
            tags$a(href = "#dict", class = "btn-w secondary", onclick = go("nav", "dict"), "← Bumalik sa Diksiyonaryo"),
            div(class = "hw", e$salita),
            div(class = "syl", e$pantig),
            div(
              class = "btn-group",
              style = "align-items: center; margin-top: 10px;",
              span(class = "ipa", `aria-label` = "Transkripsiyong ponetiko", e$ipa),
              tags$button(
                type = "button",
                class = "btn-w",
                `aria-label` = paste("Pakinggan ang bigkas ng", e$salita),
                onclick = sprintf("bigkas('%s')", safe_w),
                "🔊 Pakinggan"
              ),
              tags$button(
                type = "button",
                class = "btn-w secondary",
                `aria-pressed` = tolower(as.character(is_fav)),
                onclick = go("fav", as.character(runif(1))),
                if (is_fav) "★ Alisin sa Paborito" else "☆ Idagdag sa Paborito"
              )
            ),
            div(
              style = "display:flex; flex-wrap:wrap; gap:8px; align-items:center; margin-top:10px;",
              span(class = "pos", e$bahagi),
              chip(e$kategorya, paste0("cat:", e$kategorya))
            )
          ),
          word_media(e, thumb = FALSE),
          h3("Etimolohiya (Pinagmulan)"),
          p(e$etimolohiya),
          h3("Kahulugan"),
          tags$ol(lapply(e$kahulugan, tags$li)),
          h3("Definition (Ingles)"),
          tags$ol(lapply(e$english, tags$li)),
          h3("Suring-Kultural"),
          p(e$kultura),
          h3("Gamit sa Pangungusap"),
          div(class = "ex", e$halimbawa),
          h3("Kasingkahulugan"),
          if (length(e$syn)) {
            div(class = "chip-group", lapply(e$syn, function(s) if (s %in% ALL_WORDS) wlink(s, "chip") else span(class = "chip", s)))
          } else {
            em("—")
          },
          h3("Kasalungat"),
          if (length(e$ant)) {
            div(class = "chip-group", lapply(e$ant, function(s) if (s %in% ALL_WORDS) wlink(s, "chip") else span(class = "chip", s)))
          } else {
            em("—")
          }
        )
      },
      
      kultural = div(
        class = "card",
        div(class = "sec-tag", "Ikaapat na Bahagi"),
        h2("Suring-Kultural"),
        div(
          class = "guide-note",
          strong("Panuto sa Nilalaman: "),
          "Isang sanaysay (800–1,000 salita) na nag-uugnay sa mga salitang nahanap sa kasalukuyang kalagayan ng lipunang Pilipino."
        ),
        p("[Talata 1: Panimula ng Suring-Kultural...]"),
        p("[Talata 2: Pagsusuri sa mga salitang may kaugnayan sa Social Media at Teknolohiya...]"),
        p("[Talata 3: Pagsusuri sa wika ng kabataan, LGBTQ+, at antas ng lipunan...]"),
        p("[Talata 4: Paglalagom ng sanaysay...]")
      ),
      
      konklusyon = div(
        class = "card",
        div(class = "sec-tag", "Ikalimang Bahagi"),
        h2("Konklusyon"),
        div(
          class = "guide-note",
          strong("Panuto sa Nilalaman: "),
          "Maikling konklusyon ukol sa mga natuklasan mula sa binuong diksiyonaryo."
        ),
        p("[Ilagay rito ang unang talata ng Konklusyon...]"),
        p("[Ilagay rito ang huling talata ng Konklusyon...]")
      ),
      
      apendiks = div(
        class = "card",
        div(class = "sec-tag", "Ikaanim na Bahagi"),
        h2("Apendiks: Patunay ng Crowdsourcing"),
        div(
          class = "guide-note",
          strong("Panuto sa Nilalaman: "),
          "Mga screenshot ng survey (Google Forms), polls, o posts bilang ebidensya ng pakikilahok ng komunidad."
        ),
        p("Narito ang mga patunay ng aming pangangalap ng datos mula sa Google Forms at social media polls:"),
        p("[Maaari ring maglagay ng link sa Google Form o buod ng mga sagot dito...]")
      ),
      
      sanggunian = div(
        class = "card",
        div(class = "sec-tag", "Ikapitong Bahagi"),
        h2("Sanggunian (APA 7th Edition)"),
        div(
          class = "guide-note",
          strong("Panuto sa Nilalaman: "),
          "Itala ang lahat ng sangguniang ginamit (journal article, aklat, balita, dokumentaryo, panayam, atbp.) gamit ang APA Format 7th Edition."
        ),
        tags$ul(
          class = "apa-list",
          tags$li("Apelyido, I. N. (Taon). Pamagat ng aklat o artikulo. Tagapaglathala / URL."),
          tags$li("Apelyido, I. N. (Taon). Pamagat ng ikalawang sanggunian. Tagapaglathala / URL.")
        ),
        hr(),
        h3("Paghahayag ng Paggamit ng AI (AI Disclosure)"),
        p("Alinsunod sa Etika at Integridad ng Pananaliksik, ipinapahayag ng mga may-akda na ang Artificial Intelligence (AI) ay ginamit lamang bilang pantulong sa pagbuo ng estruktura ng code (R Shiny) at pagpapakinis ng wika, habang ang pangangalap, pagpili, at pagsusuri ng mga datos ay isinagawa ng mga mag-aaral.")
      )
    )
  })
}

shinyApp(ui, server)