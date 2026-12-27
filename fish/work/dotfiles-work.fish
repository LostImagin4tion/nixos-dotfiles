set -gx ANDROID_HOME "$HOME/Library/Android/sdk"
set -gx ANDROID_SDK_ROOT "$ANDROID_HOME"

set -gx EDITOR nvim
test -n "$SSH_CONNECTION"; and set -gx EDITOR vim

set -gx DISABLE_TELEMETRY 1
set -gx DO_NOT_TRACK 1
set -gx CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC 1
set -gx DISABLE_ERROR_REPORTING 1
set -gx CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY 1
set -gx CLAUDE_CODE_DISABLE_AUTO_MEMORY 1
set -gx OTEL_METRICS_EXPORTER none
set -gx OTEL_LOGS_EXPORTER none

alias st 'git status'

# CocoaPods needs UTF-8 even when the terminal supplies no locale.
test -n "$LANG"; or set -gx LANG en_US.UTF-8
set -q PYTORCH_ENABLE_MPS_FALLBACK; or set -gx PYTORCH_ENABLE_MPS_FALLBACK 1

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

if status is-interactive
    starship init fish | source
end
