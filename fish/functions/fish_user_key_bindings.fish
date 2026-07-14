function fish_user_key_bindings
    # fzf
    bind \cf fzf_change_directory

    # vim-like
    bind \cl forward-char

    # prevent iTerm2 from closing when typing Ctrl-D (EOF)
    bind \cd delete-char

    # ESC to cancel command line
    bind \e 'commandline -f cancel'
end

source ~/.config/fish/functions/fzf_key_bindings.fish
