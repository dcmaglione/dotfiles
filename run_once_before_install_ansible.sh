#!/bin/bash
set -euo pipefail

command -v ansible-playbook &> /dev/null && exit 0

case "$(uname -s)" in
    Linux*)  sudo dnf install -y ansible ;;
    Darwin*) brew install ansible ;;
    *)       echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
esac
