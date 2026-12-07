# =====================================================================
# DIKSIYONARYO NG MGA BAGONG SALITA  -  R + Shiny (Interactive Diksiyonaryo Edition)
# Batay sa Panuto ng WIKA 1: Pagbuo ng Diksiyonaryo (Option A: Digital Lexicon)
# =====================================================================

library(shiny)

# =====================================================================
# [BAHAGI 1] PANGALAN NG WEBSITE, LOGO, AT MGA MAY-AKDA
# =====================================================================
SITE_NAME   <- "DMM (Diksiyonaryo ng Mama Mo)"
SITE_SHORT  <- "DMM"
SITE_TAG    <- "Diksiyonaryo ng mga Bagong Salita ng Pilipino"
LOGO_IMG    <- NULL
AUTHOR      <- "Cale, Aaron Cohen | Sta. Romana, Maria Mikaella | Aggabao, May Richie • WIKA 1 - B1"
YEAR        <- format(Sys.Date(), "%Y")

brand_logo <- function(size = 110) {
  if (!is.null(LOGO_IMG)) {
    return(tags$img(src = LOGO_IMG, alt = SITE_NAME, style = sprintf("height:%dpx;", size)))
  }
  HTML(sprintf('
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 140 140" width="%1$d" height="%1$d" role="img" aria-label="Sagisag ng DMM: Babaeng may hawak na aklat" style="display:inline-block; vertical-align:middle;">
      <defs>
        <radialGradient id="dmmHalo" cx="50%%" cy="45%%" r="50%%">
          <stop offset="0%%" stop-color="#f3c677" stop-opacity="0.38"/>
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
      <circle cx="70" cy="70" r="65" fill="url(#dmmHalo)" stroke="#c8903a" stroke-width="2.5"/>
      <circle cx="70" cy="70" r="60" fill="none" stroke="#e8be72" stroke-width="0.9" stroke-dasharray="3 3"/>
      <circle cx="70" cy="24" r="13" fill="#1e110a"/>
      <path d="M58 21 Q70 15 82 21" fill="none" stroke="#e8be72" stroke-width="2" stroke-linecap="round"/>
      <circle cx="83" cy="21" r="2" fill="#e8be72"/>
      <path d="M47 46 C45 64 51 76 70 76 C89 76 95 64 93 46 Z" fill="#1e110a"/>
      <path d="M48 68 C33 58 25 68 33 84 L45 86 Z" fill="url(#dmmTerno)" stroke="#c8903a" stroke-width="1.2"/>
      <path d="M92 68 C107 58 115 68 107 84 L95 86 Z" fill="url(#dmmTerno)" stroke="#c8903a" stroke-width="1.2"/>
      <path d="M44 74 C44 66 56 63 70 63 C84 63 96 66 96 74 L101 116 C82 122 58 122 39 116 Z" fill="url(#dmmTerno)" stroke="#c8903a" stroke-width="1.2"/>
      <path d="M53 66 Q70 80 87 66" fill="none" stroke="#e8be72" stroke-width="1.8"/>
      <rect x="64" y="54" width="12" height="13" rx="5" fill="#c9885b"/>
      <path d="M53 41 C53 27 87 27 87 41 C87 54 80 61 70 61 C60 61 53 54 53 41 Z" fill="url(#dmmSkin)"/>
      <path d="M52 43 C52 25 70 23 70 23 C63 31 57 38 53 46 Z" fill="#1e110a"/>
      <path d="M88 43 C88 25 70 23 70 23 C77 31 83 38 87 46 Z" fill="#1e110a"/>
      <circle cx="52" cy="48" r="2.2" fill="#e8be72"/>
      <circle cx="88" cy="48" r="2.2" fill="#e8be72"/>
      <path d="M59 38 Q63 36 66 38" fill="none" stroke="#1e110a" stroke-width="1.4" stroke-linecap="round"/>
      <path d="M74 38 Q77 36 81 38" fill="none" stroke="#1e110a" stroke-width="1.4" stroke-linecap="round"/>
      <circle cx="63" cy="41.5" r="1.7" fill="#1e110a"/>
      <circle cx="77" cy="41.5" r="1.7" fill="#1e110a"/>
      <path d="M70 42 L69 47 L71 47" fill="none" stroke="#a66841" stroke-width="1.2" stroke-linecap="round"/>
      <path d="M65 51.5 Q70 55 75 51.5" fill="none" stroke="#8b2635" stroke-width="1.6" stroke-linecap="round"/>
      <path d="M35 84 L70 91 L105 84 L103 113 L70 120 L37 113 Z" fill="#5c3118" stroke="#c8903a" stroke-width="1.4"/>
      <path d="M38 82 L70 89 L70 116 L39 109 Z" fill="#fffaf0" stroke="#c8903a" stroke-width="1"/>
      <path d="M102 82 L70 89 L70 116 L101 109 Z" fill="#f5ead4" stroke="#c8903a" stroke-width="1"/>
      <line x1="70" y1="89" x2="70" y2="117" stroke="#9a5b13" stroke-width="1.5"/>
      <line x1="44" y1="90" x2="64" y2="94" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="44" y1="96" x2="64" y2="100" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="44" y1="102" x2="61" y2="105" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="76" y1="94" x2="96" y2="90" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="76" y1="100" x2="96" y2="96" stroke="#cbb48e" stroke-width="1.2"/>
      <line x1="79" y1="105" x2="96" y2="102" stroke="#cbb48e" stroke-width="1.2"/>
      <ellipse cx="38" cy="98" rx="4.5" ry="6" fill="url(#dmmSkin)" stroke="#9a5b13" stroke-width="0.9"/>
      <ellipse cx="102" cy="98" rx="4.5" ry="6" fill="url(#dmmSkin)" stroke="#9a5b13" stroke-width="0.9"/>
    </svg>
  ', size))
}

# Interactive Mouse & Touch-Tracking Mama Avatar sa Itaas ng Diksiyonaryo
mama_interactive_header <- function(left_word, right_word = NULL) {
  sub_msg <- if (!is.null(right_word)) {
    sprintf("Sinusuri ni Mama ang \"%s\" at \"%s\".", left_word, right_word)
  } else {
    sprintf("Sinusuri ni Mama ang \"%s\".", left_word)
  }
  
  div(
    class = "mama-keeper-wrap",
    div(
      id = "mama-avatar-stage",
      class = "mama-avatar-stage",
      role = "img",
      `aria-label` = "Ilustrasyon ng nanay na sumusunod ang mga mata sa galaw ng mouse o daliri",
      onclick = "pokeMama()",
      HTML('
        <svg id="mama-svg" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 220 138" width="204" height="128" style="display:block; overflow:visible;">
          <defs>
            <radialGradient id="mamaGlow" cx="50%" cy="55%" r="50%">
              <stop offset="0%" stop-color="#dfa348" stop-opacity="0.34"/>
              <stop offset="100%" stop-color="#dfa348" stop-opacity="0"/>
            </radialGradient>
            <linearGradient id="mamaSkin" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stop-color="#eab489"/>
              <stop offset="100%" stop-color="#cf8d5e"/>
            </linearGradient>
            <linearGradient id="mamaBlouse" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stop-color="#8b2635"/>
              <stop offset="100%" stop-color="#571520"/>
            </linearGradient>
          </defs>

          <!-- Warm Halo -->
          <ellipse cx="110" cy="72" rx="88" ry="60" fill="url(#mamaGlow)"/>

          <!-- Shoulders & Filipiniana Sleeves -->
          <path d="M58 118 C40 104 34 118 46 134 L68 134 Z" fill="url(#mamaBlouse)" stroke="#c28734" stroke-width="1.3"/>
          <path d="M162 118 C180 104 186 118 174 134 L152 134 Z" fill="url(#mamaBlouse)" stroke="#c28734" stroke-width="1.3"/>
          <path d="M62 134 C66 112 84 106 110 106 C136 106 154 112 158 134 Z" fill="url(#mamaBlouse)" stroke="#c28734" stroke-width="1.3"/>
          <path d="M84 108 Q110 124 136 108" fill="none" stroke="#e8be72" stroke-width="2"/>

          <!-- Neck -->
          <rect x="101" y="91" width="18" height="19" rx="7" fill="#c78355"/>

          <!-- Head Group (Subtle Tilt Toward Mouse/Touch) -->
          <g id="mama-head-group">
            <!-- Hair Bun (Pusod) & Gold Payneta -->
            <circle cx="110" cy="24" r="19" fill="#1d1009"/>
            <path d="M92 19 Q110 11 128 19" fill="none" stroke="#e8be72" stroke-width="2.5" stroke-linecap="round"/>
            <circle cx="130" cy="19" r="2.8" fill="#e8be72"/>

            <!-- Back Hair -->
            <path d="M72 60 C70 88 80 102 110 102 C140 102 150 88 148 60 Z" fill="#1d1009"/>

            <!-- Ears & Pearl/Gold Earrings -->
            <ellipse cx="77" cy="67" rx="4.5" ry="7.5" fill="#cf8d5e"/>
            <ellipse cx="143" cy="67" rx="4.5" ry="7.5" fill="#cf8d5e"/>
            <circle cx="77" cy="76" r="3.2" fill="#f7e7c4" stroke="#c28734" stroke-width="1.1"/>
            <circle cx="143" cy="76" r="3.2" fill="#f7e7c4" stroke="#c28734" stroke-width="1.1"/>

            <!-- Face Contour -->
            <path d="M80 56 C80 32 140 32 140 56 C140 82 128 96 110 96 C92 96 80 82 80 56 Z" fill="url(#mamaSkin)"/>

            <!-- Hair Framing Face -->
            <path d="M78 61 C78 30 110 27 110 27 C98 40 87 51 80 65 Z" fill="#1d1009"/>
            <path d="M142 61 C142 30 110 27 110 27 C122 40 133 51 140 65 Z" fill="#1d1009"/>

            <!-- Rosy Cheeks -->
            <ellipse cx="90" cy="74" rx="6.5" ry="3.8" fill="#d96b6b" opacity="0.28"/>
            <ellipse cx="130" cy="74" rx="6.5" ry="3.8" fill="#d96b6b" opacity="0.28"/>

            <!-- Expressive Eyebrows (Animated on Hover / Touch) -->
            <g id="mama-brows">
              <path id="mama-brow-l" d="M89 53 Q97 49 104 53" fill="none" stroke="#1d1009" stroke-width="2.2" stroke-linecap="round"/>
              <path id="mama-brow-r" d="M116 53 Q123 49 131 53" fill="none" stroke="#1d1009" stroke-width="2.2" stroke-linecap="round"/>
            </g>

            <!-- Eyes (Sclera + Pointer-Tracking Pupils + Catchlight) -->
            <g id="mama-eyes">
              <!-- Left Eye -->
              <ellipse cx="97" cy="62" rx="7.2" ry="5.2" fill="#fffdf8" stroke="#5c3820" stroke-width="1"/>
              <g id="mama-pupil-l">
                <circle cx="97" cy="62" r="3.2" fill="#1d1009"/>
                <circle cx="98.1" cy="60.9" r="1.1" fill="#ffffff"/>
              </g>
              <!-- Right Eye -->
              <ellipse cx="123" cy="62" rx="7.2" ry="5.2" fill="#fffdf8" stroke="#5c3820" stroke-width="1"/>
              <g id="mama-pupil-r">
                <circle cx="123" cy="62" r="3.2" fill="#1d1009"/>
                <circle cx="124.1" cy="60.9" r="1.1" fill="#ffffff"/>
              </g>
            </g>

            <!-- Gold Reading Glasses -->
            <g stroke="#c28734" stroke-width="1.5" fill="rgba(255,250,240,0.12)">
              <circle cx="97" cy="62" r="10.2"/>
              <circle cx="123" cy="62" r="10.2"/>
              <path d="M107.2 62 Q110 60 112.8 62" fill="none"/>
              <line x1="80" y1="60" x2="86.8" y2="62"/>
              <line x1="133.2" y1="62" x2="140" y2="60"/>
            </g>

            <!-- Nose -->
            <path d="M110 63 L108.5 72 L111.8 72" fill="none" stroke="#a66841" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/>

            <!-- Expressive Mouth (Warm Smile -> Delighted Smile) -->
            <path id="mama-mouth" d="M101 80 Q110 86.5 119 80" fill="none" stroke="#8b2635" stroke-width="2.3" stroke-linecap="round"/>
          </g>

          <!-- Hands Resting on Top Edge of the Open Diksiyonaryo -->
          <ellipse cx="76" cy="132" rx="8" ry="5.5" fill="url(#mamaSkin)" stroke="#9a5b13" stroke-width="1"/>
          <ellipse cx="144" cy="132" rx="8" ry="5.5" fill="url(#mamaSkin)" stroke="#9a5b13" stroke-width="1"/>
        </svg>
      ')
    ),
    div(
      class = "mama-keeper-caption",
      span(class = "mama-badge", "MAMA MO"),
      span(id = "mama-status-text", class = "mama-subtext", sub_msg)
    )
  )
}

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
  W("ngani", "nga·ni", "/ˈŋaniʔ/", "Kataga (Particle)", "Ekspresyon",
    c("Katagang pangdiin o pampalakas sa katotohanan ng isang pahayag; katumbas ng 'talaga' o 'nga'."),
    c("An emphatic particle meaning 'indeed', 'really', or 'exactly'."),
    "Conrad: \"Okay lang ba si JB?\" Egoy: \"Umiiyak ngani yung tao.\"",
    c("nga", "kaya nga", "talaga"), c("hindi", "di nga"),
    "Nagmula sa katagang Bikolano at sinaunang anyo sa Pilipinas na 'ngani' (nani), na may kahulugang 'talaga' o 'nga', at lumaganap sa TikTok at usapang online.",
    "Sinasalamin nito ang pagpasok ng mga rehiyonal na kataga sa pambansang diskurso ng kabataan, kung saan nagiging paraan ito ng pagdiin ng punto at pagpapakita ng pagkakakilanlang lokal sa digital na espasyo."),
  
  W("omsim", "om·sim", "/ˈomsim/", "Pandamdam (Interjection)", "Ekspresyon",
    c("Pahayag ng lubos na pagsang-ayon; katumbas ng 'eksakto' o 'tama'."),
    c("Exactly; that's right."),
    "AC: \"Pagod ka na ba, Mei?\" Mei: \"Omsim!\"",
    c("tama", "eksakto", "tumpak"), c("mali", "hindi"),
    "Binaligtad na pantig (tadbaliks) ng salitang 'mismo' (mis-mo -> om-sim) na unang hiniram mula sa wikang Espanyol.",
    "Nagpapakita ito ng patuloy na sigla ng tradisyonal na pagbabaligtad ng pantig sa urban na kabataan at magbabarkada bilang pabiro ngunit matibay na pagpapatunay sa sinabi ng kausap."),
  
  W("keri", "ke·ri", "/ˈkɛɾi/", "Pandiwa / Pang-uri", "Kultura",
    c("Kakayahang harapin, gawin, o pagtagumpayan ang isang gawain o pagsubok; pagpayag na katumbas ng 'kaya' o 'sige'."),
    c("Can handle it; manageable or doable."),
    "Hindi na lang ako magpupuyat nang sobra, keri naman ata ang pagsusulit basta may stock knowledge.",
    c("kaya", "sige", "game"), c("di kaya", "suko"),
    "Isinafilipinong baybay (nativized spelling) ng salitang Ingles na 'carry' (dalhin o kayanin) na umusbong mula sa Swardspeak.",
    "Kumakatawan sa katatagan at positibong disposisyon ('kakayanin') ng mga manggagawa, komunidad ng LGBTQ+, at mga mag-aaral sa gitna ng mabibigat na gawain at hamon."),
  
  W("OA", "O·A", "/ˈoʊ ˈeɪ/", "Pang-uri (Adjective)", "Social Media",
    c("Labis-labis na pagkilos, reaksiyon, o pagpapakita ng damdamin na lampas sa hinihingi ng sitwasyon."),
    c("Over the top; exaggerated; melodramatic."),
    "Ang OA naman ni Jann, sabi niya bagsak daw siya sa exam pero biglang topnotcher pala siya!",
    c("sobra", "exaggerated", "ma-drama"), c("sapat", "tama lang", "kalmado"),
    "Akronim mula sa pariralang Ingles na 'Over Acting' na naging bahagi na ng pang-araw-araw na bokabularyong Filipino.",
    "Ginagamit bilang panlipunang puna o pabirong pagtutol sa labis na reaksiyon ng kapwa, lalo na sa mga talakayan sa social media at pangkatang chat."),
  
  W("dogshow", "dog·show", "/ˈdɔɡʃoʊ/", "Pangngalan / Pang-uri", "Social Media",
    c("Magulo, katawa-tawa, o nakakahiyang pangyayari; pagbibiro o pang-aasar nang sabay-sabay sa isang tao o sitwasyon."),
    c("A chaotic, absurd, or embarrassing situation; playful collective roasting."),
    "Parang naging dogshow na lang yung reporting namin kanina dahil walang gumana sa slides.",
    c("kaguluhan", "gulo", "sirkus"), c("maayos", "organisado"),
    "Mula sa tambalang salitang Ingles na 'dog show' na isinulat nang magkadikit; sumikat noong 2021 sa pamamagitan ng content creator na si Sassa Gurl sa TikTok.",
    "Ipinapakita nito kung paano ginagawang katatawanan ng mga millennial at Gen Z ang mga nakakahiyang karanasan upang maibsan ang tensiyon at kahihiyan."),
  
  W("yarn", "yarn", "/jaɾn/", "Panghalip (Pronoun)", "Social Media",
    c("Pabirong anyo ng panghalip na 'iyan' o 'yan' na may himig ng pang-aasar, pagkamangha, o sarkasmo."),
    c("A playful, sarcastic variation of 'yan' (that)."),
    "Jusko, ang ingay ng roommate ko kagabi sa banyo—singer yarn?",
    c("yan", "iyan", "ganyan"), c("ito", "yun"),
    "Baryasyon ng pinaikling pantukoy na 'yan' (mula sa 'iyan') kung saan pinahaba at ikinulot ang tunog ng titik 'r'.",
    "Nagpapamalas ng malikhaing paglalaro sa ponolohiya ng Swardspeak at kultura ng internet upang magdagdag ng sarkasmo o humor sa simpleng tanong o puna."),
  
  W("maasim", "ma·a·sim", "/maˈʔasim/", "Pang-uri (Adjective)", "Kultura",
    c("Naglalarawan sa tao, kilos, o estilo na hindi kaaya-aya, baduy, o nakakahiya sa paningin ng iba."),
    c("Describes someone or something perceived as tacky, unkempt, or cringey."),
    "Hindi ko bet yung lalaking iyon sa video, mukha siyang maasim dahil sa pinaggagagawa niya!",
    c("cringe", "baduy", "corny"), c("sosyal", "fresh", "maayos"),
    "Mula sa salitang-ugat na 'asim' (panlasa o amoy ng panis o pawis) na nagkaroon ng metaporikal na kahulugan sa social media.",
    "Sumasalamin sa hayagang pamantayan at mapanghusgang biro ng kabataan online pagdating sa hitsura, tindig, at asal ng isang tao."),
  
  W("awit", "a·wit", "/ˈawɪt/", "Pandamdam (Interjection)", "Ekspresyon",
    c("Bulalas ng pagkadismaya, panghihinayang, o pabirong pakikiramay sa kamalasan ng sarili o ng iba."),
    c("Ouch; what a pity (expressing disappointment or sympathy at someone's bad luck)."),
    "Awit, nakalimutan ko yung formula sa Neville's method habang nagsasagot ng exam!",
    c("aray", "sayang", "kawawa"), c("buti nga", "congrats"),
    "Pinagsamang bulalas na 'aw' at salitang 'sakit' ('aw, sakit' -> 'awit') na lumaganap mula sa gaming community patungo sa social media.",
    "Nagpapakita ng mekanismo ng kabataang Pilipino na gawing magaan at katatawanan ang pagharap sa kabiguan, pagkakamali, o stress sa pag-aaral."),
  
  W("nugagawen", "nu·ga·ga·wen", "/nuɡaɡaˈwɛn/", "Pandamdam (Interjection)", "Social Media",
    c("Pabirong tanong na nagpapahayag ng pagkalito, kawalan ng magagawa, o pagkabigla sa gitna ng isang sitwasyon."),
    c("A colloquial, humorous contraction of 'What are we going to do now?'"),
    "Nugagawen, miss ko na siya pero hindi pa rin siya nagre-reply :(",
    c("ano na ngayon?", "anong gagawin natin?"), c("kaya natin 'to", "ayos lang"),
    "Pinagsanib at pinaikling bigkas ng 'ano ang gagawin' na nilapatan ng hulaping '-en' sa halip na '-in'; lumaganap sa Facebook, X (Twitter), at TikTok noong 2021–2022.",
    "Nagsisilbing ekspresyon ng kolektibong pagkalito o kawalan ng kontrol ng kabataan sa mga problema sa pag-ibig, akademya, at araw-araw na buhay."),
  
  W("baks", "baks", "/baks/", "Pangngalan (Noun)", "Relasyon",
    c("Magiliw na pantawag sa malapit na kaibigan o kasama, anuman ang kasarian nito."),
    c("Friend; bestie (an affectionate term of address originating from queer slang)."),
    "Laban lang tayo, baks, hanggang sa matapos natin ang lahat ng requirements!",
    c("bes", "beh", "BFF", "kaibigan"), c("kaaway", "ibang tao"),
    "Pinaikling anyo ng salitang 'bakla' na nagmula sa komunidad ng LGBTQ+ at tuluyang naging pangkaraniwang tawagan sa masa.",
    "Nagpapatunay sa malakas na impluwensiya ng wikang LGBTQ+ sa pagpapalalim ng ugnayan at pagiging bukas ng pagkakaibigan sa lipunang Pilipino."),
  
  W("mamser", "mam·ser", "/ˈmamsɛɾ/", "Pangngalan (Noun)", "Kultura",
    c("Magalang at neutral sa kasariang pantawag sa kustomer, kausap, o sinumang binabati."),
    c("A gender-neutral honorific combining 'ma'am' and 'sir'."),
    "Bili na po kayo ng mainit na kape at pandesal, mga mamser!",
    c("ma'am/sir", "boss", "paps"), c("dayuhan"),
    "Pinagsamang titulong Ingles na 'Ma'am' at 'Sir' na umusbong sa sektor ng serbisyo at pagtitinda sa Pilipinas upang mabilisang batiin ang sinuman.",
    "Makabagong anyo ng tradisyonal na paggalang na 'po' at 'opo' na inklusibo sa kasarian at sumasalamin sa kultura ng magiliw na pakikitungo sa kapwa."),
  
  W("atecco", "a·tec·co", "/aˈtɛko/", "Pangngalan (Noun)", "Social Media",
    c("Malambing at pabirong panawag sa nakatatandang babae o kaibigang babae online."),
    c("A playful, stylized spelling of 'ate ko' (my big sister or female friend)."),
    "Ang ganda ni atecco, fresh na fresh siya palagi kahit sunod-sunod ang klase!",
    c("ate", "sis", "ate ko"), c("kuya", "bunso"),
    "Istiladong pagbaybay sa internet ng pariralang 'ate ko' gamit ang dobleng katinig ('atecco' o 'attecco') na pinasikat ng Gen Z sa TikTok.",
    "Ipinapakita nito ang pagpapanatili ng paggalang at paglalambing sa nakatatandang babae habang binibigyan ito ng makabago at mapaglarong bihis sa social media."),
  
  W("charing", "cha·ring", "/tʃaˈɾɪŋ/", "Pandamdam (Interjection)", "Ekspresyon",
    c("Katagang idinaragdag sa dulo ng pangungusap upang ipahiwatig na biro lamang ang sinabi."),
    c("An interjection meaning 'just kidding' or 'only joking'."),
    "Salamat sa libre ha, na-in love na ata ako sa'yo—charing!",
    c("charot", "chareng", "joke lang", "eme"), c("seryoso", "totoo"),
    "Isa sa mga klasikong salita sa Swardspeak o gay lingo na pinagmulan din ng mga baryasyong 'charot' at 'char'.",
    "Nagsisilbing pananggalang o pampagaan ng loob upang makapagpahayag ng matapang o nakakahiya na damdamin nang hindi napapahiya."),
  
  W("mema", "me·ma", "/ˈmɛma/", "Pang-uri / Pangngalan", "Social Media",
    c("Pagsasalita o pagkokomento ng kahit ano lamang upang makisali sa usapan kahit walang sapat na batayan."),
    c("Saying something trivial or baseless just for the sake of talking."),
    "Huwag mo nang pansinin yung comment niya, halatang mema lang siya para mapansin.",
    c("epal", "satsat", "pabida"), c("makabuluhan", "may saysay"),
    "Akronim na nabuo mula sa unang pantig ng pariralang 'May Masabi' (me-ma).",
    "Nagsisilbing kritikal na puna ng mga netizen laban sa mababaw na pakikisawsaw at pagkakalat ng walang-katuturang opinyon sa internet."),
  
  W("lodi", "lo·di", "/ˈlodi/", "Pangngalan / Pang-uri", "Kultura",
    c("Taong hinahangaan dahil sa pambihirang galing, talino, o husay sa isang larangan."),
    c("An idol; someone admired for exceptional skill, talent, or achievement."),
    "Lodi talaga kita pagdating sa pagbuo ng mga program at web app sa R Shiny!",
    c("idolo", "huwaran", "master"), c("basher", "kritiko"),
    "Binaligtad na mga pantig ng salitang Ingles na 'idol' (i-dol -> lo-di), isang estilo ng pagbubuo ng salitang balbal.",
    "Buhay na patunay na nagpapatuloy pa rin ang klasikong tadbaliks ng dekada '70 sa makabagong panahon bilang tanda ng paghanga sa kapwa."),
  
  W("petiks", "pe·tiks", "/ˈpɛtɪks/", "Pang-uri / Pandiwa", "Pag-aaral",
    c("Pagpapahinga, pagpapaliban ng trabaho, o pagiging maluwag sa gawain nang walang pagmamadali."),
    c("Taking it easy; slacking off or relaxing without pressure."),
    "Petiks muna tayo ngayong weekend dahil katatapos lang ng midterms!",
    c("chill", "relaks", "tamad"), c("abala", "subsob", "cramming"),
    "Salitang balbal na lumaganap sa mga mag-aaral at manggagawa na tumutukoy sa kawalan ng mabigat na gawain o pagpapahinga.",
    "Inilalarawan nito ang balanse sa pagitan ng matinding presyur sa akademya/trabaho at ang pangangailangan ng kabataan na magpahinga."),
  
  W("budol", "bu·dol", "/ˈbudol/", "Pangngalan / Pandiwa", "Pananalapi",
    c("Panghihikayat na bumili ng bagay na hindi naman kailangan; impulsibong paggastos dahil sa rekomendasyon o sale."),
    c("An impulse purchase driven by persuasion, online reviews, or sales."),
    "Napabili na naman ako ng mechanical keyboard—na-budol ako ng roommate ko!",
    c("loko", "lansi", "impulsibong bili"), c("tipid", "wais"),
    "Mula sa lumang terminong 'budol-budol' (panloloko) na nagkaroon ng mas magaan at pabirong kahulugan sa online shopping ('budol finds').",
    "Nagpapakita ng impluwensiya ng e-commerce at TikTok affiliates sa kultura ng pagkonsumo ng mga Pilipino bilang libangan."),
  
  W("forda", "for·da", "/ˈfɔɾda/", "Pang-ukol (Preposition)", "Social Media",
    c("Katagang ginagamit bago ang isang kilos o kalagayan upang bigyang-diin ang kasalukuyang ginagawa."),
    c("A colloquial contraction of 'for the', used to introduce an action or mood."),
    "Forda review na ang lahat dahil bukas na ang final exam sa WIKA 1!",
    c("para sa", "todo"), c("hindi"),
    "Pinaikling pagbigkas ng pariralang Ingles na 'for the' (hal. 'forda go', 'forda ferson') na sumikat sa TikTok noong 2022.",
    "Sinasalamin nito ang malikhaing paghahalo ng Tagalog at Ingles (Taglish) ng Gen Z upang gawing mas masigla at dramatiko ang pagkukuwento ng pang-araw-araw na buhay."),
  
  W("paldo", "pal·do", "/ˈpaldo/", "Pang-uri (Adjective)", "Pananalapi",
    c("Pagkakaroon ng malaking kita, suwerte, o maraming nakuhang biyaya at pera."),
    c("Making a huge profit; hitting the jackpot or earning a lot of money."),
    "Paldo ang benta ng grupo namin sa bazaar dahil naubos lahat ng paninda!",
    c("panalo", "kumita", "suwerte"), c("lugi", "talo", "bangkrap"),
    "Salitang balbal na lumaganap sa gaming, live selling, at kabataan na nangangahulugang punong-puno ng kita o panalo.",
    "Ipinapakita nito ang pagpapahalaga ng makabagong henerasyon sa diskarte, pagnenegosyo, at tagumpay sa pinansiyal na aspeto."),
  
  W("gets", "gets", "/ɡɛts/", "Pandiwa (Verb)", "Pag-aaral",
    c("Nauunawaan o nakukuha ang ibig sabihin ng sinasabi o itinuturo."),
    c("Understood; to 'get' or grasp what someone is saying."),
    "Hindi ko agad gets ang paliwanag ni Ma'am kanina, pero naintindihan ko na nang may halimbawa.",
    c("nakukuha", "naiintindihan", "kuha"), c("nalilito", "di maiintindihan"),
    "Hiram mula sa pandiwang Ingles na 'get' ('I get it') na inangkop sa pang-araw-araw na usapang Taglish.",
    "Nagpapakita ng episyente at mabilisang komunikasyon ng mga mag-aaral sa loob at labas ng silid-aralan gamit ang Taglish.")
)

names(WORDS) <- vapply(WORDS, function(w) tolower(w$salita), "")
ALL_WORDS <- sort(names(WORDS))
BAHAGI    <- sort(unique(unlist(lapply(WORDS, `[[`, "bahagi"))))
KATEGORYA <- sort(unique(unlist(lapply(WORDS, `[[`, "kategorya"))))

VIEWS <- new.env()
for (n in ALL_WORDS) assign(n, 0L, envir = VIEWS)

# Datos para sa Pinterest-Style Collage Carousel sa Apendiks (14 Screenshots sa 4 na Batis)
APENDIKS_SLIDES <- list(
  list(
    title = "Batis 1: TikTok Comments at Viral Videos",
    caption = "Dokumentasyon ng mga komento at bidyo sa TikTok na pinagkunan ng mga umuusbong na ekspresyon at kataga sa kasalukuyan.",
    files = c("apendiks_tiktok_1.png", "apendiks_tiktok_2.png")
  ),
  list(
    title = "Batis 2: Mga Paskil at Talakayan sa X",
    caption = "Mga halimbawa ng aktwal na paggamit ng mga makabagong salita sa mga pampublikong talakayan at paskil sa X (dating Twitter).",
    files = c("apendiks_x_1.png", "apendiks_x_2.png", "apendiks_x_3.png", "apendiks_x_4.png")
  ),
  list(
    title = "Batis 3: Mga Pangkatang Chat / Group Chats",
    caption = "Obserbasyon sa natural at impormal na daloy ng usapan ng mga mag-aaral at magbabarkada sa mga pangkatang chat.",
    files = c("apendiks_gc_1.png", "apendiks_gc_2.png", "apendiks_gc_3.png", "apendiks_gc_4.png", "apendiks_gc_5.png")
  ),
  list(
    title = "Batis 4: Facebook Freedom Wall at mga Paskil",
    caption = "Mga nakalap na halimbawa ng paggamit ng wika sa iba't ibang freedom wall at pampublikong paskil sa Facebook.",
    files = c("apendiks_fb_1.png", "apendiks_fb_2.png", "apendiks_fb_3.png")
  )
)

# =====================================================================
# [BAHAGI 3] MGA TULONG NA FUNCTION, DESIGN SYSTEM (CSS), AT INTERAKSIYON (JS)
# =====================================================================
go <- function(id, val) {
  sprintf("Shiny.setInputValue('%s', '%s', {priority: 'event'}); return false;", id, val)
}

turn_page_js <- function(dir_str, val_str) {
  sprintf("turnDiksiyonaryo('%s', '%s'); return false;", dir_str, val_str)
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

word_media <- function(e, thumb = FALSE, compact = FALSE) {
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
  
  box_cls <- if (thumb) "w-thumb" else if (compact) "w-imgbox dict-media" else "w-imgbox"
  
  if (!is.null(found_img)) {
    div(
      class = box_cls,
      tags$img(
        src = found_img,
        alt = paste("Ilustrasyon para sa salitang", e$salita),
        loading = "lazy",
        onclick = sprintf("openLightbox(['%s'], 0, '%s')", found_img, gsub("'", "\\\\'", paste("Salita:", e$salita)))
      )
    )
  } else {
    div(
      class = paste(box_cls, "placeholder"),
      role = "img",
      `aria-label` = paste("Walang nakatakdang larawan para sa", e$salita),
      div(class = "ph-kicker", "LARAWAN NG ENTRING ITO"),
      div(strong(e$salita)),
      if (!thumb) {
        tags$small(paste0("Ilagay ang file sa www/", base, ".png"))
      }
    )
  }
}

CSS <- "
/* =====================================================================
   EDITORIAL DESIGN SYSTEM: DMM DIKSIYONARYO
   ===================================================================== */
:root {
  --bg-canvas: #f4ece0;
  --bg-hero: #23140b;
  --surface: #fcf8f0;
  --surface-alt: #f5ecdc;
  --surface-tint: #eadbc2;
  --ink: #221308;
  --ink-secondary: #583f28;
  --accent: #8f4f0e;
  --accent-deep: #5c1a24;
  --gold: #c28734;
  --gold-bright: #dfa348;
  --gold-soft: rgba(194, 135, 52, 0.16);
  --border: rgba(114, 71, 29, 0.24);
  --border-strong: rgba(114, 71, 29, 0.45);
  --focus-ring: #d97706;
  --shadow-sm: 0 2px 8px rgba(24, 12, 4, 0.06);
  --shadow-md: 0 12px 32px rgba(24, 12, 4, 0.12);
  --shadow-lg: 0 22px 54px rgba(14, 7, 2, 0.28);
  --radius-sm: 8px;
  --radius-md: 14px;
  --radius-lg: 20px;
  --fs: 16px;
  --font-serif: 'Fraunces', Georgia, serif;
  --font-sans: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  --font-mono: 'JetBrains Mono', monospace;
  --safe-bottom: env(safe-area-inset-bottom, 0px);
}

body.dark {
  --bg-canvas: #120b07;
  --bg-hero: #0b0604;
  --surface: #1c120c;
  --surface-alt: #251810;
  --surface-tint: #312016;
  --ink: #f4ead6;
  --ink-secondary: #c7b18e;
  --accent: #e5a94c;
  --accent-deep: #9e3343;
  --gold: #d49a42;
  --gold-bright: #ebb660;
  --gold-soft: rgba(212, 154, 66, 0.16);
  --border: rgba(212, 154, 66, 0.22);
  --border-strong: rgba(212, 154, 66, 0.42);
  --focus-ring: #fbbf24;
  --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.35);
  --shadow-md: 0 12px 32px rgba(0, 0, 0, 0.45);
}

*, *::before, *::after { box-sizing: border-box; }

html {
  font-size: var(--fs);
  scroll-behavior: smooth;
  -webkit-text-size-adjust: 100%;
}

body {
  margin: 0;
  background-color: var(--bg-canvas);
  background-image: radial-gradient(rgba(138, 86, 32, 0.08) 1px, transparent 0);
  background-size: 22px 22px;
  color: var(--ink);
  font-family: var(--font-sans);
  line-height: 1.72;
  min-height: 100vh;
  transition: background-color 0.25s ease, color 0.25s ease;
}

.container-fluid {
  padding-left: 0 !important;
  padding-right: 0 !important;
  max-width: 100% !important;
}

#read-progress {
  position: fixed;
  top: 0;
  left: 0;
  height: 3px;
  width: 0%;
  background: linear-gradient(90deg, var(--accent-deep), var(--gold-bright));
  z-index: 9999;
  transition: width 0.1s ease-out;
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
   EDITORIAL COVER SCREEN
   ===================================================================== */
.cover {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  padding: clamp(20px, 4vw, 40px);
  color: #fff6e5;
  background:
    radial-gradient(ellipse at top, rgba(139, 38, 53, 0.34) 0%, transparent 62%),
    radial-gradient(ellipse at bottom, rgba(194, 135, 52, 0.22) 0%, transparent 65%),
    linear-gradient(160deg, #1b0f08 0%, #2a170c 50%, #140a05 100%);
}

.cover-box {
  width: 100%;
  max-width: 680px;
  padding: clamp(34px, 6vw, 56px) clamp(24px, 5vw, 52px);
  border: 1.5px solid rgba(223, 163, 72, 0.55);
  border-radius: var(--radius-lg);
  background: rgba(24, 13, 7, 0.86);
  backdrop-filter: blur(12px);
  box-shadow: var(--shadow-lg), inset 0 0 0 6px rgba(223, 163, 72, 0.08);
  position: relative;
}

.cover-kicker {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  font-size: 0.75rem;
  font-weight: 700;
  letter-spacing: 2.2px;
  text-transform: uppercase;
  color: #e8be72;
  padding: 5px 14px;
  border: 1px solid rgba(232, 190, 114, 0.35);
  border-radius: 999px;
  margin-bottom: 18px;
}

.cover-logo { margin-bottom: 16px; line-height: 1; }

.cover-title {
  font-family: var(--font-serif);
  font-size: clamp(2rem, 5.5vw, 3.15rem);
  font-weight: 700;
  letter-spacing: -0.02em;
  margin: 0 0 12px;
  color: #fff8eb;
  line-height: 1.12;
}

.cover-sub {
  font-size: clamp(0.98rem, 2.4vw, 1.14rem);
  color: #e2caa0;
  margin: 0 auto 24px;
  max-width: 44ch;
}

.cover-stats {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 10px 16px;
  margin-bottom: 30px;
  font-size: 0.82rem;
  font-weight: 600;
  color: #d8be94;
}

.cover-stats span {
  padding: 4px 12px;
  border-radius: 999px;
  background: rgba(223, 163, 72, 0.1);
  border: 1px solid rgba(223, 163, 72, 0.25);
}

.btn-enter {
  min-height: 54px;
  background: linear-gradient(135deg, #dfa348 0%, #c28734 100%);
  color: #1a0d06;
  border: none;
  padding: 14px 36px;
  font-size: 1.06rem;
  font-family: var(--font-sans);
  font-weight: 700;
  border-radius: 12px;
  cursor: pointer;
  letter-spacing: 0.3px;
  transition: transform 0.18s ease, box-shadow 0.18s ease;
  box-shadow: 0 10px 26px rgba(194, 135, 52, 0.35);
}

.btn-enter:hover {
  transform: translateY(-2px);
  box-shadow: 0 14px 32px rgba(194, 135, 52, 0.48);
}

/* =====================================================================
   STICKY GLASS HEADER & NAVIGATION
   ===================================================================== */
.top {
  position: sticky;
  top: 0;
  z-index: 100;
  background: var(--surface);
  border-bottom: 1.5px solid var(--border-strong);
  box-shadow: var(--shadow-sm);
  color: var(--ink);
}

.top-inner {
  max-width: 1320px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 20px;
  gap: 14px;
}

.logo {
  font-family: var(--font-serif);
  font-size: 1.12rem;
  font-weight: 700;
  text-decoration: none;
  color: var(--ink);
  display: inline-flex;
  align-items: center;
  gap: 10px;
  min-height: 44px;
  white-space: nowrap;
  letter-spacing: -0.01em;
}

.nav {
  display: flex;
  align-items: center;
  gap: 4px;
  overflow-x: auto;
  scrollbar-width: none;
  -ms-overflow-style: none;
}
.nav::-webkit-scrollbar { display: none; }

.nav a {
  display: inline-flex;
  align-items: center;
  min-height: 40px;
  padding: 6px 12px;
  text-decoration: none;
  color: var(--ink-secondary);
  font-weight: 600;
  font-size: 0.83rem;
  border-radius: 8px;
  white-space: nowrap;
  transition: all 0.15s ease;
}

.nav a:hover {
  background: var(--gold-soft);
  color: var(--ink);
}

.nav a.active {
  background: var(--accent-deep);
  color: #fff6e5;
  font-weight: 700;
}

@media (max-width: 1120px) {
  .top-inner {
    flex-direction: column;
    align-items: stretch;
    padding: 8px 14px;
    gap: 6px;
  }
  .nav {
    width: 100%;
    padding-top: 6px;
    border-top: 1px solid var(--border);
  }
}

/* =====================================================================
   HERO & SEARCH
   ===================================================================== */
.hero {
  text-align: center;
  padding: clamp(24px, 4vw, 38px) 16px clamp(22px, 3.6vw, 32px);
  background:
    radial-gradient(circle at 20% 20%, rgba(139, 38, 53, 0.35) 0%, transparent 55%),
    radial-gradient(circle at 80% 80%, rgba(194, 135, 52, 0.22) 0%, transparent 55%),
    var(--bg-hero);
  border-bottom: 2px solid var(--gold);
}

.hero h1 {
  font-family: var(--font-serif);
  color: #fff7e6;
  font-size: clamp(1.65rem, 4.2vw, 2.45rem);
  font-weight: 700;
  letter-spacing: -0.015em;
  margin: 0;
}

.hero p {
  color: #dec498;
  margin: 4px 0 18px;
  font-size: clamp(0.92rem, 2.2vw, 1.04rem);
}

.searchbox {
  max-width: 720px;
  margin: 0 auto;
  background: var(--surface);
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-md);
  padding: 14px 16px 10px;
  color: var(--ink);
  box-shadow: var(--shadow-lg);
  text-align: left;
}

.searchbox .form-group { margin-bottom: 6px; }
.searchbox .control-label { display: none; }

.selectize-input {
  font-family: var(--font-sans) !important;
  font-size: 1rem !important;
  min-height: 46px !important;
  padding: 10px 14px !important;
  border-radius: 9px !important;
  border: 1.5px solid var(--border-strong) !important;
  background: var(--surface-alt) !important;
  color: var(--ink) !important;
  box-shadow: none !important;
}

.selectize-input.focus {
  border-color: var(--gold) !important;
  box-shadow: 0 0 0 3px var(--gold-soft) !important;
}

.selectize-input input {
  color: var(--ink) !important;
  font-size: 16px !important;
}

.selectize-dropdown {
  background: var(--surface) !important;
  color: var(--ink) !important;
  border: 1.5px solid var(--gold) !important;
  border-radius: 10px !important;
  font-size: 0.98rem !important;
  box-shadow: var(--shadow-md) !important;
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
  gap: 14px;
}

.searchbox .radio-inline {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  min-height: 36px;
  margin: 0;
  padding-left: 0;
  font-size: 0.88rem;
  font-weight: 600;
  color: var(--ink-secondary);
  cursor: pointer;
}

.searchbox .radio-inline input[type='radio'] {
  position: static;
  margin: 0;
  width: 17px;
  height: 17px;
  accent-color: var(--accent-deep);
}

.kbd-hint {
  font-size: 0.78rem;
  color: var(--ink-secondary);
}

.kbd-hint kbd {
  background: var(--surface-tint);
  color: var(--ink);
  border: 1px solid var(--border-strong);
  border-radius: 5px;
  padding: 2px 7px;
  font-family: var(--font-mono);
  font-size: 0.74rem;
}

@media (max-width: 768px) { .kbd-hint { display: none; } }

/* =====================================================================
   MAIN GRID & EDITORIAL CARDS
   ===================================================================== */
.wrap {
  max-width: 1320px;
  margin: 26px auto 40px;
  padding: 0 18px;
  display: grid;
  grid-template-columns: minmax(0, 1fr) 280px;
  gap: 24px;
  align-items: start;
}

@media (max-width: 980px) {
  .wrap {
    grid-template-columns: minmax(0, 1fr);
    margin-top: 18px;
  }
}

.card {
  background: var(--surface);
  color: var(--ink);
  border: 1px solid var(--border);
  border-top: 3px solid var(--accent-deep);
  border-radius: var(--radius-md);
  padding: clamp(20px, 3.6vw, 32px);
  margin-bottom: 22px;
  box-shadow: var(--shadow-md);
}

.card h2 {
  font-family: var(--font-serif);
  font-size: clamp(1.38rem, 3.2vw, 1.8rem);
  font-weight: 700;
  letter-spacing: -0.015em;
  margin-top: 0;
  margin-bottom: 16px;
  border-bottom: 1px solid var(--border);
  padding-bottom: 10px;
  color: var(--ink);
}

.card h3 {
  font-family: var(--font-serif);
  font-size: 1.12rem;
  font-weight: 700;
  margin: 18px 0 6px;
  color: var(--ink);
}

.sec-tag {
  display: inline-block;
  font-size: 0.72rem;
  text-transform: uppercase;
  letter-spacing: 1.8px;
  color: var(--accent);
  font-weight: 700;
  margin-bottom: 6px;
}

.essay-body p {
  text-align: justify;
  margin-bottom: 15px;
  max-width: 72ch;
}

/* =====================================================================
   INTERACTIVE MAMA HEADER + TWO-PAGE OPEN DIKSIYONARYO SPREAD
   ===================================================================== */
.dict-book-wrapper {
  background: var(--surface-tint);
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-lg);
  padding: clamp(14px, 2.5vw, 22px);
  margin-bottom: 24px;
  box-shadow: var(--shadow-lg);
}

.dict-book-toolbar {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  margin-bottom: 10px;
  padding-bottom: 12px;
  border-bottom: 1px solid var(--border-strong);
}

.dict-spread-indicator {
  font-family: var(--font-mono);
  font-size: 0.82rem;
  font-weight: 600;
  color: var(--ink-secondary);
  background: var(--surface);
  padding: 5px 12px;
  border-radius: 999px;
  border: 1px solid var(--border-strong);
}

/* Mama Mo Interactive Header Sitting Atop the Open Diksiyonaryo */
.mama-keeper-wrap {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  margin: 4px auto 0;
  position: relative;
  z-index: 10;
  user-select: none;
  -webkit-user-select: none;
}

.mama-avatar-stage {
  cursor: pointer;
  transition: transform 0.2s ease;
  margin-bottom: -8px;
  -webkit-tap-highlight-color: transparent;
}

.mama-avatar-stage:hover,
.mama-avatar-stage.is-poked {
  transform: translateY(-2px) scale(1.03);
}

#mama-head-group {
  transform-origin: 110px 72px;
  transition: transform 0.14s ease-out;
}

#mama-brows {
  transition: transform 0.18s ease;
}

