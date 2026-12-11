# dotfiles

My Linux desktop configs and small scripts: Sway and i3 (tiling window managers), Waybar and Polybar, foot and Alacritty, rofi, tmux, yazi, plus a few helper scripts and a systemd user timer.

These are copies for reference, not a live sync of my setup.

## Placeholders

Personal values have been replaced with `<PLACEHOLDER>` names. Replace them with your own before using a file.

| Placeholder | File(s) | What to put there |
|---|---|---|
| `<DESKTOP_HOST>` | .local/bin/update-fleet, .local/bin/st-add-folder | Hostname of the main desktop |
| `<LAPTOP_HOST>` | .local/bin/update-fleet, .local/bin/st-add-folder | SSH host name of the laptop |
| `<DEV_HOST>` | .local/bin/update-fleet, .local/bin/st-add-folder | SSH host name of the dev VM |
| `<CLOUD_HOST>` | .local/bin/update-fleet | SSH host name of the cloud server |
| `<INVENTORY>` | .local/bin/update-fleet | Inventory file name; see ansible/inventory.example |
| `<EMAIL>` | .local/bin/mail-check | Mailbox address to check |
| `<IMAP_SERVER>` | .local/bin/mail-check | IMAP server of that mailbox |
| `<MAIL_PROVIDER>` | .local/bin/mail-check | Comment only: name of the mail provider |
| `<NOTES_FILE>` | .local/bin/sort-downloads.sh | Extra file name pattern to sort with the how-to notes |

## mail-check password

mail-check logs in over IMAP and reads the password from `~/.config/mail-check-pass`, so the password is never in the script or in git.

Create the file readable only by you, then put the password on the first line:

    install -m 600 /dev/null ~/.config/mail-check-pass
    $EDITOR ~/.config/mail-check-pass

If your mail provider offers app passwords, use one here, not your main password.
