## Set values
## Run fastfetch as welcome message
function fish_greeting
    fastfetch
end

# Format man pages
set -x MANROFFOPT -c
# TODO: fallback autodetect
#set -x MANPAGER "less -R --use-color -Dd+r -Du+b"
set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"

# Set settings for https://github.com/franciscolourenco/done
set -U __done_min_cmd_duration 10000
set -U __done_notification_urgency_level low

## Environment setup
# Apply .profile: use this to put fish compatible .profile stuff in
if test -f ~/.fish_profile
    source ~/.fish_profile
end

# Append common directories for executable files to $PATH
fish_add_path ~/.local/bin ~/.cargo/bin ~/Applications/depot_tools

## Functions
## TODO: move
# Fish command history
function history
    builtin history --show-time='%F %T ' $argv
end

function backup --argument filename
    cp $filename $filename.bak
end

# Copy DIR1 DIR2
function copy
    set count (count $argv | tr -d \n)
    if test "$count" = 2; and test -d "$argv[1]"
        set from (echo $argv[1] | trim-right /)
        set to (echo $argv[2])
        command cp -r $from $to
    else
        command cp $argv
    end
end

if status is-interactive
    # Commands to run in interactive sessions can go here
    # Zellij
    set ZELLIJ_AUTO_ATTACH true
    # set ZELLIJ_AUTO_EXIT true # New instance every time
    eval (zellij setup --generate-auto-start fish | string collect)

    #function bind_bang
    #    switch (commandline -t)[-1]
    #        case "!"
    #            commandline -t -- $history[1]
    #            commandline -f repaint
    #        case "*"
    #            commandline -i !
    #    end
    #end

    # Use $EDITOR to edit the current command
    #Function edit-command
    #    set -q EDITOR; or return 1
    #    set -l tmpfile (mktemp); or return 1
    #    commandline >$tmpfile
    #    eval $EDITOR $tmpfile
    #    commandline -r -- (cat $tmpfile)
    #    rm $tmpfile
    #End

    function fish_user_key_bindings
        # Try using Alt-s instead
        #bind ! bind_bang
        # Try using Alt-e instead
        #bind ctrl-x-ctrl-e edit-command

        bind ctrl-left backward-bigword
        bind ctrl-right forward-bigword
        # TODO: fix, allegedly DNE but [backward-]kill-path-component works fine.
        #bind ctrl-left backward-path-component
        #bind ctrl-right forward-path-component
        bind alt-left prevd-or-backward-word
        bind alt-right nextd-or-forward-word
        #bind ctrl-backspace backward-kill-bigword
        #bind ctrl-delete kill-bigword
        bind ctrl-backspace backward-kill-path-component
        bind ctrl-delete kill-path-component
        bind alt-backspace backward-kill-word
        bind alt-delete kill-word
        bind ctrl-alt-backspace backward-kill-line
        bind ctrl-alt-delete kill-line
    end
end
