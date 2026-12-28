#!/bin/bash
# ==========================================================
#  BACKUP TOOL
#  Creates a tar archive of files and folders, with optional
#  gzip compression. Validates every input before it runs.
# ==========================================================

# ---------- Colors and styles ----------
RESET='\033[0m'
BOLD='\033[1m'
DIM='\033[2m'
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'

# ---------- Helper functions ----------
banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "  ╔══════════════════════════════════════════════╗"
    echo "  ║                                              ║"
    echo "  ║              📦  BACKUP TOOL                 ║"
    echo "  ║        tar archives with gzip support        ║"
    echo "  ║                                              ║"
    echo "  ╚══════════════════════════════════════════════╝"
    echo -e "${RESET}"
}

step() {
    echo -e "\n${BLUE}${BOLD}[$1]${RESET} ${WHITE}$2${RESET}"
}

prompt() {
    echo -en "  ${YELLOW}›${RESET} $1 "
}

success() { echo -e "  ${GREEN}✔${RESET} $1"; }
info()    { echo -e "  ${CYAN}ℹ${RESET} $1"; }
error()   { echo -e "  ${RED}✘ $1${RESET}"; }

fail_exit() {
    error "$1"
    echo
    exit 1
}

spinner() {
    local pid=$1
    local msg=$2
    local frames='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
    local i=0
    while kill -0 "$pid" 2>/dev/null; do
        printf "\r  ${CYAN}%s${RESET} %s" "${frames:i++%${#frames}:1}" "$msg"
        sleep 0.1
    done
    printf "\r\033[K"
}

# ---------- Start ----------
banner

# ---------- Step 1: Sources ----------
step "1/4" "Select what to back up"
prompt "Enter one or more files or folders (separated by spaces):"
read -r srcs

if [ -z "$srcs" ]; then
    fail_exit "No source paths entered."
fi

# Verify every source path before doing any work.
for src in $srcs; do
    if [ -f "$src" ] || [ -d "$src" ]; then
        success "Found: ${BOLD}$src${RESET}"
    else
        fail_exit "'$src' does not exist."
    fi
done

# ---------- Step 2: Destination ----------
step "2/4" "Choose the destination"
prompt "Enter the existing directory where the backup should be saved:"
read -r bdir

if [ ! -d "$bdir" ]; then
    fail_exit "Directory '$bdir' does not exist."
fi
success "Destination accepted: ${BOLD}$bdir${RESET}"

# ---------- Step 3: Name and compression ----------
step "3/4" "Name the archive"
prompt "Backup filename (without .tar or .tar.gz):"
read -r bname

if [ -z "$bname" ]; then
    fail_exit "Backup name cannot be empty."
fi

prompt "Compress with gzip? (y/n):"
read -r comp

case "$comp" in
    y|Y|yes|Yes|YES)
        bfile="$bdir/$bname.tar.gz"
        topt="-czf"
        ;;
    n|N|no|No|NO)
        bfile="$bdir/$bname.tar"
        topt="-cf"
        ;;
    *)
        fail_exit "Invalid choice. Enter y or n."
        ;;
esac

# ---------- Step 4: Create the archive ----------
step "4/4" "Creating archive"
info "Output: ${BOLD}$bfile${RESET}"

tar "$topt" "$bfile" $srcs &
tar_pid=$!
spinner "$tar_pid" "Working, please wait..."
wait "$tar_pid"
status=$?

echo
if [ $status -eq 0 ]; then
    echo -e "${GREEN}${BOLD}"
    echo "  ╔══════════════════════════════════════════════╗"
    echo "  ║         ✔  BACKUP COMPLETED SUCCESSFULLY     ║"
    echo "  ╚══════════════════════════════════════════════╝"
    echo -e "${RESET}"
    info "File saved to: ${BOLD}$bfile${RESET}"
    echo
    exit 0
else
    fail_exit "Backup failed (tar exited with status $status)."
fi
