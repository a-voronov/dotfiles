#!/bin/bash

clear

tree -C -L 2

printf "\n"
bat --theme=ansi --paging=never \
    --file-name '~/.config/mise/config.toml' \
    ~/.config/mise/config.toml

printf "\n"
git log --oneline --graph --color=always -4

# ANSI colors
printf "\n"
for i in {30..37}; do
    printf "\e[%sm █████ \e[0m" "$i"
done
printf "\n"
for i in {90..97}; do
    printf "\e[%sm █████ \e[0m" "$i"
done

# Text styles
printf "\n\n"
printf "\e[0mNormal  "
printf "\e[1mBold\e[0m  "
printf "\e[2mDimmed\e[0m  "
printf "\e[3mItalic\e[0m  "
printf "\e[4mUnderline\e[0m  "
printf "\e[7mInverse\e[0m\n\n"
