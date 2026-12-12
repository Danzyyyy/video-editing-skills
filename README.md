# Video Editing Skills

Koleksi skill agent untuk editing video, motion graphics, dan produksi video pendek.
Satu repo ini isinya 32 skill yang siap disalin ke Antigravity, Claude Code, atau agent
lain yang membaca format `SKILL.md`, plus perintah install resmi untuk skill pendamping
yang lisensinya tidak cocok untuk disebar ulang di sini.

> This is a curated collection. The skills themselves belong to their original authors
> and keep their original licenses. See [NOTICE.md](NOTICE.md) for credits.

## Cara pasang

```bash
git clone https://github.com/Danzyyyy/video-editing-skills.git
cd video-editing-skills
```

Windows (PowerShell):

```powershell
.\install.ps1 -Target antigravity   # ke %USERPROFILE%\.gemini\config\skills
.\install.ps1 -Target claude        # ke %USERPROFILE%\.claude\skills
.\install.ps1 -Target D:\path\skills # ke folder custom
```

macOS / Linux:

```bash
./install.sh antigravity   # ke ~/.gemini/config/skills
./install.sh claude        # ke ~/.claude/skills
./install.sh /path/skills  # ke folder custom
```

Setelah itu restart agent-nya, lalu sebut nama skill-nya di prompt, misalnya:
"Pakai skill short-form-video, caption-animation, dan beat-sync-editing buat edit video ini jadi 9:16."

Pasang satu skill saja juga bisa, tinggal salin foldernya dari `skills/` ke folder skill agent kamu.

## Paket yang direkomendasikan

Buat edit video pendek (TikTok, Reels, Shorts), mulai dari empat ini:

- `short-form-video` untuk struktur hook, retention, dan loop
- `caption-animation` untuk caption karaoke word-by-word
- `beat-sync-editing` untuk ritme potongan mengikuti musik atau voiceover
- `video-delivery-specs` untuk rasio, safe area, bitrate, dan QC export

Tambahkan `soundtrack` kalau audionya perlu dirapikan dan `shot-composition`
kalau framing sering ketutup caption atau UI platform.

## Isi repo

### Editing inti, pacing, warna, audio, export

`beat-sync-editing`, `shot-composition`, `color-motion`, `soundtrack`,
`video-delivery-specs`, `after-effects`

### Caption, overlay, elemen grafis

`caption-animation`, `lower-thirds`, `talking-head-b-roll`, `motion-background`,
`youtube-intro-outro`

### Art direction dan bisnis motion

`motion-art-direction`, `brand-motion-guidelines`, `motion-pricing`

### Template dan format video siap pakai

`short-form-video`, `explainer-video`, `explainroo`, `launch-video`,
`product-demo-video`, `ad-creative-video`, `promo-video`, `testimonial-video`,
`presentation-video`, `photo-slideshow`, `countdown-video`, `wrapped-video`,
`whiteboard-animation`, `talking-head`

### Framework berbasis kode

`bang-motion` (motion graphic sinematik di browser, HTML/CSS/GSAP) dan
`remotion-video` (video programatik dengan React/Remotion).

Catatan: salinan `bang-motion` di sini hanya berisi file teks. Gambar galeri dan
ikon PNG dari repo aslinya tidak ikut disertakan.

### Pipeline kartun 3D pendek (gaya KasurCraft)

`cartoon-3d-short` dan `captions`, dari plugin Antigravity Animation Skills.
Karakter kartun 2D di dunia 3D, dibangun dengan Three.js dan dirender dengan
Remotion, format sekitar 55-70 detik vertikal dengan gerbang test shot sebelum
render penuh. `captions` membuat caption word-synced sebagai klip green screen
terpisah. Sembilan subagent pendukungnya ada di folder `agents/`.

Catatan: mode Minecraft voxel di `cartoon-3d-short` butuh `engines/minecraft/`
dari repo plugin aslinya, dan gambar referensi `gold/` tidak disertakan di sini.
Untuk paket plugin lengkap, install dari
[enraidev/antigravity-animation-skills](https://github.com/enraidev/antigravity-animation-skills).

## Skill pendamping (install dari sumber resminya)

Skill berikut tidak disalin ke repo ini karena lisensi atau statusnya, tapi tetap
bagian dari paket yang sama. Install langsung dari sumbernya:

Paket resmi Remotion (12 skill, termasuk `remotion-best-practices`,
`remotion-captions`, `remotion-render`):

```bash
npx skills add remotion-dev/skills
```

`onetake` (PolyForm Noncommercial, hanya untuk penggunaan nonkomersial):

```bash
npx skills add feitangyuan/onetake
```

Skill internal HyperFrames (`motion-doctrine`, `cut-the-curve`, `captions-overlay`,
`changelog-video`):

```bash
INSTALL_INTERNAL_SKILLS=1 npx skills add heygen-com/hyperframes --skill motion-doctrine --skill cut-the-curve --skill captions-overlay --skill changelog-video
```

## Kredit dan lisensi

Repo ini adalah kurasi, bukan karya asli pemilik repo. Setiap skill tetap milik
penulis aslinya dengan lisensi aslinya:

- 28 skill dari [iart-ai/motion-skills](https://github.com/iart-ai/motion-skills), MIT.
- `bang-motion` dari [Bang Tutorial](https://github.com/bangtutorial/bang-motion), MIT.
- `explainroo` dari [Vincent Schmalbach](https://github.com/vincentsch/explainroo), MIT.
- `cartoon-3d-short`, `captions`, dan `agents/` dari
  [enraidev/antigravity-animation-skills](https://github.com/enraidev/antigravity-animation-skills), MIT.

Detail lengkapnya ada di [NOTICE.md](NOTICE.md) dan folder `licenses/`.
README, skrip install, dan kurasi repo ini dirilis dengan lisensi MIT.
