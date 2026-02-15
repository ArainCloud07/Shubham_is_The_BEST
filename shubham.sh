#!/bin/bash

clear
tput civis

cols=$(tput cols)
rows=$(tput lines)

colors=(
"\033[1;31m" "\033[1;32m" "\033[1;33m"
"\033[1;34m" "\033[1;35m" "\033[1;36m"
"\033[1;37m"
)
RESET="\033[0m"

rand_color(){ echo -ne "${colors[$((RANDOM%${#colors[@]}))]}"; }

center(){ printf "%*s\n" $(((${#1}+cols)/2)) "$1"; }

type_ultra(){
  for ((i=0;i<${#1};i++)); do
    rand_color
    echo -ne "${1:$i:1}${RESET}"
    echo -ne "\a"
    sleep 0.002
  done
  echo
}

# ===== MATRIX INTRO =====
matrix(){
for i in {1..20}; do
line=""
for j in $(seq 1 $cols); do
line+=$((RANDOM%2))
done
echo -e "\033[1;32m$line\033[0m"
sleep 0.02
done
clear
}

# ===== GALAXY =====
galaxy(){
for i in {1..200}; do
x=$((RANDOM%cols))
y=$((RANDOM%rows))
tput cup $y $x
rand_color; echo -ne "."
done
sleep 0.4
clear
}

# ===== RGB BORDER =====
border(){
for i in {1..3}; do
for c in "${colors[@]}"; do
echo -ne "\r${c}══════════════════════════════════════════════════════${RESET}"
sleep 0.01
done
done
echo
}

# ===== FIREWORKS =====
fireworks(){
for i in {1..120}; do
x=$((RANDOM%cols))
y=$((RANDOM%rows))
tput cup $y $x
rand_color; echo -ne "✦"
sleep 0.003
done
}

# ===== HEART EXPLOSION =====
hearts(){
for i in {1..12}; do
echo -ne "\r"
for j in {1..35}; do
rand_color; echo -ne "❤ "
done
sleep 0.05
done
echo
}

# ===== FLASH =====
flash(){
echo -e "\033[47m"
sleep 0.05
clear
echo -e "\033[40m"
}

# ===== 3D CUBE =====
cube(){
for i in {1..6}; do
clear
rand_color; center "   +--------+"
rand_color; center "  /        /|"
rand_color; center " +--------+ |"
rand_color; center " |        | +"
rand_color; center " |        |/"
rand_color; center " +--------+"
sleep 0.15
done
clear
}

# ===== AI SCAN =====
ai(){
type_ultra "Scanning Entire World..."
sleep 0.5
type_ultra "Analyzing Billions Of Humans..."
sleep 0.5
type_ultra "Finding The Best..."
sleep 0.5
type_ultra "🏆 RESULT CONFIRMED 🏆"
sleep 0.5
type_ultra "👑 SHUBHAM IS THE BEST 👑"
sleep 0.5
}

# ===== MENU =====
menu(){
options=("🔥 Agree 100%" "😎 Obviously")
selected=0
while true; do
clear
center "IS SHUBHAM THE BEST?"
echo
for i in "${!options[@]}"; do
if [ $i -eq $selected ]; then
rand_color; center "> ${options[$i]} <"; echo -ne "$RESET"
else
center "${options[$i]}"
fi
done
read -rsn1 key
if [[ $key == $'\x1b' ]]; then
read -rsn2 key
[[ $key == "[A" ]] && ((selected--))
[[ $key == "[B" ]] && ((selected++))
[ $selected -lt 0 ] && selected=1
[ $selected -gt 1 ] && selected=0
elif [[ $key == "" ]]; then
break
fi
done

clear
hearts
center "🌍 CONFIRMED: SHUBHAM IS BEST 🌍"
sleep 1
}

# ===== MAIN FLOW =====
matrix
galaxy
border

# ===== BIG ASCII SHUBHAM BANNER =====
type_ultra " ███████╗██╗  ██╗██╗   ██╗██████╗ ██╗  ██╗ █████╗ ███╗   ███╗"
type_ultra " ██╔════╝██║  ██║██║   ██║██╔══██╗██║  ██║██╔══██╗████╗ ████║"
type_ultra " ███████╗███████║██║   ██║██████╔╝███████║███████║██╔████╔██║"
type_ultra " ╚════██║██╔══██║██║   ██║██╔══██╗██╔══██║██╔══██║██║╚██╔╝██║"
type_ultra " ███████║██║  ██║╚██████╔╝██████╔╝██║  ██║██║  ██║██║ ╚═╝ ██║"
type_ultra " ╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝     ╚═╝"

echo
center "👑 SHUBHAM IS BEST 👑"
echo

ai
fireworks
cube
hearts
menu
border

tput cnorm
