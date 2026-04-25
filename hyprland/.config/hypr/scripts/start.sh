#!/usr/bin/env bash

# init wallpaper daemon
awww-daemon &
awww init &
#
# set wallpaper 
awww img ~/Pictures/Wallpapers/.current

nm-applet --indicator & 

# waybar 
waybar &

# mako
mako &

# set cursor theme 
hyprctl setcursor Adwaita 24

# battery low notification
./battery_low

# Scaling fixes
export GDK_SCALE=1
export GDK_DPI_SCALE=1
export QT_AUTO_SCREEN_SCALE_FACTOR=1
export QT_SCALE_FACTOR=1.5
export QT_SCALE_FACTOR_ROUNDING_POLICY=Round

# Theme bridge for Qt apps
export QT_QPA_PLATFORMTHEME=qt5ct
export QT_STYLE_OVERRIDE=kvantum

