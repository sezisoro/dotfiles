abbr -a e nvim
#abbr -a la "ls -A"
#abbr -a ll "ls -alhF"
abbr -a mv "mv -i"
abbr -a cp "cp -i"
abbr -a rcp "rsync -amvz --no-o --no-p -P --exclude='.*'"
# From default cachy
#abbr -a tarnow "tar -acf "
#abbr -a untar "tar -zxvf "
abbr -a wget "wget -c"
abbr -a psmem "ps auxf | sort -nr -k 4"
abbr -a psmem10 "ps auxf | sort -nr -k 4 | head -10"
#abbr -a dir "dir --color=auto"
#abbr -a vdir "vdir --color=auto"
abbr -a grep "grep --color=auto"
abbr -a fgrep "fgrep --color=auto"
abbr -a egrep "egrep --color=auto"
#abbr -a hw "hwinfo --short"
abbr -a jctl "journalctl -p 3 -xb"

# Replace ls with eza
abbr -a ls "eza -al --color=always --group-directories-first --icons=always" # preferred listing
abbr -a la "eza -a --color=always --group-directories-first --icons=always" # all files and dirs
abbr -a ll "eza -l --color=always --group-directories-first --icons=always" # long format
abbr -a lt "eza -aT --color=always --group-directories-first --icons=always" # tree listing
abbr -a l. "eza -a | grep -e '^\.'" # show only dotfiles

# 3rd-Party
abbr -a kiss "kitten ssh"
abbr -a jup jupyter-lab
abbr -a oct "octave --no-gui"
abbr -a bi "beet import -t"
abbr -a bl "beet list -f '\$albumartist: \$album -- \$path'"
abbr -a bw 'set arg "added:$(date -I).."; beet write "$arg" && beet move "$arg"'
abbr -a ils "timg --grid 3x1 --upscale=i --center --title --frames=1 -bgray -Bdarkgray"
