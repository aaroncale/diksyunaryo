# 📖 Aklat-Salita: Diksiyonaryo ng mga Bagong Salita ng Pilipino

[![Live Web App](https://img.shields.io/badge/Live%20Web%20App-Posit%20Connect%20Cloud-blue?style=for-the-badge)](https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/)

**Aklat-Salita** is an interactive R + Shiny Digital Lexicon developed for **WIKA 1 (Section B1)**. It documents contemporary Filipino neologisms—newly coined terms, borrowed words adapted into Filipino usage, and older words given new meanings in the context of technology, internet culture, and modern Philippine society[cite: 2].

🔗 **Live Web Application:** [https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/](https://01a22b05-3ffe-212b-09dc-68684892b44d.share.connect.posit.cloud/)

---

## 👥 Mga May-Akda (Authors)
* **Cale, Aaron Cohen**
* **Sta. Romana, Maria Mikaella**
* **Aggabao, May Richie**
* **Kurso at Seksyon:** WIKA 1 - B1

---

## 🧭 Gabay sa Paggamit ng Website (User Manual)

### 1. Panimulang Pahina (Welcome / Cover Screen)
* Upon opening the live link, users are greeted with the **Aklat-Salita** cover screen displaying the website logo and title.
* Click **"Magpatuloy →"** to enter the main dictionary interface.
* Clicking the **Aklat-Salita** logo in the top-left navigation bar at any time returns you to the cover screen.

### 2. Pangunahing Menu (7 Bahagi ng Papel)
The top navigation bar organizes the project following the academic structure of the study[cite: 3, 4]:
* **I. Introduksyon:** Background on language as a dynamic social phenomenon and the importance of documenting neologisms[cite: 2, 3].
* **II. Metodolohiya:** Data-gathering process (crowdsourcing via Google Forms, social media polls) and linguistic/cultural analysis criteria[cite: 2, 3].
* **III. Ang Diksiyonaryo:** The main interactive lexicon featuring a brief introduction, **Salita ng Araw** (Word of the Day), alphabetical **Hanay A–Z** index, category/part-of-speech filters, and a full **Anyong Talahanayan** (Table View)[cite: 3].
* **IV. Suring-Kultural:** In-depth cultural analysis connecting the collected neologisms to contemporary Filipino society[cite: 3].
* **V. Konklusyon:** Summary of findings and implications for the study of the Filipino language[cite: 3].
* **VI. Apendiks:** Crowdsourcing documentation and survey screenshots.
* **VII. Sanggunian:** References formatted in APA 7th Edition and the project's AI Disclosure statement[cite: 4].

### 3. Paghahanap at Pagbabasa ng mga Salita (Searching & Reading Entries)
* **Search Bar:** Type any word or keyword in the search box (with live auto-complete). Toggle between **Eksaktong salita** (exact word match) and **Hanapin sa kahulugan** (search inside Filipino/English definitions).
* **Word Entry View:** Clicking any word opens its full linguistic profile:
  * Syllabication (*Pagpapantig*) and International Phonetic Alphabet (*IPA*)
  * **🔊 Pakinggan:** Browser-based text-to-speech pronunciation (`fil-PH`)
  * **☆ Idagdag sa Paborito:** Bookmark words to your session's **Mga Paborito** sidebar
  * Visual illustration / image
  * Etymology (*Etimolohiya*), Filipino & English definitions, Cultural Analysis (*Suring-Kultural*), Example Sentence (*Gamit sa Pangungusap*), Synonyms (*Kasingkahulugan*), and Antonyms (*Kasalungat*)[cite: 2, 3]
* **Sidebar Tools:** Quickly jump to a **Random na Salita**, view **Mga Huling Hinanap** (Recently Viewed), toggle **Madilim na Mode** (Dark Mode), or adjust font size (**A−** / **A+**).

---

## 📁 Istraktura ng Repository (Folder Structure)

```text
diksyunaryo/
├── app.R            # Pangunahing R Shiny application (UI, Server, at Datos ng mga Salita)
├── manifest.json    # Deployment manifest para sa Posit Connect Cloud
├── README.md        # User manual at gabay sa proyekto
└── www/             # Folder para sa lahat ng larawan (images, logo, screenshots)
    ├── marites.png
    └── ...