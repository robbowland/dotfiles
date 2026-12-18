#!/bin/fish

######################################
# Upgrade yabai, which the installer
# pins so `brew upgrade` skips it, and
# point the passwordless
# `sudo yabai --load-sa` rule at the
# new binary before yabai starts again.
######################################
function yabai-upgrade --description "Upgrade yabai and refresh its sudoers rule"
    yabai --stop-service
    brew unpin yabai
    brew upgrade yabai
    set --local upgrade_status $status
    brew pin yabai

    if test $upgrade_status -eq 0
        ~/.config/yabai/.scripts/refresh-sudoers
    end

    yabai --start-service
    return $upgrade_status
end
