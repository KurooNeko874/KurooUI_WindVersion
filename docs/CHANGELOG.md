# Changelog — KurooUI_WindVersion

## [v1.0.0-p5] - Persona 5 Edition Overhaul
- **Tema Default Baru: `Persona5`** — Palet hitam pekat (`#09090B`), merah Persona 5 (`#E60012`), dan putih tajam (`#FFFFFF`).
- **Border & Layout**:
  - Menambahkan **outer border merah 2px** (`WindowBorder`) di sekeliling Window utama.
  - Menambahkan **garis aksen merah 2px** (`TopbarAccentLine`) pemisah Topbar dan konten.
  - Menambahkan **border merah halus** pada Panel utama (`MainBar`) dan setiap kartu elemen (`CardBorder`), serta hover highlight merah.
  - Sudut lebih tajam & bergaya (`Radius = 10`, `ElementsRadius = 8`).
- **Komponen Slider & Kontrol**:
  - Slider menggunakan track putih transparan (6px), bar aktif **Merah Persona 5**, dan knob/thumb **Putih dengan ring Merah**.
  - Toggle & Checkbox menggunakan merah Persona 5 dengan indikator putih.
  - Tab aktif menyala merah dengan teks & ikon putih penuh.
- **Background Overlay**: Menambahkan `BackgroundOverlay` (dark scrim) otomatis saat memakai gambar latar agar teks tetap tajam dan terbaca (`BackgroundOverlayTransparency = 0.45`).
- **Rebranding**: Namespace `ScreenGui` (`KurooUI`, `KurooUI/Notifications`, `KurooUI/Dropdowns`, `KurooUI/Tooltips`) dan folder lokal (`KurooUI/`).

## [v1.1.0-p5] - Profile Card, Topbar Redesign, Persistent Settings & Cleanup Engine
- **Default ToggleKey = `K`** (tersimpan otomatis di `KurooUI/settings.json` dan `_G`/`getgenv`).
- **Sidebar Bottom Profile Card (Default Aktif)**: Menampilkan Avatar (ring merah), DisplayName di atas, `@username` di bawah, dan tombol **Settings Gear** khusus PC (otomatis tersembunyi di HP).
- **UI Settings Popup (PC)**:
  1. Atur **Toggle UI Keybind** secara live & tersimpan otomatis.
  2. **Toggle Hide/Unhide Floating Open Icon** khusus PC & tersimpan otomatis untuk eksekusi berikutnya.
- **Topbar Buttons Redesign**:
  - Tombol kiri (`power`) → **Unload UI** dengan dialog konfirmasi + Cleanup Engine.
  - Tombol tengah (`maximize`) → **Fullscreen / Melebarkan UI**.
  - Tombol kanan (`x`) → **Hide UI** (tidak destroy) + notifikasi singkat 2,5 detik.
- **Single-Instance Auto-Cleanup Engine**: Re-execute 2x otomatis mematikan semua Toggle aktif, memutus `Window:AddConnection(...)`, menjalankan `Window:OnUnload(...)`, dan menghapus UI lama tanpa menumpuk.
- **Default Open Icon Slot**: Menambahkan `KurooUI.DefaultOpenIcon` sebagai slot siap pakai untuk URL icon HP.

## [v1.2.0] - Death Note Theme (L Edition) & Dynamic Theme Assets
- **Tema Baru: `DeathNote`** — Estetika gothic Death Note (L Edition) dengan latar obsidian-slate (`#080A0F`), border metallic silver-slate (`#94A3B8`), aksen cold steel blue (`#4F7CAC`), dan teks putih tajam (`#F8FAFC`).
- **Per-Theme Default Background & Floating Icon**:
  - Memilih `Theme = "DeathNote"` otomatis menggunakan `assets/backgrounds/L_BG.jpg` dan `assets/icons/L_Icon.png`.
  - Memilih `Theme = "Persona5"` (default) tetap menggunakan `KurooBijiluGwPelintir.jpg` dan `BijiLuGwPelintir-Photoroom.png`.
- **Theme-Aware UI Controls**: Ring Floating Open Icon, hover tombol Settings Gear, halaman UI Settings, dan tombol Power Topbar kini mengikuti warna tema aktif secara dinamis (tidak lagi hardcoded merah).
- **Contoh Baru**: Menambahkan [`examples/demo_deathnote.lua`](../examples/demo_deathnote.lua).

