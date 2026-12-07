# =====================================================================
# DIKSIYONARYO NG MGA BAGONG SALITA  -  R + Shiny (Pinal na Edisyon)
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
SITE_NAME   <- "DMM (Diksiyonaryo ng Mama Mo)"
SITE_TAG    <- "Diksiyonaryo ng mga Bagong Salita ng Pilipino"
LOGO_IMG    <- NULL   # <- Kung may sariling image file (hal. "logo.png"), ilagay sa "www/" at palitan ang NULL ng "logo.png"
AUTHOR      <- "Cale, Aaron Cohen | Sta. Romana, Maria Mikaella | Aggabao, May Richie / WIKA 1 - B1"
YEAR        <- format(Sys.Date(), "%Y")

brand_logo <- function(size = 110) {
  if (!is.null(LOGO_IMG)) {
    return(tags$img(src = LOGO_IMG, alt = SITE_NAME, style = sprintf("height:%dpx;", size)))
  }
  HTML(sprintf('
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 140 140" width="%1$d" height="%1$d" role="img" aria-label="Ilustrasyon ng babaeng may hawak na libro" style="display:inline-block; vertical-align:middle;">
      <defs>
        <radialGradient id="dmmHalo" cx="50%%" cy="45%%" r="50%%">
          <stop offset="0%%" stop-color="#f3c677" stop-opacity="0.35"/>
          <stop offset="100%%" stop-color="#c8903a" stop-opacity="0.06"/>
        </radialGradient>
        <linearGradient id="dmmTerno" x1="0%%" y1="0%%" x2="0%%" y2="100%%">
          <stop offset="0%%" stop-color="#8b2635"/>
          <stop offset="100%%" stop-color="#571520"/>
        </linearGradient>
        <linearGradient id="dmmSkin" x1="0%%" y1="0%%" x2="0%%" y2="100%%">
          <stop offset="0%%" stop-color="#e4a97d"/>
          <stop offset="100%%" stop-color="#c9885b"/>
        </linearGradient>
      </defs>

      <!-- Medallion Frame -->
      <circle cx="70" cy="70" r="65" fill="url(#dmmHalo)" stroke="#c8903a" stroke-width="2.5"/>
      <circle cx="70" cy="70" r="60" fill="none" stroke="#e8be72" stroke-width="0.9" stroke-dasharray="3 3"/>

      <!-- Hair Bun (Pusod) & Gold Hairpin (Payneta) -->
      <circle cx="70" cy="24" r="13" fill="#1e110a"/>
      <path d="M58 21 Q70 15 82 21" fill="none" stroke="#e8be72" stroke-width="2" stroke-linecap="round"/>
      <circle cx="83" cy="21" r="2" fill="#e8be72"/>

      <!-- Back Hair -->
      <path d="M47 46 C45 64 51 76 70 76 C89 76 95 64 93 46 Z" fill="#1e110a"/>

      <!-- Butterfly Sleeves (Terno) & Bodice -->
      <path d="M48 68 C33 58 25 68 33 84 L45 86 Z" fill="url(#dmmTerno)" stroke="#c8903a" stroke-width="1.2"/>
      <path d="M92 68 C107 58 115 68 107 84 L95 86 Z" fill="url(#dmmTerno)" stroke="#c8903a" stroke-width="1.2"/>
      <path d="M44 74 C44 66 56 63 70 63 C84 63 96 66 96 74 L101 116 C82 122 58 122 39 116 Z" fill="url(#dmmTerno)" stroke="#c8903a" stroke-width="1.2"/>
      <!-- Gold Panuelo / Collar Trim -->
      <path d="M53 66 Q70 80 87 66" fill="none" stroke="#e8be72" stroke-width="1.8"/>

      <!-- Neck & Face -->
      <rect x="64" y="54" width="12" height="13" rx="5" fill="#c9885b"/>
      <path d="M53 41 C53 27 87 27 87 41 C87 54 80 61 70 61 C60 61 53 54 53 41 Z" fill="url(#dmmSkin)"/>

      <!-- Parted Hair Framing Face & Gold Earrings -->
      <path d="M52 43 C52 25 70 23 70 23 C63 31 57 38 53 46 Z" fill="#1e110a"/>
      <path d="M88 43 C88 25 70 23 70 23 C77 31 83 38 87 46 Z" fill="#1e110a"/>
      <circle cx="52" cy="48" r="2.2" fill="#e8be72"/>
      <circle cx="88" cy="48" r="2.2" fill="#e8be72"/>

      <!-- Facial Features (Brows, Eyes, Nose, Gentle Smile) -->
      <path d="M59 38 Q63 36 66 38" fill="none" stroke="#1e110a" stroke-width="1.4" stroke-linecap="round"/>
      <path d="M74 38 Q77 36 81 38" fill="none" stroke="#1e110a" stroke-width="1.4" stroke-linecap="round"/>
      <circle cx="63" cy="41.5" r="1.7" fill="#1e110a"/>
      <circle cx="77" cy="41.5" r="1.7" fill="#1e110a"/>
      <path d="M70 42 L69 47 L71 47" fill="none" stroke="#a66841" stroke-width="1.2" stroke-linecap="round"/>
      <path d="M65 51.5 Q70 55 75 51.5" fill="none" stroke="#8b2635" stroke-width="1.6" stroke-linecap="round"/>

      <!-- Open Book -->
      <path d="M35 84 L70 91 L105 84 L103 113 L70 120 L37 113 Z" fill="#5c3118" stroke="#c8903a" stroke-width="1.4"/>
      <path d="M38 82 L70 89 L70 116 L39 109 Z" fill="#fffaf0" stroke="#c8903a" stroke-width="1"/>
      <path d="M102 82 L70 89 L70 116 L101 109 Z" fill="#f5ead4" stroke="#c8903a" stroke-width="1"/>
      <line x1="70" y1="89" x2="70" y2="117" stroke="#9a5b13" stroke-width="1.5"/>
      <!-- Page Lines -->
      <line x1="44" y1="90" x2="64" y2="94" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="44" y1="96" x2="64" y2="100" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="44" y1="102" x2="61" y2="105" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="76" y1="94" x2="96" y2="90" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="76" y1="100" x2="96" y2="96" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="79" y1="105" x2="96" y2="102" stroke="#cbb48e" stroke-width="1.2"/>

      <!-- Hands Holding the Book -->
      <ellipse cx="38" cy="98" rx="4.5" ry="6" fill="url(#dmmSkin)" stroke="#9a5b13" stroke-width="0.9"/>
      <ellipse cx="102" cy="98" rx="4.5" ry="6" fill="url(#dmmSkin)" stroke="#9a5b13" stroke-width="0.9"/>
    </svg>
  ', size))
}

# =====================================================================
# [BAHAGI 2] DATOS NG 20 SALITA (MULA SA NEW WORDS.PDF)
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
  W("ngani", "nga·ni", "/ˈŋaniʔ/", "Kataga (Particle)", "Ekspresyon",
    c("Katagang pangdiin o pampalakas sa katotohanan ng isang pahayag; katumbas ng 'talaga' o 'nga'."),
    c("An emphatic particle meaning 'indeed', 'really', or 'exactly'."),
    "Conrad: \"Okay lang ba si JB?\" Egoy: \"Umiiyak ngani yung tao.\"",
    c("nga", "kaya nga", "talaga"), c("hindi", "di nga"),
    "Nagmula sa katagang Bikolano at sinaunang anyo sa Pilipinas na 'ngani' (nani), na may kahulugang 'talaga' o 'nga', at lumaganap sa TikTok at usapang online.",
    "Sinasalamin nito ang pagpasok ng mga rehiyonal na kataga sa pambansang diskurso ng kabataan, kung saan nagiging paraan ito ng pagdiin ng punto at pagpapakita ng pagkakakilanlang lokal sa digital na espasyo.",
    img = NULL),
  
  # --- SALITA #2 ---
  W("omsim", "om·sim", "/ˈomsim/", "Pandamdam (Interjection)", "Ekspresyon",
    c("Pahayag ng lubos na pagsang-ayon; katumbas ng 'eksakto' o 'tama'."),
    c("Exactly; that's right."),
    "Mei: \"Pagod ka na ba, Mei?\" AC: \"Omsim!\"",
    c("tama", "eksakto", "tumpak"), c("mali", "hindi"),
    "Binaligtad na pantig (tadbaliks) ng salitang 'mismo' (mis-mo -> om-sim) na unang hiniram mula sa wikang Espanyol.",
    "Nagpapakita ito ng patuloy na sigla ng tradisyonal na pagbabaligtad ng pantig sa urban na kabataan at magbabarkada bilang pabiro ngunit matibay na pagpapatunay sa sinabi ng kausap.",
    img = NULL),
  
  # --- SALITA #3 ---
  W("keri", "ke·ri", "/ˈkɛɾi/", "Pandiwa / Pang-uri", "Kultura",
    c("Kakayahang harapin, gawin, o pagtagumpayan ang isang gawain o pagsubok; pagpayag na katumbas ng 'kaya' o 'sige'."),
    c("Can handle it; manageable or doable."),
    "Hindi na lang ako magpupuyat nang sobra, keri naman ata ang pagsusulit basta may stock knowledge.",
    c("kaya", "sige", "game"), c("di kaya", "suko"),
    "Isinafilipinong baybay (nativized spelling) ng salitang Ingles na 'carry' (dalhin o kayanin) na umusbong mula sa Swardspeak.",
    "Kumakatawan sa katatagan at positibong disposisyon ('kakayanin') ng mga manggagawa, komunidad ng LGBTQ+, at mga mag-aaral sa gitna ng mabibigat na gawain at hamon.",
    img = NULL),
  
  # --- SALITA #4 ---
  W("OA", "O·A", "/ˈoʊ ˈeɪ/", "Pang-uri (Adjective)", "Social Media",
    c("Labis-labis na pagkilos, reaksiyon, o pagpapakita ng damdamin na lampas sa hinihingi ng sitwasyon."),
    c("Over the top; exaggerated; melodramatic."),
    "Ang OA naman ni Jann, sabi niya bagsak daw siya sa exam pero biglang topnotcher pala siya!",
    c("sobra", "exaggerated", "ma-drama"), c("sapat", "tama lang", "kalmado"),
    "Akronim mula sa pariralang Ingles na 'Over Acting' na naging bahagi na ng pang-araw-araw na bokabularyong Filipino.",
    "Ginagamit bilang panlipunang puna o pabirong pagtutol sa labis na reaksiyon ng kapwa, lalo na sa mga talakayan sa social media at pangkatang chat.",
    img = NULL),
  
  # --- SALITA #5 ---
  W("dogshow", "dog·show", "/ˈdɔɡʃoʊ/", "Pangngalan / Pang-uri", "Social Media",
    c("Magulo, katawa-tawa, o nakakahiyang pangyayari; pagbibiro o pang-aasar nang sabay-sabay sa isang tao o sitwasyon."),
    c("A chaotic, absurd, or embarrassing situation; playful collective roasting."),
    "Parang naging dogshow na lang yung reporting namin kanina dahil walang gumana sa slides.",
    c("kaguluhan", "gulo", "sirkus"), c("maayos", "organisado"),
    "Mula sa tambalang salitang Ingles na 'dog show' na isinulat nang magkadikit; sumikat noong 2021 sa pamamagitan ng content creator na si Sassa Gurl sa TikTok.",
    "Ipinapakita nito kung paano ginagawang katatawanan ng mga millennial at Gen Z ang mga nakakahiyang karanasan upang maibsan ang tensiyon at kahihiyan.",
    img = NULL),
  
  # --- SALITA #6 ---
  W("yarn", "yarn", "/jaɾn/", "Panghalip (Pronoun)", "Social Media",
    c("Pabirong anyo ng panghalip na 'iyan' o 'yan' na may himig ng pang-aasar, pagkamangha, o sarkasmo."),
    c("A playful, sarcastic variation of 'yan' (that)."),
    "Jusko, ang ingay ng roommate ko kagabi sa banyo—singer yarn?",
    c("yan", "iyan", "ganyan"), c("ito", "yun"),
    "Baryasyon ng pinaikling pantukoy na 'yan' (mula sa 'iyan') kung saan pinahaba at ikinulot ang tunog ng titik 'r'.",
    "Nagpapamalas ng malikhaing paglalaro sa ponolohiya ng Swardspeak at kultura ng internet upang magdagdag ng sarkasmo o humor sa simpleng tanong o puna.",
    img = NULL),
  
  # --- SALITA #7 ---
  W("maasim", "ma·a·sim", "/maˈʔasim/", "Pang-uri (Adjective)", "Kultura",
    c("Naglalarawan sa tao, kilos, o estilo na hindi kaaya-aya, baduy, o nakakahiya sa paningin ng iba."),
    c("Describes someone or something perceived as tacky, unkempt, or cringey."),
    "Hindi ko bet yung lalaking iyon sa video, mukha siyang maasim dahil sa pinaggagagawa niya!",
    c("cringe", "baduy", "corny"), c("sosyal", "fresh", "maayos"),
    "Mula sa salitang-ugat na 'asim' (panlasa o amoy ng panis o pawis) na nagkaroon ng metaporikal na kahulugan sa social media.",
    "Sumasalamin sa hayagang pamantayan at mapanghusgang biro ng kabataan online pagdating sa hitsura, tindig, at asal ng isang tao.",
    img = NULL),
  
  # --- SALITA #8 ---
  W("awit", "a·wit", "/ˈawɪt/", "Pandamdam (Interjection)", "Ekspresyon",
    c("Bulalas ng pagkadismaya, panghihinayang, o pabirong pakikiramay sa kamalasan ng sarili o ng iba."),
    c("Ouch; what a pity (expressing disappointment or sympathy at someone's bad luck)."),
    "Awit, nakalimutan ko yung formula sa Neville's method habang nagsasagot ng exam!",
    c("aray", "sayang", "kawawa"), c("buti nga", "congrats"),
    "Pinagsamang bulalas na 'aw' at salitang 'sakit' ('aw, sakit' -> 'awit') na lumaganap mula sa gaming community patungo sa social media.",
    "Nagpapakita ng mekanismo ng kabataang Pilipino na gawing magaan at katatawanan ang pagharap sa kabiguan, pagkakamali, o stress sa pag-aaral.",
    img = NULL),
  
  # --- SALITA #9 ---
  W("nugagawen", "nu·ga·ga·wen", "/nuɡaɡaˈwɛn/", "Pandamdam (Interjection)", "Social Media",
    c("Pabirong tanong na nagpapahayag ng pagkalito, kawalan ng magagawa, o pagkabigla sa gitna ng isang sitwasyon."),
    c("A colloquial, humorous contraction of 'What are we going to do now?'"),
    "Nugagawen, miss ko na siya pero hindi pa rin siya nagre-reply :(",
    c("ano na ngayon?", "anong gagawin natin?"), c("kaya natin 'to", "ayos lang"),
    "Pinagsanib at pinaikling bigkas ng 'ano ang gagawin' na nilapatan ng hulaping '-en' sa halip na '-in'; lumaganap sa Facebook, X (Twitter), at TikTok noong 2021–2022.",
    "Nagsisilbing ekspresyon ng kolektibong pagkalito o kawalan ng kontrol ng kabataan sa mga problema sa pag-ibig, akademya, at araw-araw na buhay.",
    img = NULL),
  
  # --- SALITA #10 ---
  W("baks", "baks", "/baks/", "Pangngalan (Noun)", "Relasyon",
    c("Magiliw na pantawag sa malapit na kaibigan o kasama, anuman ang kasarian nito."),
    c("Friend; bestie (an affectionate term of address originating from queer slang)."),
    "Laban lang tayo, baks, hanggang sa matapos natin ang lahat ng requirements!",
    c("bes", "beh", "BFF", "kaibigan"), c("kaaway", "ibang tao"),
    "Pinaikling anyo ng salitang 'bakla' na nagmula sa komunidad ng LGBTQ+ at tuluyang naging pangkaraniwang tawagan sa masa.",
    "Nagpapatunay sa malakas na impluwensiya ng wikang LGBTQ+ sa pagpapalalim ng ugnayan at pagiging bukas ng pagkakaibigan sa lipunang Pilipino.",
    img = NULL),
  
  # --- SALITA #11 ---
  W("mamser", "mam·ser", "/ˈmamsɛɾ/", "Pangngalan (Noun)", "Kultura",
    c("Magalang at neutral sa kasariang pantawag sa kustomer, kausap, o sinumang binabati."),
    c("A gender-neutral honorific combining 'ma'am' and 'sir'."),
    "Bili na po kayo ng mainit na kape at pandesal, mga mamser!",
    c("ma'am/sir", "boss", "paps"), c("dayuhan"),
    "Pinagsamang titulong Ingles na 'Ma'am' at 'Sir' na umusbong sa sektor ng serbisyo at pagtitinda sa Pilipinas upang mabilisang batiin ang sinuman.",
    "Makabagong anyo ng tradisyonal na paggalang na 'po' at 'opo' na inklusibo sa kasarian at sumasalamin sa kultura ng magiliw na pakikitungo sa kapwa.",
    img = NULL),
  
  # --- SALITA #12 ---
  W("atecco", "a·tec·co", "/aˈtɛko/", "Pangngalan (Noun)", "Social Media",
    c("Malambing at pabirong panawag sa nakatatandang babae o kaibigang babae online."),
    c("A playful, stylized spelling of 'ate ko' (my big sister or female friend)."),
    "Ang ganda ni atecco, fresh na fresh siya palagi kahit sunod-sunod ang klase!",
    c("ate", "sis", "ate ko"), c("kuya", "bunso"),
    "Istiladong pagbaybay sa internet ng pariralang 'ate ko' gamit ang dobleng katinig ('atecco' o 'attecco') na pinasikat ng Gen Z sa TikTok.",
    "Ipinapakita nito ang pagpapanatili ng paggalang at paglalambing sa nakatatandang babae habang binibigyan ito ng makabago at mapaglarong bihis sa social media.",
    img = NULL),
  
  # --- SALITA #13 ---
  W("charing", "cha·ring", "/tʃaˈɾɪŋ/", "Pandamdam (Interjection)", "Ekspresyon",
    c("Katagang idinaragdag sa dulo ng pangungusap upang ipahiwatig na biro lamang ang sinabi."),
    c("An interjection meaning 'just kidding' or 'only joking'."),
    "Salamat sa libre ha, na-in love na ata ako sa'yo—charing!",
    c("charot", "chareng", "joke lang", "eme"), c("seryoso", "totoo"),
    "Isa sa mga klasikong salita sa Swardspeak o gay lingo na pinagmulan din ng mga baryasyong 'charot' at 'char'.",
    "Nagsisilbing pananggalang o pampagaan ng loob upang makapagpahayag ng matapang o nakakahiya na damdamin nang hindi napapahiya.",
    img = NULL),
  
  # --- SALITA #14 ---
  W("mema", "me·ma", "/ˈmɛma/", "Pang-uri / Pangngalan", "Social Media",
    c("Pagsasalita o pagkokomento ng kahit ano lamang upang makisali sa usapan kahit walang sapat na batayan."),
    c("Saying something trivial or baseless just for the sake of talking."),
    "Huwag mo nang pansinin yung comment niya, halatang mema lang siya para mapansin.",
    c("epal", "satsat", "pabida"), c("makabuluhan", "may saysay"),
    "Akronim na nabuo mula sa unang pantig ng pariralang 'May Masabi' (me-ma).",
    "Nagsisilbing kritikal na puna ng mga netizen laban sa mababaw na pakikisawsaw at pagkakalat ng walang-katuturang opinyon sa internet.",
    img = NULL),
  
  # --- SALITA #15 ---
  W("lodi", "lo·di", "/ˈlodi/", "Pangngalan / Pang-uri", "Kultura",
    c("Taong hinahangaan dahil sa pambihirang galing, talino, o husay sa isang larangan."),
    c("An idol; someone admired for exceptional skill, talent, or achievement."),
    "Lodi talaga kita pagdating sa pagbuo ng mga program at web app sa R Shiny!",
    c("idolo", "huwaran", "master"), c("basher", "kritiko"),
    "Binaligtad na mga pantig ng salitang Ingles na 'idol' (i-dol -> lo-di), isang estilo ng pagbubuo ng salitang balbal.",
    "Buhay na patunay na nagpapatuloy pa rin ang klasikong tadbaliks ng dekada '70 sa makabagong panahon bilang tanda ng paghanga sa kapwa.",
    img = NULL),
  
  # --- SALITA #16 ---
  W("petiks", "pe·tiks", "/ˈpɛtɪks/", "Pang-uri / Pandiwa", "Pag-aaral",
    c("Pagpapahinga, pagpapaliban ng trabaho, o pagiging maluwag sa gawain nang walang pagmamadali."),
    c("Taking it easy; slacking off or relaxing without pressure."),
    "Petiks muna tayo ngayong weekend dahil katatapos lang ng midterms!",
    c("chill", "relaks", "tamad"), c("abala", "subsob", "cramming"),
    "Salitang balbal na lumaganap sa mga mag-aaral at manggagawa na tumutukoy sa kawalan ng mabigat na gawain o pagpapahinga.",
    "Inilalarawan nito ang balanse sa pagitan ng matinding presyur sa akademya/trabaho at ang pangangailangan ng kabataan na magpahinga.",
    img = NULL),
  
  # --- SALITA #17 ---
  W("budol", "bu·dol", "/ˈbudol/", "Pangngalan / Pandiwa", "Pananalapi",
    c("Panghihikayat na bumili ng bagay na hindi naman kailangan; impulsibong paggastos dahil sa rekomendasyon o sale."),
    c("An impulse purchase driven by persuasion, online reviews, or sales."),
    "Napabili na naman ako ng mechanical keyboard—na-budol ako ng roommate ko!",
    c("loko", "lansi", "impulsibong bili"), c("tipid", "wais"),
    "Mula sa lumang terminong 'budol-budol' (panloloko) na nagkaroon ng mas magaan at pabirong kahulugan sa online shopping ('budol finds').",
    "Nagpapakita ng impluwensiya ng e-commerce at TikTok affiliates sa kultura ng pagkonsumo ng mga Pilipino bilang libangan.",
    img = NULL),
  
  # --- SALITA #18 ---
  W("forda", "for·da", "/ˈfɔɾda/", "Pang-ukol (Preposition)", "Social Media",
    c("Katagang ginagamit bago ang isang kilos o kalagayan upang bigyang-diin ang kasalukuyang ginagawa."),
    c("A colloquial contraction of 'for the', used to introduce an action or mood."),
    "Forda review na ang lahat dahil bukas na ang final exam sa WIKA 1!",
    c("para sa", "todo"), c("hindi"),
    "Pinaikling pagbigkas ng pariralang Ingles na 'for the' (hal. 'forda go', 'forda ferson') na sumikat sa TikTok noong 2022.",
    "Sinasalamin nito ang malikhaing paghahalo ng Tagalog at Ingles (Taglish) ng Gen Z upang gawing mas masigla at dramatiko ang pagkukuwento ng pang-araw-araw na buhay.",
    img = NULL),
  
  # --- SALITA #19 ---
  W("paldo", "pal·do", "/ˈpaldo/", "Pang-uri (Adjective)", "Pananalapi",
    c("Pagkakaroon ng malaking kita, suwerte, o maraming nakuhang biyaya at pera."),
    c("Making a huge profit; hitting the jackpot or earning a lot of money."),
    "Paldo ang benta ng grupo namin sa bazaar dahil naubos lahat ng paninda!",
    c("panalo", "kumita", "suwerte"), c("lugi", "talo", "bangkrap"),
    "Salitang balbal na lumaganap sa gaming, live selling, at kabataan na nangangahulugang punong-puno ng kita o panalo.",
    "Ipinapakita nito ang pagpapahalaga ng makabagong henerasyon sa diskarte, pagnenegosyo, at tagumpay sa pinansiyal na aspeto.",
    img = NULL),
  
  # --- SALITA #20 ---
  W("gets", "gets", "/ɡɛts/", "Pandiwa (Verb)", "Pag-aaral",
    c("Nauunawaan o nakukuha ang ibig sabihin ng sinasabi o itinuturo."),
    c("Understood; to 'get' or grasp what someone is saying."),
    "Hindi ko agad gets ang paliwanag ni Ma'am kanina, pero naintindihan ko na nang may halimbawa.",
    c("nakukuha", "naiintindihan", "kuha"), c("nalilito", "di maiintindihan"),
    "Hiram mula sa pandiwang Ingles na 'get' ('I get it') na inangkop sa pang-araw-araw na usapang Taglish.",
    "Nagpapakita ng episyente at mabilisang komunikasyon ng mga mag-aaral sa loob at labas ng silid-aralan gamit ang Taglish.",
    img = NULL)
)

# Awtomatikong pag-aayos ng listahan
names(WORDS) <- vapply(WORDS, function(w) tolower(w$salita), "")
ALL_WORDS <- sort(names(WORDS))
BAHAGI    <- sort(unique(unlist(lapply(WORDS, `[[`, "bahagi"))))
KATEGORYA <- sort(unique(unlist(lapply(WORDS, `[[`, "kategorya"))))

VIEWS <- new.env()
for (n in ALL_WORDS) assign(n, 0L, envir = VIEWS)

# Datos para sa Collage Carousel sa Apendiks (14 Screenshots sa 4 na Batis)
APENDIKS_SLIDES <- list(
  list(
    title = "Batis 1: TikTok Comments at Viral Videos (2 Screenshot)",
    caption = "Mga komento at bidyo sa TikTok kung saan madalas lumitaw ang mga makabagong ekspresyon gaya ng 'ngani', 'dogshow', 'atecco', at 'forda'.",
    files = c("apendiks_tiktok_1.png", "apendiks_tiktok_2.png")
  ),
  list(
    title = "Batis 2: Mga Paskil at Talakayan sa X (4 Screenshot)",
    caption = "Mga halimbawa ng aktwal na paggamit ng mga neologismo sa mga tweet at reply sa X (dating Twitter).",
    files = c("apendiks_x_1.png", "apendiks_x_2.png", "apendiks_x_3.png", "apendiks_x_4.png")
  ),
  list(
    title = "Batis 3: Mga Pangkatang Chat / Group Chats (5 Screenshot)",
    caption = "Natural at impormal na paggamit ng 'omsim', 'keri', 'awit', 'baks', at 'gets' sa pang-araw-araw na usapan sa mga group chat.",
    files = c("apendiks_gc_1.png", "apendiks_gc_2.png", "apendiks_gc_3.png", "apendiks_gc_4.png", "apendiks_gc_5.png")
  ),
  list(
    title = "Batis 4: Facebook Freedom Wall at mga Paskil (3 Screenshot)",
    caption = "Mga halimbawa ng 'OA', 'maasim', 'nugagawen', 'mema', 'petiks', at 'budol' mula sa mga freedom wall at pampublikong paskil sa Facebook.",
    files = c("apendiks_fb_1.png", "apendiks_fb_2.png", "apendiks_fb_3.png")
  )
)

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
  base <- gsub("[^a-z0-9]+", "_", tolower(e$salita))
  candidates <- unique(c(e$img, paste0(base, c(".png", ".jpg", ".jpeg", ".webp"))))
  candidates <- candidates[!is.na(candidates) & nzchar(candidates)]
  
  found_img <- NULL
  for (f in candidates) {
    if (file.exists(file.path("www", f))) {
      found_img <- f
      break
    }
  }
  
  if (!is.null(found_img)) {
    div(
      class = if (thumb) "w-thumb" else "w-imgbox",
      tags$img(src = found_img, alt = paste("Ilustrasyon para sa salitang", e$salita), loading = "lazy")
    )
  } else {
    div(
      class = if (thumb) "w-thumb placeholder" else "w-imgbox placeholder",
      role = "img",
      `aria-label` = paste("Walang nakatakdang larawan para sa", e$salita),
      span(`aria-hidden` = "true", "🖼️"),
      div(strong("Larawan: "), e$salita),
      if (!thumb) {
        tags$small(paste0("I-save ang larawan bilang www/", base, ".png upang awtomatikong lumabas dito."))
      }
    )
  }
}

