#!/bin/bash
#
# NVIDIA GPU management for hybrid graphics.
#
# Usage:
#     gpu [status | on | off | run program [args]]
#
# Arguments:
#     status - The GPU status.
#     on  - Power on the dedicated GPU.
#     off - Power off the dedicated GPU.
#     run - Run the program on the dedicated GPU.
#         program - The program to run.
#             args - The arguments of the program.

# Set default Bash options.
set -o errexit
set -o nounset
set -o pipefail

# Define global variables.
declare -gr STATUS="status"
declare -gr ON="on"
declare -gr OFF="off"
declare -gr RUN="run"
declare -gr BLACKLIST_NOUVEAU_FILE="/etc/modprobe.d/blacklist-nouveau.conf"
declare -gr REMOVE_NVIDIA_FILE="/etc/udev/rules.d/00-remove-nvidia.rules"
declare -gr BLACKLIST_NOUVEAU_CONF=\
'# The nouveau blacklist configuration file.

# Blacklist nouveau.
blacklist nouveau
options nouveau modeset=0 '
declare -gr REMOVE_NVIDIA_RULES=\
'# The NVIDIA remove rules.

# Remove NVIDIA devices.
ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{power/control}="auto", ATTR{remove}="1"
ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{power/control}="auto", ATTR{remove}="1"
ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{power/control}="auto", ATTR{remove}="1"
ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x03[0-9]*", ATTR{power/control}="auto", ATTR{remove}="1"'

main() {
    local -r operation="${1:-}"
    local -ar command=("${@:2}")

    if [[ -z "${operation}" ]]; then
        echoError "Error: Provide an operation."
        exit 1
    elif [[ "${operation}" == "${STATUS}" ]]; then
        if isOn; then
            echo "NVIDIA GPU is enabled."
        else
            echo "NVIDIA GPU is disabled."
        fi
    elif [[ "${operation}" == "${ON}" ]]; then
        on
    elif [[ "${operation}" == "${OFF}" ]]; then
        off
    elif [[ "${operation}" == "${RUN}" ]]; then
        if [[ ${#command[@]} -eq 0 ]]; then
            echoError "Error: Missing the program to run."
            exit 1
        fi
        run "${command[@]}"
    else
        echoError "Error: Invalid operation \"${operation}\""
        exit 1
    fi
}

on() {
    if isOn; then
        echoError "Error: GPU already enabled."
        exit 1
    fi

    sudo rm -f "${REMOVE_NVIDIA_FILE}" "${BLACKLIST_NOUVEAU_FILE}"
    echo "Please reboot to apply changes."
}

off() {
    if ! isOn; then
        echoError "Error: GPU already disabled."
        exit 1
    fi

    echo "${BLACKLIST_NOUVEAU_CONF}" | \
            sudo tee "${BLACKLIST_NOUVEAU_FILE}" > /dev/null
    echo "${REMOVE_NVIDIA_RULES}" | \
            sudo tee "${REMOVE_NVIDIA_FILE}" > /dev/null
    echo "Please reboot to apply changes."
}

isOn() {
    [[ ! -f "${BLACKLIST_NOUVEAU_FILE}" || ! -f "${REMOVE_NVIDIA_FILE}" ]]
}

run() {
    if ! isOn; then
        echoError "Error: GPU is disabled."
        exit 1
    fi

    __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia "${command[@]}"
}

echoError() {
    local -r errorMessage="${1}"
    echo -e "${errorMessage}" 1>&2
}

main "${@}"
