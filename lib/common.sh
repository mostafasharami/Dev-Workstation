#!/usr/bin/env bash

set -e
set -o pipefail

APP_NAME="Dev Workstation"

LOG_DIR="$HOME/.dev-workstation/logs"

mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/install.log"

RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
NC="\033[0m"

log_info() {

    echo -e "${BLUE}[INFO]${NC} $1"

}

log_success() {

    echo -e "${GREEN}[OK]${NC} $1"

}

log_warning() {

    echo -e "${YELLOW}[WARNING]${NC} $1"

}

log_error() {

    echo -e "${RED}[ERROR]${NC} $1"

}

command_exists() {

    command -v "$1" >/dev/null 2>&1

}

require_sudo() {

    if [[ $EUID -ne 0 ]]

    then

        sudo -v

    fi

}

install_package() {

    if dpkg -s "$1" >/dev/null 2>&1

    then

        log_info "$1 already installed"

    else

        sudo apt install -y "$1"

        log_success "$1 installed"

    fi

}
