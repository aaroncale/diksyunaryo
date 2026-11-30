# =====================================================================
# DIKSIYONARYO NG MGA BAGONG SALITA  -  R + Shiny
# Batay sa Panuto ng WIKA 1: Pagbuo ng Diksiyonaryo (Option A: Digital Lexicon)
#
# PAANO PATAKBUHIN ANG APP:
# 1. Siguraduhing naka-install ang 'shiny' package: install.packages("shiny")
# 2. Buksan ang file na ito sa RStudio at pindutin ang "Run App" sa itaas,
#    O i-type sa R Console: shiny::runApp("diksyunaryo.R")
# =====================================================================

library(shiny)

# =====================================================================
# [BAHAGI 1] PANGALAN NG WEBSITE, LOGO, AT MGA MAY-AKDA
# GABAY SA KA-GRUPO: Dito lang babaguhin ang pangalan ng site at logo.
# =====================================================================
SITE_NAME   <- "Aklat-Salita"                     # <- Palitan ng napagkasunduang pamagat ng website
SITE_TAG    <- "Diksiyonaryo ng mga Bagong Salita ng Pilipino" # <- Maikling paglalarawan sa ilalim ng pamagat
LOGO_IMG    <- NULL   # <- Kung may logo file (hal. "logo.png"), ilagay ito sa folder na "www/" at palitan ang NULL ng "logo.png"
LOGO_EMOJI  <- "📖"   # <- Ito ang lilitaw kung NULL ang LOGO_IMG
AUTHOR      <- "Cale, Aaron Cohen | Sta. Romana, Maria Mikaella | Aggabao, May Richie / WIKA 1 - B1" # <- Pangalan ng mga miyembro at seksyon
YEAR        <- format(Sys.Date(), "%Y") # <- Awtomatikong kinukuha ang kasalukuyang taon (huwag baguhin)

# =====================================================================
# [BAHAGI 2] DATOS NG 20 SALITA (DITO MAG-E-ENCODE NG MGA SALITA)
# =====================================================================
# GABAY SA KA-GRUPO SA PAG-ENCODE NG BAWAT SALITA:
# - Kopyahin lang ang isang buong bloke ng W(...) at idikit bago ang huling ")" ng WORDS <- list(...)
# - Siguraduhing may KUWIT ( , ) sa pagitan ng bawat W(...), MALIBAN sa pinakahuling salita sa listahan!
# - Gamitin ang panipi (" ") sa bawat teksto. Kung gagamit ng panipi sa loob ng pangungusap, gumamit ng single quote (' ').
#
# PAGKAKASUNOD-SUNOD NG MGA IMPORMASYON SA LOOB NG W(...):
#  1. salita      : Ang mismong bagong salita (hal. "marites")
#  2. pantig      : Pagpapantig gamit ang gitling o tuldok sa gitna (hal. "ma·ri·tes")
#  3. ipa         : Transkripsiyong ponetiko / bigkas (hal. "/maˈɾites/") -> I-verify sa diksiyonaryo/IPA generator
#  4. bahagi      : Bahagi ng Pananalita (hal. "Pangngalan (Noun)", "Pandiwa (Verb)", "Pang-uri (Adjective)", "Pandamdam")
#  5. kategorya   : Larangan o paksa (hal. "Social Media", "Relasyon", "Pananalapi", "Paglalaro", "Kultura")
#  6. kahulugan   : Depinisyon sa Filipino. Ilagay sa loob ng c("..."). Kung higit sa isa, paghiwalayin ng kuwit: c("Kahulugan 1.", "Kahulugan 2.")
#  7. english     : Salin ng kahulugan sa Ingles sa loob ng c("...")
#  8. halimbawa   : Aktwal na gamit ng salita sa pangungusap
#  9. syn         : Mga kasingkahulugan sa loob ng c("salita1", "salita2"). Kung wala, ilagay ang c()
# 10. ant         : Mga kasalungat sa loob ng c("salita1"). Kung wala, ilagay ang c()
# 11. etimolohiya : Pinagmulan ng salita at kung paano nabago ang baybay/anyo nito
# 12. kultura     : Suring-kultural (anong paniniwala, ugali, o antas ng lipunan ang kinakatawan nito?)
# 13. img         : Filename ng larawan na nasa loob ng "www/" folder (hal. "marites.jpg"). Kung wala pang larawan, ilagay ang NULL

W <- function(salita, pantig, ipa, bahagi, kategorya, kahulugan, english,
              halimbawa, syn = character(), ant = character(), etimolohiya, kultura, img = NULL)
  list(salita = salita, pantig = pantig, ipa = ipa, bahagi = bahagi, kategorya = kategorya,
       kahulugan = kahulugan, english = english, halimbawa = halimbawa,
       syn = syn, ant = ant, etimolohiya = etimolohiya, kultura = kultura, img = img)

