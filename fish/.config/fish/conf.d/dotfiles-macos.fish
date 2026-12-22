test (uname -s) = Darwin; or return

fish_add_path --path --append "$HOME/go/bin" "$HOME/.cargo/bin"

set -gx ANDROID_HOME "$HOME/Library/Android/sdk"
set -gx ANDROID_SDK_ROOT "$ANDROID_HOME"

if test -n "$SSH_CONNECTION"
    set -gx EDITOR vim
else
    set -gx EDITOR nvim
end

set -gx DISABLE_TELEMETRY 1
set -gx DO_NOT_TRACK 1
set -gx CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC 1
set -gx DISABLE_ERROR_REPORTING 1
set -gx CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY 1
set -gx CLAUDE_CODE_DISABLE_AUTO_MEMORY 1
set -gx OTEL_METRICS_EXPORTER none
set -gx OTEL_LOGS_EXPORTER none

alias st 'git status'

if status is-interactive; and command -q starship
    starship init fish | source
end
