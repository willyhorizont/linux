# post-install > general

## A

1. Change password
```bash
sudo -i
passwd
exit
passwd "$USER"
exit
```

2. Remove Default Login Keyring
```bash
rm -f "$HOME/.local/share/keyrings/login.keyring"
```
