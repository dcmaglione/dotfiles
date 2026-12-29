typeset -gA _prompt_git_sym=(
  clean     "%B%F{green}✓%f%b"
  ahead     "%F{cyan}▴%f"
  behind    "%F{magenta}▾%f"
  staged    "%B%F{green}●%f%b"
  unstaged  "%B%F{yellow}●%f%b"
  untracked "%B%F{red}●%f%b"
  unmerged  "%B%F{red}✕%f%b"
  stashed   "(%B%F{blue}✹%f%b)"
)

_prompt_git_status() {
  local raw
  raw="$(command git --no-optional-locks status --porcelain=v2 --branch --show-stash 2>/dev/null)" || return 0

  local oid="" head="" ahead=0 behind=0 stashed=0
  local staged=0 unstaged=0 untracked=0 unmerged=0
  local line
  local -a ab

  for line in "${(@f)raw}"; do
    case "$line" in
      "# branch.oid "*)  oid="${line#\# branch.oid }" ;;
      "# branch.head "*) head="${line#\# branch.head }" ;;
      "# branch.ab "*)
        ab=(${=line})
        ahead="${ab[3]#+}"
        behind="${ab[4]#-}"
        ;;
      "# stash "*) stashed=1 ;;
      [12]" "*)
        [[ "${line[3]}" != "." ]] && staged=1
        [[ "${line[4]}" != "." ]] && unstaged=1
        ;;
      "u "*) unmerged=1 ;;
      "? "*) untracked=1 ;;
    esac
  done

  [[ "$head" == "(detached)" ]] && head="${oid[1,7]}"
  [[ -n "$head" ]] || return 0

  local flags=""
  if (( staged || unstaged || untracked || unmerged )); then
    (( staged ))    && flags+="$_prompt_git_sym[staged]"
    (( unstaged ))  && flags+="$_prompt_git_sym[unstaged]"
    (( untracked )) && flags+="$_prompt_git_sym[untracked]"
    (( unmerged ))  && flags+="$_prompt_git_sym[unmerged]"
  else
    flags+="$_prompt_git_sym[clean]"
  fi

  (( ahead > 0 ))  && flags+="$_prompt_git_sym[ahead]"
  (( behind > 0 )) && flags+="$_prompt_git_sym[behind]"
  (( stashed ))    && flags+="$_prompt_git_sym[stashed]"

  print -r -- "[%B%F{green}±%f%F{white}${head:gs/%/%%}%f%b ${flags}]"
}

### Layout & async plumbing

_prompt_left="%B%(#.%F{red}.%F{white})%n%f%b@%m %B%F{white}%~%f%b"
_prompt_right="[%*]"
_prompt_char="%(#.%F{red}#.%F{green}\$)%f"

_prompt_spaces=""
_prompt_git=""
_prompt_async_fd=0
_prompt_last_pwd=""

_prompt_update_spaces() {
  local str="${_prompt_left}${_prompt_right}"
  local zero='%([BSUbfksu]|([FB]|){*})'
  local len=${#${(S%%)str//$~zero/}}
  local n=$(( COLUMNS - len - ${ZLE_RPROMPT_INDENT:-1} ))
  (( n < 1 )) && n=1
  _prompt_spaces="${(l:$n:: :)}"
}

_prompt_async_callback() {
  local fd=$1 result=""
  IFS= read -r -u "$fd" result
  zle -F "$fd"
  exec {fd}<&-
  if (( fd == _prompt_async_fd )); then
    _prompt_async_fd=0
    if [[ "$result" != "$_prompt_git" ]]; then
      _prompt_git="$result"
      zle && zle reset-prompt
    fi
  fi
}

_prompt_precmd() {
  _prompt_update_spaces

  if (( _prompt_async_fd )); then
    zle -F "$_prompt_async_fd" 2>/dev/null
    exec {_prompt_async_fd}<&- 2>/dev/null
    _prompt_async_fd=0
  fi

  if [[ "$PWD" != "$_prompt_last_pwd" ]]; then
    _prompt_git=""
    _prompt_last_pwd="$PWD"
  fi

  exec {_prompt_async_fd}< <(_prompt_git_status)
  zle -F "$_prompt_async_fd" _prompt_async_callback
}

### Prompt

setopt prompt_subst
PROMPT=$'$_prompt_left$_prompt_spaces$_prompt_right\n> $_prompt_char '
RPROMPT='$_prompt_git'

autoload -Uz add-zsh-hook
add-zsh-hook precmd _prompt_precmd