CSS <- "
/* =====================================================================
   DESIGN SYSTEM: DMM (DIKSIYONARYO NG MAMA MO)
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
  line-height: 1.7;
  min-height: 100vh;
}

.container-fluid {
  padding-left: 0 !important;
  padding-right: 0 !important;
  max-width: 100% !important;
}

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
.skip-link:focus { top: 12px; }

a:focus-visible,
button:focus-visible,
input:focus-visible,
[tabindex]:focus-visible {
  outline: 3px solid var(--focus-ring);
  outline-offset: 2px;
}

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
  max-width: 680px;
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
  margin-bottom: 14px;
  line-height: 1;
}

.cover-title {
  font-family: var(--font-serif);
  font-size: clamp(1.95rem, 6vw, 3.1rem);
  font-weight: 700;
  letter-spacing: 0.5px;
  margin: 0 0 12px;
  color: #fff6e0;
  line-height: 1.15;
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
  transition: transform 0.15s ease, background-color 0.15s ease;
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.45);
}

.btn-enter:hover {
  background: #e2aa4d;
  transform: translateY(-2px);
}

/* =====================================================================
   STICKY HEADER & NAVIGATION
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
  max-width: 1260px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 18px;
  gap: 12px;
}

.logo {
  font-family: var(--font-serif);
  font-size: 1.15rem;
  font-weight: 700;
  text-decoration: none;
  color: var(--ink);
  display: inline-flex;
  align-items: center;
  gap: 10px;
  min-height: 44px;
  white-space: nowrap;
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
  padding: 6px 11px;
  text-decoration: none;
  color: var(--ink);
  font-weight: 600;
  font-size: 0.84rem;
  border-radius: 8px;
  white-space: nowrap;
  border: 1px solid transparent;
  transition: background-color 0.15s ease;
}

.nav a:hover { background: var(--gold-soft); }
.nav a.active {
  background: var(--gold);
  color: #1a0d06;
  font-weight: 700;
}

@media (max-width: 1080px) {
  .top-inner {
    flex-direction: column;
    align-items: stretch;
    padding: 8px 14px 10px;
    gap: 6px;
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
  font-size: clamp(1.65rem, 4.5vw, 2.5rem);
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
  font-size: 16px !important;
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

@media (max-width: 768px) { .kbd-hint { display: none; } }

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

.essay-body p {
  text-align: justify;
  margin-bottom: 14px;
}

.wotd-inner {
  background: var(--parch);
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  padding: 16px;
}

.wotd-grid {
  display: grid;
  grid-template-columns: minmax(140px, 220px) minmax(0, 1fr);
  gap: 18px;
  align-items: center;
}

@media (max-width: 600px) { .wotd-grid { grid-template-columns: 1fr; } }

.wotd .big {
  font-family: var(--font-serif);
  font-size: clamp(1.75rem, 5vw, 2.3rem);
  font-weight: 700;
  line-height: 1.15;
  margin-bottom: 6px;
}

/* =====================================================================
   MEDIA, PLACEHOLDERS, & APENDIKS COLLAGE CAROUSEL (ORIGINAL ORIENTATION)
   ===================================================================== */