WORDS <- list(
  # --- SALITA #1 ---
  W("marites",                                            # 1. Salita
    "ma·ri·tes",                                          # 2. Pantig
    "/maˈɾites/",                                         # 3. IPA (Bigkas)
    "Pangngalan (Noun)",                                  # 4. Bahagi ng Pananalita
    "Social Media",                                       # 5. Kategorya
    c("Isang tao na mahilig sumagap at magkalat ng mga balita o usap-usapan tungkol sa ibang tao o pangyayari."), # 6. Kahulugan (Filipino)
    c("A person fond of gathering and spreading gossip."), # 7. Kahulugan (Ingles)
    "Sa kulturang Pilipino, ang terminong marites ay naging simbolo ng mabilis na pagdaloy ng impormal na balita sa loob ng isang komunidad.", # 8. Halimbawa sa pangungusap
    c("tsismosa", "tsismoso"),                            # 9. Kasingkahulugan (Synonyms)
    c("tahimik"),                                         # 10. Kasalungat (Antonyms)
    "Pinagsamang pangalan na madalas ikabit sa mga tsismosa; naging tanyag sa social media noong pandemya.", # 11. Etimolohiya
    "Sinasalamin nito ang hilig ng mga Pilipino sa pakikipagkapwa-tao, ngunit sa isang distortadong paraan na pinalala ng bilis ng impormasyon sa internet.", # 12. Suring-Kultural
    img = "marites.png"),                                          # 13. Larawan (hal. img = "marites.jpg" -> ilagay ang file sa www/ folder)
  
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
    "Karaniwang iniuugnay sa 'asawa' sa salitang bakla/Taglish (i-verify sa sanggunian).",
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
    img = NULL) # <- TANDAAN: Walang kuwit pagkatapos ng pinakahuling W(...)!
  
  # ===================================================================
  # MAGDAGDAG PA NG 12 SALITA RITO UPANG MABUO ANG 20 SALITA:
  # Huwag kalimutang maglagay ng kuwit ( , ) pagkatapos ng "charot" sa itaas
  # kung magdaragdag kayo ng mga bagong W(...) sa ibaba nito!
  # ===================================================================
)

# Awtomatikong pag-aayos ng listahan (Huwag nang galawin ang bahaging ito)
names(WORDS) <- vapply(WORDS, function(w) tolower(w$salita), "")
ALL_WORDS <- sort(names(WORDS))
BAHAGI    <- sort(unique(unlist(lapply(WORDS, `[[`, "bahagi"))))
KATEGORYA <- sort(unique(unlist(lapply(WORDS, `[[`, "kategorya"))))

# Bilang ng paghahanap sa bawat salita
VIEWS <- new.env()
for (n in ALL_WORDS) assign(n, 0L, envir = VIEWS)

# =====================================================================
# [BAHAGI 3] MGA TULONG NA FUNCTION AT DISENYO (CSS & JAVASCRIPT)
# PAALALA SA KA-GRUPO: Huwag nang baguhin ang bahaging ito maliban kung
# magpapalit ng kulay ng tema sa :root{...}
# =====================================================================
go    <- function(id, val) sprintf("Shiny.setInputValue('%s','%s',{priority:'event'});return false;", id, val)
wlink <- function(w, cls = "wlink") tags$a(href = "#", class = cls, onclick = go("open", w), w)
chip  <- function(label, val) tags$a(href = "#", class = "chip", onclick = go("flt", val), label)

# Function na nagpapakita ng larawan kung mayroon, o placeholder box kung wala pa
word_media <- function(e, thumb = FALSE) {
  fname <- paste0(gsub("[^a-z0-9]+", "_", tolower(e$salita)), ".jpg")
  if (!is.null(e$img) && nzchar(e$img)) {
    div(class = if (thumb) "w-thumb" else "w-imgbox",
        tags$img(src = e$img, alt = e$salita))
  } else {
    div(class = if (thumb) "w-thumb placeholder" else "w-imgbox placeholder",
        span("🖼️"),
        div(strong("Larawan: "), e$salita),
        if (!thumb) tags$small(paste0("Ilagay ang larawan sa www/", fname, " at itakda ang img = \"", fname, "\"")))
  }
}

