# 📖 Aklat-Salita: Diksiyonaryo ng mga Bagong Salita ng Pilipino

[![Live Web App](https://img.shields.io/badge/Live%20Web%20App-Posit%20Connect%20Cloud-blue?style=for-the-badge)](https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/)

Ang **Aklat-Salita** ay isang interaktibong **R + Shiny Digital Lexicon** na binuo bilang kahingian sa kursong **WIKA 1 (Seksyon B1)**. Itinatala at sinusuri nito ang 20 kontemporaryong neologismo sa wikang Filipino—mga bagong likhang salita, mga hiram na salitang inangkop sa gamit ng mga Pilipino, at mga lumang salitang binigyan ng panibagong kahulugan sa konteksto ng teknolohiya, kultura sa internet, at makabagong lipunang Pilipino.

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
- Pagbukas ng website, sasalubungin ang bisita ng pambungad na pahina ng **Aklat-Salita** na may temang silid-aklatan (*bookshelf*), kasama ang logo at pamagat ng proyekto.
- Pindutin ang buton na **"Magpatuloy →"** upang makapasok sa pangunahing diksiyonaryo.
- Maaaring pindutin ang logo ng **Aklat-Salita** sa kaliwang itaas na bahagi anumang oras upang bumalik sa panimulang pahina.

### 2. Pangunahing Menu (7 Bahagi ng Papel)
Nakaayos ang menu sa itaas na bahagi batay sa pitong akademikong bahagi ng pananaliksik:
- **I. Introduksyon:** Pagtalakay sa wika bilang buhay at dinamikong penomenon at ang kahalagahan ng pagtatala ng mga neologismo sa lipunan.
- **II. Metodolohiya:** Proseso ng pangangalap ng datos (*crowdsourcing* gamit ang Google Forms at mga poll sa social media) at pamantayan sa pagsusuring lingguwistiko at kultural.
- **III. Ang Diksiyonaryo:** Ang pangunahing interaktibong leksikon na naglalaman ng maikling introduksyon, **Salita ng Araw**, alpabetikong talatuntunan (**A–Z**), pagsala ayon sa **Uri ng Salita** o **Kategorya**, at ang **Anyong Talahanayan** ng lahat ng 20 salita.
- **IV. Suring-Kultural:** Malalimang pagsusuring kultural na nag-uugnay sa mga nakalap na neologismo sa kasalukuyang kalagayan ng lipunang Pilipino.
- **V. Konklusyon:** Paglalagom ng mga natuklasan at implikasyon nito sa pag-aaral at pag-unlad ng wikang Filipino.
- **VI. Apendiks:** Mga patunay ng *crowdsourcing* at mga screenshot mula sa isinagawang sarbey.
- **VII. Sanggunian:** Talaan ng mga sangguniang nakaayos sa **APA 7th Edition** at ang pahayag ng paghahayag sa paggamit ng AI (*AI Disclosure*).

### 3. Paghahanap at Pagbabasa ng mga Salita
- **Search Bar:** Mag-type ng salita o susing-salita sa kahon ng paghahanap (may awtomatikong *auto-complete*). Maaaring pumili sa pagitan ng **Eksaktong salita** o **Hanapin sa kahulugan** (paghahanap sa loob ng depinisyon sa Filipino at Ingles).
- **Indibidwal na Pahina ng Salita:** Kapag pinindot ang alinmang salita, lilitaw ang buong pagsusuri nito:
  - Pagpapantig at Transkripsiyong Ponetiko (*IPA*)
  - **🔊 Pakinggan:** Pagbigkas ng salita gamit ang *Web Speech API* (`fil-PH` Filipino voice)
  - **☆ Idagdag sa Paborito:** Pag-save ng mahahalagang salita sa listahan ng **Mga Paborito** sa sidebar
  - Larawan o ilustrasyon ng salita
  - **Etimolohiya** (pinagmulan), **Kahulugan** sa Filipino at Ingles, **Suring-Kultural**, **Gamit sa Pangungusap**, **Kasingkahulugan**, at **Kasalungat**
- **Mga Kasangkapan sa Sidebar:** Maaaring pumili ng **Random na Salita**, tingnan ang **Mga Huling Hinanap**, magpalit sa **Madilim na Mode** (*Dark Mode*), o baguhin ang laki ng titik (**A−** / **A+**).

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
- Kung magdaragdag ng mga bagong R package, i-update ang `manifest.json` sa pamamagitan ng pagtakbo ng `rsconnect::writeManifest()` sa R Console at i-push ang mga pagbabago sa GitHub upang awtomatikong mag-redeploy ang app sa Posit Connect Cloud.

---

## 📁 Istraktura ng Repository

```text
diksyunaryo/
├── app.R            # Pangunahing R Shiny application (UI, Server, at Datos ng 20 Salita)
├── manifest.json    # Deployment manifest para sa Posit Connect Cloud
├── README.md        # Kumpletong user manual at gabay sa proyekto
└── www/             # Folder para sa lahat ng larawan (logo, larawan ng salita, screenshots)
    ├── marites.png
    └── ...
```

---

## 📄 Pagkilala
© 2026 Cale, Aaron Cohen | Sta. Romana, Maria Mikaella | Aggabao, May Richie (WIKA 1 - B1). Binuo bilang kahingian sa kursong WIKA 1.