.mama-avatar-stage:hover #mama-brows,
.mama-avatar-stage.is-poked #mama-brows {
  transform: translateY(-2.8px);
}

.mama-keeper-caption {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  margin-bottom: 10px;
  text-align: center;
}

.mama-badge {
  display: inline-block;
  font-size: 0.68rem;
  font-weight: 700;
  letter-spacing: 1.6px;
  text-transform: uppercase;
  background: var(--accent-deep);
  color: #fff6e5;
  padding: 3px 12px;
  border-radius: 999px;
  border: 1px solid var(--gold);
}

.mama-subtext {
  font-size: 0.82rem;
  color: var(--ink-secondary);
  font-style: italic;
}

.dict-book {
  display: grid;
  grid-template-columns: 1fr 1fr;
  background: var(--surface);
  border: 1.5px solid var(--border-strong);
  border-radius: 12px;
  overflow: hidden;
  position: relative;
  perspective: 2200px;
  transform-style: preserve-3d;
  box-shadow:
    0 18px 40px rgba(18, 9, 3, 0.22),
    0 3px 0 var(--surface-alt),
    0 6px 0 var(--border-strong);
}

/* Center Book Spine Crease & Shadow */
.dict-book::after {
  content: '';
  position: absolute;
  top: 0;
  bottom: 0;
  left: 50%;
  width: 36px;
  transform: translateX(-50%);
  background: linear-gradient(
    90deg,
    transparent 0%,
    rgba(24, 12, 4, 0.05) 35%,
    rgba(24, 12, 4, 0.16) 50%,
    rgba(24, 12, 4, 0.05) 65%,
    transparent 100%
  );
  pointer-events: none;
  z-index: 5;
}