## [v1.2.1] - Live Theme Switching Loader & Auto BG/Icon Swap
- **Live Theme Loading Overlay**: Memanggil `KurooUI:SetTheme("DeathNote")` atau `KurooUI:SetTheme("Persona5")` saat Window sudah terbuka kini menampilkan overlay loading dengan **ikon spinner berputar** sembari mengganti tema secara penuh.
- **Auto-Swap Background & Floating Open Icon (HP & PC)**: Pergantian tema secara live kini otomatis mengganti wallpaper Window (`L_BG.jpg` ↔ `KurooBijiluGwPelintir.jpg`), Floating Open Icon (`L_Icon.png` ↔ `BijiLuGwPelintir-Photoroom.png`), serta warna border ring Floating Icon.
- **Perbaikan Cache Floating Icon**: File cache icon kini unik per URL sehingga pergantian icon antar tema tidak tertimpa cache tema sebelumnya.

## [v1.2.2] - CMatrix Theme Transition & Theme Icon Fade-In/Fade-Out
- **CMatrix Falling Animation**: Saat mengganti tema via `KurooUI:SetTheme(...)`, seluruh isi Window digelapkan hingga hitam pekat (`#030305`) dengan animasi hujan karakter **CMatrix** berwarna sesuai aksen tema tujuan (`#E60012` untuk `Persona5`, `#6EA8DC` untuk `DeathNote`).
- **Center Theme Icon Fade-In / Fade-Out**: Menampilkan ikon bulat tema tujuan (`L_Icon.png` / `BijiLuGwPelintir-Photoroom.png`) di tengah layar lengkap dengan ring gradient, animasi **fade-in + scale-in** saat pergantian berlangsung, dan **fade-out** halus saat pergantian selesai.

## [v1.3.0] - Full-Screen Snow Loading Screen & 30s Liminal Space Audio
- **Full-Screen Black Snow Loading Screen**: Saat UI pertama kali dimuat via `KurooUI:CreateWindow(...)`, layar hitam penuh (`#030306`) tampil terlebih dahulu selama **30 detik** tanpa tombol skip, lengkap dengan:
  - **Animasi Salju 3-Layer Parallax** (jauh, menengah, dan bokeh depan) dengan ayunan angin halus yang responsif untuk PC & Mobile.
  - **Eclipse Halo Ring** berputar lembut di belakang judul besar **`KUROO`**, sudut bracket HUD di 4 penjuru layar, progress bar bercahaya dengan **orb glow** di ujung fill, persentase `Loading 0% → 100%`, serta status pemuatan dinamis.
  - **Tanpa Tombol Skip**: UI utama, Floating Open Icon, dan ToggleKey otomatis terkunci hingga loading 30 detik selesai lalu Window terbuka halus.
- **30-Second Liminal Space Loading Sound**: Menambahkan folder `assets/sounds/` berisi audio ambient **Liminal Space** stereo 30 detik (`assets/sounds/kuroo_liminal_loading.mp3`), otomatis di-download & di-cache di `KurooUI/sounds/` pada executor lalu diputar tersinkronisasi dari awal hingga akhir loading dengan fade-in & fade-out halus.
- **Auto-Cleanup Aman**: Re-execute atau `Unload()` saat loading masih berjalan otomatis menghentikan audio, memutus loop salju, dan membersihkan layar loading tanpa sisa.

## [v1.3.1] - Godzilla Minus One (-1.0) Loading Screen Overhaul & 32s Audio
- **Audio Loading Godzilla Minus One (32 Detik)**: Mengganti audio loading default menjadi potongan 32 detik **Godzilla Suite II (`Godzilla -1.0`)** di `assets/sounds/godzilla_minus_one_32s.mp3` (dengan smooth fade-out di 2 detik terakhir) dan memperbarui durasi loading screen menjadi **32 detik** (tetap tanpa tombol skip).
- **Tipografi Gaya Godzilla -1.0**: Judul monumental **`KUROO`** menggunakan `Oswald Heavy` (tinggi, padat, metalik dengan stroke gelap), subjudul `RomanAntique Bold`, dan readout/status menggunakan `SpecialElite` bernuansa pasca-perang.
- **Latar Lebih Menegangkan & Efek Asap Bergulung**:
  - Menambahkan **2 lapisan asap volumetrik bergulung** (*Back* & *Front wispy curtains*) yang bergerak berlawanan arah dan menyala redup mengikuti cahaya latar.
  - Menambahkan cahaya abyssal merah/biru dari horizon bawah, vignette gelap melingkupi layar, serta **impact flash & micro-tremor** yang tersinkronisasi dengan hentakan orkestra *Godzilla Suite II*.

