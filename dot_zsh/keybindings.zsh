bindkey -e

# word navigation
bindkey '^[[1;3D' backward-word      # Alt+Left
bindkey '^[[1;3C' forward-word       # Alt+Right
bindkey '^[[1;5D' backward-word      # Ctrl+Left
bindkey '^[[1;5C' forward-word       # Ctrl+Right

# line navigation and delete
bindkey '^[[H'    beginning-of-line  # Home
bindkey '^[OH'    beginning-of-line  # Home (application mode)
bindkey '^[[1~'   beginning-of-line  # Home (tmux)
bindkey '^[[F'    end-of-line        # End
bindkey '^[OF'    end-of-line        # End (application mode)
bindkey '^[[4~'   end-of-line        # End (tmux)
bindkey '^[[3~'   delete-char        # Delete
