- **DOCK005 now sees sudo installed by other package managers** —
  the rule only recognised `apt-get install` and `apk add`, so an
  image built on a RHEL/Fedora, openSUSE or Arch base could install
  sudo in plain sight (`yum install -y sudo`, `dnf -y install sudo`,
  `microdnf`/`tdnf install`, `zypper install`/`in`,
  `pacman -S`/`-Sy`/`--sync`) and stay silent; plain `apt install`
  and flag-before-verb forms (`apk --no-cache add`) were missed too.
  All of those now fire DOCK005 (medium, CWE-250). Removal and query
  verbs (`yum remove`, `apt-get purge`, `apk del`, `pacman -R`,
  `pacman -Ss`/`-Si`) and a sudo mention after a command separator
  stay silent. Dockerfile fixtures extended and covered by selftest
  (`TestDock005PackageManagers`).
