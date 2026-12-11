# iterm2-config

Shared iTerm2 profiles for my Macs (Max, Toby, Lily), plus the shell
integration setup used on remote machines (Ursa, Nimbus).

## Profiles

`profiles/iterm2-profiles.json` holds 12 iTerm2 Dynamic Profiles:
four window sizes in three color sets.

| Size      | Window  | Font      |
|-----------|---------|-----------|
| Short     | 134x24  | Monaco 14 |
| ShortWide | 220x24  | Monaco 12 |
| Long      | 134x40  | Monaco 14 |
| LongLong  | 134x68  | Monaco 14 |

Color sets: piatto light, dark pastel, solarized light.
Profiles are named like `Short (piatto light)`.

Every profile is written out in full, so it does not depend on the
Mac's default profile. Profiles are marked `Rewritable`, so changes
made in iTerm2's Settings window are written back to the installed
copy of the file (see "Making changes").

## Installing on a Mac

    ./install.sh

This copies the JSON file into
`~/Library/Application Support/iTerm2/DynamicProfiles/`.
iTerm2 picks it up immediately; no restart needed.

Then, once per Mac, in iTerm2 Settings:
- Profiles: select `Short (piatto light)` and choose
  Other Actions > Set as Default.
- Delete any old (non-dynamic) profiles.
- General settings (not covered by this repo) are set per Mac.

## Making changes

Edits made in iTerm2's Settings window are saved to the *installed*
copy in `DynamicProfiles/`, not to this repo. To keep a change:

    cp ~/Library/Application\ Support/iTerm2/DynamicProfiles/iterm2-profiles.json profiles/
    git diff        # review
    git commit -am "describe the change"

Then `git pull && ./install.sh` on the other Macs.

## Remote machines (Ursa, Nimbus)

iTerm2 learns the remote host and current directory from iTerm2's
shell integration script running on the remote machine.

1. Copy `~/.iterm2_shell_integration.bash` to the remote home
   directory (Ursa already has it; copy it from there).
2. Add the contents of `remote/bash_profile_snippet.sh` near the end
   of the remote `~/.bash_profile`.
3. Log in again.
