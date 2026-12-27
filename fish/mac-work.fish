# CocoaPods needs UTF-8 even when the terminal supplies no locale.
test -n "$LANG"; or set -gx LANG en_US.UTF-8
set -q PYTORCH_ENABLE_MPS_FALLBACK; or set -gx PYTORCH_ENABLE_MPS_FALLBACK 1

# ANDROID_HOME comes from common.fish, which conf.d loads first.
fish_add_path --path --append \
    "$HOME/.local/bin" \
    "$ANDROID_HOME/platform-tools" \
    "$ANDROID_HOME/emulator" \
    "$HOME/Library/Application Support/JetBrains/Toolbox/scripts"

# rbenv init always prepends shims, including in nested shells.
set -l rbenv_shims (rbenv root)/shims
while set -l i (contains -i -- "$rbenv_shims" $PATH)
    set -e PATH[$i]
end
rbenv init - --no-rehash fish | source
