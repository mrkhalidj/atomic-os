# atomic-os

Custom Fedora Silverblue image. Right now it's stock `quay.io/fedora/fedora-silverblue`, rebuilt and published to GHCR by `.github/workflows/build.yml` (on every push to `main` and once a week).

Set `FEDORA_VERSION` (in both `Containerfile` and the workflow) to the major version your fleet runs.

## Switch a machine

The GHCR package has to be public, or the machine needs registry auth.

```sh
sudo bootc switch ghcr.io/<owner>/atomic-os:latest
# or: sudo rpm-ostree rebase ostree-unverified-registry:ghcr.io/<owner>/atomic-os:latest
systemctl reboot
```

Check it with `rpm-ostree status`. Updates come from GHCR through `rpm-ostree upgrade` / `bootc upgrade`.

## Roll back

```sh
sudo rpm-ostree rollback
# or go back to stock:
sudo rpm-ostree rebase ostree-remote-image:fedora:quay.io/fedora/fedora-silverblue:<N>
```
