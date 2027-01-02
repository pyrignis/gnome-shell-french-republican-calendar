#!/bin/sh
# Build the extension archive only. Archive validation, the Shexli gate and
# all tests live in the parent harness workspace:
# this script stages the runtime directory, compiles the catalogs and packs.
set -eu

ZIP_ONLY=0
while [ "$#" -gt 0 ]; do
    case "$1" in
        --zip-only) ZIP_ONLY=1 ;;
        *)
            printf 'Usage: %s [--zip-only]\n' "$0" >&2
            exit 2
            ;;
    esac
    shift
done

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
EXTENSION_DIR="$ROOT/french-republican-calendar@pyrignis.github.io"
UUID=$(uv run --no-project python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["uuid"])' "$EXTENSION_DIR/metadata.json")
GETTEXT_DOMAIN=$(uv run --no-project python3 -c 'import json, sys; print(json.load(open(sys.argv[1]))["gettext-domain"])' "$EXTENSION_DIR/metadata.json")
ARCHIVE="$ROOT/$UUID.zip"
GNOME_ARCHIVE="$ROOT/$UUID.shell-extension.zip"
STAGING=$(mktemp -d)
trap 'rm -rf "$STAGING"' EXIT INT TERM

[ "$(basename "$EXTENSION_DIR")" = "$UUID" ]
cp -a "$EXTENSION_DIR" "$STAGING/$UUID"
rm -rf "$STAGING/$UUID/screenshot.png" "$STAGING/$UUID/locale"
rm -f "$ARCHIVE" "$GNOME_ARCHIVE"

if ! command -v msgfmt >/dev/null 2>&1; then
    echo "msgfmt is required to compile translation catalogs" >&2
    exit 1
fi
if [ ! -d "$STAGING/$UUID/po" ]; then
    echo "Translation source directory not found: $STAGING/$UUID/po" >&2
    exit 1
fi
CATALOG_FOUND=0
for catalog in "$STAGING/$UUID/po"/*.po; do
    [ -f "$catalog" ] || continue
    CATALOG_FOUND=1
    break
done
if [ "$CATALOG_FOUND" -eq 0 ]; then
    echo "No translation catalog found in $STAGING/$UUID/po" >&2
    exit 1
fi

if [ "$ZIP_ONLY" -eq 0 ] && command -v gnome-extensions >/dev/null 2>&1; then
    set --
    for file in "$STAGING/$UUID"/*; do
        [ -f "$file" ] || continue
        name=${file##*/}
        case "$name" in
            extension.js|metadata.json|stylesheet.css|stylesheet-dark.css|stylesheet-light.css|prefs.js) continue ;;
        esac
        set -- "$@" "--extra-source=$name"
    done
    gnome-extensions pack --force --out-dir "$ROOT" \
        --podir="$STAGING/$UUID/po" --gettext-domain="$GETTEXT_DOMAIN" \
        "$@" "$STAGING/$UUID"
    mv "$GNOME_ARCHIVE" "$ARCHIVE"
else
    for catalog in "$STAGING/$UUID/po"/*.po; do
        [ -f "$catalog" ] || continue
        lang=${catalog##*/}
        lang=${lang%.po}
        mkdir -p "$STAGING/$UUID/locale/$lang/LC_MESSAGES"
        msgfmt "$catalog" -o "$STAGING/$UUID/locale/$lang/LC_MESSAGES/$GETTEXT_DOMAIN.mo"
    done
    rm -rf "$STAGING/$UUID/po"
    uv run --no-project python3 "$ROOT/scripts/zip_archive.py" "$STAGING/$UUID" "$ARCHIVE"
fi

printf '%s\n' "$ARCHIVE"
