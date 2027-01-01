# Palace and Solgame for Linux

Install the stable x86_64 builds with Flatpak. Flathub supplies the Freedesktop runtime.

```sh
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak remote-add --if-not-exists mtandersson-games https://mtandersson.github.io/flatpak-repo/games.flatpakrepo
flatpak install mtandersson-games io.github.mtandersson.Palace io.github.mtandersson.Solgame
```

Run `flatpak update` to get new releases. The signing key fingerprint is
`747D 1051 9CAB 0329 3185 937D 82E9 3331 F329 AD92`.

## Publishing

[Publish games](../../actions/workflows/publish.yml) checks the latest stable
[Palace](https://github.com/mtandersson/palace-game/releases/latest) and
[Solgame](https://github.com/mtandersson/solgame/releases/latest) releases every
six hours at minute 23 UTC. Use Run workflow on main for an immediate refresh.
Keep the asset names Palace-x86_64.flatpak and Solgame-x86_64.flatpak.
A missing asset or SHA-256 mismatch prevents deployment of both games.
[Published versions](https://mtandersson.github.io/flatpak-repo/releases.tsv)
lists each filename, tag, digest and GitHub asset URL.

GitHub Pages uses Actions deployments. The repository secret FLATPAK_SIGNING_KEY
holds the armored private key matching signing.asc. Keep a separate secure backup.
Only trusted maintainers should have write access to any of the three repositories.
Check scheduled runs periodically as GitHub can disable schedules after inactivity.
