if status is-interactive
   # Commands to run in interactive sessions can go here
  pokemon-colorscripts -r --no-title
end

starship init fish | source


# pnpm
set -gx PNPM_HOME "/home/depz/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
