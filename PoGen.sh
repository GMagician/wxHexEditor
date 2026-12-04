#!/bin/bash

PROJECT_NAME="wxHexEditor"
LOCALE_SRC_PATH="./locale"
POT_FILE="$LOCALE_SRC_PATH/$PROJECT_NAME.pot"

xgettext src/*.h src/*.cpp src/HexEditorCtrl/*.cpp src/HexEditorCtrl/*.h  src/HexEditorCtrl/wxHexCtrl/*.cpp src/HexEditorCtrl/wxHexCtrl/*.h -C -k_ -o "$POT_FILE"

if [ -d "$LOCALE_SRC_PATH" ]; then
    for lang_dir in "$LOCALE_SRC_PATH"/*/; do
        [ -d "$lang_dir" ] || continue

        lang=$(basename "$lang_dir")

        for po_file in "$lang_dir"*.po; do
            [ -e "$po_file" ] || continue

            # Update .po file
            msgmerge --update --backup=none "$po_file" "$POT_FILE" 2>/dev/null
            msgattrib --no-obsolete -o "$po_file" "$po_file"

            # Build .-mo file
            base=$(basename "$po_file" .po)

            mo_dir="./build/locale/$lang/LC_MESSAGES"
            mkdir -p "$mo_dir"

            mo_file="$mo_dir/$PROJECT_NAME.mo"
            msgfmt -o "$mo_file" "$po_file" > /dev/null 2>&1
        done
    done
fi
