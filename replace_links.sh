
#!/bin/bash

# Script untuk mengubah semua link https://vibranthealthofcolorado.com menjadi localhost root directory
# Untuk dijalankan di GitHub atau lokal

echo "Memulai penggantian link..."

# Counter untuk tracking
count=0

# Function untuk replace link di file
replace_links() {
    local file=$1
    
    # Backup original file
    cp "$file" "$file.bak"
    
    # Replace absolute URLs dengan relative paths
    sed -i.tmp 's|https://vibranthealthofcolorado.com/wp-content/|wp-content/|g' "$file"
    sed -i.tmp 's|https://vibranthealthofcolorado.com/wp-includes/|wp-includes/|g' "$file"
    
    # Replace link homepage dan pages
    sed -i.tmp 's|https://vibranthealthofcolorado.com/index.html|index.html|g' "$file"
    sed -i.tmp 's|https://vibranthealthofcolorado.com/hormone-replacement-therapy/|hormone-replacement-therapy/|g' "$file"
    sed -i.tmp 's|https://vibranthealthofcolorado.com/weight-loss/|weight-loss/|g' "$file"
    sed -i.tmp 's|https://vibranthealthofcolorado.com/blogs/|blogs/|g' "$file"
    sed -i.tmp 's|https://vibranthealthofcolorado.com/contact/|contact/|g' "$file"
    
    # Replace general domain
    sed -i.tmp 's|https://vibranthealthofcolorado.com/|./|g' "$file"
    sed -i.tmp 's|https://vibranthealthofcolorado.com|.|g' "$file"
    
    # Replace untuk href dan src attributes
    sed -i.tmp 's|href="https://vibranthealthofcolorado.com/|href="|g' "$file"
    sed -i.tmp 's|src="https://vibranthealthofcolorado.com/|src="|g' "$file"
    sed -i.tmp 's|data-link-column-url="https://vibranthealthofcolorado.com/|data-link-column-url="|g' "$file"
    
    # Remove temporary file
    rm -f "$file.tmp"
    
    echo "✓ Diproses: $file"
    ((count++))
}

# Export function untuk digunakan dengan find -exec
export -f replace_links

# Proses semua file HTML
find . -type f -name "*.html" -not -path "*/node_modules/*" -not -path "*/.git/*" -exec bash -c 'replace_links "$0"' {} \;

# Proses semua file CSS
find . -type f -name "*.css" -not -path "*/node_modules/*" -not -path "*/.git/*" -exec bash -c 'replace_links "$0"' {} \;

# Proses semua file JS
find . -type f -name "*.js" -not -path "*/node_modules/*" -not -path "*/.git/*" -exec bash -c 'replace_links "$0"' {} \;

echo ""
echo "========================================="
echo "Selesai! Semua link telah diubah."
echo "Total file diproses: $count"
echo "========================================="
echo ""
echo "Link https://vibranthealthofcolorado.com telah diganti dengan path lokal."
echo ""
echo "File backup tersimpan dengan ekstensi .bak"
echo ""
echo "Untuk menjalankan website lokal:"
echo "1. Buka index.html di browser"
echo "2. Atau gunakan: python -m http.server 5000"
echo "3. Akses: http://localhost:5000"
