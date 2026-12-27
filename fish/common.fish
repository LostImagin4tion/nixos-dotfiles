# Shared by both Macs. On NixOS, Fish is configured in nix/modules/common.nix.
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

if status is-interactive; and command -q starship
    starship init fish | source
end
