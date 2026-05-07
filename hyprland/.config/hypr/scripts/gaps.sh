#!/usr/bin/env bash

gaps_in=$(hyprctl -j getoption general:gaps_in | jq '.custom' | awk '{print $1}' | cut -c 2-)
gaps_out=$(hyprctl -j getoption general:gaps_out | jq '.custom' | awk '{print $1}' | cut -c 2-)

LOCKFILE="/tmp/hypr_gap_update.lock"

function update_conf_delayed() {
	# only one instance ever handles updating
    (
        flock -n 9 || exit 1 # exit if another process is already waiting to update
        sleep 10
        
		G_IN=$(hyprctl -j getoption general:gaps_in | jq '.custom' | awk '{print $1}' | cut -c 2-)
		G_OUT=$(hyprctl -j getoption general:gaps_out | jq '.custom' | awk '{print $1}' | cut -c 2-)
        
        sed -i "s/gaps_in *= *[0-9]\+/gaps_in = $G_IN/; s/gaps_out *= *[0-9]\+/gaps_out = $G_OUT/" ~/.config/hypr/hyprland.conf
    ) 9>$LOCKFILE
}

function inc_gaps_in () {
  hyprctl keyword general:gaps_in $((gaps_in+2))
}

function dec_gaps_in () {
  hyprctl keyword general:gaps_in $((gaps_in-2))
}

function inc_gaps_out () {
  hyprctl keyword general:gaps_out $((gaps_out+2))
}

function dec_gaps_out () {
  hyprctl keyword general:gaps_out $((gaps_out-2))
}

while [[ $# -gt 0 ]]; do
  case $1 in
    --inc_gaps_in)   inc_gaps_in;   shift ;;
    --dec_gaps_in)   dec_gaps_in;   shift ;;
    --inc_gaps_out)  inc_gaps_out;  shift ;;
    --dec_gaps_out)  dec_gaps_out;  shift ;;
    *)               printf "Error: Unknown option %s" "$1"; exit 1 ;;
  esac
done
update_conf_delayed
