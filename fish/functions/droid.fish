function droid --wraps=droid --description='Factory Droid CLI — wrapped with TERM=xterm for Kitty terminal compatibility'
    # Factory-AI/factory issue #580: Droid sends \33[?u on startup to opt into
    # the Kitty Keyboard Protocol (CSI u), but its TUI parser can't handle the
    # extended sequences Kitty sends back. Arrow keys render as "9B" (raw 0x9B
    # 8-bit CSI bytes) instead of navigating. TERM=xterm prevents Droid from
    # triggering the protocol, so Kitty falls back to standard CSI sequences.
    # TERM=xterm-256color does NOT work — only TERM=xterm does.
    TERM=xterm command droid $argv
end
