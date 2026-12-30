#!/bin/bash
set -euo pipefail

case "$(uname -s)" in
    Linux*)
        command -v ansible-playbook &> /dev/null && exit 0
        sudo dnf install -y ansible
        ;;
    Darwin*)
        eval "$(/opt/homebrew/bin/brew shellenv)"
        command -v ansible-playbook &> /dev/null && exit 0
        brew install ansible
        ;;
    *)
        echo "Unsupported OS: $(uname -s)" >&2
        exit 1
        ;;
esac
