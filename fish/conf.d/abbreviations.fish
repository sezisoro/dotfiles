abbr -a e nvim
#abbr -a la "ls -A"
#abbr -a ll "ls -alhF"
# Never let me fuck myself up
abbr -a mv "mv -i"
abbr -a cp "cp -i"
#abbr -a rm "rm -i"

# Apps
abbr -a oct "octave --no-gui"
abbr -a bi "beet import -t"
abbr -a bl "beet list -f '\$albumartist: \$album -- \$path'"
abbr -a bw 'set arg "added:$(date -I).."; beet write "$arg" && beet move "$arg"'
abbr -a ils "timg --grid=3x1 --upscale=i --center --title --frames=1 -bgray -Bdarkgray"

# Replace ls with eza
alias ls='eza -al --color=always --group-directories-first --icons=always' # preferred listing
alias la='eza -a --color=always --group-directories-first --icons=always' # all files and dirs
alias ll='eza -l --color=always --group-directories-first --icons=always' # long format
alias lt='eza -aT --color=always --group-directories-first --icons=always' # tree listing
alias l.="eza -a | grep -e '^\.'" # show only dotfiles

# Common use
alias tarnow='tar -acf '
alias untar='tar -zxvf '
alias wget='wget -c '
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias hw='hwinfo --short'

# Get the error messages from journalctl
alias jctl="journalctl -p 3 -xb"
