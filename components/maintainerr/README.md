<!--
SPDX-FileCopyrightText: 2020 Aaron Raimist
SPDX-FileCopyrightText: 2020 Chris van Dijk
SPDX-FileCopyrightText: 2020 Dominik Zajac
SPDX-FileCopyrightText: 2020 Mickaël Cornière
SPDX-FileCopyrightText: 2020-2024 MDAD project contributors
SPDX-FileCopyrightText: 2020-2024 Slavi Pantaleev
SPDX-FileCopyrightText: 2022 François Darveau
SPDX-FileCopyrightText: 2022 Julian Foad
SPDX-FileCopyrightText: 2022 Warren Bailey
SPDX-FileCopyrightText: 2023 Antonis Christofides
SPDX-FileCopyrightText: 2023 Felix Stupp
SPDX-FileCopyrightText: 2023 Julian-Samuel Gebühr
SPDX-FileCopyrightText: 2023 Pierre 'McFly' Marty
SPDX-FileCopyrightText: 2024 Thomas Miceli
SPDX-FileCopyrightText: 2024-2026 Suguru Hirahara
SPDX-FileCopyrightText: 2026 spatterlight

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Maintainerr

The playbook can install and configure [Maintainerr](https://maintainerr.info/) for you.

Maintainerr keeps the library of a media server such as [Plex Media Server](../plex/README.md) or [Jellyfin](../jellyfin/README.md) tidy. It matches media against rules built from what the media server, the "* Arr" applications, [Seerr](../seerr/README.md) and [Tautulli](../tautulli/README.md) know about it, shows the matches in a "Leaving soon" collection, and then removes them.

See the project's [documentation](https://docs.maintainerr.info/) to learn what Maintainerr does and why it might be useful to you.

For details about configuring the [Ansible role for Maintainerr](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr/blob/main/docs/configuring-maintainerr.md) online
- 📁 `roles/galaxy/maintainerr/docs/configuring-maintainerr.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# maintainerr                                                          #
#                                                                      #
########################################################################

maintainerr_enabled: true

maintainerr_hostname: maintainerr.example.com

########################################################################
#                                                                      #
# /maintainerr                                                         #
#                                                                      #
########################################################################
```

>[!NOTE]
> The `maintainerr_path_prefix` variable can be adjusted to host under a subpath (e.g. `maintainerr_path_prefix: /maintainerr`). Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr/blob/main/docs/configuring-maintainerr.md#set-the-hostname) on the role's documentation for what does not work under a subpath.

### Configuring HTTP Basic authentication

Since there does not exist an authentication system on the web interface, the HTTP Basic authentication on Traefik is enabled for the web interface by default, considering the nature of the service. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr/blob/main/docs/configuring-maintainerr.md#configuring-http-basic-authentication) on the role's documentation for details about how to set it up.

### Connecting to Plex Media Server or Jellyfin

If [Plex Media Server](../plex/README.md) or [Jellyfin](../jellyfin/README.md) is enabled as well, the playbook wires Maintainerr to it automatically: Maintainerr joins its container network, and starting Maintainerr starts it too.

## Usage

After running the command for installation, the Maintainerr instance becomes available at the URL specified with `maintainerr_hostname`. With the configuration above, the service is hosted at `https://maintainerr.example.com`.

To get started, open the URL with a web browser and connect Maintainerr to your media server. To connect the Plex Media Server installed by the playbook, use the hostname `mash-plex` and the port `32400`. To connect Jellyfin, use `http://mash-jellyfin:8096`.

Maintainerr shares the container network of Traefik with the [Seerr](../seerr/README.md), [Sonarr](../sonarr/README.md), [Radarr](../radarr/README.md) and [Tautulli](../tautulli/README.md) instances installed by the playbook, so it can reach them by container name: `http://mash-seerr:5055`, `http://mash-sonarr:8989`, `http://mash-radarr:7878` and `http://mash-tautulli:8181`. If a path prefix is set for Sonarr, Radarr or Tautulli, append it to its URL. Seerr is reached without its path prefix, as Traefik removes it before passing requests on.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr/blob/main/docs/configuring-maintainerr.md#troubleshooting) on the role's documentation for details.

## Related services

- [Jellyfin](../jellyfin/README.md)
- [Plex Media Server](../plex/README.md)
- [Radarr](../radarr/README.md)
- [Seerr](../seerr/README.md)
- [Sonarr](../sonarr/README.md)
- [Tautulli](../tautulli/README.md)