.w-imgbox {
  margin: 16px auto;
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  overflow: hidden;
  background: var(--parch);
  text-align: center;
  width: fit-content;
  max-width: 100%;
}

.w-imgbox img {
  width: auto;
  height: auto;
  max-width: 100%;
  max-height: 520px;
  display: block;
  margin: 0 auto;
}

.w-imgbox.placeholder {
  width: 100%;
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
  width: 100%;
  height: auto;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  background: var(--parch-tint);
}

.w-thumb img {
  width: 100%;
  height: auto;
  max-height: 240px;
  object-fit: contain;
  display: block;
}

.w-thumb.placeholder {
  min-height: 135px;
  border-style: dashed;
  padding: 10px;
  font-size: 0.82rem;
  color: var(--ink-muted);
  gap: 4px;
}

.w-thumb.placeholder span { font-size: 1.5rem; }

.carousel-shell {
  background: var(--parch);
  border: 2px solid var(--gold);
  border-radius: var(--radius-md);
  padding: 16px;
  margin-top: 14px;
}

.carousel-stage {
  position: relative;
  min-height: 300px;
  border: 2px dashed var(--gold);
  border-radius: var(--radius-sm);
  background: var(--parch-elev);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  padding: 18px 14px;
  overflow: hidden;
}

.carousel-stage img {
  max-width: 100%;
  max-height: 440px;
  border-radius: 6px;
  object-fit: contain;
}

