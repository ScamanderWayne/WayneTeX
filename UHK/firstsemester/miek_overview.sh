#!/bin/bash

# Název projektu
PROJECT_NAME="Projekt MIEK"

# Hlavní složka projektu
MAIN_FOLDER="miek"

# Výstupní soubor
OUTPUT_FILE="miek_overview.txt"

# Smazat výstupní soubor, pokud už existuje
> "$OUTPUT_FILE"

# 1. Hlavička
echo "$PROJECT_NAME" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# 2. Vygeneruj filetree a ulož ho do výstupního souboru
echo "Filetree:" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
tree -a -I '.git|node_modules|.DS_Store' "$MAIN_FOLDER" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# 3. Získej seznam všech souborů v pořadí filetree
# Pomocí `find` získáme absolutní cesty k všem souborům v pořadí filetree
echo "Obsah souborů:" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Pole pro ukládání cest k souborům
declare -a file_paths

# Projdi všechny soubory v pořadí filetree a ulož jejich cesty
while IFS= read -r -d $'\0' file; do
    if [ -f "$file" ]; then
        file_paths+=("$file")
    fi
done < <(find "$MAIN_FOLDER" -type f -print0)

# Projdi všechny cesty a vypiš cestu a obsah souboru
for file_path in "${file_paths[@]}"; do
    # Zapiš cestu k souboru
    echo "Soubor: $file_path" >> "$OUTPUT_FILE"
    echo "---" >> "$OUTPUT_FILE"

    # Zapiš obsah souboru
    cat "$file_path" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
    echo "---" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
done

echo "Přehled projektu byl úspěšně vytvořen v souboru $OUTPUT_FILE"
