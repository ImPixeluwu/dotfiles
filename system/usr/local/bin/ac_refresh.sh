#!/bin/bash
# Set the internal display refresh rate based on the charger:
#   plugged in -> 120 Hz, on battery -> 60 Hz
#
# Run by:
#   - udev, when plugging or unplugging (/etc/udev/rules.d/01-monitor-power.rules)
#   - Hyprland, on start and on config reload (hypr/hyprland/execs.lua)
#
# The state is always read from /sys, so arguments are ignored.
# Log: journalctl -t ac_refresh

export PATH=/usr/local/bin:/usr/bin:/bin

OUTPUT="eDP-1"
HZ_AC=120
HZ_BAT=60
POWER_DIR="${POWER_DIR:-/sys/class/power_supply}"

log() { logger -t ac_refresh -- "$*"; }

on_ac() {
    local dev
    for dev in "$POWER_DIR"/*; do
        [[ -r $dev/online && $(<"$dev/type") != Battery ]] || continue
        [[ $(<"$dev/scope") == Device ]] 2>/dev/null && continue # peripherals
        [[ $(<"$dev/online") != 0 ]] && return 0
    done 2>/dev/null
    return 1
}

current_hz() {
    hyprctl -i "$1" monitors all -j 2>/dev/null |
        jq -r --arg o "$OUTPUT" \
            '.[] | select(.name == $o and .disabled == false) | .refreshRate | round' 2>/dev/null
}

# Reuse the rule from monitors.lua and change only the rate, to keep the
# resolution, position, scale, mirroring and VRR.
set_hz() {
    hyprctl -i "$1" eval "
        local env = setmetatable({
            hl = setmetatable({
                monitor = function(m)
                    if m.output == '$OUTPUT' and m.mode then
                        m.mode = m.mode:gsub('@.*', '') .. '@$2'
                        hl.monitor(m)
                    end
                end,
            }, { __index = hl }),
        }, { __index = _G })
        assert(loadfile(os.getenv('HOME') .. '/.config/hypr/monitors.lua', 't', env))()
    " 2>&1
}

apply() {
    local sig=$1 hz now out try
    for try in 1 2 3 4 5; do
        # Read again on every attempt in case the charger connection is flaky
        if on_ac; then hz=$HZ_AC; else hz=$HZ_BAT; fi
        now=$(current_hz "$sig")
        [[ -n $now ]] || return 0 # Hyprland not running or display disabled
        if (( now >= hz - 1 && now <= hz + 1 )); then
            [[ -n $out ]] && log "$OUTPUT set to $now Hz"
            return 0
        fi
        out=$(set_hz "$sig" "$hz")
        sleep 1
    done
    log "ERROR: $OUTPUT is still at $now Hz, expected $hz Hz: $out"
    return 1
}

sleep 0.5 # let the charger state settle

status=0
for sock in /run/user/*/hypr/*/.socket.sock; do
    [[ -S $sock ]] || continue
    dir=${sock%/.socket.sock}
    export XDG_RUNTIME_DIR=${dir%/hypr/*}
    apply "${dir##*/}" || status=1
done
exit $status