.dict-page {
  padding: clamp(20px, 3vw, 30px);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-height: 620px;
  position: relative;
  background: var(--surface);
  backface-visibility: hidden;
}

.dict-page.left-page {
  border-right: 1px solid var(--border-strong);
  background-image: linear-gradient(90deg, var(--surface) 92%, rgba(24, 12, 4, 0.035) 100%);
}

.dict-page.right-page {
  background-image: linear-gradient(270deg, var(--surface) 92%, rgba(24, 12, 4, 0.035) 100%);
}

.dict-page.colophon-page {
  background: linear-gradient(155deg, var(--surface-alt) 0%, var(--surface-tint) 100%);
  justify-content: center;
  text-align: center;
  align-items: center;
}

.dict-running-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 0.72rem;
  font-weight: 700;
  letter-spacing: 1.4px;
  text-transform: uppercase;
  color: var(--ink-secondary);
  border-bottom: 1px solid var(--border);
  padding-bottom: 8px;
  margin-bottom: 14px;
}

.dict-hw {
  font-family: var(--font-serif);
  font-size: clamp(1.95rem, 3.6vw, 2.55rem);
  font-weight: 700;
  letter-spacing: -0.02em;
  line-height: 1.1;
  margin: 4px 0 2px;
  color: var(--ink);
}

