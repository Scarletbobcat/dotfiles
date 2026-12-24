# Remote SSH access with Tailscale

Reach this Mac over SSH from another laptop or a phone, without exposing it to
the internet or managing SSH keys. On the Mac you want to reach, run:

```sh
./scripts/setup-tailscale.sh
```

It is safe to re-run. It installs the headless `tailscaled` daemon (the menu-bar
app can't run an SSH server), keeps the Mac awake on AC power, and runs
`tailscale up --ssh`, which prints a login URL the first time.

## Connecting

Install the Tailscale app on the other device and sign in to the same account.
On a phone, also install an SSH client such as Termius. Then:

```sh
ssh <user>@<machine-name>     # find names and IPs with `tailscale status`
```

Tailscale handles the login, so there are no keys to set up. The first
connection may ask you to confirm in a browser.

## Keeping it reachable

- **Disable key expiry** for the machine in the Tailscale admin console
  (Machines → device → ⋮ → Disable key expiry). Otherwise it drops off the
  network after about 180 days until you log in again.
- **Sleep is the usual cause when you can't connect.** Keep the Mac plugged in
  with the lid open. Undo the no-sleep setting with `sudo pmset -c sleep 1`.

## Managing the daemon

The daemon starts at boot and reconnects by itself. The `tsd` helper
(`home/dot_config/zsh/tools/tailscale.zsh`) controls it:

```sh
tsd            # who is online
tsd restart    # do this after `brew upgrade tailscale`
tsd stop       # take this machine offline
tsd start
```

To disconnect without stopping the daemon, use `sudo tailscale down` and
`sudo tailscale up --ssh`.
