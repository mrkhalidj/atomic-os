# Keep in sync with FEDORA_VERSION in .github/workflows/build.yml
ARG FEDORA_VERSION=45
FROM quay.io/fedora/fedora-silverblue:${FEDORA_VERSION}

COPY default.preinstall /usr/share/flatpak/preinstall.d/default.preinstall

RUN echo "AutomaticUpdatePolicy=stage" >> /etc/rpm-ostreed.conf

RUN systemctl enable rpm-ostreed-automatic.timer