## [v1.3.2] - Cinematic Godzilla Photo Background & Border-Style Loading Layout
- **Foto Background Godzilla Full-Screen**: Menggunakan aset `assets/backgrounds/Godzilla_Loading_BG.jpg` (1920×1080) dengan auto-cache di `KurooUI/assets/`, efek slow Ken Burns zoom, cahaya rim merah dramatis, asap bergulung 2-layer, salju jatuh, serta *micro-tremor & flash* yang tersinkronisasi dengan musik *Godzilla Suite II* (32 detik, tanpa tombol skip).
- **Layout Loading Screen Sinematik Baru**:
  - **Kiri Atas**: Wordmark bertingkat **`KUROO`** + **`MINUS ONE`** (`Oswald Heavy` + slash distorsi merah) lengkap dengan **`VERSION: 1.3.2`**.
  - **Kanan Atas**: Signature halus `KUROO • -1.0` beserta visualizer & timer audio `00:00 / 00:32`.
  - **Dock Bawah 3-Bar Border Merah**: Bar atas **`Welcome, <Username>`**, bar progress utama lebar dengan fill gradasi merah + **pill putih tengah** (`LOADING ASSETS • XX%`), bar **`Hint: ...`** berotasi di dalam footer hitam pekat, serta emblem bulat kiri (**`KUROO ECOSYSTEM`**) dan kanan (**`KUROO SYSTEMS`**).

## [v1.3.3] - Compact Rayfield-Style Loading Card, Live Audio Spectrum & Smart Load Duration
- **Kartu Loading Persegi Panjang (Non-Fullscreen, Gaya Rayfield)**: Mengubah layar loading menjadi kartu persegi panjang melayang (`440×226`, responsif PC & Mobile) berlatar hitam pekat dengan border tipis gradasi biru–ungu–magenta yang berputar lembut tanpa menutupi seluruh game.
- **Visual Logo Geometris & Audio Spectrum Live**:
  - Logo geometris twin-diamond saling mengait di bagian tengah dengan gradasi `#5468FF → #8B5CF6 → #D946EF` di atas judul **`KUROO`**, status pemuatan, dan garis progress tipis.
  - **Bar Equalizer Spektrum Audio** penuh di tepi bawah kartu yang bergelombang secara real-time mengikuti `PlaybackLoudness` audio.
- **Smart Auto-Complete (Maksimal 10 Detik) & Audio Liminal Space**:
  - Otomatis memantau seluruh Tab, elemen UI, dan wallpaper yang dimuat—langsung selesai halus begitu seluruh UI termuat (rata-rata ~3 detik) dengan batas maksimal **10 detik**.
  - Menggunakan kembali audio ambient **Liminal Space** (`assets/sounds/kuroo_liminal_loading.mp3`) dengan fade-in & fade-out halus.

## [v1.3.4] - Persona 5 Red Loading Card, Calligraphic K Logo & Japanese Loading Audio
- **Palet Merah Persona 5 (`#E60012`)**: Seluruh aksen kartu loading persegi panjang (border gradasi berputar, halo glow, under-glow bawah, progress bar, persentase, serta 54 bar equalizer spektrum audio) kini menggunakan merah signature **Persona 5** (`#8A000B → #E60012 → #FF3B4A`) di atas hitam pekat `#070709`.
- **Logo Kaligrafi `K` Kustom**: Mengganti emblem tengah dengan aset logo kaligrafi `K` (`assets/icons/Kuroo_K_Logo.png`, 512×512 RGBA transparan) lengkap dengan efek bayangan echo merah Persona 5 & auto-cache di `KurooUI/assets/`.
- **Audio Loading Bernuansa Jepang (12 Detik)**: Menambahkan audio baru `assets/sounds/kuroo_japanese_loading.mp3` (petikan Koto tangga nada *Hirajōshi*, tabuhan Ō-Daiko Taiko + Hyōshigi, seruling bambu Shakuhachi, dan lonceng angin Fūrin) yang otomatis di-cache di `KurooUI/sounds/` dan menggerakkan bar equalizer secara live.
