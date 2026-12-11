# --- iTerm2 shell integration (add near the end of ~/.bash_profile) ---
# Report the short hostname (e.g. wcoss3-login-02) instead of the full
# domain name, so the iTerm2 title and status bar stay readable.
iterm2_hostname=${HOSTNAME%%.*}
if [ -f ~/.iterm2_shell_integration.bash ]; then
  source ~/.iterm2_shell_integration.bash
fi
