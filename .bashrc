# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

#editor
export EDITOR=nvim
export VISUAL=nvim


# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# Keep up to 100,000 commands in memory and in ~/.bash_history
HISTSIZE=100000
HISTFILESIZE=100000

# Set history format to include timestamps
HISTTIMEFORMAT="%Y-%m-%d %T "

# avoid duplicates..
export HISTCONTROL=ignoredups:erasedups

# append history entries..
shopt -s histappend

# After each command, save and reload history
export PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"


# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

alias moviestat='ps -C cosmic-idle -o state,cmd'
alias movieon='pkill -STOP -x cosmic-idle && echo "🎬 Movie Mode: ON (Screen sleep disabled)"'
alias movieoff='pkill -CONT -x cosmic-idle && echo "🔒 Movie Mode: OFF (Screen sleep restored)"'

# Show a directory listing when using 'cd'
function cd() {
    new_directory="$*";
    if [ $# -eq 0 ]; then
        new_directory=${HOME};
    fi;
    builtin cd "${new_directory}" && /bin/ls -alhF --time-style=long-iso --color=auto --ignore=lost+found
}

# Extract any archive safely into a single folder (never scatters loose files)
# Usage: extract <archive_file>
function extract () {
  if [ ! -f "$1" ]; then
    echo "'$1' is not a valid file"
    return 1
  fi

  local file="$1"
  local base_name="${file##*/}"
  local folder_name="${base_name%.*}"
  # Strip .tar if it was a double extension like .tar.gz or .tar.xz
  folder_name="${folder_name%.tar}"

  # Prevent overwriting an existing folder with the same name
  if [ -e "$folder_name" ]; then
    echo "Error: '$folder_name' already exists in this directory."
    return 1
  fi

  # Extract safely inside a hidden temporary staging folder first
  local tmp_dir
  tmp_dir=$(mktemp -d ".extract_tmp.XXXXXX") || return 1

  local status=0
  case "$file" in
    *.tar.bz2|*.tbz2) tar xjf "$file" -C "$tmp_dir" ;;
    *.tar.gz|*.tgz)   tar xzf "$file" -C "$tmp_dir" ;;
    *.tar.xz|*.txz)   tar xJf "$file" -C "$tmp_dir" ;;
    *.tar)            tar xf "$file" -C "$tmp_dir"  ;;
    *.bz2)            bunzip2 -c "$file" > "$tmp_dir/$folder_name" ;;
    *.gz)             gunzip -c "$file" > "$tmp_dir/$folder_name"  ;;
    *.rar)            unrar x "$file" "$tmp_dir/"   ;;
    *.zip)            unzip "$file" -d "$tmp_dir"   ;;
    *.7z)             7z x "$file" -o"$tmp_dir"     ;;
    *)
      echo "'$file' cannot be extracted via extract()"
      rmdir "$tmp_dir"
      return 1
      ;;
  esac
  status=$?

  if [ $status -ne 0 ]; then
    echo "Extraction failed."
    rm -rf "$tmp_dir"
    return $status
  fi

# Ensure extracted folders/files have normal user permissions (fixes read-only Windows zip attributes)
  chmod -R u+rwX "$tmp_dir"

  # Count top-level items inside the staging folder (including hidden files)
  shopt -s nullglob dotglob
  local items=("$tmp_dir"/*)
  shopt -u nullglob dotglob

  if [ ${#items[@]} -eq 1 ] && [ -d "${items[0]}" ]; then
    # Archive already had a single root folder: move it up without double-nesting
    local inner_name="${items[0]##*/}"
    if [ -e "$inner_name" ]; then
      echo "Error: '$inner_name' already exists in this directory."
      rm -rf "$tmp_dir"
      return 1
    fi
    mv "${items[0]}" .
    rmdir "$tmp_dir"
    echo "Extracted into '$inner_name/'"
  else
    # Archive had loose files or multiple folders: keep them inside the named folder
    if [ -e "$folder_name" ]; then
      echo "Error: '$folder_name' already exists in this directory."
      rm -rf "$tmp_dir"
      return 1
    fi
    mv "$tmp_dir" "$folder_name"
    echo "Extracted into '$folder_name/'"
  fi
}


alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
alias v='nvim'

# Soft blue prompt (default is 32, green)
PROMPT_COLOR=34
