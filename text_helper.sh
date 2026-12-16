#!/bin/bash
black() {
    tput setaf 0
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

red() {
    tput setaf 1
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

green() {
    tput setaf 2
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

yellow() {
    tput setaf 3
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

blue() {
    tput setaf 4
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

magenta() {
    tput setaf 5
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

cyan() {
    tput setaf 6
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}

white() {
    tput setaf 7
    tput cup "$1" "$2"
    echo "$3"
    tput sgr0
}