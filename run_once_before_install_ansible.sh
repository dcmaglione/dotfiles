#!/bin/bash
set -euo pipefail

install_on_fedora() {
    sudo dnf install -y ansible
}

install_on_mac() {
    brew install ansible
}

OS="$(uname -s)"
case "${OS}" in
    Linux*)
        command -v ansible-playbook &> /dev/null || install_on_fedora
        ;;
    Darwin*)
        command -v ansible-playbook &> /dev/null || install_on_mac
        ;;
    *)
        echo "Unsupported operating system: ${OS}"
        exit 1
        ;;
esac

echo "Ansible installation complete."
