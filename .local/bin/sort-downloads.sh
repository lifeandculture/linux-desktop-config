#!/bin/bash
# sort-downloads.sh - move files out of ~/Downloads by what they ARE (content),
# not by their extension.
# Usage:
#   sort-downloads.sh --dry-run    show what would move, move nothing
#   sort-downloads.sh              do it

# ---- Destinations ----
SRC="$HOME/Downloads"
PICTURES="$HOME/Pictures"
VIDEOS="$HOME/Videos"
DOCUMENTS="$HOME/Documents"
SCRIPTS="$HOME/script-examples"
HOWTO="$HOME/Documents/how-to"
ARTICLES="$HOME/Documents/articles"
MUSIC=/storage2/music      # mpd reads its library from here
# ----------------------

DRY=no
[ "$1" = "--dry-run" ] && DRY=yes
moved=0
left=0

# Only plain files directly in Downloads. Folders, hidden files and
# .torrent files (rtorrent uses them) are never touched.
while IFS= read -r -d '' f; do
  name=$(basename "$f")
  mime=$(file -b --mime-type "$f")
  # Scripts with no shebang line look like plain text, so go by name too
  case "$name" in
    *.sh|*.bash|*.py|*.pl|*.rb) mime=script ;;
    how-to-*|<NOTES_FILE>)  mime=howto ;;
    [0-9][0-9]-*.html|[0-9][0-9]-*.md) mime=article ;;
  esac
  case "$mime" in
    howto)    dest=$HOWTO ;;
    article)  dest=$ARTICLES ;;
    image/*)  dest=$PICTURES ;;
    video/*)  dest=$VIDEOS ;;
    audio/*)  dest=$MUSIC ;;
    script|text/x-shellscript|text/x-python|text/x-script.python|text/x-perl|text/x-ruby)
              dest=$SCRIPTS ;;
    application/pdf|text/plain|text/rtf|application/rtf|application/msword|application/vnd.ms-excel|application/vnd.ms-powerpoint|application/vnd.openxmlformats-officedocument.*|application/vnd.oasis.opendocument.*)
              dest=$DOCUMENTS ;;
    *)        dest="" ;;       # unknown, archives, ISOs, torrents: stay put
  esac

  if [ -z "$dest" ]; then
    echo "left:  $name ($mime)"
    left=$((left+1)); continue
  fi
  if [ ! -d "$dest" ]; then
    echo "!! $dest does not exist, left $name"
    left=$((left+1)); continue
  fi
  if [ -e "$dest/$name" ]; then
    echo "!! $name already exists in $dest, left it"
    left=$((left+1)); continue
  fi
  if [ "$DRY" = yes ]; then
    echo "would move: $name -> $dest"
  else
    mv -n "$f" "$dest/" && echo "moved: $name -> $dest"
  fi
  moved=$((moved+1))
done < <(find "$SRC" -maxdepth 1 -type f ! -name '.*' ! -name '*.torrent' -print0)

[ "$DRY" = yes ] && echo "Dry run: $moved would move, $left left in place." \
                 || echo "Done: $moved moved, $left left in place."
