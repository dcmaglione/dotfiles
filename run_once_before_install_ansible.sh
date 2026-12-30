#!/bin/bash
set -euo pipefail

install_on_linux() {
    sudo dnf install -y ansible
}

install_on_darwin() {
    brew install ansible
}

OS="$(uname -s)"
case "${OS}" in
    Linux*)
        command -v ansible-playbook &> /dev/null || install_on_linux
        ;;
    Darwin*)
        command -v ansible-playbook &> /dev/null || install_on_darwin
        ;;
    *)
        echo "Unsupported operating system: ${OS}"
        exit 1
        ;;
esac

echo "Ansible installation complete."
