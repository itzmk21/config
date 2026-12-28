# Setup timer services

```bash
systemctl --user enable --now backup.timer
systemctl --user enable --now azan.timer
systemctl --user enable --now break.timer

systemctl --user list-timers

journalctl --user -u *.service

systemctl --user daemon-reload
```
