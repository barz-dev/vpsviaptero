#!/bin/bash
set +e

ROOT="./ubuntu"

echo "[BARZ VPS] Preparing Ubuntu rootfs..."

# Pastikan rootfs tersedia
if [ ! -d "$ROOT" ] || [ ! -x "./proot" ]; then
    echo "[ERROR] Folder ubuntu atau binary proot tidak ditemukan."
    exit 1
fi

# 1. Siapkan direktori sistem
mkdir -p "$ROOT"/{barz,etc/apt/apt.conf.d,etc/apt/trusted.gpg.d}
mkdir -p "$ROOT"/{var/lib/ucf/cache,var/cache/debconf,var/lib/dpkg}
mkdir -p "$ROOT"/{tmp,run,root}

# 2. Perbaiki kepemilikan dan izin dari luar PRoot
# Penting: PRoot hanya memalsukan root, bukan memberi hak root Linux asli.
chown -R "$(id -u):$(id -g)" "$ROOT" 2>/dev/null
chmod -R u+rwX "$ROOT" 2>/dev/null

# 3. Hapus konfigurasi APT lama yang tidak dipakai
rm -f "$ROOT/etc/apt/apt.conf.d/99-no-sandbox"
rm -f "$ROOT/etc/apt/apt.conf.d/99fixbadproxy"

# 4. Konfigurasi APT normal
cat > "$ROOT/etc/apt/apt.conf.d/99-barz" <<'EOF'
APT::Sandbox::User "root";
Acquire::Check-Valid-Until "false";
EOF

# 5. Pastikan keyring Ubuntu tersedia (key NO_PUBKEY 871920D1991BC93C)
KEYRING="$ROOT/etc/apt/trusted.gpg.d/ubuntu-keyring-2018-archive.gpg"

if [ ! -s "$KEYRING" ]; then
    echo "[BARZ VPS] Ubuntu keyring belum ditemukan, memperbaiki..."
    if command -v node >/dev/null 2>&1 && [ -f ./download.js ]; then
        node ./download.js --keyring
    fi
fi

SRC="$ROOT/etc/apt/sources.list"
if [ -s "$KEYRING" ]; then
    # key resmi ada: verifikasi normal, bypass dibuang
    rm -f "$ROOT/etc/apt/apt.conf.d/99-no-gpg"
    [ -f "$SRC" ] && sed -i 's/\[trusted=yes\] //' "$SRC"
else
    # fallback terakhir supaya apt tetap jalan tanpa error
    echo "[BARZ VPS] Keyring gagal diambil, pakai mode fallback."
    cat > "$ROOT/etc/apt/apt.conf.d/99-no-gpg" <<'EOF'
Acquire::AllowInsecureRepositories "true";
APT::Get::AllowUnauthenticated "true";
Acquire::AllowDowngradeToInsecureRepositories "true";
EOF
    if [ -f "$SRC" ]; then
        sed -i '/trusted=yes/! s/^deb /deb [trusted=yes] /; /trusted=yes/! s/^deb-src /deb-src [trusted=yes] /' "$SRC"
    fi
fi

# 6. Perbaiki permission keyring
chmod 755 "$ROOT/etc" "$ROOT/etc/apt" "$ROOT/etc/apt/trusted.gpg.d" 2>/dev/null
chmod 755 "$ROOT/usr" "$ROOT/usr/share" "$ROOT/usr/share/keyrings" 2>/dev/null
chmod 644 "$ROOT"/usr/share/keyrings/*.gpg 2>/dev/null
chmod 644 "$ROOT"/etc/apt/trusted.gpg.d/*.gpg 2>/dev/null

# 7. DNS
cp /etc/resolv.conf "$ROOT/etc/resolv.conf" 2>/dev/null

# 8. Hostname dan konfigurasi dasar
echo "barz-vps" > "$ROOT/etc/hostname"
echo "a4" > "$ROOT/etc/papersize"
rm -f "$ROOT/etc/debconf.conf"

# 9. Masuk Ubuntu
echo ""
echo "=================================="
echo "       BARZ VPS - UBUNTU"
echo "=================================="
echo ""

# exec = kalo ketik exit, langsung keluar VPS, ga balik ke shell luar, ga sleep 3 detik
exec ./proot -0 \
    -r "$ROOT" \
    -b /dev \
    -b /proc \
    -b /sys \
    -b /etc/resolv.conf \
    -w /barz \
    /bin/bash --rcfile /barz/.bashrc -i