.dict-section-lbl {
  font-size: 0.74rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1.2px;
  color: var(--accent);
  margin: 14px 0 4px;
}

.dict-body-text {
  font-size: 0.94rem;
  line-height: 1.65;
  margin: 0 0 8px;
}

.dict-page-foot {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  margin-top: 20px;
  padding-top: 10px;
  border-top: 1px solid var(--border);
  font-family: var(--font-mono);
  font-size: 0.76rem;
  color: var(--ink-secondary);
}

/* 3D Diksiyonaryo Page Fold Animations */
.dict-book.turn-next .right-page {
  transform-origin: left center;
  animation: foldNextOut 0.32s cubic-bezier(0.4, 0, 0.2, 1) forwards;
}

.dict-book.turn-prev .left-page {
  transform-origin: right center;
  animation: foldPrevOut 0.32s cubic-bezier(0.4, 0, 0.2, 1) forwards;
}

.dict-book.land-next .left-page {
  transform-origin: right center;
  animation: foldNextIn 0.36s cubic-bezier(0.2, 0.8, 0.2, 1) forwards;
}

.dict-book.land-prev .right-page {
  transform-origin: left center;
  animation: foldPrevIn 0.36s cubic-bezier(0.2, 0.8, 0.2, 1) forwards;
}

@keyframes foldNextOut {
  0%   { transform: rotateY(0deg); filter: brightness(1); }
  100% { transform: rotateY(-88deg); filter: brightness(0.72); }
}

