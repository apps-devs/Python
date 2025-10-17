
#!/bin/bash

# Script untuk mengubah semua link https://vibranthealthofcolorado.com menjadi localhost root directory
# Untuk dijalankan di GitHub atau lokal

echo "Memulai penggantian link..."

# Function untuk replace link di file
replace_links() {
    local file=$1
    
    # Replace absolute URLs dengan relative paths
    sed -i 's|https://vibranthealthofcolorado.com/wp-content/|wp-content/|g' "$file"
    sed -i 's|https://vibranthealthofcolorado.com/wp-includes/|wp-includes/|g' "$file"
    
    # Replace link homepage
    sed -i 's|https://vibranthealthofcolorado.com/index.html|index.html|g' "$file"
    sed -i 's|https://vibranthealthofcolorado.com/|./|g' "$file"
    
    # Replace untuk href dan src
    sed -i 's|href="https://vibranthealthofcolorado.com|href="|g' "$file"
    sed -i 's|src="https://vibranthealthofcolorado.com|src="|g' "$file"
    
    echo "✓ Diproses: $file"
}

# Export function untuk digunakan dengan find -exec
export -f replace_links

# Proses semua file HTML
find . -type f -name "*.html" -exec bash -c 'replace_links "$0"' {} \;

# Proses semua file CSS
find . -type f -name "*.css" -exec bash -c 'replace_links "$0"' {} \;

# Proses semua file JS
find . -type f -name "*.js" -exec bash -c 'replace_links "$0"' {} \;

echo ""
echo "========================================="
echo "Selesai! Semua link telah diubah."
echo "========================================="
echo ""
echo "Link https://vibranthealthofcolorado.com telah diganti dengan path lokal."
echo ""
echo "Untuk menjalankan website lokal:"
echo "1. Buka index.html di browser"
echo "2. Atau gunakan: python -m http.server 5000"
echo "3. Akses: http://localhost:5000"
