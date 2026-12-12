# script-archive

Scripts and config snippets I no longer use, kept for reference after
changes to my desktop setup. They are not maintained and may not work on a
current system. More will be added here when a future setup change retires
something.

## Screen blanking and movie mode (COSMIC desktop)

Retired when I moved from COSMIC to Sway.

- `screen-blank`: locks the session with `loginctl lock-session`, waits
  3 seconds for the COSMIC greeter to settle, then turns the displays off
  with `wlopm --off "*"`.
- `screen-wake`: turns the displays back on with `wlopm --on "*"`.
- `movie-mode-on.desktop` / `movie-mode-off.desktop`: launcher entries
  that pause and resume `cosmic-idle` (`pkill -STOP` / `pkill -CONT`) so
  the screen doesn't switch off during a video.
- `movie-aliases.bash`: the same as shell aliases (`moviestat`, `movieon`,
  `movieoff`).
- `how-to-movie`: my notes on the above.

These went through several versions, including attempts with swayidle and
a screen lock. Only the last COSMIC versions are kept here. I've been told
the issue they worked around has since been fixed in COSMIC, but I haven't
tested that.