CSS <- "
:root{--wood:#2e1a10;--wood2:#4a2a18;--parch:#f1e2bd;--ink:#3a2412;--gold:#c8903a;--card:#f1e2bd;--fs:16px}
body.dark{--parch:#2a1a12;--ink:#ecdcb8;--card:#2a1a12;--wood:#120a06;--wood2:#24140c}
html{font-size:var(--fs)}
body{margin:0;background:radial-gradient(circle at top,var(--wood2),var(--wood));color:var(--ink);font-family:Georgia,'Times New Roman',serif}
a{color:inherit}

/* WELCOME / COVER SCREEN (Unang makikita pagbukas ng site) */
.cover{min-height:100vh;display:flex;flex-direction:column;align-items:center;justify-content:center;text-align:center;padding:24px;background:radial-gradient(circle at center,#4b2916 0%,#1a0d06 100%);color:#fff3d6}
.cover-box{max-width:650px;padding:48px 36px;border:4px double var(--gold);border-radius:16px;background:rgba(26,13,6,.75);box-shadow:0 16px 48px rgba(0,0,0,.75)}
.cover-logo{font-size:5rem;margin-bottom:12px;line-height:1}
.cover-logo img{max-height:130px;margin-bottom:10px}
.cover-title{font-size:3.2rem;letter-spacing:3px;margin:0 0 28px;color:#fff3d6;text-shadow:2px 2px 10px #000}
.btn-enter{background:var(--gold);color:#1a0d06;border:2px solid #fff3d6;padding:14px 40px;font-size:1.25rem;font-family:inherit;font-weight:bold;border-radius:8px;cursor:pointer;letter-spacing:1px;transition:transform .15s,background .15s}
.btn-enter:hover{background:#e0a84b;transform:scale(1.04)}

/* HEADER & NAVIGATION */
.top{background:linear-gradient(#f3e4bf,#d9c08a);border-bottom:4px solid #6b3e20;display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;padding:10px 22px;gap:12px;color:#3a2412}
body.dark .top{background:linear-gradient(#3a2414,#1c0f08);color:#ecdcb8}
.logo{font-size:1.5rem;font-weight:bold;text-decoration:none;display:flex;align-items:center;gap:8px}
.logo img{height:38px}
.nav{display:flex;flex-wrap:wrap;gap:4px}
.nav a{margin:0 6px;text-decoration:none;font-weight:bold;font-size:.88rem;padding:5px 6px;border-radius:4px;border-bottom:2px solid transparent}
.nav a:hover,.nav a.active{border-color:var(--gold);background:rgba(200,144,58,.18)}

/* HERO / SEARCH */
.hero{text-align:center;padding:34px 16px 26px;background:repeating-linear-gradient(90deg,#3b2012 0 38px,#4b2916 38px 74px,#2c170d 74px 110px,#583018 110px 140px);border-bottom:6px solid #1a0d06;box-shadow:inset 0 -40px 60px rgba(0,0,0,.6)}
.hero h1{color:#fff3d6;font-size:2.3rem;letter-spacing:2px;margin:0;text-shadow:2px 2px 8px #000}
.hero p{color:#e8cf9d;margin:6px 0 16px}
.searchbox{max-width:680px;margin:auto;background:var(--parch);border:3px double var(--gold);border-radius:10px;padding:12px 16px 2px;color:var(--ink)}
.searchbox .form-group{margin-bottom:8px}.searchbox label{display:none}
.searchbox .radio-inline{margin-right:14px;font-size:.9rem}
.selectize-input{font-size:1.05rem!important;padding:9px!important}

/* LAYOUT & CARDS */
.wrap{max-width:1180px;margin:22px auto;padding:0 14px;display:grid;grid-template-columns:1fr 270px;gap:20px}
@media(max-width:850px){.wrap{grid-template-columns:1fr}}
.card{background:var(--card);color:var(--ink);border:2px solid var(--gold);border-radius:8px;padding:20px 24px;margin-bottom:18px;box-shadow:0 4px 14px rgba(0,0,0,.5);background-image:linear-gradient(rgba(255,255,255,.05),rgba(0,0,0,.05))}
.card h2{margin-top:0;font-variant:small-caps;border-bottom:1px dotted var(--gold);padding-bottom:6px}
.sec-tag{font-size:.8rem;text-transform:uppercase;letter-spacing:1.5px;color:#8a4b12;font-weight:bold}
body.dark .sec-tag{color:#e0a85a}
.wotd .big{font-size:2.2rem;font-weight:bold}
.wotd-grid{display:grid;grid-template-columns:160px 1fr;gap:16px;align-items:center}
@media(max-width:600px){.wotd-grid{grid-template-columns:1fr}}

/* IMAGE & PLACEHOLDER */
.w-imgbox{margin:14px 0;border:2px solid var(--gold);border-radius:8px;overflow:hidden;background:rgba(0,0,0,.04);text-align:center}
.w-imgbox img{width:100%;max-height:360px;object-fit:cover;display:block}
.w-imgbox.placeholder{border-style:dashed;padding:30px 16px;color:#7a5a32;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:6px}
.w-imgbox.placeholder span{font-size:2rem}
body.dark .w-imgbox.placeholder{color:#cbb082;background:rgba(255,255,255,.03)}
.w-thumb{border:2px solid var(--gold);border-radius:6px;overflow:hidden;height:130px;display:flex;flex-direction:column;align-items:center;justify-content:center;text-align:center;background:rgba(0,0,0,.04)}
.w-thumb img{width:100%;height:100%;object-fit:cover;display:block}
.w-thumb.placeholder{border-style:dashed;padding:10px;font-size:.82rem;color:#7a5a32;gap:4px}
.w-thumb.placeholder span{font-size:1.5rem}
body.dark .w-thumb.placeholder{color:#cbb082}

/* CONTROLS & TABLES */
.az a{display:inline-block;width:2.1rem;line-height:2.1rem;text-align:center;margin:2px;background:var(--wood2);color:#f1e2bd;border-radius:4px;text-decoration:none;font-weight:bold}
.az a:hover,.az a.on{background:var(--gold);color:#000}.az a.off{opacity:.35}
.chip{display:inline-block;margin:3px;padding:3px 12px;border:1px solid var(--gold);border-radius:14px;text-decoration:none;font-size:.9rem}
.chip:hover{background:var(--gold);color:#000}
.wlink{font-weight:bold;color:#8a4b12;text-decoration:underline dotted}body.dark .wlink{color:#e0a85a}
.btn-w{background:var(--gold);color:#1a0d06;border:0;padding:6px 14px;border-radius:5px;cursor:pointer;font-weight:bold;margin:3px;text-decoration:none;display:inline-block}
.hw{font-size:2.8rem;font-weight:bold;margin:0}.syl{color:#8a6a3a;font-size:1.25rem}.ipa{font-family:'Lucida Sans Unicode',sans-serif}
.pos{display:inline-block;background:var(--wood2);color:#f1e2bd;padding:2px 10px;border-radius:4px;font-style:italic}
.ex{border-left:3px solid var(--gold);padding-left:10px;font-style:italic;margin:6px 0}
.side h3{margin:0 0 6px;font-size:1.05rem}
.dict-tbl{width:100%;border-collapse:collapse;margin-top:12px;font-size:.92rem}
.dict-tbl th,.dict-tbl td{border:1px solid var(--gold);padding:8px 10px;text-align:left;vertical-align:top}
.dict-tbl th{background:var(--wood2);color:#f1e2bd}
.apa-list li{margin-bottom:10px;padding-left:2em;text-indent:-2em}
.guide-note{background:rgba(200,144,58,.15);border-left:4px solid var(--gold);padding:10px 14px;margin-bottom:14px;font-size:.92rem}

/* FOOTER */
.foot{background:#1a0d06;color:#d9c08a;padding:22px;text-align:center;border-top:4px solid #6b3e20;font-size:.9rem}
.foot a{color:#f1e2bd;margin:0 8px}
"

JS <- "
function bigkas(t){ // Audio pronunciation gamit ang browser speech synthesis
  var u=new SpeechSynthesisUtterance(t);u.lang='fil-PH';u.rate=.8;speechSynthesis.cancel();speechSynthesis.speak(u);}
function fs(d){var s=parseFloat(getComputedStyle(document.documentElement).getPropertyValue('--fs'))||16;
  document.documentElement.style.setProperty('--fs',Math.min(24,Math.max(12,s+d))+'px');}
"

# =====================================================================
# [BAHAGI 4] USER INTERFACE (UI)
# =====================================================================
ui <- fluidPage(
  title = SITE_NAME,
  tags$head(tags$style(HTML(CSS)), tags$script(HTML(JS))),
  uiOutput("app_shell")
)

# =====================================================================
# [BAHAGI 5] SERVER AT MGA NILALAMAN NG BAWAT TAB
# GABAY SA KA-GRUPO: Sa ibabang bahagi (output$main), hanapin ang mga
# seksyong Introduksyon, Metodolohiya, Ang Diksiyonaryo, Suring-Kultural,
# Konklusyon, Apendiks, at Sanggunian upang ilagay ang inyong mga talata.
# =====================================================================
server <- function(input, output, session) {
  entered <- reactiveVal(FALSE) # FALSE = Cover screen muna ang ipapakita
  page    <- reactiveVal("dict") # Unang tab pagkatapos pindutin ang "Magpatuloy"
  cur     <- reactiveVal(NULL)
  flt     <- reactiveVal(NULL)
  letter  <- reactiveVal(substr(ALL_WORDS[1], 1, 1))
  results <- reactiveVal(character())
  recent  <- reactiveVal(character())
  favs    <- reactiveVal(character())
  
  # Kapag pinindot ang "Magpatuloy" sa Cover Screen
  observeEvent(input$enter_app, {
    entered(TRUE)
    page("dict")
  })
  # Kapag pinindot ang Logo sa header para bumalik sa Cover Screen
  observeEvent(input$back_cover, {
    entered(FALSE)
  })
  
  # Auto-complete ng search bar
  observe({
    if (entered()) {
      updateSelectizeInput(session, "q", choices = ALL_WORDS, server = TRUE)
    }
  })
  
  # Pagbubukas ng pahina ng isang salita
  open_word <- function(w) {
    w <- tolower(w); if (!w %in% ALL_WORDS) return()
    assign(w, get(w, envir = VIEWS) + 1L, envir = VIEWS)
    recent(head(unique(c(w, recent())), 8)); cur(w); page("entry")
  }
  show_list <- function(ws, title) { results(ws); flt(title); page("list") }
  
  # Navigation events
  observeEvent(input$nav, {
    p <- input$nav
    if (p == "random") open_word(sample(ALL_WORDS, 1)) else page(p)
  })
  observeEvent(input$open, open_word(input$open))
  observeEvent(input$letter, { letter(input$letter); page("az") })
  observeEvent(input$flt, {
    kind <- sub(":.*", "", input$flt); val <- sub("^[^:]*:", "", input$flt)
    ws <- Filter(function(w) if (kind == "pos") grepl(val, w$bahagi, fixed = TRUE) else w$kategorya == val, WORDS)
    show_list(names(ws), val)
  })
  observeEvent(input$q, {
    q <- tolower(trimws(input$q)); if (!nzchar(q)) return()
    if (input$mode == "exact" && q %in% ALL_WORDS) open_word(q) else {
      hit <- Filter(function(w) {
        txt <- if (input$mode == "meaning") paste(w$kahulugan, w$english, collapse = " ") else w$salita
        grepl(q, tolower(txt), fixed = TRUE) }, WORDS)
      show_list(names(hit), paste0("Resulta para sa \"", q, "\""))
    }
    updateSelectizeInput(session, "q", selected = "")
  }, ignoreInit = TRUE)
  observeEvent(input$fav, {
    w <- cur(); favs(if (w %in% favs()) setdiff(favs(), w) else c(favs(), w))
  })
  
  # Salita ng Araw (nagpapalit araw-araw)
  wotd <- function() ALL_WORDS[(as.integer(Sys.Date()) %% length(ALL_WORDS)) + 1]
  
  wcard <- function(w, big = FALSE) {
    e <- WORDS[[w]]
    div(class = "card wotd",
        div(class = "wotd-grid",
            word_media(e, thumb = TRUE),
            div(div(class = if (big) "big" else "", e$salita),
                span(class = "pos", e$bahagi), span(class = "chip", e$kategorya),
                p(e$kahulugan[1]),
                tags$a(href = "#", class = "btn-w", onclick = go("open", w), "Basahin ang Buong Pagsusuri →"))))
  }
  azbar <- function() {
    has <- unique(toupper(substr(ALL_WORDS, 1, 1)))
    div(class = "az", lapply(LETTERS, function(L)
      tags$a(href = "#", class = if (L %in% has) "" else "off", onclick = go("letter", L), L)))
  }
  wordlist <- function(ws) if (!length(ws)) p("Walang nahanap na salita.") else
    tags$ul(lapply(ws, function(w) tags$li(wlink(w), " (", WORDS[[w]]$bahagi, ") — ", WORDS[[w]]$kahulugan[1])))
  
  output$recent <- renderUI(if (!length(recent())) em("Wala pa.") else div(lapply(recent(), function(w) div(wlink(w)))))
  output$favs   <- renderUI(if (!length(favs())) em("Wala pang paborito.") else div(lapply(favs(), function(w) div(wlink(w)))))
  
  # ---------- SHELL NG WEBSITE (COVER SCREEN vs. PANGUNAHING WEBSITE) ----------
  output$app_shell <- renderUI({
    if (!entered()) {
      # UNANG MAKIKITA NG USER: Logo, Pamagat ng Website, at "Magpatuloy" lamang
      div(class = "cover",
          div(class = "cover-box",
              div(class = "cover-logo",
                  if (is.null(LOGO_IMG)) LOGO_EMOJI else tags$img(src = LOGO_IMG, alt = SITE_NAME)),
              h1(class = "cover-title", SITE_NAME),
              tags$button(class = "btn-enter", onclick = go("enter_app", "1"), "Magpatuloy →")))
    } else {
      # PANGUNAHING WEBSITE (7 Bahagi ng Papel batay sa panuto)
      tagList(
        div(class = "top",
            tags$a(class = "logo", href = "#", onclick = go("back_cover", "1"),
                   if (is.null(LOGO_IMG)) span(LOGO_EMOJI) else tags$img(src = LOGO_IMG), SITE_NAME),
            div(class = "nav",
                tags$a(href = "#", onclick = go("nav", "intro"),      "I. Introduksyon"),
                tags$a(href = "#", onclick = go("nav", "metodo"),     "II. Metodolohiya"),
                tags$a(href = "#", onclick = go("nav", "dict"),       "III. Ang Diksiyonaryo"),
                tags$a(href = "#", onclick = go("nav", "kultural"),   "IV. Suring-Kultural"),
                tags$a(href = "#", onclick = go("nav", "konklusyon"), "V. Konklusyon"),
                tags$a(href = "#", onclick = go("nav", "apendiks"),   "VI. Apendiks"),
                tags$a(href = "#", onclick = go("nav", "sanggunian"), "VII. Sanggunian"))),
        div(class = "hero",
            h1(SITE_NAME), p(SITE_TAG),
            div(class = "searchbox",
                selectizeInput("q", NULL, choices = NULL, width = "100%",
                               options = list(placeholder = "Maghanap ng salita o kahulugan…",
                                              create = TRUE, maxOptions = 8, openOnFocus = FALSE)),
                radioButtons("mode", NULL, inline = TRUE,
                             c("Eksaktong salita" = "exact", "Hanapin sa kahulugan" = "meaning")))),
        div(class = "wrap",
            uiOutput("main"),
            div(class = "side",
                div(class = "card", h3("📚 Mabilisang Pagtingin"),
                    tags$button(class = "btn-w", onclick = go("nav", "dict"), "Lahat ng Salita"),
                    tags$button(class = "btn-w", onclick = go("nav", "table"), "Anyong Talahanayan"),
                    tags$button(class = "btn-w", onclick = go("nav", "random"), "Random na Salita")),
                div(class = "card", h3("🕑 Mga Huling Hinanap"), uiOutput("recent")),
                div(class = "card", h3("⭐ Mga Paborito"), uiOutput("favs")),
                div(class = "card", h3("🎨 Pagbasa"),
                    tags$label(tags$input(type = "checkbox", onchange = "document.body.classList.toggle('dark')"), " Madilim na Mode"),
                    br(), "Laki ng titik: ",
                    tags$button(class = "btn-w", onclick = "fs(-1)", "A−"),
                    tags$button(class = "btn-w", onclick = "fs(1)", "A+")))),
        div(class = "foot",
            div(tags$a(href = "#", onclick = go("nav", "intro"),      "I. Introduksyon"),
                tags$a(href = "#", onclick = go("nav", "metodo"),     "II. Metodolohiya"),
                tags$a(href = "#", onclick = go("nav", "dict"),       "III. Ang Diksiyonaryo"),
                tags$a(href = "#", onclick = go("nav", "kultural"),   "IV. Suring-Kultural"),
                tags$a(href = "#", onclick = go("nav", "konklusyon"), "V. Konklusyon"),
                tags$a(href = "#", onclick = go("nav", "apendiks"),   "VI. Apendiks"),
                tags$a(href = "#", onclick = go("nav", "sanggunian"), "VII. Sanggunian")),
            p("Proyekto sa WIKA 1: Pagbuo ng Diksiyonaryo ng mga Neologismo (Option A: Ang Digital Lexicon)."),
            p(paste0("© ", YEAR, " ", AUTHOR, ". Lahat ng karapatan ay nakalaan.")))
      )
    }
  })
  
  # ===================================================================
  # NILALAMAN NG BAWAT TAB (DITO MAG-E-ENCODE NG MGA SANAYSAY AT DATOS)
  # ===================================================================
  output$main <- renderUI({
    switch(page(),
           
           # -----------------------------------------------------------
           # UNANG BAHAGI: INTRODUKSYON (500 o higit pang salita)
           # GABAY: Magdagdag ng p("...") para sa bawat bagong talata.
           # Siguraduhing may kuwit ( , ) sa dulo ng bawat p(...) maliban sa huli.
           # -----------------------------------------------------------
           intro = div(class = "card",
                       div(class = "sec-tag", "Unang Bahagi"),
                       h2("Introduksyon"),
                       div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                           "Introduksyon tungkol sa wika at kahalagahan ng pagtatala ng mga salita sa isang lipunan (500 o higit pang salita)."),
                       # --- I-EDIT MULA RITO ---
                       p("Ang wika ay isang buhay at dinamikong panlipunang penomenon na patuloy na nagbabago kasabay ng pag-unlad ng teknolohiya, kultura, at karanasan ng mga taong gumagamit nito. Sa konteksto ng makabagong panahon, ang mabilis na daloy ng impormasyon sa social media at internet ay nagbunsod ng pagsibol ng mga neologismo—mga bagong likhang salita, mga hiram na salitang inangkop sa ortograpiya at ponolohiyang Filipino, at mga lumang salitang binigyan ng panibagong kahulugan."),
                       p("[Idagdag dito ang ikalawang talata ng Introduksyon...]"),
                       p("[Idagdag dito ang ikatlong talata ng Introduksyon...]")
                       # --- HANGGANG DITO ---
           ),
           
           # -----------------------------------------------------------
           # IKALAWANG BAHAGI: METODOLOHIYA (200 o higit pang salita)
           # GABAY: Ipaliwanag kung paano kinalap ang mga salita at kung sino/ano ang sources.
           # -----------------------------------------------------------
           metodo = div(class = "card",
                        div(class = "sec-tag", "Ikalawang Bahagi"),
                        h2("Metodolohiya"),
                        div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                            "Ipaliwanag kung paano kinalap ang mga salita at kung sino o ano ang inyong mga pinagkunan / sources (200 o higit pang salita)."),
                        # --- I-EDIT MULA RITO ---
                        p("[Ilagay rito ang pambungad na talata ng Metodolohiya...]"),
                        tags$ul(
                          tags$li(strong("1. Pangangalap ng Datos (Crowdsourcing / Archival): "),
                                  "Paggamit ng Google Forms, online polls (X/Twitter, Facebook Groups), at pagmamasid sa mga plataporma ng social media upang makakalap ng mga salitang madalas gamitin ng mga mag-aaral at komunidad."),
                          tags$li(strong("2. Pagpili at Pagsusuri (Linguistic Analysis): "),
                                  "Mula sa mga nakalap, pumili ng 20 pinakamahalagang salita at sinuri ang mga ito gamit ang lente ng Wika (pagbabago sa baybay/estruktura, pinagmulan, bahagi ng pananalita) at Kaugnayan sa Kultura at Lipunan."),
                          tags$li(strong("3. Presentasyon (Digital Lexicon): "),
                                  "Inayos ang mga nakalap na salita sa isang interaktibong website gamit ang R Shiny."))
                        # --- HANGGANG DITO ---
           ),
           
           # -----------------------------------------------------------
           # IKATLONG BAHAGI: ANG DIKSIYONARYO
           # GABAY: I-edit ang Maikling Introduksyon (100+ salita) sa ibaba.
           # Ang listahan ng mga salita ay awtomatikong kinukuha sa WORDS sa itaas.
           # -----------------------------------------------------------
           dict = tagList(
             div(class = "card",
                 div(class = "sec-tag", "Ikatlong Bahagi"),
                 h2("Ang Diksiyonaryo: Maikling Introduksyon"),
                 div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                     "Maikling introduksyon sa pagbuo ng diksiyonaryo bago i-present ang 20 nakalap na salita (100 o higit pang salita)."),
                 # --- I-EDIT MULA RITO ---
                 p("Ang bahaging ito ay naglalaman ng kalipunan ng mga neologismong nakalap at sinuri ng aming pangkat. Bawat salita ay nilapatan ng masusing pagsusuring lingguwistiko at kultural—kabilang ang bahagi ng pananalita, etimolohiya, kahulugan sa Filipino at Ingles, suring-kultural, at aktwal na gamit sa pangungusap—upang higit na maunawaan ang konteksto ng paggamit nito sa kasalukuyang lipunang Pilipino."),
                 p("[Maaaring dagdagan pa ng isang maikling talata upang umabot sa 100 o higit pang salita...]")
                 # --- HANGGANG DITO ---
             ),
             div(class = "card", h2("Salita ng Araw"), wcard(wotd(), TRUE)),
             div(class = "card",
                 div(style = "display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;",
                     h2(style = "border:none;margin:0;", paste0("Talaan ng mga Salita (", length(ALL_WORDS), "/20)")),
                     tags$a(href = "#", class = "btn-w", onclick = go("nav", "table"), "Tingnan sa Anyong Talahanayan →")),
                 azbar(),
                 wordlist(ALL_WORDS)),
             div(class = "card", h2("Salain Ayon sa Uri ng Salita"), lapply(BAHAGI, function(b) chip(b, paste0("pos:", b)))),
             div(class = "card", h2("Salain Ayon sa Kategorya / Larangan"), lapply(KATEGORYA, function(k) chip(k, paste0("cat:", k))))),
           
           # ANYONG TALAHANAYAN NG DIKSIYONARYO (Awtomatikong nabubuo mula sa WORDS)
           table = div(class = "card",
                       div(class = "sec-tag", "Ikatlong Bahagi — Anyong Talahanayan"),
                       h2("Buong Listahan ng mga Salita"),
                       tags$a(href = "#", class = "btn-w", onclick = go("nav", "dict"), "← Bumalik sa Karaniwang Tanawin"),
                       tags$table(class = "dict-tbl",
                                  tags$thead(tags$tr(
                                    tags$th("Salita"), tags$th("Bahagi ng Pananalita"), tags$th("Etimolohiya"),
                                    tags$th("Kahulugan"), tags$th("Suring-Kultural"), tags$th("Gamit sa Pangungusap"))),
                                  tags$tbody(lapply(ALL_WORDS, function(w) {
                                    e <- WORDS[[w]]
                                    tags$tr(
                                      tags$td(wlink(w)),
                                      tags$td(e$bahagi),
                                      tags$td(e$etimolohiya),
                                      tags$td(paste(e$kahulugan, collapse = " ")),
                                      tags$td(e$kultura),
                                      tags$td(em(e$halimbawa)))
                                  })))),
           
           az = div(class = "card", h2(paste("Mga salitang nagsisimula sa", toupper(letter()))), azbar(),
                    wordlist(ALL_WORDS[toupper(substr(ALL_WORDS, 1, 1)) == toupper(letter())])),
           list = div(class = "card", h2(flt()), wordlist(results())),
           
           # INDIBIDWAL NA ENTRY NG SALITA (Awtomatikong ipinapakita ang bawat salita sa WORDS)
           entry = {
             e <- WORDS[[cur()]]
             div(class = "card",
                 tags$a(href = "#", class = "btn-w", onclick = go("nav", "dict"), "← Bumalik sa Diksiyonaryo"),
                 div(class = "hw", e$salita), div(class = "syl", e$pantig),
                 p(span(class = "ipa", e$ipa),
                   tags$button(class = "btn-w", onclick = sprintf("bigkas('%s')", e$salita), "🔊 Pakinggan"),
                   tags$button(class = "btn-w", onclick = go("fav", as.character(runif(1))),
                               if (cur() %in% favs()) "★ Alisin sa Paborito" else "☆ Idagdag sa Paborito")),
                 span(class = "pos", e$bahagi), span(class = "chip", e$kategorya),
                 word_media(e, thumb = FALSE),
                 h3("Etimolohiya (Pinagmulan)"), p(e$etimolohiya),
                 h3("Kahulugan"), tags$ol(lapply(e$kahulugan, tags$li)),
                 h3("Definition (Ingles)"), tags$ol(lapply(e$english, tags$li)),
                 h3("Suring-Kultural"), p(e$kultura),
                 h3("Gamit sa Pangungusap"), div(class = "ex", e$halimbawa),
                 h3("Kasingkahulugan"), if (length(e$syn)) lapply(e$syn, function(s) if (s %in% ALL_WORDS) wlink(s, "chip") else span(class = "chip", s)) else em("—"),
                 h3("Kasalungat"),      if (length(e$ant)) lapply(e$ant, function(s) if (s %in% ALL_WORDS) wlink(s, "chip") else span(class = "chip", s)) else em("—"))
           },
           
           # -----------------------------------------------------------
           # IKAAPAT NA BAHAGI: SURING-KULTURAL (800–1,000 salita)
           # GABAY: Magdagdag ng maraming p("...") para sa bawat talata ng sanaysay.
           # -----------------------------------------------------------
           kultural = div(class = "card",
                          div(class = "sec-tag", "Ikaapat na Bahagi"),
                          h2("Suring-Kultural"),
                          div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                              "Isang sanaysay (800–1,000 salita) na nag-uugnay sa mga salitang nahanap sa kasalukuyang kalagayan ng lipunang Pilipino."),
                          # --- I-EDIT MULA RITO ---
                          p("[Talata 1: Panimula ng Suring-Kultural...]"),
                          p("[Talata 2: Pagsusuri sa mga salitang may kaugnayan sa Social Media at Teknolohiya...]"),
                          p("[Talata 3: Pagsusuri sa wika ng kabataan, LGBTQ+, at antas ng lipunan...]"),
                          p("[Talata 4: Paglalagom ng sanaysay...]")
                          # --- HANGGANG DITO ---
           ),
           
           # -----------------------------------------------------------
           # IKALIMANG BAHAGI: KONKLUSYON
           # GABAY: Ilagay ang maikling paglalagom ng mga natuklasan.
           # -----------------------------------------------------------
           konklusyon = div(class = "card",
                            div(class = "sec-tag", "Ikalimang Bahagi"),
                            h2("Konklusyon"),
                            div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                                "Maikling konklusyon ukol sa mga natuklasan mula sa binuong diksiyonaryo."),
                            # --- I-EDIT MULA RITO ---
                            p("[Ilagay rito ang unang talata ng Konklusyon...]"),
                            p("[Ilagay rito ang huling talata ng Konklusyon...]")
                            # --- HANGGANG DITO ---
           ),
           
           # -----------------------------------------------------------
           # IKAANIM NA BAHAGI: APENDIKS (Patunay ng Crowdsourcing)
           # GABAY SA PAGLALAGAY NG SCREENSHOT:
           # 1. Ilagay ang screenshot sa folder na "www/" (hal. "survey1.png")
           # 2. Alisin ang "#" sa unahan ng tags$img(...) sa ibaba at palitan ang filename.
           # -----------------------------------------------------------
           apendiks = div(class = "card",
                          div(class = "sec-tag", "Ikaanim na Bahagi"),
                          h2("Apendiks: Patunay ng Crowdsourcing"),
                          div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                              "Mga screenshot ng survey (Google Forms), polls, o posts bilang ebidensya ng pakikilahok ng komunidad."),
                          # --- I-EDIT MULA RITO ---
                          p("Narito ang mga patunay ng aming pangangalap ng datos mula sa Google Forms at social media polls:"),
                          # Alisin ang "#" sa susunod na linya kapag may screenshot na sa www/ folder:
                          # tags$img(src = "survey1.png", style = "max-width:100%; border:2px solid #c8903a; border-radius:6px; margin:10px 0;"),
                          p("[Maaari ring maglagay ng link sa Google Form o buod ng mga sagot dito...]")
                          # --- HANGGANG DITO ---
           ),
           
           # -----------------------------------------------------------
           # IKAPITONG BAHAGI: SANGGUNIAN (APA 7th Edition) + AI DISCLOSURE
           # GABAY: Kopyahin ang tags$li("...") para sa bawat sanggunian.
           # -----------------------------------------------------------
           sanggunian = div(class = "card",
                            div(class = "sec-tag", "Ikapitong Bahagi"),
                            h2("Sanggunian (APA 7th Edition)"),
                            div(class = "guide-note", strong("Panuto sa Nilalaman: "),
                                "Itala ang lahat ng sangguniang ginamit (journal article, aklat, balita, dokumentaryo, panayam, atbp.) gamit ang APA Format 7th Edition."),
                            # --- I-EDIT MULA RITO ---
                            tags$ul(class = "apa-list",
                                    tags$li("Apelyido, I. N. (Taon). Pamagat ng aklat o artikulo. Tagapaglathala / URL."),
                                    tags$li("Apelyido, I. N. (Taon). Pamagat ng ikalawang sanggunian. Tagapaglathala / URL.")
                            ),
                            # --- HANGGANG DITO ---
                            hr(),
                            h3("Paghahayag ng Paggamit ng AI (AI Disclosure)"),
                            p("Alinsunod sa Etika at Integridad ng Pananaliksik, ipinapahayag ng mga may-akda na ang Artificial Intelligence (AI) ay ginamit lamang bilang pantulong sa pagbuo ng estruktura ng code (R Shiny) at pagpapakinis ng wika, habang ang pangangalap, pagpili, at pagsusuri ng mga datos ay isinagawa ng mga mag-aaral."))
    )
  })
}

shinyApp(ui, server)