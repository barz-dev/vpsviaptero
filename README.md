
<div align="center">
<img src="https://capsule-render.vercel.app/api?type=venom&height=180&color=0:111111,50:242424,100:111111&text=BARZ%20VPS&fontColor=FFD43B&fontSize=65&fontAlignY=48&desc=Ubuntu%20Environment%20%7C%20SSH%20Access%20%7C%20Pterodactyl&descAlignY=72&descSize=14" width="100%" alt="BARZ VPS Banner"/>
<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=16&duration=3000&pause=1000&color=F5C542&center=true&vCenter=true&width=600&lines=Your+Linux+Environment%2C+Anywhere.;Powered+by+Ubuntu+%2B+PRoot+%2B+Node.js.;Built+for+Developers+by+BARZ." alt="Typing SVG"/>
<br/>
Lingkungan Ubuntu 22.04 LTS dengan akses SSH, berjalan di dalam container Node.js tanpa membutuhkan root asli.
<br/>
<a href="https://github.com/barz-dev/vpsviaptero">
  <img src="https://img.shields.io/badge/GITHUB-REPOSITORY-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
</a>
<a href="https://barz.web.id">
  <img src="https://img.shields.io/badge/WEBSITE-BARZ-FFD43B?style=for-the-badge&logo=googlechrome&logoColor=black" alt="Website"/>
</a>
<br/><br/>
<img src="https://img.shields.io/badge/NODE.JS-18%2B-339933?style=flat-square&logo=nodedotjs&logoColor=white"/>
<img src="https://img.shields.io/badge/UBUNTU-22.04-E95420?style=flat-square&logo=ubuntu&logoColor=white"/>
<img src="https://img.shields.io/badge/SSH2-ENABLED-black?style=flat-square&logo=gnubash&logoColor=white"/>
<img src="https://img.shields.io/badge/PTERODACTYL-COMPATIBLE-0E4688?style=flat-square"/>
<img src="https://img.shields.io/badge/ARCH-x86__64-gray?style=flat-square"/>
<br/><sub>Developed with precision by <a href="https://github.com/barz-dev"><b>barz-dev</b></a></sub>
</div>

---

<div align="center">

## 📑 TABLE OF CONTENTS

</div>

