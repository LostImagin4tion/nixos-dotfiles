status is-interactive; or return
test (uname -s) = Darwin; or return

# A Fish login shell does not load Homebrew's setup from .zprofile.
if not command -q brew
    for prefix in /opt/homebrew /usr/local
        if test -x "$prefix/bin/brew"
            fish_add_path --path --append "$prefix/bin" "$prefix/sbin"
            break
        end
    end
end

if command -q starship
    starship init fish | source
end
