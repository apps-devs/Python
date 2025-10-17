
# Vibrant Health of Colorado - Local Setup

## Cara Menggunakan Script Replacement

Script `replace_links.sh` akan mengubah semua link `https://vibranthealthofcolorado.com` menjadi path lokal.

### Langkah-langkah:

1. **Berikan permission execute pada script:**
   ```bash
   chmod +x replace_links.sh
   ```

2. **Jalankan script:**
   ```bash
   ./replace_links.sh
   ```

3. **Jalankan web server lokal:**
   ```bash
   python -m http.server 5000
   ```

4. **Buka browser dan akses:**
   ```
   http://localhost:5000
   ```

### Untuk GitHub Pages:

Jika ingin deploy ke GitHub Pages, setelah menjalankan script:

1. Commit perubahan:
   ```bash
   git add .
   git commit -m "Convert links to local paths"
   git push origin main
   ```

2. Aktifkan GitHub Pages di repository settings
3. Pilih branch `main` dan folder `/` (root)
4. Website akan tersedia di: `https://[username].github.io/[repository-name]`

### Catatan:

- Script akan mengubah file HTML, CSS, dan JS
- Backup file asli jika diperlukan sebelum menjalankan script
- External links (Google Fonts, Maps, dll) tidak akan diubah