| No. | Dokumentasi | Keterangan |
|:---:|:---|:---|
| 01 | [Overview](#-overview) | Gambaran proyek |
| 02 | [Features](#-features) | Fitur utama |
| 03 | [Architecture](#-architecture) | Arsitektur sistem |
| 04 | [Requirements](#-requirements) | Persyaratan sistem |
| 05 | [Installation](#-installation) | Instalasi proyek |
| 06 | [Pterodactyl Setup](#-pterodactyl-setup) | Pemasangan pada panel |
| 07 | [SSH Connection](#-ssh-connection) | Koneksi SSH |
| 08 | [Configuration](#️-configuration) | Pengaturan aplikasi |
| 09 | [Ubuntu Environment](#-ubuntu-environment) | Penggunaan Ubuntu |
| 10 | [Recovery System](#️-recovery-system) | Perbaikan otomatis |
| 11 | [Project Structure](#-project-structure) | Struktur direktori |
| 12 | [Troubleshooting](#️-troubleshooting) | Pemecahan masalah |
| 13 | [Limitations](#️-limitations) | Batasan sistem |
| 14 | [Security](#-security) | Keamanan |
| 15 | [FAQ](#-faq) | Pertanyaan umum |
| 16 | [Contributing](#-contributing) | Kontribusi |
| 17 | [Support](#-support) | Dukungan |

---

<div align="center">

## 🖥️ Overview

<sub>Gambaran umum proyek</sub>

**BARZ VPS — Your Lightweight Linux Environment.**

</div>

BARZ VPS adalah proyek lingkungan Linux berbasis **Ubuntu 22.04 LTS** yang dirancang untuk berjalan di dalam container Node.js, khususnya pada layanan hosting berbasis Pterodactyl.

Dengan memanfaatkan teknologi **PRoot**, proyek ini memungkinkan pengguna menjalankan lingkungan Ubuntu dan mengaksesnya melalui SSH tanpa memerlukan virtualisasi penuh maupun hak akses root asli pada server host.

BARZ VPS dibuat untuk menyediakan pengalaman penggunaan terminal Linux yang praktis, ringan, dan mudah dipasang.

### Why BARZ VPS?

<sub>Mengapa menggunakan BARZ VPS?</sub>

- ✅ Tidak memerlukan VPS khusus.
- ✅ Tidak memerlukan akses root asli.
- ✅ Instalasi Ubuntu otomatis.
- ✅ Mendukung SSH dari Android maupun komputer.
- ✅ Kompatibel dengan lingkungan Pterodactyl Node.js.
- ✅ Mendukung pengelolaan paket menggunakan APT.
- ✅ Pemeriksaan dan perbaikan lingkungan.
- ✅ Penyimpanan lingkungan di direktori proyek.

<div align="center">
<img src="https://img.shields.io/badge/LIGHTWEIGHT-ENVIRONMENT-222222?style=for-the-badge"/>
<img src="https://img.shields.io/badge/AUTOMATED-INSTALLATION-FFD43B?style=for-the-badge&labelColor=222222"/>
<img src="https://img.shields.io/badge/REMOTE-SSH-222222?style=for-the-badge"/>
</div>

> **Perlu diketahui:** BARZ VPS bukan VPS virtualisasi penuh. Ubuntu berjalan menggunakan PRoot dan tetap mengikuti batasan kernel serta container host.

---

<div align="center">

## ✨ Features

<sub>Fitur dan kemampuan utama</sub>

</div>

| Fitur | Deskripsi |
|:---|:---|
| **🐧 Ubuntu 22.04 LTS** | Root filesystem Ubuntu |
| **🔐 SSH Server** | Akses terminal melalui SSH2 |
| **⚙️ PRoot** | Root-like userspace tanpa root asli |
| **📦 Auto Installer** | Persiapan lingkungan otomatis |
| **🛠️ APT Support** | Pengelolaan paket Ubuntu |
| **🔑 GPG Recovery** | Penanganan masalah keyring |
| **🔄 PRoot Validation** | Pemeriksaan kompatibilitas binary |
| **🌐 Auto Port Detection** | Membaca port dari environment |
| **📊 Loading Progress** | Tampilan progres instalasi |
| **📝 Setup Logging** | Log tersimpan di `setup.log` |
| **🧰 Essential Tools** | Utilitas Linux siap digunakan |
| **🎨 Custom Banner** | Identitas terminal BARZ VPS |
| **💾 Persistent Storage** | Data tersimpan di direktori proyek |
| **🩺 Self-Healing** | Pemeriksaan APT ketika login |

### Included Packages

<sub>Paket bawaan</sub>

```bash
curl wget git unzip sudo nano vim htop neofetch ghostscript
```

---

<div align="center">

🧠 Architecture

<sub>Arsitektur dan cara kerja sistem</sub>

</div>

```mermaid
flowchart TD
    A["Pterodactyl Container"] --> B["npm start"]
    B --> C["download.js"]
    C --> D["Download PRoot"]
    C --> E["Ubuntu Rootfs"]
    C --> F["APT & Keyring"]
    D --> G["index.js"]
    E --> G
    F --> G
    G --> H["SSH2 Server"]
    H --> I["SSH Client"]
    I --> J["vps.sh"]
    J --> K["Environment Check"]
    K --> L["PRoot"]
    L --> M["Ubuntu 22.04"]
```

Core Components

<sub>Komponen utama</sub>

File Fungsi
download.js Mengunduh dan menyiapkan Ubuntu serta PRoot
index.js Menjalankan server SSH
vps.sh Memeriksa dan menjalankan lingkungan Ubuntu
package.json Mengelola dependensi dan startup

---

<div align="center">

📋 Requirements

<sub>Persyaratan sistem</sub>

</div>

Komponen Persyaratan
OS Linux Container
Architecture x86_64 / AMD64
Node.js 18+
Internet Wajib saat instalasi awal
Git Dibutuhkan
TAR Dibutuhkan
util-linux Untuk perintah script
Storage Cukup untuk Ubuntu dan paket

---

<div align="center">

🚀 Installation

<sub>Panduan instalasi</sub>

</div>

01. Clone Repository

```bash
git clone https://github.com/barz-dev/vpsviaptero.git
cd vpsviaptero
```

02. Start Application

```bash
npm start
```

03. Installation Process

```text
╭────────────────────────────────────────╮
│             BARZ VPS SETUP             │
├────────────────────────────────────────┤
│ [✓] Checking environment               │
│ [✓] Preparing dependencies             │
│ [✓] Downloading PRoot                  │
│ [✓] Installing Ubuntu                  │
│ [✓] Configuring APT                    │
│ [✓] Preparing SSH Server               │
├────────────────────────────────────────┤
│         BARZ VPS IS READY              │
╰────────────────────────────────────────╯
```

Tampilan di atas merupakan ilustrasi alur instalasi, bukan jaminan output terminal persis.

04. Verify

Contoh informasi setelah server berhasil dijalankan:

```text
[BARZ VPS] SERVER STARTED
[BARZ VPS] HOST: 0.0.0.0
[BARZ VPS] PORT: 3000
[BARZ VPS] SSH SERVER READY
```

---

<div align="center">

🦖 Pterodactyl Setup

<sub>Panduan pemasangan pada panel Pterodactyl</sub>

</div>

Server Configuration

Pengaturan Nilai
Egg Node.js
Node Version 18+
Startup npm start
Architecture x86_64
Allocation Minimal 1 port

Deployment Steps

1. Buat server baru menggunakan egg Node.js.
2. Upload file proyek atau clone repository.
3. Pastikan allocation aktif.
4. Atur startup command menjadi npm start.
5. Jalankan server.
6. Tunggu proses instalasi Ubuntu selesai.
7. Hubungkan menggunakan SSH.

Instalasi pertama membutuhkan waktu lebih lama karena mengunduh Ubuntu rootfs dan paket pendukung.

---

<div align="center">

🔌 SSH Connection

<sub>Cara menghubungkan perangkat melalui SSH</sub>

<img src="https://img.shields.io/badge/SSH-REMOTE_ACCESS-181717?style=for-the-badge&logo=gnubash&logoColor=white"/>

</div>

Parameter Nilai
Host IP / Domain Server
Port Port Allocation
Username Sesuai konfigurasi
Password Sesuai konfigurasi

Connect Using Terminal

```bash
ssh root@YOUR_HOST -p YOUR_PORT
```

Connect Using Termius

1. Buka Termius.
2. Pilih New Host.
3. Isi IP atau domain.
4. Masukkan port SSH.
5. Masukkan username dan password.
6. Tekan Connect.

Remote Command

```bash
ssh root@YOUR_HOST -p YOUR_PORT "uname -a"
```

---

<div align="center">

⚙️ Configuration

<sub>Pengaturan aplikasi</sub>

</div>

Environment Variables

Variable Fungsi Default
SERVER_IP Alamat bind SSH 0.0.0.0
SERVER_PORT Port SSH 3000

SSH Security

Gunakan environment variable untuk menyimpan password.

```javascript
const USER = 'root';
const PASS = process.env.SSH_PASSWORD;
```

Atur SSH_PASSWORD pada konfigurasi environment Pterodactyl.

Jangan menggunakan password default untuk server publik.

---

<div align="center">

🐧 Ubuntu Environment

<sub>Penggunaan lingkungan Ubuntu</sub>

</div>

Update Ubuntu

```bash
apt update && apt upgrade -y
```

Install Packages

```bash
apt install -y curl wget git unzip nano vim htop
```

System Information

```bash
cat /etc/os-release
uname -m
df -h
free -h
```

Package Management

```bash
apt search package-name
apt install package-name
apt remove package-name
```

---

<div align="center">

♻️ Recovery System

<sub>Sistem pemeriksaan dan perbaikan</sub>

</div>

BARZ VPS menyediakan mekanisme pemeriksaan untuk membantu menangani masalah umum pada PRoot dan APT.

Common GPG Errors

```text
NO_PUBKEY 871920D1991BC93C
The repository is not signed.
The keyring file is not readable.
```

Kemungkinan penyebab:

· PRoot versi lama.
· Permission keyring bermasalah.
· Paket ubuntu-keyring tidak tersedia.
· Download rootfs tidak lengkap.
· Repository tidak dapat dijangkau.

Manual Recovery

Jika didukung oleh script:

```bash
node download.js --keyring
```

Kemudian:

```bash
apt update
```

---

<div align="center">

📁 Project Structure

<sub>Struktur direktori proyek</sub>

</div>

```text
vpsviaptero/
│
├── index.js
├── download.js
├── vps.sh
├── package.json
├── .gitignore
├── README.md
│
├── proot
├── ubuntu/
├── setup.log
└── host.key
```

File Keterangan
index.js Server SSH
download.js Installer Ubuntu
vps.sh Launcher Ubuntu
package.json Dependensi
proot Binary PRoot
ubuntu/ Root filesystem
setup.log Log instalasi
host.key SSH host key

File hasil instalasi sebaiknya tidak dimasukkan ke Git.

---

<div align="center">

🛠️ Troubleshooting

<sub>Pemecahan masalah</sub>

</div>

<details>
<summary><b>SSH Connection Refused</b> — Koneksi SSH ditolak</summary>

Periksa allocation, port, status server, dan log startup.

</details>

<details>
<summary><b>APT GPG Error</b> — Masalah keyring Ubuntu</summary>

Jalankan recovery jika tersedia:

```bash
node download.js --keyring
```

Kemudian:

```bash
apt update
```

</details>

<details>
<summary><b>PRoot Not Working</b> — PRoot tidak berjalan</summary>

```bash
uname -m
chmod +x proot
./proot --version
```

Pastikan binary sesuai arsitektur host.

</details>

<details>
<summary><b>Installation Failed</b> — Instalasi gagal</summary>

```bash
cat setup.log
```

Periksa koneksi internet, penyimpanan, dan sumber unduhan.

</details>

<details>
<summary><b>script Command Missing</b> — Utilitas script tidak ditemukan</summary>

Pasang util-linux pada host jika diizinkan.

</details>

<details>
<summary><b>Reset Environment</b> — Reset lingkungan Ubuntu</summary>

Cadangkan data terlebih dahulu.

```bash
rm -rf ubuntu/
rm -f proot
npm start
```

Perhatian: Data di dalam direktori Ubuntu akan hilang.

</details>

---

<div align="center">

⚠️ Limitations

<sub>Batasan sistem</sub>

</div>

Kemampuan Dukungan
Ubuntu Userspace ✅
SSH ✅
APT ✅
Shell Script ✅
Node.js ⚠️ Bergantung kompatibilitas
Python ⚠️ Bergantung kompatibilitas
systemd ❌
Docker Daemon ❌
Kernel Modules ❌
Real Root Access ❌
ARM64 ❌ Belum didukung

---

<div align="center">

🔐 Security

<sub>Keamanan sistem</sub>

</div>

· Ganti kredensial bawaan.
· Gunakan password kuat.
· Jangan membagikan private key.
· Jangan menyimpan token di repository publik.
· Perbarui dependensi.
· Batasi akses SSH.
· Cadangkan data secara berkala.

Penting: Hak akses root di dalam PRoot bukan root asli pada host.

---

<div align="center">

❓ FAQ

<sub>Pertanyaan yang sering diajukan</sub>

</div>

<details>
<summary><b>Apakah BARZ VPS merupakan VPS asli?</b></summary>

Bukan. BARZ VPS merupakan lingkungan Ubuntu di dalam container menggunakan PRoot.

</details>

<details>
<summary><b>Apakah bisa digunakan dari Android?</b></summary>

Bisa. Gunakan Termius atau aplikasi SSH lainnya.

</details>

<details>
<summary><b>Apakah bisa install paket menggunakan APT?</b></summary>

Bisa, selama repository dan lingkungan Ubuntu berjalan normal.

</details>

<details>
<summary><b>Apakah mendukung Docker?</b></summary>

Tidak sebagai Docker host normal karena membutuhkan kemampuan kernel dan hak akses yang tidak tersedia pada PRoot standar.

</details>

<details>
<summary><b>Apakah data tersimpan setelah restart?</b></summary>

Ya, selama direktori proyek tetap tersimpan pada storage host.

</details>

<details>
<summary><b>Apakah bisa menjalankan bot?</b></summary>

Bisa untuk aplikasi yang kompatibel dengan PRoot dan batasan resource host.

</details>

---

<div align="center">

🤝 Contributing

<sub>Kontribusi pengembangan</sub>

</div>

Kontribusi sangat terbuka untuk membantu meningkatkan kualitas BARZ VPS.

1. Fork repository.
2. Buat branch baru.
3. Lakukan perubahan.
4. Uji fitur.
5. Kirim Pull Request.

Saat melaporkan bug, sertakan versi Node.js, arsitektur, pesan error, dan log terkait. Jangan menyertakan informasi rahasia.

---

<div align="center">

🌐 Support

<sub>Dukungan dan informasi pengembang</sub>

<a href="https://github.com/barz-dev">
  <img src="https://img.shields.io/badge/GitHub-barz--dev-181717?style=for-the-badge&logo=github"/>
</a>
<a href="https://barz.web.id">
  <img src="https://img.shields.io/badge/Website-barz.web.id-FFD43B?style=for-the-badge&logo=googlechrome&logoColor=black"/>
</a>
<a href="https://barz.web.id/support">
  <img src="https://img.shields.io/badge/Support-BARZ-222222?style=for-the-badge&logo=telegram"/>
</a>

</div>

---

<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:242424,100:111111&height=110&section=footer" width="100%" alt="Footer"/>

BARZ VPS

BUILT FOR DEVELOPERS. POWERED BY LINUX.

<sub>Ubuntu 22.04 · PRoot · Node.js · SSH2</sub>

<br/>

Developed by barz-dev

<sub>© BARZ VPS — All rights reserved according to the applicable project license.</sub>

<br/>

⭐ Jika proyek ini bermanfaat, jangan lupa berikan Star!

</div>