@keyframes foldNextIn {
  0%   { transform: rotateY(88deg); filter: brightness(0.75); }
  100% { transform: rotateY(0deg); filter: brightness(1); }
}

@keyframes foldPrevOut {
  0%   { transform: rotateY(0deg); filter: brightness(1); }
  100% { transform: rotateY(88deg); filter: brightness(0.72); }
}

@keyframes foldPrevIn {
  0%   { transform: rotateY(-88deg); filter: brightness(0.75); }
  100% { transform: rotateY(0deg); filter: brightness(1); }
}

@media (max-width: 900px) {
  .dict-book {
    grid-template-columns: 1fr;
  }
  .dict-book::after { display: none; }
  .dict-page.left-page {
    border-right: none;
    border-bottom: 2px dashed var(--gold);
  }
  .dict-page { min-height: auto; }
}

.dict-footer-nav {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-top: 16px;
}

.dict-spread-pills {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 6px;
}

.dict-pill {
  min-width: 34px;
  height: 34px;
  padding: 0 8px;
  border-radius: 8px;
  border: 1px solid var(--border-strong);
  background: var(--surface);
  color: var(--ink);
  font-family: var(--font-mono);
  font-size: 0.78rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.15s ease;
}

.dict-pill.active {
  background: var(--accent-deep);
  border-color: var(--accent-deep);
  color: #fff6e5;
}

/* Instant Client-Side Filter Strip */
.live-filter-bar {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-bottom: 14px;
  padding: 12px;
  background: var(--surface-alt);
  border: 1px solid var(--border);
  border-radius: 10px;
}

.live-filter-input {
  flex: 1 1 220px;
  min-height: 42px;
  padding: 8px 14px;
  border-radius: 8px;
  border: 1.5px solid var(--border-strong);
  background: var(--surface);
  color: var(--ink);
  font-family: var(--font-sans);
  font-size: 0.94rem;
}

.live-filter-input:focus {
  border-color: var(--gold);
  outline: none;
  box-shadow: 0 0 0 3px var(--gold-soft);
}

.live-filter-count {
  display: inline-flex;
  align-items: center;
  font-size: 0.84rem;
  font-weight: 700;
  color: var(--ink-secondary);
  padding: 0 8px;
}

/* Word of the Day Spotlight */
.wotd-inner {
  background: linear-gradient(135deg, var(--surface-alt) 0%, var(--surface-tint) 100%);
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-md);
  padding: 18px;
}

.wotd-grid {
  display: grid;
  grid-template-columns: minmax(140px, 210px) minmax(0, 1fr);
  gap: 20px;
  align-items: center;
}

@media (max-width: 600px) { .wotd-grid { grid-template-columns: 1fr; } }

.wotd .big {
  font-family: var(--font-serif);
  font-size: clamp(1.8rem, 5vw, 2.35rem);
  font-weight: 700;
  line-height: 1.15;
  margin-bottom: 8px;
}

/* =====================================================================
   MEDIA, ORIGINAL-ORIENTATION IMAGES, & PINTEREST MASONRY COLLAGE
   ===================================================================== */
.w-imgbox {
  margin: 14px auto;
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-sm);
  overflow: hidden;
  background: var(--surface-alt);
  text-align: center;
  width: fit-content;
  max-width: 100%;
  cursor: zoom-in;
  box-shadow: var(--shadow-sm);
}

.w-imgbox img {
  width: auto;
  height: auto;
  max-width: 100%;
  max-height: 460px;
  display: block;
  margin: 0 auto;
}

.w-imgbox.dict-media img {
  max-height: 220px;
}

.w-imgbox.placeholder {
  width: 100%;
  cursor: default;
  border-style: dashed;
  padding: 16px 14px;
  color: var(--ink-secondary);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 4px;
}

.ph-kicker {
  font-size: 0.68rem;
  font-weight: 700;
  letter-spacing: 1.4px;
  text-transform: uppercase;
  color: var(--accent);
}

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
  background: var(--surface);
  cursor: zoom-in;
}

.w-thumb img {
  width: 100%;
  height: auto;
  max-height: 230px;
  object-fit: contain;
  display: block;
}

.w-thumb.placeholder {
  min-height: 130px;
  cursor: default;
  border-style: dashed;
  padding: 12px;
  font-size: 0.82rem;
  color: var(--ink-secondary);
  gap: 4px;
}

/* Pinterest-Style Masonry Collage */
.carousel-shell {
  background: var(--surface-alt);
  border: 1.5px solid var(--gold);
  border-radius: var(--radius-md);
  padding: 18px;
  margin-top: 16px;
}

.carousel-stage {
  position: relative;
  min-height: 280px;
  border: 1px solid var(--border-strong);
  border-radius: var(--radius-sm);
  background: var(--surface);
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 18px 14px 14px;
}

.pinterest-masonry {
  width: 100%;
  column-count: 3;
  column-gap: 14px;
  margin-top: 6px;
}

.pinterest-masonry.cols-2 { column-count: 2; max-width: 720px; }
.pinterest-masonry.cols-4 { column-count: 2; }
.pinterest-masonry.cols-3,
.pinterest-masonry.cols-5 { column-count: 3; }

@media (max-width: 820px) {
  .pinterest-masonry.cols-3,
  .pinterest-masonry.cols-5 { column-count: 2; }
}

@media (max-width: 520px) {
  .pinterest-masonry.cols-2,
  .pinterest-masonry.cols-3,
  .pinterest-masonry.cols-4,
  .pinterest-masonry.cols-5 { column-count: 1; }
}

.pin-card {
  break-inside: avoid;
  -webkit-column-break-inside: avoid;
  page-break-inside: avoid;
  display: inline-block;
  width: 100%;
  margin: 0 0 14px;
  border: 1.5px solid var(--border-strong);
  border-radius: 12px;
  background: var(--surface-alt);
  overflow: hidden;
  box-shadow: var(--shadow-sm);
  cursor: zoom-in;
  transition: transform 0.18s ease, box-shadow 0.18s ease, border-color 0.18s ease;
}

.pin-card:hover {
  transform: translateY(-2px);
  border-color: var(--gold);
  box-shadow: var(--shadow-md);
}

.pin-card img {
  width: 100%;
  height: auto;
  display: block;
}

.pin-card-cap {
  width: 100%;
  padding: 6px 10px;
  font-size: 0.76rem;
  font-weight: 600;
  color: var(--ink-secondary);
  background: var(--surface-tint);
  border-top: 1px solid var(--border);
  text-align: center;
}

.pin-card.missing {
  cursor: default;
  border-style: dashed;
  padding: 22px 12px;
  text-align: center;
  color: var(--ink-secondary);
  font-size: 0.82rem;
}

.carousel-badge {
  display: inline-block;
  background: var(--accent-deep);
  color: #fff6e5;
  font-size: 0.76rem;
  font-weight: 700;
  padding: 5px 14px;
  border-radius: 999px;
  margin-bottom: 12px;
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
  width: 38px;
  height: 38px;
  border-radius: 50%;
  border: 1.5px solid var(--border-strong);
  background: var(--surface);
  color: var(--ink);
  font-weight: 700;
  font-size: 0.85rem;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  transition: all 0.15s ease;
}

.carousel-dot.active {
  background: var(--gold);
  border-color: var(--gold);
  color: #1a0d06;
}

/* =====================================================================
   IN-APP FULLSCREEN LIGHTBOX MODAL
   ===================================================================== */
