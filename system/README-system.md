# System files (not stowed)

These live outside your home folder, so they are copied by hand with sudo.

## Login screen: greetd + tuigreet

```sh
sudo xbps-install -S greetd tuigreet elogind
sudo cp /etc/greetd/config.toml /etc/greetd/config.toml.bak 2>/dev/null
sudo cp ~/.dotfiles/system/greetd/config.toml /etc/greetd/config.toml
sudo ln -s /etc/sv/dbus   /var/service/ 2>/dev/null   # if not enabled yet
sudo ln -s /etc/sv/greetd /var/service/
```

The greeter appears on VT 7 (Ctrl+Alt+F7). It starts Sway inside a proper
login session (elogind), which also gives you a correct XDG_RUNTIME_DIR, so
any `export XDG_RUNTIME_DIR=…` line you added for Sway can go.

If something is wrong: Ctrl+Alt+F1 still gives the normal text login.
To turn the greeter off again: `sudo rm /var/service/greetd`
