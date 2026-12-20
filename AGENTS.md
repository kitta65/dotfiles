# Cloud Agent

The default shell in the Cloud environment is not zsh. Agent commands run in bash.

`./init.zsh` and mise bootstrap install activation into zsh. Because of that, bash may not find tools installed by mise. To check, use `mise exec --`. To check in a zsh environment, use `zsh -lc`.
