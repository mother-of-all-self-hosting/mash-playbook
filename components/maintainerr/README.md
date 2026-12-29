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

Maintainerr cleans up the library of a media server such as [Plex Media Server](../plex/README.md) or [Jellyfin](../jellyfin/README.md), removing media which matches the rules you set.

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

maintainerr_hostname: mash.example.com
maintainerr_path_prefix: /maintainerr

########################################################################
#                                                                      #
# /maintainerr                                                         #
#                                                                      #
########################################################################
```

### Configuring HTTP Basic authentication

Since there does not exist an authentication system on the web interface, the HTTP Basic authentication on Traefik is enabled for the web interface by default, considering the nature of the service. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr/blob/main/docs/configuring-maintainerr.md#configuring-http-basic-authentication) on the role's documentation for details about how to set it up.

## Usage

After running the command for installation, the Maintainerr instance becomes available at the URL specified with `maintainerr_hostname` and `maintainerr_path_prefix`. With the configuration above, the service is hosted at `https://mash.example.com/maintainerr`.

To get started, open the URL with a web browser and connect Maintainerr to your media server.

Maintainerr shares the container network of Traefik with a various services which can be installed with the playbook. It can reach them with the container name as below:

| Service | URL |
| -------- | --- |
| [Jellyfin](../jellyfin/README.md) | `http://mash-jellyfin:8096` |
| [Plex Media Server](../plex/README.md) | `http://mash-plex:7878` |
| [Radarr](../radarr/README.md) | `http://mash-radarr:7878` |
| [Seerr](../seerr/README.md) | `http://mash-seerr:5055` |
| [Sonarr](../sonarr/README.md) | `http://mash-sonarr:8989` |
| [Tautulli](../tautulli/README.md) | `http://mash-tautulli:8181` |

>[!NOTE]
> If a path prefix is set for Sonarr, Radarr or Tautulli, append it to its URL. Seerr is reached without its path prefix, as Traefik removes it before passing requests on.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-maintainerr/blob/main/docs/configuring-maintainerr.md#troubleshooting) on the role's documentation for details.