.collage-grid {
  width: 100%;
  display: grid;
  gap: 12px;
  align-items: start;
  margin-top: 6px;
}

.collage-grid.cols-2 { grid-template-columns: repeat(2, minmax(0, 1fr)); }
.collage-grid.cols-3 { grid-template-columns: repeat(3, minmax(0, 1fr)); }
.collage-grid.cols-4 { grid-template-columns: repeat(2, minmax(0, 1fr)); }
.collage-grid.cols-5 { grid-template-columns: repeat(3, minmax(0, 1fr)); }

@media (max-width: 720px) {
  .collage-grid.cols-2,
  .collage-grid.cols-3,
  .collage-grid.cols-4,
  .collage-grid.cols-5 {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 480px) {
  .collage-grid.cols-2,
  .collage-grid.cols-3,
  .collage-grid.cols-4,
  .collage-grid.cols-5 {
    grid-template-columns: 1fr;
  }
}

.collage-item {
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  background: var(--parch);
  overflow: hidden;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  box-shadow: 0 4px 12px rgba(18, 9, 3, 0.14);
}

.collage-item a {
  width: 100%;
  display: block;
}

.collage-item img {
  width: 100%;
  height: auto;
  max-height: 360px;
  object-fit: contain;
  display: block;
}

.collage-item-cap {
  width: 100%;
  padding: 5px 8px;
  font-size: 0.78rem;
  font-weight: 600;
  color: var(--ink-muted);
  background: var(--parch-tint);
  border-top: 1px solid var(--border);
  text-align: center;
}

.collage-item.missing {
  min-height: 150px;
  border-style: dashed;
  padding: 14px 10px;
  color: var(--ink-muted);
  font-size: 0.82rem;
  gap: 6px;
}

.carousel-badge {
  display: inline-block;
  background: var(--wood2);
  color: #f8edd6;
  font-size: 0.78rem;
  font-weight: 700;
  padding: 4px 12px;
  border-radius: 999px;
  margin-bottom: 10px;
}

.carousel-controls {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-top: 14px;
}

.carousel-dots {
  display: flex;
  align-items: center;
  gap: 8px;
}

.carousel-dot {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  border: 1.5px solid var(--gold);
  background: var(--parch-elev);
  color: var(--ink);
  font-weight: 700;
  font-size: 0.85rem;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.carousel-dot.active {
  background: var(--gold);
  color: #1a0d06;
}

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
  transition: background-color 0.15s ease;
}

.az a:hover,
.az a.on {
  background: var(--gold);
  color: #1a0d06;
}

.az a.off { opacity: 0.38; }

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

.wlink:hover { text-decoration-style: solid; }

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
  transition: background-color 0.15s ease;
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

.btn-w.secondary:hover { background: var(--gold-soft); }

.btn-group {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin: 10px 0;
}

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

.dict-tbl tbody tr:nth-child(even) { background: var(--parch); }

@media (max-width: 760px) {
  .dict-tbl,
  .dict-tbl thead,
  .dict-tbl tbody,
  .dict-tbl th,
  .dict-tbl td,
  .dict-tbl tr { display: block; }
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
  .dict-tbl td:last-child { border-bottom: none; }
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

.apa-list {
  list-style: none;
  padding-left: 0;
}

.apa-list li {
  margin-bottom: 14px;
  padding-left: 2.2em;
  text-indent: -2.2em;
  line-height: 1.65;
}

/* =====================================================================
   MOBILE BOTTOM QUICK-ACTION BAR
   ===================================================================== */
.mobile-dock { display: none; }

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
  .mobile-dock button:active { background: var(--gold-soft); }
  .mobile-dock .dock-ico { font-size: 1.15rem; line-height: 1; }
  .foot { padding-bottom: calc(78px + var(--safe-bottom)); }
}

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

.foot a:hover { text-decoration: underline; }
"

JS <- "
// 1. Custom Voice Audio Player (www/<salita>.m4a -> www/<salita>.mp3 -> Browser TTS Fallback)
var currentAudio = null;

function bigkasFallback(t) {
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
  if (filVoice) u.voice = filVoice;
  window.speechSynthesis.speak(u);
}

function bigkas(t) {
  if (currentAudio) {
    currentAudio.pause();
    currentAudio.currentTime = 0;
  }
  if ('speechSynthesis' in window) {
    window.speechSynthesis.cancel();
  }

  var base = t.toLowerCase().replace(/[^a-z0-9]+/g, '_');
  var audioM4a = new Audio(base + '.m4a');
  currentAudio = audioM4a;

  audioM4a.onerror = function() {
    var audioMp3 = new Audio(base + '.mp3');
    currentAudio = audioMp3;
    audioMp3.onerror = function() {
      bigkasFallback(t);
    };
    audioMp3.play().catch(function() {
      bigkasFallback(t);
    });
  };

  audioM4a.play().catch(function() {
    audioM4a.onerror();
  });
}

if ('speechSynthesis' in window) {
  window.speechSynthesis.onvoiceschanged = function() {
    window.speechSynthesis.getVoices();
  };
}

// 2. Font Scale & Dark Mode Persistence
function fs(d) {
  var s = parseFloat(getComputedStyle(document.documentElement).getPropertyValue('--fs')) || 16;
  var next = Math.min(22, Math.max(13, s + d));
  document.documentElement.style.setProperty('--fs', next + 'px');
  try { localStorage.setItem('dmm_fs', next); } catch (e) {}
}

function toggleDark(isDark) {
  document.body.classList.toggle('dark', isDark);
  var cb = document.getElementById('dark-toggle');
  if (cb) cb.checked = isDark;
  try { localStorage.setItem('dmm_dark', isDark ? '1' : '0'); } catch (e) {}
}

// 3. Keyboard Shortcuts ('/' to search, 'Escape' to blur)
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

// 4. Shiny Custom Message Handlers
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

document.addEventListener('DOMContentLoaded', function() {
  try {
    var savedFs = localStorage.getItem('dmm_fs');
    if (savedFs) document.documentElement.style.setProperty('--fs', savedFs + 'px');
    var savedDark = localStorage.getItem('dmm_dark') === '1';
    if (savedDark) toggleDark(true);
  } catch (e) {}
});
"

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
        brand_logo(124)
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
  
  # 2. MAIN INTERACTIVE SHELL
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
            brand_logo(38),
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
  entered   <- reactiveVal(FALSE)
  page      <- reactiveVal("dict")
  cur       <- reactiveVal(NULL)
  flt       <- reactiveVal(NULL)
  letter    <- reactiveVal(substr(ALL_WORDS[1], 1, 1))
  results   <- reactiveVal(character())
  recent    <- reactiveVal(character())
  favs      <- reactiveVal(character())
  slide_idx <- reactiveVal(1L)
  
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
  
  observeEvent(input$slide_move, {
    n <- length(APENDIKS_SLIDES)
    val <- input$slide_move
    if (val == "prev") {
      slide_idx(if (slide_idx() <= 1L) n else slide_idx() - 1L)
    } else if (val == "next") {
      slide_idx(if (slide_idx() >= n) 1L else slide_idx() + 1L)
    } else {
      idx <- suppressWarnings(as.integer(val))
      if (!is.na(idx) && idx >= 1L && idx <= n) slide_idx(idx)
    }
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
        class = "card essay-body",
        div(class = "sec-tag", "Unang Bahagi"),
        h2("Introduksyon: Ang Wika Bilang Buhay na Talaan ng Lipunan"),
        p("Ang wika ay hindi isang nakapirming sistema ng mga tuntunin kundi isang buhay, dinamiko, at patuloy na humihingang salamin ng karanasan ng tao. Ayon kay Almario (2014), ang wikang pambansa ay lumalago sa pamamagitan ng walang humpay na pag-aangkop ng mga tagapagsalita nito sa mga pagbabagong panlipunan, pang-ekonomiya, at panteknolohiya. Sa bawat henerasyong lumilipas, may mga salitang naglalaho, may mga lumang salitang nagkakaroon ng panibagong bihis, at may mga bagong likhang kataga—o mga neologismo—na sumisibol upang bigyang-pangalan ang mga bagong karanasan, damdamin, at ugnayan ng mga mamamayan."),
        p("Sa kasalukuyang panahon ng mabilisang komunikasyong digital, lalong bumilis ang proseso ng pagbubuo at pagpapalaganap ng mga bagong salita. Ang social media platforms gaya ng TikTok, Facebook, X (dating Twitter), at ang mga pangkatang chat (group chats) ay nagsisilbing makabagong lunduyan ng malikhaing paglalaro sa wika. Mula sa mga pinaikling parirala, binaligtad na pantig o tadbaliks, isinafilipinong hiram na salita mula sa Ingles at Espanyol, hanggang sa mga ekspresyong nagmula sa Swardspeak at mga rehiyonal na wika, naipamamalas ng mga Pilipino—lalo na ng kabataan at mga mag-aaral—ang pambihirang talas sa paglikha ng mga katagang mabilis na nakaaantig at nauunawaan ng nakararami (Alba, 2006; Santos, 2007)."),
        p("Gayunpaman, madalas na itinuturing ng mga konserbatibong pananaw na 'balbal', 'mababaw', o 'pansamantala' lamang ang mga salitang ito kaya't hindi nabibigyan ng sapat na pansin sa mga pormal na sanggunian. Dito pumapasok ang kritikal na kahalagahan ng leksikograpiya o ang sistematikong pagtatala at pagsusuri ng mga salita sa isang diksiyonaryo. Gaya ng binigyang-diin nina Zorc at San Miguel (1991) sa kanilang pagtatala ng mga salitang balbal at kolokyal sa Filipino, ang pagdodokumento ng mga di-pormal na bokabularyo ay hindi pagpapababa sa antas ng wika; bagkus, ito ay pagkilala sa aktwal na kasaysayan, talino, at sikolohiya ng mga Pilipinong gumagamit nito sa pang-araw-araw na buhay."),
        p("Ang bawat neologismo ay may nakakabit na kuwentong kultural. Halimbawa, ang pag-usbong ng salitang 'mamser' sa sektor ng serbisyo ay nagpapakita ng paghahanap ng mga manggagawang Pilipino ng isang magalang ngunit neutral sa kasariang pantawag, samantalang ang paglaganap ng 'keri', 'baks', at 'charing' ay patunay sa malalim na ambag ng komunidad ng LGBTQ+ sa pambansang kamalayan (Alba, 2006; Murphy, 2017). Kung hindi maitatala ang mga salitang ito, kasama ang kanilang pinagmulan, bahagi ng pananalita, at konteksto ng paggamit, nanganganib na mawala ang mahalagang bahagi ng ating kontemporaryong kasaysayang panlipunan."),
        p("Bilang tugon sa pangangailangang ito, binuo ang 'DMM (Diksiyonaryo ng Mama Mo): Diksiyonaryo ng mga Bagong Salita ng Pilipino' bilang isang digital lexicon na naglalayong itala, suriin, at ipaliwanag ang dalawampung (20) makabagong salita at ekspresyong gamit na gamit sa kasalukuyan. Higit pa sa simpleng pagbibigay ng kahulugan, sinusuri ng proyektong ito ang estrukturang pangwika at ang kabuluhang kultural ng bawat salita upang magsilbing kapaki-pakinabang na sanggunian para sa mga mag-aaral, guro, at mananaliksik ng wikang Filipino.")
      ),
      
      metodo = div(
        class = "card essay-body",
        div(class = "sec-tag", "Ikalawang Bahagi"),
        h2("Metodolohiya ng Pananaliksik"),
        p("Upang matiyak na tunay, napapanahon, at nakaugat sa aktwal na paggamit ng komunidad ang mga salitang isinama sa diksiyonaryong ito, gumamit ang pangkat ng kwalitatibo at deskriptibong pamamaraan ng pangangalap ng datos (crowdsourcing at digital archival observation) sa loob ng ikalawang semestre. Pinagsama ang direktang pagmamasid sa mga espasyong online at ang lingguwistikong pagsusuri batay sa mga pamantayan ng leksikograpiya (Almario, 2014; Zorc & San Miguel, 1991)."),
        tags$ul(
          tags$li(
            strong("1. Pangangalap ng Datos (Digital Observation at Crowdsourcing): "),
            "Kinalap ang mga paunang salita mula sa apat na pangunahing batis: (a) mga viral na bidyo at komento sa TikTok; (b) mga paskil at talakayan sa X (dating Twitter); (c) mga pangkatang chat (group chats) ng mga mag-aaral; at (d) mga freedom wall at pampublikong paskil sa Facebook."
          ),
          tags$li(
            strong("2. Pagpili at Lingguwistikong Pagsusuri: "),
            "Mula sa paunang talaan ng mga nakalap na kataga, pumili ang pangkat ng dalawampung (20) pinakamadalas gamitin at may pinakamayamang kontekstong panlipunan. Sinuri ang bawat salita ayon sa bahagi ng pananalita, paraan ng pagkakabuo (gaya ng tadbaliks, akronim, paglalapi, at panghihiram), etimolohiya, kahulugan sa Filipino at Ingles, kasingkahulugan, kasalungat, at aktwal na gamit sa pangungusap."
          ),
          tags$li(
            strong("3. Suring-Kultural at Pagbubuo ng Digital Lexicon: "),
            "Iniuugnay ang bawat salita sa kasalukuyang kalagayan ng lipunang Pilipino at isinaayos sa isang interaktibong web application gamit ang R at Shiny upang madaling mabasa, mapakinggan, at masaliksik sa kompyuter man o sa mobile phone."
          )
        )
      ),
      
      dict = tagList(
        div(
          class = "card essay-body",
          div(class = "sec-tag", "Ikatlong Bahagi"),
          h2("Ang Diksiyonaryo: Maikling Introduksyon"),
          p("Ang bahaging ito ang nagsisilbing puso ng 'DMM (Diksiyonaryo ng Mama Mo)', kung saan nakahanay nang paalpabeto ang dalawampung (20) neologismo at kontemporaryong ekspresyong nakalap mula sa TikTok, X, mga pangkatang chat, at Facebook Freedom Wall. Bawat entri sa diksiyonaryong ito ay nilapatan ng masusing pagsusuring pangwika at kultural—mula sa wastong pagpapantig, transkripsiyong ponetiko (IPA), at audio pronunciation hanggang sa etimolohiya, kahulugan sa Filipino at Ingles, suring-kultural, at halimbawang pangungusap."),
          p("Maaaring gamitin ang search bar sa itaas upang maghanap ng tiyak na salita o kahulugan, pindutin ang alpabetikong indeks sa ibaba, o salain ang mga entri ayon sa bahagi ng pananalita at kategorya upang higit na maunawaan ang dinamikong galaw ng wikang Filipino sa kasalukuyan.")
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
        class = "card essay-body",
        div(class = "sec-tag", "Ikaapat na Bahagi"),
        h2("Suring-Kultural: Wika, Humor, at Lipunang Pilipino sa Panahong Digital"),
        p("Ang mga salitang nakalap sa diksiyonaryong ito ay hindi lamang basta mga usong kataga sa internet; ang mga ito ay bintana sa kung paano nag-iisip, nakikibagay, at nakikipag-ugnayan ang mga Pilipino sa kasalukuyang lipunan. Kung susuriing mabuti ang dalawampung entri mula sa TikTok, X, mga pangkatang chat, at Facebook Freedom Wall, lumilitaw ang apat na pangunahing ugnayan sa pagitan ng wika at ng kontemporaryong kulturang Pilipino."),
        p("Una, makikita sa mga salitang ito ang malalim na pagpapahalaga ng mga Pilipino sa katatawanan bilang mekanismo ng pagharap sa suliranin at presyur ng buhay. Sa gitna ng hirap sa pag-aaral, pagod sa trabaho, o kabiguan sa pag-ibig, ginagamit ng kabataan ang mga ekspresyong gaya ng 'awit', 'nugagawen', 'dogshow', at 'petiks' upang gawing magaan ang mabibigat na sitwasyon. Sa halip na malugmok sa stress ng mga pagsusulit o nakakahiyang pagkakamali, ibinabaling ng mga mag-aaral ang tensiyon sa isang kolektibong biro—isang katangiang matagal nang kinikilala sa kulturang Pilipino bilang paraan ng pagpapanatili ng katatagan at pagkakaisa sa gitna ng krisis."),
        p("Ikalawa, pinatutunayan ng talasalitaang ito ang patuloy at malakas na impluwensiya ng komunidad ng LGBTQ+ at ng Swardspeak sa pambansang wika. Gaya ng tinalakay nina Alba (2006) at Murphy (2017), ang gay lingo sa Pilipinas ay hindi nananatiling nakakulong sa iisang sektor; bagkus, mabilis itong inaangkin ng masa dahil sa pagiging malikhain, mapaglaro, at inklusibo nito. Ang mga salitang 'keri', 'baks', 'charing', 'yarn', at 'atecco' ay nagpapakita kung paano pinapalambot ng mga Pilipino ang mga puna o paglalambing. Halimbawa, ang paggamit ng 'baks' ay nagbubura sa hangganan ng kasarian sa pagkakaibigan, samantalang ang 'mamser' ay nag-aalok ng magalang at neutral na pantawag sa sinumang kustomer o kausap sa araw-araw na transaksiyon."),
        p("Ikatlo, kapansin-pansin din ang pagpapatuloy ng mga klasikong estratehiya sa pagbubuo ng salita sa Filipino kasabay ng pagpasok ng mga rehiyonal at banyagang elemento. Ayon kina Zorc at San Miguel (1991) at Santos (2007), matagal nang bahagi ng pagkamalikhain ng mga Tagalog ang tadbaliks o pagbabaligtad ng pantig. Makikita ito sa patuloy na pamamayagpag ng 'lodi' (mula sa idol) at sa pagsibol ng 'omsim' (mula sa mismo). Kasabay nito, ang pagpasok ng rehiyonal na katagang 'ngani' mula sa wikang Bikolano patungo sa mainstream na TikTok ay nagpapakita na ang digital na espasyo ay nagbubukas ng pinto para sa higit na demokratikong pagpapalitan ng mga wika sa Pilipinas, hindi lamang nakasentro sa Maynila (Almario, 2014)."),
        p("Ikaapat, sumasalamin ang mga salitang 'budol', 'paldo', 'OA', 'maasim', at 'mema' sa kultura ng social media, pagkonsumo, at panlipunang pamantayan. Ang pagbabago ng kahulugan ng 'budol'—mula sa isang krimen ng panloloko patungo sa isang katanggap-tanggap na libangan ng pamimili online—ay nagpapakita kung paano binabago ng digital capitalism at e-commerce ang pagtingin ng mga mamamayan sa paggastos. Samantala, ang 'OA', 'maasim', at 'mema' ay nagsisilbing mabilisang panukat ng lipunan sa kung ano ang katanggap-tanggap na kilos, estilo, at opinyon sa internet, kung saan ang bawat galaw ay bukas sa agarang puna ng madla."),
        p("Sa kabuuan, ipinapakita ng dalawampung salitang ito na ang wikang Filipino ay isang buhay na daluyan ng pagkakakilanlan. Habang nagbabago ang teknolohiya at ang mga platapormang ginagamit ng kabataan, patuloy ring umaangkop ang wika upang bigyang-tinig ang kanilang tuwa, pagod, pagkakaibigan, at pananaw sa mundo.")
      ),
      
      konklusyon = div(
        class = "card essay-body",
        div(class = "sec-tag", "Ikalimang Bahagi"),
        h2("Konklusyon"),
        p("Mula sa isinagawang pangangalap at pagsusuri sa dalawampung (20) makabagong salita sa 'DMM (Diksiyonaryo ng Mama Mo)', napatunayan na ang mga neologismo at salitang balbal ay hindi simpleng palamuti o pansamantalang ingay lamang sa social media. Ang bawat kataga—mula sa mga tadbaliks na 'omsim' at 'lodi', mga hiram at inangkop na salitang 'keri', 'gets', 'dogshow', at 'forda', mga rehiyonal na katagang gaya ng 'ngani', hanggang sa mga ekspresyong nakaugat sa karanasan ng kabataan at manggagawa tulad ng 'mamser', 'petiks', 'budol', at 'paldo'—ay may malinaw na lohikang pangwika at malalim na pinag-uugatang kultural."),
        p("Higit sa lahat, ipinapakita ng proyektong ito ang kahalagahan ng aktibong pagtatala at pagdodokumento ng mga kontemporaryong bokabularyo sa pamamagitan ng makabagong teknolohiya gaya ng R Shiny. Sa pamamagitan ng sistematikong leksikograpiya, napangangalagaan natin ang buhay na kasaysayan ng wikang Filipino at nabibigyan ng boses ang malikhaing paraan ng pakikipag-ugnayan ng kasalukuyang henerasyon.")
      ),
      
      apendiks = {
        idx <- slide_idx()
        total <- length(APENDIKS_SLIDES)
        sl <- APENDIKS_SLIDES[[idx]]
        n_files <- length(sl$files)
        grid_cls <- paste0("collage-grid cols-", n_files)
        
        find_apendiks_img <- function(fname) {
          base <- sub("\\.[^.]+$", "", fname)
          cands <- unique(c(fname, paste0(base, c(".png", ".jpg", ".jpeg", ".webp"))))
          for (cand in cands) {
            if (file.exists(file.path("www", cand))) return(cand)
          }
          NULL
        }
        
        div(
          class = "card",
          div(class = "sec-tag", "Ikaanim na Bahagi"),
          h2("Apendiks: Patunay ng Pangangalap ng Datos (Crowdsourcing)"),
          p("Narito ang interaktibong collage carousel ng labing-apat (14) na screenshot mula sa TikTok, X, mga pangkatang chat (GCs), at mga freedom wall at paskil sa Facebook bilang patunay ng pangangalap ng datos:"),
          div(
            class = "carousel-shell",
            div(
              class = "carousel-stage",
              span(class = "carousel-badge", paste0("Slide ", idx, " ng ", total, " • ", sl$title)),
              div(
                class = grid_cls,
                lapply(seq_along(sl$files), function(k) {
                  fname <- sl$files[k]
                  found <- find_apendiks_img(fname)
                  if (!is.null(found)) {
                    div(
                      class = "collage-item",
                      tags$a(
                        href = found,
                        target = "_blank",
                        rel = "noopener",
                        title = "Pindutin upang buksan nang buo sa bagong tab",
                        tags$img(src = found, alt = paste0(sl$title, " - Larawan ", k), loading = "lazy")
                      ),
                      div(class = "collage-item-cap", paste0("Screenshot #", k, " (Pindutin upang palakihin)"))
                    )
                  } else {
                    div(
                      class = "collage-item missing",
                      span(style = "font-size: 1.6rem;", "📸"),
                      strong(paste0("Screenshot #", k)),
                      tags$small(
                        style = "font-family: var(--font-mono);",
                        paste0("www/", fname)
                      )
                    )
                  }
                })
              )
            ),
            div(
              style = "margin-top: 12px; text-align: center;",
              strong(sl$title),
              p(style = "margin: 4px 0 0; font-size: 0.92rem; color: var(--ink-muted);", sl$caption)
            ),
            div(
              class = "carousel-controls",
              tags$button(
                type = "button",
                class = "btn-w secondary",
                `aria-label` = "Nakaraang kategorya",
                onclick = go("slide_move", "prev"),
                "← Nakaraan"
              ),
              div(
                class = "carousel-dots",
                lapply(seq_len(total), function(i) {
                  tags$button(
                    type = "button",
                    class = if (i == idx) "carousel-dot active" else "carousel-dot",
                    `aria-label` = paste("Pumunta sa slide", i),
                    onclick = go("slide_move", as.character(i)),
                    as.character(i)
                  )
                })
              ),
              tags$button(
                type = "button",
                class = "btn-w",
                `aria-label` = "Susunod na kategorya",
                onclick = go("slide_move", "next"),
                "Susunod →"
              )
            )
          )
        )
      },
      
      sanggunian = div(
        class = "card",
        div(class = "sec-tag", "Ikapitong Bahagi"),
        h2("Sanggunian (APA 7th Edition)"),
        tags$ul(
          class = "apa-list",
          tags$li("Alba, R. A. (2006, Hunyo 5). ", em("The Filipino gayspeak (Filipino gay lingo)"), ". National Commission for Culture and the Arts (NCCA). https://ncca.gov.ph/about-culture-and-arts/in-focus/the-filipino-gayspeak-filipino-gay-lingo/"),
          tags$li("Almario, V. S. (2014). ", em("Madalas itanong hinggil sa wikang pambansa"), ". Komisyon sa Wikang Filipino."),
          tags$li("Murphy, R. (2017). ", em("Swardspeak: A sociolinguistic study of Philippine gay lingo"), " [Master's thesis, University of the Philippines Diliman]."),
          tags$li("Santos, L. K. (2007). ", em("Balarila ng wikang pambansa"), " (Ika-4 na ed.). Komisyon sa Wikang Filipino."),
          tags$li("Zorc, R. D., & San Miguel, R. (1991). ", em("Tagalog slang dictionary"), ". De La Salle University Press.")
        ),
        hr(),
        h3("Paghahayag ng Paggamit ng AI (AI Disclosure)"),
        p("Alinsunod sa Etika at Integridad ng Pananaliksik, ipinapahayag ng mga may-akda na ang Artificial Intelligence (AI) ay ginamit lamang bilang pantulong sa pagpapakinis ng wika, gramatika, at pag-oorganisa ng mga impormasyon, habang ang aktwal na pangangalap ng mga salita sa TikTok, X, mga pangkatang chat, at Facebook Freedom Wall, pati na ang pagsusuring pangwika at kultural, ay isinagawa ng mga mag-aaral.")
      )
    )
  })
}

shinyApp(ui, server)