.lb-overlay {
  position: fixed;
  inset: 0;
  z-index: 10000;
  background: rgba(12, 6, 3, 0.92);
  backdrop-filter: blur(6px);
  display: none;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.lb-overlay.open { display: flex; }

.lb-top {
  width: 100%;
  max-width: 1040px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  color: #fff6e5;
  margin-bottom: 12px;
  gap: 12px;
}

.lb-title {
  font-family: var(--font-serif);
  font-size: 1.05rem;
  font-weight: 700;
}

.lb-close {
  min-height: 40px;
  padding: 6px 14px;
  border-radius: 8px;
  border: 1px solid rgba(255, 255, 255, 0.35);
  background: rgba(255, 255, 255, 0.12);
  color: #fff;
  font-weight: 700;
  cursor: pointer;
}

.lb-body {
  position: relative;
  max-width: 1040px;
  max-height: 82vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

.lb-body img {
  max-width: 92vw;
  max-height: 78vh;
  border-radius: 10px;
  border: 2px solid var(--gold);
  object-fit: contain;
  box-shadow: 0 20px 50px rgba(0, 0, 0, 0.7);
}

.lb-nav-row {
  display: flex;
  gap: 12px;
  margin-top: 14px;
}

/* =====================================================================
   AUDIO WAVEFORM, CONTROLS, & TABLE HERO WORDS
   ===================================================================== */
.audio-bar {
  display: inline-flex;
  align-items: center;
  gap: 6px;
}

.wave-bars {
  display: inline-flex;
  align-items: flex-end;
  gap: 2px;
  height: 14px;
  width: 16px;
}

.wave-bars i {
  display: block;
  width: 3px;
  height: 4px;
  background: currentColor;
  border-radius: 2px;
}

.is-speaking .wave-bars i:nth-child(1) { animation: eq 0.55s infinite ease-in-out; }
.is-speaking .wave-bars i:nth-child(2) { animation: eq 0.55s 0.15s infinite ease-in-out; }
.is-speaking .wave-bars i:nth-child(3) { animation: eq 0.55s 0.3s infinite ease-in-out; }

@keyframes eq {
  0%, 100% { height: 4px; }
  50% { height: 14px; }
}

.az {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin: 12px 0 16px;
}

@media (max-width: 640px) {
  .az {
    flex-wrap: nowrap;
    overflow-x: auto;
    padding-bottom: 8px;
  }
}

.az a {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 40px;
  min-height: 40px;
  padding: 0 8px;
  background: var(--surface-alt);
  color: var(--ink);
  border: 1px solid var(--border-strong);
  border-radius: 8px;
  text-decoration: none;
  font-weight: 700;
  font-size: 0.9rem;
  flex-shrink: 0;
  transition: all 0.15s ease;
}

.az a:hover,
.az a.on {
  background: var(--gold);
  border-color: var(--gold);
  color: #1a0d06;
}

.az a.off { opacity: 0.32; }

.chip-group {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.chip {
  display: inline-flex;
  align-items: center;
  min-height: 36px;
  padding: 4px 12px;
  background: var(--surface-alt);
  color: var(--ink);
  border: 1px solid var(--border-strong);
  border-radius: 999px;
  text-decoration: none;
  font-family: var(--font-sans);
  font-size: 0.82rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.15s ease;
}

.chip:hover {
  background: var(--gold);
  border-color: var(--gold);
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
  background: var(--surface-alt);
  border: 1px solid var(--border);
  border-left: 3px solid var(--gold);
  border-radius: var(--radius-sm);
  padding: 12px 16px;
  display: flex;
  flex-direction: column;
  gap: 4px;
  transition: transform 0.12s ease, border-color 0.12s ease;
}

.word-list-item:hover {
  transform: translateX(2px);
  border-color: var(--gold);
}

.word-list-head {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
}

.word-list-head .wlink {
  font-family: var(--font-serif);
  font-size: 1.24rem;
}

.btn-w {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
  min-height: 40px;
  background: var(--gold);
  color: #1a0d06;
  border: 1px solid rgba(26, 13, 6, 0.12);
  padding: 7px 14px;
  border-radius: 9px;
  cursor: pointer;
  font-family: var(--font-sans);
  font-size: 0.85rem;
  font-weight: 700;
  text-decoration: none;
  transition: all 0.15s ease;
}

.btn-w:hover {
  background: var(--gold-bright);
  color: #1a0d06;
  text-decoration: none;
}

.btn-w.secondary {
  background: var(--surface-alt);
  color: var(--ink);
  border: 1px solid var(--border-strong);
}

.btn-w.secondary:hover {
  background: var(--gold-soft);
  border-color: var(--gold);
}

.btn-group {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin: 8px 0;
}

.syl {
  color: var(--ink-secondary);
  font-size: 1.05rem;
  font-weight: 500;
  letter-spacing: 0.6px;
}

.ipa {
  font-family: var(--font-mono);
  font-size: 0.9rem;
  background: var(--surface-alt);
  padding: 4px 10px;
  border-radius: 7px;
  border: 1px solid var(--border-strong);
}

.pos {
  display: inline-flex;
  align-items: center;
  background: var(--accent-deep);
  color: #fff6e5;
  padding: 3px 11px;
  border-radius: 6px;
  font-style: italic;
  font-size: 0.8rem;
  font-weight: 600;
}

.ex {
  background: var(--surface-alt);
  border-left: 3.5px solid var(--gold);
  border-radius: 0 8px 8px 0;
  padding: 10px 14px;
  font-family: var(--font-serif);
  font-size: 0.98rem;
  font-style: italic;
  margin: 6px 0;
}

.side .card h3 {
  margin-top: 0;
  font-size: 1rem;
  border-bottom: 1px solid var(--border);
  padding-bottom: 8px;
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
  min-height: 42px;
  cursor: pointer;
  font-weight: 600;
  font-size: 0.9rem;
}

.dark-toggle-label input {
  width: 19px;
  height: 19px;
  accent-color: var(--accent-deep);
}

/* Anyong Talahanayan with Emphasized Hero Headwords */
.dict-tbl {
  width: 100%;
  border-collapse: collapse;
  margin-top: 14px;
  font-size: 0.92rem;
}

.dict-tbl th,
.dict-tbl td {
  border: 1px solid var(--border);
  padding: 12px 14px;
  text-align: left;
  vertical-align: top;
}

.dict-tbl th {
  background: var(--accent-deep);
  color: #fff6e5;
  font-weight: 700;
}

.dict-tbl tbody tr:nth-child(even) { background: var(--surface-alt); }

.tbl-hero-word {
  display: inline-block;
  font-family: var(--font-serif);
  font-size: 1.52rem;
  font-weight: 700;
  letter-spacing: -0.015em;
  line-height: 1.15;
  color: var(--accent);
  text-decoration: none;
  border-bottom: 2px dotted var(--gold);
  padding-bottom: 2px;
  margin-bottom: 4px;
  transition: color 0.15s ease, border-color 0.15s ease;
}

.tbl-hero-word:hover {
  color: var(--ink);
  border-bottom-style: solid;
}

.tbl-hero-meta {
  display: block;
  font-family: var(--font-mono);
  font-size: 0.78rem;
  color: var(--ink-secondary);
}

@media (max-width: 760px) {
  .dict-tbl, .dict-tbl thead, .dict-tbl tbody, .dict-tbl th, .dict-tbl td, .dict-tbl tr { display: block; }
  .dict-tbl thead {
    position: absolute;
    width: 1px;
    height: 1px;
    overflow: hidden;
    clip: rect(0, 0, 0, 0);
  }
  .dict-tbl tr {
    background: var(--surface-alt) !important;
    border: 1.5px solid var(--gold);
    border-radius: var(--radius-sm);
    margin-bottom: 14px;
    padding: 12px 14px;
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
    font-size: 0.72rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.8px;
    color: var(--accent);
    margin-bottom: 2px;
  }
}

.apa-list { list-style: none; padding-left: 0; }
.apa-list li {
  margin-bottom: 14px;
  padding-left: 2.2em;
  text-indent: -2.2em;
  line-height: 1.65;
}

/* Mobile Dock */
.mobile-dock { display: none; }

@media (max-width: 980px) {
  .mobile-dock {
    position: fixed;
    bottom: 0;
    left: 0;
    right: 0;
    z-index: 120;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    background: var(--surface);
    border-top: 1.5px solid var(--gold);
    padding: 4px 6px calc(4px + var(--safe-bottom));
    box-shadow: 0 -4px 18px rgba(0, 0, 0, 0.25);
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
    font-size: 0.74rem;
    font-weight: 700;
    cursor: pointer;
    border-radius: 8px;
  }
  .mobile-dock button:active { background: var(--gold-soft); }
  .mobile-dock .dock-ico {
    font-family: var(--font-serif);
    font-size: 0.95rem;
    font-weight: 700;
    color: var(--accent);
    line-height: 1;
  }
  .foot { padding-bottom: calc(78px + var(--safe-bottom)); }
}

.foot {
  background: var(--bg-hero);
  color: #e2caa0;
  padding: 30px 18px;
  text-align: center;
  border-top: 2px solid var(--gold);
  font-size: 0.88rem;
}

.foot-links {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 8px 14px;
  margin-bottom: 12px;
}

.foot a {
  color: #fff6e5;
  text-decoration: none;
  padding: 4px 6px;
}

.foot a:hover { text-decoration: underline; }
"

JS <- "
// 1. Custom Voice Audio Player + Waveform Indicator + Speed Control
var currentAudio = null;
var audioRate = 1.0;

function setSpeakingState(active, btnId) {
  document.querySelectorAll('.audio-bar').forEach(function(el) {
    if (!btnId || el.id === btnId) {
      el.classList.toggle('is-speaking', !!active);
    } else {
      el.classList.remove('is-speaking');
    }
  });
}

function toggleAudioRate(btn) {
  audioRate = (audioRate === 1.0) ? 0.75 : 1.0;
  document.querySelectorAll('.rate-toggle-btn').forEach(function(b) {
    b.textContent = audioRate === 1.0 ? '1.0x' : '0.75x';
  });
}

function bigkasFallback(t, btnId) {
  if (!('speechSynthesis' in window)) {
    alert('Paumanhin, hindi sinusuportahan ng iyong browser ang audio pronunciation.');
    setSpeakingState(false);
    return;
  }
  window.speechSynthesis.cancel();
  var u = new SpeechSynthesisUtterance(t);
  u.lang = 'fil-PH';
  u.rate = audioRate === 1.0 ? 0.88 : 0.65;

  var voices = window.speechSynthesis.getVoices();
  var filVoice = voices.find(function(v) {
    var l = v.lang.toLowerCase();
    var n = v.name.toLowerCase();
    return l.indexOf('fil') !== -1 || l.indexOf('tl') !== -1 ||
           n.indexOf('filipino') !== -1 || n.indexOf('tagalog') !== -1;
  });
  if (filVoice) u.voice = filVoice;
  u.onstart = function() { setSpeakingState(true, btnId); };
  u.onend = function() { setSpeakingState(false); };
  u.onerror = function() { setSpeakingState(false); };
  window.speechSynthesis.speak(u);
}

function bigkas(t, btnId) {
  if (currentAudio) {
    currentAudio.pause();
    currentAudio.currentTime = 0;
  }
  if ('speechSynthesis' in window) {
    window.speechSynthesis.cancel();
  }
  setSpeakingState(true, btnId);

  var base = t.toLowerCase().replace(/[^a-z0-9]+/g, '_');
  var audioM4a = new Audio(base + '.m4a');
  audioM4a.playbackRate = audioRate;
  currentAudio = audioM4a;

  audioM4a.onended = function() { setSpeakingState(false); };
  audioM4a.onerror = function() {
    var audioMp3 = new Audio(base + '.mp3');
    audioMp3.playbackRate = audioRate;
    currentAudio = audioMp3;
    audioMp3.onended = function() { setSpeakingState(false); };
    audioMp3.onerror = function() {
      bigkasFallback(t, btnId);
    };
    audioMp3.play().catch(function() {
      bigkasFallback(t, btnId);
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

// 2. Desktop Mouse & Mobile Touch-Tracking Mama Avatar Eyes & Expression
var mamaResetTimer = null;

function updateMamaGaze(clientX, clientY, isTouch) {
  var svg = document.getElementById('mama-svg');
  if (!svg) return;
  var rect = svg.getBoundingClientRect();
  if (rect.width === 0 || rect.height === 0) return;

  if (mamaResetTimer) {
    clearTimeout(mamaResetTimer);
    mamaResetTimer = null;
  }

  var cx = rect.left + rect.width / 2;
  var cy = rect.top + rect.height * 0.45;
  var dx = clientX - cx;
  var dy = clientY - cy;
  var dist = Math.hypot(dx, dy);
  var angle = Math.atan2(dy, dx);

  // Pupil offset clamped inside eye sclera
  var maxR = 2.7;
  var r = Math.min(maxR, dist / 85);
  var px = Math.cos(angle) * r;
  var py = Math.sin(angle) * r;

  var pL = document.getElementById('mama-pupil-l');
  var pR = document.getElementById('mama-pupil-r');
  if (pL) pL.setAttribute('transform', 'translate(' + px.toFixed(2) + ',' + py.toFixed(2) + ')');
  if (pR) pR.setAttribute('transform', 'translate(' + px.toFixed(2) + ',' + py.toFixed(2) + ')');

  // Subtle head tilt & nod toward pointer/finger
  var head = document.getElementById('mama-head-group');
  if (head) {
    var tilt = Math.max(-5, Math.min(5, dx / 115));
    var nod = Math.max(-3, Math.min(4, dy / 130));
    head.setAttribute('transform', 'translate(' + (tilt * 0.45).toFixed(2) + ',' + (nod * 0.45).toFixed(2) + ') rotate(' + tilt.toFixed(2) + ' 110 72)');
  }

  // Expressive smile deepens when pointer or touch is near Mama
  var mouth = document.getElementById('mama-mouth');
  if (mouth) {
    var smileDepth = dist < 185 ? 89.8 : 86.4;
    mouth.setAttribute('d', 'M101 80 Q110 ' + smileDepth.toFixed(1) + ' 119 80');
  }

  // On touch screens, gently return Mama's gaze toward the open dictionary after finger lifts
  if (isTouch) {
    mamaResetTimer = setTimeout(resetMamaGaze, 1600);
  }
}

function resetMamaGaze() {
  var pL = document.getElementById('mama-pupil-l');
  var pR = document.getElementById('mama-pupil-r');
  var head = document.getElementById('mama-head-group');
  var mouth = document.getElementById('mama-mouth');
  if (pL) pL.setAttribute('transform', 'translate(0, 1.1)');
  if (pR) pR.setAttribute('transform', 'translate(0, 1.1)');
  if (head) head.setAttribute('transform', 'translate(0, 0) rotate(0 110 72)');
  if (mouth) mouth.setAttribute('d', 'M101 80 Q110 86.5 119 80');
}

function pokeMama() {
  var stage = document.getElementById('mama-avatar-stage');
  var mouth = document.getElementById('mama-mouth');
  if (stage) {
    stage.classList.add('is-poked');
    if (mouth) mouth.setAttribute('d', 'M101 80 Q110 91 119 80');
    setTimeout(function() {
      stage.classList.remove('is-poked');
      if (mouth) mouth.setAttribute('d', 'M101 80 Q110 86.5 119 80');
    }, 650);
  }
}

// Unified Pointer Events + Touch Fallback for Mobile Browsers
if (window.PointerEvent) {
  document.addEventListener('pointermove', function(e) {
    updateMamaGaze(e.clientX, e.clientY, e.pointerType === 'touch' || e.pointerType === 'pen');
  }, { passive: true });
  document.addEventListener('pointerdown', function(e) {
    updateMamaGaze(e.clientX, e.clientY, e.pointerType === 'touch' || e.pointerType === 'pen');
  }, { passive: true });
} else {
  document.addEventListener('mousemove', function(e) {
    updateMamaGaze(e.clientX, e.clientY, false);
  }, { passive: true });
  document.addEventListener('touchstart', function(e) {
    if (e.touches && e.touches.length > 0) {
      updateMamaGaze(e.touches[0].clientX, e.touches[0].clientY, true);
    }
  }, { passive: true });
  document.addEventListener('touchmove', function(e) {
    if (e.touches && e.touches.length > 0) {
      updateMamaGaze(e.touches[0].clientX, e.touches[0].clientY, true);
    }
  }, { passive: true });
}

// 3. Two-Page Diksiyonaryo Fold Transition
function turnDiksiyonaryo(dir, val) {
  var book = document.getElementById('dict-book');
  if (!book) {
    Shiny.setInputValue('dict_turn', val, {priority: 'event'});
    return;
  }
  book.classList.remove('land-next', 'land-prev', 'turn-next', 'turn-prev');
  void book.offsetWidth;
  book.classList.add(dir === 'prev' ? 'turn-prev' : 'turn-next');

  setTimeout(function() {
    Shiny.setInputValue('dict_turn', val, {priority: 'event'});
  }, 240);
}

Shiny.addCustomMessageHandler('dictLanded', function(dir) {
  setTimeout(function() {
    var book = document.getElementById('dict-book');
    if (book && dir) {
      book.classList.remove('turn-next', 'turn-prev');
      book.classList.add(dir === 'prev' ? 'land-prev' : 'land-next');
      setTimeout(function() {
        book.classList.remove('land-next', 'land-prev');
      }, 380);
    }
  }, 30);
});

// 4. Instant Client-Side Filter for Word List
function filterWordList(query) {
  var q = (query || '').toLowerCase().trim();
  var items = document.querySelectorAll('#dict-word-list .word-list-item');
  var visible = 0;
  items.forEach(function(item) {
    var hay = (item.getAttribute('data-search') || '').toLowerCase();
    var match = !q || hay.indexOf(q) !== -1;
    item.style.display = match ? '' : 'none';
    if (match) visible++;
  });
  var counter = document.getElementById('live-filter-count');
  if (counter) counter.textContent = visible + ' / ' + items.length + ' salita';
}

// 5. In-App Lightbox Modal
var lbItems = [];
var lbPos = 0;
var lbHeading = '';

function openLightbox(items, idx, title) {
  lbItems = items || [];
  lbPos = idx || 0;
  lbHeading = title || 'Larawan';
  renderLightbox();
  var overlay = document.getElementById('dmm-lightbox');
  if (overlay) overlay.classList.add('open');
}

function closeLightbox() {
  var overlay = document.getElementById('dmm-lightbox');
  if (overlay) overlay.classList.remove('open');
}

function stepLightbox(delta) {
  if (!lbItems.length) return;
  lbPos = (lbPos + delta + lbItems.length) % lbItems.length;
  renderLightbox();
}

function renderLightbox() {
  var img = document.getElementById('lb-img');
  var titleEl = document.getElementById('lb-title');
  var navEl = document.getElementById('lb-nav-row');
  if (!img || !lbItems.length) return;
  img.src = lbItems[lbPos];
  if (titleEl) {
    titleEl.textContent = lbHeading + (lbItems.length > 1 ? ' (' + (lbPos + 1) + ' ng ' + lbItems.length + ')' : '');
  }
  if (navEl) {
    navEl.style.display = lbItems.length > 1 ? 'flex' : 'none';
  }
}

// 6. Font Scale, Dark Mode, & Reading Progress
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

window.addEventListener('scroll', function() {
  var bar = document.getElementById('read-progress');
  if (!bar) return;
  var h = document.documentElement;
  var max = h.scrollHeight - h.clientHeight;
  var pct = max > 0 ? (h.scrollTop / max) * 100 : 0;
  bar.style.width = Math.min(100, Math.max(0, pct)) + '%';
}, { passive: true });

// 7. Keyboard Shortcuts ('/' to search, Esc to close/blur, Arrows for diksiyonaryo/lightbox)
document.addEventListener('keydown', function(e) {
  var lb = document.getElementById('dmm-lightbox');
  if (lb && lb.classList.contains('open')) {
    if (e.key === 'Escape') closeLightbox();
    else if (e.key === 'ArrowRight') stepLightbox(1);
    else if (e.key === 'ArrowLeft') stepLightbox(-1);
    return;
  }
  if (!document.body.classList.contains('app-entered')) return;
  var tag = (e.target && e.target.tagName) ? e.target.tagName.toLowerCase() : '';
  var isInput = (tag === 'input' || tag === 'textarea' || e.target.isContentEditable);

  if (e.key === '/' && !isInput) {
    e.preventDefault();
    var sel = document.querySelector('#q-selectized');
    if (sel) sel.focus();
  } else if (e.key === 'Escape' && isInput) {
    e.target.blur();
  } else if (!isInput && document.getElementById('dict-book')) {
    if (e.key === 'ArrowRight') turnDiksiyonaryo('next', 'next');
    else if (e.key === 'ArrowLeft') turnDiksiyonaryo('prev', 'prev');
  }
});

// 8. Shiny Custom Message Handlers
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
      href = "https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,600;9..144,700&family=JetBrains+Mono:wght@400;600&family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap"
    ),
    tags$style(HTML(CSS)),
    tags$script(HTML(JS))
  ),
  
  div(id = "read-progress"),
  tags$a(href = "#main-content", class = "skip-link", "Lumaktaw patungo sa nilalaman"),
  
  # In-App Lightbox Modal
  div(
    id = "dmm-lightbox",
    class = "lb-overlay",
    role = "dialog",
    `aria-modal` = "true",
    `aria-label` = "Pinalaking larawan",
    onclick = "if(event.target === this) closeLightbox();",
    div(
      class = "lb-top",
      span(id = "lb-title", class = "lb-title", "Larawan"),
      tags$button(type = "button", class = "lb-close", onclick = "closeLightbox()", "Isara (Esc)")
    ),
    div(class = "lb-body", tags$img(id = "lb-img", src = "", alt = "Pinalaking screenshot")),
    div(
      id = "lb-nav-row",
      class = "lb-nav-row",
      tags$button(type = "button", class = "btn-w secondary", onclick = "stepLightbox(-1)", "← Nakaraan"),
      tags$button(type = "button", class = "btn-w", onclick = "stepLightbox(1)", "Susunod →")
    )
  ),
  
  # 1. WELCOME / COVER SCREEN
  div(
    id = "cover-view",
    class = "cover",
    role = "region",
    `aria-label` = "Pambungad na Pahina",
    div(
      class = "cover-box",
      div(class = "cover-kicker", "WIKA 1 • Digital Lexicon"),
      div(class = "cover-logo", brand_logo(124)),
      h1(class = "cover-title", SITE_NAME),
      p(class = "cover-sub", SITE_TAG),
      div(
        class = "cover-stats",
        span("20 Makabagong Entri"),
        span("Pagbigkas at Ponetika")
      ),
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
            brand_logo(36),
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
          h3("Mabilisang Pagtingin"),
          div(
            class = "side-stack",
            tags$button(type = "button", class = "btn-w", onclick = go("nav", "dict"), "Lahat ng Salita"),
            tags$button(type = "button", class = "btn-w secondary", onclick = go("nav", "table"), "Anyong Talahanayan"),
            tags$button(type = "button", class = "btn-w secondary", onclick = go("nav", "random"), "Random na Salita")
          )
        ),
        div(class = "card", h3("Mga Huling Hinanap"), uiOutput("recent")),
        div(class = "card", h3("Mga Paborito"), uiOutput("favs")),
        div(
          class = "card",
          h3("Pagbasa at Hitsura"),
          tags$label(
            class = "dark-toggle-label",
            `for` = "dark-toggle",
            tags$input(id = "dark-toggle", type = "checkbox", onchange = "toggleDark(this.checked)"),
            "Madilim na Mode (Dark Mode)"
          ),
          div(
            style = "margin-top: 10px;",
            div(style = "font-size: 0.86rem; font-weight: 600; margin-bottom: 6px;", "Laki ng Titik:"),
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
      tags$button(type = "button", onclick = go("nav", "dict"), span(class = "dock-ico", "III"), "Salita"),
      tags$button(type = "button", onclick = go("nav", "table"), span(class = "dock-ico", "TBL"), "Talahanayan"),
      tags$button(type = "button", onclick = go("nav", "random"), span(class = "dock-ico", "RND"), "Random"),
      tags$button(type = "button", onclick = "toggleDark(!document.body.classList.contains('dark'))", span(class = "dock-ico", "MOD"), "Tema")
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
  
  # Two-Page Diksiyonaryo Spread Navigation (2 words per spread)
  observeEvent(input$dict_turn, {
    val <- input$dict_turn
    total_w <- length(ALL_WORDS)
    max_spread <- ceiling(total_w / 2)
    cur_idx <- match(cur(), ALL_WORDS)
    if (is.na(cur_idx)) cur_idx <- 1L
    cur_spread <- ceiling(cur_idx / 2)
    
    if (val == "prev") {
      new_spread <- if (cur_spread <= 1L) max_spread else cur_spread - 1L
      left_w <- ALL_WORDS[(new_spread - 1L) * 2L + 1L]
      open_word(left_w)
      session$sendCustomMessage("dictLanded", "prev")
    } else if (val == "next") {
      new_spread <- if (cur_spread >= max_spread) 1L else cur_spread + 1L
      left_w <- ALL_WORDS[(new_spread - 1L) * 2L + 1L]
      open_word(left_w)
      session$sendCustomMessage("dictLanded", "next")
    } else {
      sp <- suppressWarnings(as.integer(val))
      if (!is.na(sp) && sp >= 1L && sp <= max_spread) {
        dir <- if (sp < cur_spread) "prev" else "next"
        left_w <- ALL_WORDS[(sp - 1L) * 2L + 1L]
        open_word(left_w)
        session$sendCustomMessage("dictLanded", dir)
      }
    }
  })
  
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
  
  observeEvent(input$fav_word, {
    w <- tolower(input$fav_word)
    if (!w %in% ALL_WORDS) return()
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
          p(style = "margin: 0 0 14px;", e$kahulugan[1]),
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
  
  wordlist <- function(ws, list_id = NULL) {
    if (!length(ws)) {
      p(em("Walang nahanap na salita para sa hinahanap na ito."))
    } else {
      tags$ul(
        id = list_id,
        class = "word-list",
        lapply(ws, function(w) {
          e <- WORDS[[w]]
          search_blob <- paste(e$salita, e$bahagi, e$kategorya, paste(e$kahulugan, collapse = " "), paste(e$english, collapse = " "))
          tags$li(
            class = "word-list-item",
            `data-search` = search_blob,
            div(
              class = "word-list-head",
              wlink(w),
              span(class = "pos", e$bahagi),
              span(style = "font-size: 0.82rem; color: var(--ink-secondary); font-weight: 600;", paste0("• ", e$kategorya))
            ),
            div(style = "font-size: 0.95rem;", e$kahulugan[1])
          )
        })
      )
    }
  }
  
  # Helper to render a single Diksiyonaryo leaf (Left or Right page)
  render_dict_leaf <- function(w_key, page_num, side_cls) {
    e <- WORDS[[w_key]]
    safe_w <- gsub("'", "\\\\'", e$salita)
    btn_id <- paste0("audio-btn-", gsub("[^a-z0-9]+", "-", w_key))
    is_fav <- w_key %in% favs()
    
    div(
      class = paste("dict-page", side_cls),
      div(
        div(
          class = "dict-running-head",
          span(paste0("ENTRI BLG. ", sprintf("%02d", page_num))),
          span(toupper(e$kategorya))
        ),
        div(class = "dict-hw", e$salita),
        div(class = "syl", e$pantig),
        div(
          class = "btn-group",
          style = "align-items: center; margin-top: 10px;",
          span(class = "ipa", `aria-label` = "Transkripsiyong ponetiko", e$ipa),
          tags$button(
            id = btn_id,
            type = "button",
            class = "btn-w audio-bar",
            `aria-label` = paste("Pakinggan ang bigkas ng", e$salita),
            onclick = sprintf("bigkas('%s', '%s')", safe_w, btn_id),
            span(class = "wave-bars", `aria-hidden` = "true", tags$i(), tags$i(), tags$i()),
            "Pakinggan"
          ),
          tags$button(
            type = "button",
            class = "btn-w secondary rate-toggle-btn",
            title = "Baguhin ang bilis ng bigkas",
            onclick = "toggleAudioRate(this)",
            "1.0x"
          ),
          tags$button(
            type = "button",
            class = "btn-w secondary",
            `aria-pressed` = tolower(as.character(is_fav)),
            onclick = go("fav_word", w_key),
            if (is_fav) "Nasa Paborito" else "+ Paborito"
          )
        ),
        div(
          style = "display:flex; flex-wrap:wrap; gap:6px; align-items:center; margin-top:8px;",
          span(class = "pos", e$bahagi),
          chip(e$kategorya, paste0("cat:", e$kategorya))
        ),
        word_media(e, thumb = FALSE, compact = TRUE),
        div(class = "dict-section-lbl", "Etimolohiya"),
        p(class = "dict-body-text", e$etimolohiya),
        div(class = "dict-section-lbl", "Kahulugan"),
        tags$ol(style = "margin: 0 0 8px; padding-left: 1.3em; font-size: 0.94rem;", lapply(e$kahulugan, tags$li)),
        div(class = "dict-section-lbl", "Definition (Ingles)"),
        tags$ol(style = "margin: 0 0 8px; padding-left: 1.3em; font-size: 0.92rem; color: var(--ink-secondary);", lapply(e$english, tags$li)),
        div(class = "dict-section-lbl", "Suring-Kultural"),
        p(class = "dict-body-text", e$kultura),
        div(class = "dict-section-lbl", "Gamit sa Pangungusap"),
        div(class = "ex", e$halimbawa),
        div(
          style = "display:grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 8px;",
          div(
            div(class = "dict-section-lbl", "Kasingkahulugan"),
            if (length(e$syn)) {
              div(class = "chip-group", lapply(e$syn, function(s) if (s %in% ALL_WORDS) wlink(s, "chip") else span(class = "chip", s)))
            } else {
              em("—")
            }
          ),
          div(
            div(class = "dict-section-lbl", "Kasalungat"),
            if (length(e$ant)) {
              div(class = "chip-group", lapply(e$ant, function(s) if (s %in% ALL_WORDS) wlink(s, "chip") else span(class = "chip", s)))
            } else {
              em("—")
            }
          )
        )
      ),
      div(
        class = "dict-page-foot",
        span(paste0("Pahina ", page_num, " ng ", length(ALL_WORDS)))
      )
    )
  }
  
  output$recent <- renderUI({
    if (!length(recent())) {
      em(style = "color: var(--ink-secondary); font-size: 0.88rem;", "Wala pang binubuksang salita.")
    } else {
      div(class = "chip-group", lapply(recent(), function(w) wlink(w, "chip")))
    }
  })
  
  output$favs <- renderUI({
    if (!length(favs())) {
      em(style = "color: var(--ink-secondary); font-size: 0.88rem;", "Wala pang paborito.")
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
          p("Maaaring gamitin ang search bar sa itaas o ang mabilisang live filter sa ibaba upang agad na masaliksik ang bawat salita ayon sa baybay, bahagi ng pananalita, o kategorya.")
        ),
        div(class = "card", h2("Salita ng Araw"), wcard(wotd(), TRUE)),
        div(
          class = "card",
          div(
            style = "display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px; margin-bottom:10px;",
            h2(style = "border:none; margin:0;", paste0("Talaan ng mga Salita (", length(ALL_WORDS), "/20)")),
            div(
              class = "btn-group",
              style = "margin:0;",
              tags$a(href = "#diksiyonaryo-spread", class = "btn-w", onclick = go("open", ALL_WORDS[1]), "Buksan ang Diksiyonaryo →"),
              tags$a(href = "#talahanayan", class = "btn-w secondary", onclick = go("nav", "table"), "Anyong Talahanayan")
            )
          ),
          div(
            class = "live-filter-bar",
            tags$input(
              type = "search",
              class = "live-filter-input",
              placeholder = "Agarang salain ang listahan (hal. TikTok, pang-uri, slang, kahulugan)...",
              `aria-label` = "Agarang pagsala ng talaan ng mga salita",
              oninput = "filterWordList(this.value)"
            ),
            span(id = "live-filter-count", class = "live-filter-count", paste0(length(ALL_WORDS), " / ", length(ALL_WORDS), " salita"))
          ),
          azbar(),
          wordlist(ALL_WORDS, list_id = "dict-word-list")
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
          tags$a(href = "#dict", class = "btn-w secondary", onclick = go("nav", "dict"), "← Bumalik sa Karaniwang Tanawin"),
          tags$a(href = "#diksiyonaryo-spread", class = "btn-w", onclick = go("open", ALL_WORDS[1]), "Buksan ang Diksiyonaryo →")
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
              tags$td(
                `data-label` = "Salita",
                tags$a(
                  href = paste0("#salita-", gsub("[^a-z0-9]+", "-", tolower(w))),
                  class = "tbl-hero-word",
                  onclick = go("open", w),
                  e$salita
                ),
                span(class = "tbl-hero-meta", paste0(e$pantig, " • ", e$ipa))
              ),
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
        w_key <- cur()
        idx_w <- match(w_key, ALL_WORDS)
        if (is.na(idx_w)) idx_w <- 1L
        spread_num <- ceiling(idx_w / 2)
        total_spreads <- ceiling(length(ALL_WORDS) / 2)
        left_idx <- (spread_num - 1L) * 2L + 1L
        right_idx <- left_idx + 1L
        
        left_w <- ALL_WORDS[left_idx]
        right_w <- if (right_idx <= length(ALL_WORDS)) ALL_WORDS[right_idx] else NULL
        
        div(
          class = "dict-book-wrapper",
          div(
            class = "dict-book-toolbar",
            tags$a(href = "#dict", class = "btn-w secondary", onclick = go("nav", "dict"), "← Talaan ng mga Salita"),
            span(
              class = "dict-spread-indicator",
              paste0("Pahina ", left_idx, if (!is.null(right_w)) paste0("–", right_idx) else "", " ng ", length(ALL_WORDS), " • Diksiyonaryo ", spread_num, "/", total_spreads)
            ),
            div(
              class = "btn-group",
              style = "margin:0;",
              tags$button(
                type = "button",
                class = "btn-w secondary",
                onclick = turn_page_js("prev", "prev"),
                "‹ Nakaraang Pahina"
              ),
              tags$button(
                type = "button",
                class = "btn-w",
                onclick = turn_page_js("next", "next"),
                "Susunod na Pahina ›"
              )
            )
          ),
          
          # Interactive Mama Avatar sa Itaas ng Diksiyonaryo
          mama_interactive_header(WORDS[[left_w]]$salita, if (!is.null(right_w)) WORDS[[right_w]]$salita else NULL),
          
          div(
            id = "dict-book",
            class = "dict-book",
            render_dict_leaf(left_w, left_idx, "left-page"),
            if (!is.null(right_w)) {
              render_dict_leaf(right_w, right_idx, "right-page")
            } else {
              div(
                class = "dict-page right-page colophon-page",
                brand_logo(84),
                h3(style = "margin-top:16px;", "Wakas ng Talaan"),
                p(style = "max-width:34ch; color:var(--ink-secondary);", "Naabot mo na ang huling entri ng DMM (Diksiyonaryo ng Mama Mo). Maaari kang bumalik sa unang pahina upang muling basahin ang mga salita."),
                tags$button(
                  type = "button",
                  class = "btn-w",
                  onclick = turn_page_js("next", "1"),
                  "Bumalik sa Unang Pahina →"
                )
              )
            }
          ),
          div(
            class = "dict-footer-nav",
            tags$button(
              type = "button",
              class = "btn-w secondary",
              onclick = turn_page_js("prev", "prev"),
              "‹ Nakaraan"
            ),
            div(
              class = "dict-spread-pills",
              lapply(seq_len(total_spreads), function(sp) {
                l_i <- (sp - 1L) * 2L + 1L
                r_i <- min(l_i + 1L, length(ALL_WORDS))
                lbl <- if (l_i == r_i) as.character(l_i) else paste0(l_i, "-", r_i)
                tags$button(
                  type = "button",
                  class = if (sp == spread_num) "dict-pill active" else "dict-pill",
                  title = paste("Pumunta sa pahina", lbl),
                  onclick = turn_page_js(if (sp < spread_num) "prev" else "next", as.character(sp)),
                  lbl
                )
              })
            ),
            tags$button(
              type = "button",
              class = "btn-w",
              onclick = turn_page_js("next", "next"),
              "Susunod ›"
            )
          )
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
        p("Higit sa lahat, ipinapakita ng proyektong ito ang kahalagahan ng aktibong pagtatala at pagdodokumento ng mga kontemporaryong bokabularyo sa pamamagitan ng makabagong teknolohiya gaya ng R Shiny. Sa pamamagitan ng sistematikong leksikograpiya, napangangalagaan natin ang buhay na kasaysayan ng wikang Filipino at nabibibigyan ng boses ang malikhaing paraan ng pakikipag-ugnayan ng kasalukuyang henerasyon.")
      ),
      
      apendiks = {
        idx <- slide_idx()
        total <- length(APENDIKS_SLIDES)
        sl <- APENDIKS_SLIDES[[idx]]
        n_files <- length(sl$files)
        masonry_cls <- paste0("pinterest-masonry cols-", n_files)
        
        find_apendiks_img <- function(fname) {
          base <- sub("\\.[^.]+$", "", fname)
          cands <- unique(c(fname, paste0(base, c(".png", ".jpg", ".jpeg", ".webp"))))
          for (cand in cands) {
            if (file.exists(file.path("www", cand))) return(cand)
          }
          NULL
        }
        
        found_files <- vapply(sl$files, function(f) {
          res <- find_apendiks_img(f)
          if (is.null(res)) "" else res
        }, "")
        valid_files <- found_files[nzchar(found_files)]
        js_array <- if (length(valid_files)) {
          paste0("[", paste0("'", valid_files, "'", collapse = ","), "]")
        } else {
          "[]"
        }
        safe_slide_title <- gsub("'", "\\\\'", sl$title)
        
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
                class = masonry_cls,
                lapply(seq_along(sl$files), function(k) {
                  fname <- sl$files[k]
                  found <- found_files[k]
                  if (nzchar(found)) {
                    v_idx <- match(found, valid_files) - 1L
                    div(
                      class = "pin-card",
                      onclick = sprintf("openLightbox(%s, %d, '%s')", js_array, v_idx, safe_slide_title),
                      tags$img(src = found, alt = paste0(sl$title, " - Larawan ", k), loading = "lazy"),
                      div(class = "pin-card-cap", paste0("Screenshot #", k, " • Pindutin upang palakihin"))
                    )
                  } else {
                    div(
                      class = "pin-card missing",
                      div(class = "ph-kicker", "DOKUMENTASYON"),
                      strong(paste0("Screenshot #", k)),
                      tags$div(
                        style = "font-family: var(--font-mono); margin-top: 4px;",
                        paste0("www/", fname)
                      )
                    )
                  }
                })
              )
            ),
            div(
              style = "margin-top: 14px; text-align: center;",
              strong(sl$title),
              p(style = "margin: 4px 0 0; font-size: 0.92rem; color: var(--ink-secondary);", sl$caption)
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