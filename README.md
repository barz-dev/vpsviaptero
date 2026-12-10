<div align="center">

```
██████╗  █████╗ ██████╗ ███████╗    ██╗   ██╗██████╗ ███████╗
██╔══██╗██╔══██╗██╔══██╗╚══███╔╝    ██║   ██║██╔══██╗██╔════╝
██████╔╝███████║██████╔╝  ███╔╝     ██║   ██║██████╔╝███████╗
██╔══██╗██╔══██║██╔══██╗ ███╔╝      ╚██╗ ██╔╝██╔═══╝ ╚════██║
██████╔╝██║  ██║██║  ██║███████╗     ╚████╔╝ ██║     ███████║
╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝      ╚═══╝  ╚═╝     ╚══════╝
```

# BARZ VPS via Pterodactyl

**Ubuntu 22.04 LTS lengkap + akses SSH, jalan di dalam container Node.js. Tanpa root asli, tanpa ribet.**

![Node](https://img.shields.io/badge/Node.js-18%2B-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04_LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![SSH](https://img.shields.io/badge/SSH-ssh2-000000?style=for-the-badge&logo=gnubash&logoColor=white)
![Pterodactyl](https://img.shields.io/badge/Pterodactyl-Ready-0E4688?style=for-the-badge)
![By](https://img.shields.io/badge/by-barz--dev-ff2d95?style=for-the-badge)

[Fitur](#-fitur) •
[Cara Kerja](#-cara-kerja) •
[Quick Start](#-quick-start) •
[Pterodactyl](#-setup-di-pterodactyl) •
[Koneksi SSH](#-koneksi-ssh) •
[Troubleshooting](#-troubleshooting) •
[FAQ](#-faq)

</div>

---

## ✨ Fitur

| | Fitur | Keterangan |
|---|---|---|
| 🐧 | **Ubuntu 22.04 LTS** | Rootfs resmi `ubuntu-base`, diunduh dan disiapkan otomatis |
| 🔑 | **Akses SSH** | Server SSH berbasis `ssh2`, bisa dipakai dari Termius, PuTTY, atau terminal |
| 📦 | **Tanpa root asli** | Pakai PRoot (fake root), jadi aman jalan di container biasa |
| ⚙️ | **Auto setup** | PRoot dan Ubuntu diunduh sendiri, tinggal `npm start` |
| 🔐 | **Auto fix GPG** | Error `NO_PUBKEY 871920D1991BC93C` diperbaiki otomatis lewat paket `ubuntu-keyring` |
| 🔌 | **Auto port** | Mencari port bebas mulai dari `3000` |
| 🌐 | **Auto host** | IP/host terdeteksi otomatis dan ditampilkan di console |
| 🧰 | **Tools siap pakai** | `curl` `git` `wget` `unzip` `sudo` `nano` `vim` `htop` `neofetch` `ghostscript` |
| 🎨 | **Banner BARZ VPS** | Tampilan login ala server Ubuntu asli |
| ♻️ | **Self-healing** | Setiap login, `vps.sh` mengecek dan memperbaiki keyring/APT kalau ada yang hilang |

---

## 🧠 Cara Kerja

```mermaid
flowchart LR
    A[npm start] --> B[npm install]
    B --> C[download.js]
    C --> C1[Cek / unduh PRoot]
    C --> C2[Cek / unduh Ubuntu 22.04]
    C --> C3[Patch APT + pasang ubuntu-keyring]
    C --> D[index.js<br/>SSH server]
    D --> E[Client SSH login]
    E --> F[vps.sh]
    F --> G[PRoot masuk Ubuntu]
```

1. **`download.js`** menyiapkan semuanya: PRoot, rootfs Ubuntu, konfigurasi APT, keyring, dan paket dasar.
2. **`index.js`** menjalankan server SSH di port bebas pertama mulai dari `3000`.
3. Saat ada yang login, server menjalankan **`vps.sh`**, yang memeriksa kondisi APT dan keyring lalu masuk ke Ubuntu lewat PRoot.

---

## 🚀 Quick Start

### Prasyarat

- Linux **x86_64** (arsitektur lain belum didukung)
- **Node.js 18+**
- `git`, `tar`, dan perintah `script` (paket `util-linux`)
- Koneksi internet saat setup pertama

### Instalasi

```bash
git clone https://github.com/barz-dev/vpsviaptero.git
cd vpsviaptero
npm start
```

Itu saja. `npm start` akan menjalankan `npm install`, `node download.js`, lalu `node index.js`.

Kalau berhasil, console menampilkan:

```
[BARZ VPS] JALAN DI PORT 3000
[BARZ VPS] HOST: <ip-server>
[BARZ VPS] User: root | Pass: barzvps123
[BARZ VPS] Connect: ssh root@<ip-server> -p 3000
```

---

## 🦖 Setup di Pterodactyl

1. Buat server baru dengan egg **Node.js** (Node 18 atau lebih baru).
2. Upload semua file repo ini ke server (`vps.sh`, `download.js`, `index.js`, `package.json`, dan `README.md`) atau clone langsung lewat console.
3. Pastikan **primary allocation (port)** server kamu adalah port yang bisa dipakai. Script mulai mencari dari `3000`; kalau port itu terpakai, ia naik ke `3001`, dan seterusnya. Samakan dengan port yang dialokasikan panel.
4. Atur **Startup Command** menjadi:

   ```bash
   npm start
   ```

5. Start server, tunggu setup selesai (pertama kali agak lama karena mengunduh Ubuntu dan paket), lalu sambungkan lewat SSH.

> 💡 Setup pertama mengunduh rootfs Ubuntu dan beberapa paket, jadi pastikan disk server cukup. Start berikutnya jauh lebih cepat karena PRoot dan Ubuntu sudah ada.

---

## 🔌 Koneksi SSH

| Info | Nilai |
|---|---|
| Host | IP / domain node kamu |
| Port | Port yang tampil di console (default `3000`) |
| User | `root` |
| Password | `barzvps123` |

**Dari terminal:**

```bash
ssh root@<host> -p <port>
```

**Dari Termius (HP / PC):**
1. New Host → isi **Address** dengan host dan **Port** sesuai console
2. Username `root`, Password `barzvps123`
3. Connect

Setelah masuk, kamu akan melihat banner **BARZ VPS** dan langsung berada di `/barz`.

### Kirim perintah langsung tanpa shell interaktif

```bash
ssh root@<host> -p <port> "echo halo dari barz vps"
```



## 🗂️ Struktur File

```
vpsviaptero/
├── index.js        # SSH server (ssh2), auto port & host
├── download.js     # Auto setup: PRoot, Ubuntu, APT, keyring, paket dasar
├── vps.sh          # Dijalankan tiap login: cek APT/keyring lalu masuk Ubuntu via PRoot
├── package.json    # Dependency & script npm start
└── README.md
```

File yang dibuat otomatis saat jalan: `proot`, folder `ubuntu/`, dan `host.key` (host key SSH).

---

## 🛠️ Troubleshooting

<details>
<summary><b>W: GPG error ... NO_PUBKEY 871920D1991BC93C</b></summary>

Rootfs Ubuntu belum punya paket `ubuntu-keyring`. Versi repo ini memperbaikinya otomatis saat setup dan saat login (`vps.sh`). Kalau masih muncul:

```bash
node download.js --keyring
```

Lalu login ulang dan jalankan `apt update`.
</details>

<details>
<summary><b>Keyring gagal diambil</b></summary>

Biasanya karena server tidak punya akses internet ke `archive.ubuntu.com`. Script otomatis pindah ke mode fallback supaya `apt` tetap jalan. Begitu internet normal, jalankan `node download.js --keyring` untuk kembali ke verifikasi normal.
</details>

<details>
<summary><b>PROOT RUSAK / SEMUA LINK PROOT GAGAL</b></summary>

Unduh PRoot static x86_64 secara manual, taruh di folder project dengan nama `proot`, lalu beri izin:

```bash
chmod +x proot
```
</details>

<details>
<summary><b>Port sudah terpakai</b></summary>

Tidak masalah, script otomatis memakai port bebas berikutnya. Pastikan port yang tampil di console sesuai dengan port yang dialokasikan panel.
</details>

<details>
<summary><b>Gagal start shell / `script` tidak ditemukan</b></summary>

Pasang `util-linux` di server atau pilih image yang sudah menyertakan perintah `script`.
</details>

<details>
<summary><b>Mau reset total</b></summary>

Hentikan server, hapus folder `ubuntu/` dan file `proot`, lalu jalankan `npm start` lagi. Semua data di dalam `ubuntu/` ikut hilang, jadi backup dulu kalau perlu.
</details>

---

## ❓ FAQ

**Apakah ini VPS asli?**
Bukan. Ini lingkungan Ubuntu di dalam container lewat PRoot. Cocok untuk belajar, menjalankan bot, tools, dan build ringan, tapi tidak punya hak root Linux sungguhan.

**Apakah bisa `systemctl` / Docker?**
Tidak. PRoot tidak menjalankan systemd, dan Docker butuh akses kernel yang tidak tersedia di sini.

**Apakah mendukung ARM?**
Belum. Link PRoot dan rootfs saat ini untuk **x86_64 (amd64)**.

**Data saya tersimpan di mana?**
Di folder `ubuntu/` pada server. Home user ada di `/barz`.

---

## 🤝 Support

- 🌐 Website: <https://barz.web.id>
- 🛟 Support: <https://barz.web.id/support>
- 🐛 Ada bug atau saran? Buka **Issues** di repo ini.

---

<div align="center">

**BARZ VPS** • dibuat dengan ☕ oleh [barz-dev](https://github.com/barz-dev)

⭐ Kasih star kalau repo ini berguna!

</div>
