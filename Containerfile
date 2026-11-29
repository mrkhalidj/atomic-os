# Keep in sync with FEDORA_VERSION in .github/workflows/build.yml
ARG FEDORA_VERSION=45
FROM quay.io/fedora/fedora-silverblue:${FEDORA_VERSION}

COPY apps.preinstall /usr/share/flatpak/preinstall.d/

# Check if automatic staging is present in config file or insert it
RUN grep '^AutomaticUpdatePolicy=stage' /etc/rpm-ostreed.conf || \
    echo "AutomaticUpdatePolicy=stage" >> /etc/rpm-ostreed.conf

# Enable automatic image updater
RUN systemctl enable rpm-ostreed-automatic.timer

# Add then enable flatpak preinstall service
COPY flatpak-preinstall.service /usr/lib/systemd/system/
RUN systemctl enable flatpak-preinstall.service