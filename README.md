# 📖 DMM (Diksiyonaryo ng Mama Mo): Diksiyonaryo ng mga Bagong Salita ng Pilipino

[![Live Web App](https://img.shields.io/badge/Live%20Web%20App-Posit%20Connect%20Cloud-blue?style=for-the-badge)](https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/)

Ang **DMM (Diksiyonaryo ng Mama Mo)** ay isang interaktibo at responsive na **R + Shiny Digital Lexicon** na binuo bilang kahingian sa kursong **WIKA 1 (Seksyon B1)**. Itinatala at sinusuri nito ang 20 kontemporaryong neologismo at ekspresyon sa wikang Filipino na nakalap mula sa **TikTok**, **mga pangkatang chat (*group chats*)**, at **UPLB Freedom Wall**—kabilang ang mga bagong likhang kataga, binaligtad na pantig (*tadbaliks*), mga rehiyonal na salita, at mga hiram na salitang inangkop sa kultura at komunikasyong Pilipino.

🔗 **Live na Website:** [https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/](https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/)

---

## 👥 Mga May-Akda
- **Cale, Aaron Cohen**
- **Sta. Romana, Maria Mikaella**
- **Aggabao, May Richie**
- **Kurso at Seksyon:** WIKA 1 - B1

---

## 🧭 Gabay sa Paggamit ng Website (User Manual)

### 1. Panimulang Pahina (Cover Screen)
- Pagbukas ng website, sasalubungin ang bisita ng pambungad na pahina ng **DMM (Diksiyonaryo ng Mama Mo)** na may temang silid-aklatan (*bookshelf*), kasama ang logo at pamagat ng proyekto.
- Pindutin ang buton na **"Magpatuloy sa Diksiyonaryo →"** upang makapasok sa pangunahing leksikon.
- Maaaring pindutin ang logo ng **DMM (Diksiyonaryo ng Mama Mo)** sa kaliwang itaas na bahagi anumang oras upang bumalik sa panimulang pahina.

### 2. Pangunahing Menu (7 Bahagi ng Papel)
Nakaayos ang menu sa itaas na bahagi batay sa pitong akademikong bahagi ng pananaliksik:
- **I. Introduksyon:** Pagtalakay sa wika bilang buhay at dinamikong penomenon at ang kahalagahan ng leksikograpiya sa pagtatala ng mga neologismo sa lipunang Pilipino.
- **II. Metodolohiya:** Proseso ng pangangalap ng datos (*digital observation* at *crowdsourcing* mula sa TikTok, mga pangkatang chat, at UPLB Freedom Wall) at pamantayan sa pagsusuring lingguwistiko at kultural.
- **III. Ang Diksiyonaryo:** Ang pangunahing interaktibong leksikon na naglalaman ng maikling introduksyon, **Salita ng Araw**, alpabetikong talatuntunan (**A–Z**), pagsala ayon sa **Uri ng Salita** o **Kategorya**, at ang **Anyong Talahanayan** ng lahat ng 20 salita (*atecco, awit, baks, budol, charing, dogshow, forda, gets, keri, lodi, maasim, mamser, mema, ngani, nugagawen, OA, omsim, paldo, petiks,* at *yarn*).
- **IV. Suring-Kultural:** Malalimang pagsusuring kultural na nag-uugnay sa mga nakalap na neologismo sa humor, wikang LGBTQ+/Swardspeak, pagpasok ng mga rehiyonal na kataga, at digital na kultura ng lipunang Pilipino.
- **V. Konklusyon:** Paglalagom ng mga natuklasan at implikasyon nito sa pag-aaral at pag-unlad ng wikang Filipino.
- **VI. Apendiks:** Interaktibong **mala-carousel na galeriya** ng mga screenshot mula sa TikTok, mga pangkatang chat, at UPLB Freedom Wall bilang patunay ng pangangalap ng datos.
- **VII. Sanggunian:** Talaan ng mga sangguniang nakaayos sa **APA 7th Edition** at ang pahayag ng paghahayag sa paggamit ng AI (*AI Disclosure*).

### 3. Paghahanap, Audio, at Responsibong Karanasan (Laptop/PC at Mobile)
- **Search Bar at Keyboard Shortcut:** Mag-type ng salita o susing-salita sa kahon ng paghahanap (may awtomatikong *auto-complete*) o pindutin ang **`/`** sa keyboard upang direktang tumalon sa search bar. Maaaring pumili sa pagitan ng **Eksaktong salita** o **Hanapin sa kahulugan** (sa Filipino at Ingles).
- **Indibidwal na Pahina ng Salita:** Kapag pinindot ang alinmang salita, lilitaw ang buong pagsusuri nito:
  - Pagpapantig at Transkripsiyong Ponetiko (*IPA*)
  - **🔊 Pakinggan:** Pinapatugtog ang pasadyang rekording ng boses mula sa `www/<salita>.mp3` at awtomatikong gumagamit ng *Web Speech API* (`fil-PH`) bilang fallback kung wala pang nakalagay na MP3 file.
  - **☆ Idagdag sa Paborito:** Pag-save ng mahahalagang salita sa listahan ng **Mga Paborito** sa sidebar.
  - Larawan o ilustrasyon ng salita.
  - **Etimolohiya** (pinagmulan), **Kahulugan** sa Filipino at Ingles, **Suring-Kultural**, **Gamit sa Pangungusap**, **Kasingkahulugan**, at **Kasalungat**.
- **Disenyo para sa Desktop at Mobile:**
  - Sa **laptop/PC**, makikita ang kumpletong sidebar para sa **Mabilisang Pagtingin**, **Mga Huling Hinanap**, **Mga Paborito**, **Madilim na Mode** (*Dark Mode*), at pagbabago ng laki ng titik (**A−** / **A+**), na parehong naka-save sa *localStorage* ng browser.
  - Sa **mobile phone**, nagiging stacked cards ang talahanayan, maaaring i-swipe nang pahalang ang navigation bar at alpabetong A–Z, at may nakapirming **Mobile Bottom Dock** (*Salita, Talahanayan, Random, Tema*) sa ibaba ng screen.

---

## 💻 Paano Patakbuhin at I-deploy

### Lokal na Pagpapatakbo (R / RStudio)
1. I-clone o i-download ang repository na ito.
2. Buksan ang **R** o **RStudio** at tiyaking naka-install ang `shiny` package:
   ```r
   install.packages("shiny")
   ```
3. Buksan ang `app.R` sa RStudio at pindutin ang **"Run App"**, o patakbuhin sa R Console:
   ```r
   shiny::runApp("app.R")
   ```

### Pag-update sa Posit Connect Cloud
- Kapag nagdagdag ng mga bagong audio recording (`.mp3`), larawan sa `www/`, o R package, i-update ang `manifest.json` sa pamamagitan ng pagtakbo ng `rsconnect::writeManifest()` sa R Console at i-push ang mga pagbabago sa GitHub upang awtomatikong mag-redeploy ang app sa Posit Connect Cloud.

---

## 📁 Istraktura ng Repository

```text
diksyunaryo/
├── app.R                           # Pangunahing R Shiny application (UI, Server, at Datos ng 20 Salita)
├── manifest.json                   # Deployment manifest para sa Posit Connect Cloud
├── README.md                       # Kumpletong user manual at gabay sa proyekto
└── www/                            # Folder para sa custom audio (.mp3) at mga larawan/screenshots
    ├── ngani.mp3                   # Halimbawa ng custom voice recording para sa Pakinggan button
    ├── omsim.mp3
    ├── apendiks_tiktok.png         # Screenshot 1 para sa Apendiks carousel
    ├── apendiks_gc.png             # Screenshot 2 para sa Apendiks carousel
    ├── apendiks_freedom_wall.png   # Screenshot 3 para sa Apendiks carousel
    └── apendiks_talaan.png         # Screenshot 4 para sa Apendiks carousel
```

---

## 📄 Pagkilala
© 2026 Cale, Aaron Cohen | Sta. Romana, Maria Mikaella | Aggabao, May Richie (WIKA 1 - B1). Binuo bilang kahingian sa kursong WIKA 1.