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
SPDX-FileCopyrightText: 2024-2026 Suguru Hirahara
SPDX-FileCopyrightText: 2025 MASH project contributors
SPDX-FileCopyrightText: 2025, 2026 spatterlight

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Dashbrr

The playbook can install and configure [Dashbrr](https://github.com/autobrr/dashbrr) for you.

Dashbrr is a dashboard for monitoring and managing the services of a media stack, such as [Autobrr](../autobrr/README.md), the "* Arr" applications, download clients and media servers, with live health checks and status updates.

See the project's [documentation](https://github.com/autobrr/dashbrr/blob/main/README.md) to learn what Dashbrr does and why it might be useful to you.

For details about configuring the [Ansible role for Dashbrr](https://github.com/mother-of-all-self-hosting/ansible-role-dashbrr), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-dashbrr/blob/main/docs/configuring-dashbrr.md) online
- 📁 `roles/galaxy/dashbrr/docs/configuring-dashbrr.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Postgres](../postgres/README.md) / [SQLite](https://www.sqlite.org/) database
- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

To enable this service, add the following configuration to your `vars.yml` file:

```yaml
########################################################################
#                                                                      #
# dashbrr                                                              #
#                                                                      #
########################################################################

dashbrr_enabled: true

dashbrr_hostname: mash.example.com
dashbrr_path_prefix: /dashbrr

########################################################################
#                                                                      #
# /dashbrr                                                             #
#                                                                      #
########################################################################
```

### Select database to use

Dashbrr can use either Postgres or SQLite, and you need to choose one. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-dashbrr/blob/main/docs/configuring-dashbrr.md#specify-database) on the role's documentation for details.

### Create the first account

Until Dashbrr has a user, anyone who can reach it can register and claim the instance. For a public deployment, create your account before starting Dashbrr.

1. Run `just run-tags install-all` to install Dashbrr and its dependencies without starting Dashbrr.
2. On the server, follow the role's [first-account instructions](https://github.com/mother-of-all-self-hosting/ansible-role-dashbrr/blob/main/docs/configuring-dashbrr.md#create-the-first-account-promptly) to run the `user create` command.
   If you use Postgres, follow the instructions there for mounting the socket or joining the database network.
3. Run `just start-all` on a new server or if step 1 also updated other services. Otherwise, run `just start-group dashbrr`.

If only you can reach Dashbrr, you can follow the usual [installation](../../docs/installing.md) process and register the first account in your browser.

## Usage

After running the command for installation, the Dashbrr instance becomes available at the URL specified with `dashbrr_hostname` and `dashbrr_path_prefix`. With the configuration above, the service is hosted at `https://mash.example.com/dashbrr`.

To get started, open the URL with a web browser to log in to the instance.

### Adding services

Dashbrr shares the container network of Traefik with the other services installed by the playbook, so it can reach them by container name, such as `http://mash-autobrr:7474`, `http://mash-sonarr:8989` or `http://mash-plex:32400`. If a path prefix is set for Sonarr, Radarr, Lidarr, Prowlarr or qui, append it to its URL, as they serve under it themselves. Autobrr, Plex, Jellyfin and Seerr are reached without theirs, as Traefik removes it before passing requests on.

These URLs only work inside the container network, so also set each service's "Access URL" to its public address, such as `https://mash.example.com/sonarr`. Otherwise the links on the dashboard point at the container URL, which your web browser cannot open.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-dashbrr/blob/main/docs/configuring-dashbrr.md#troubleshooting) on the role's documentation for details.

## Related services

- "* Arr" applications — [Lidarr](../lidarr/README.md) / [Prowlarr](../prowlarr/README.md) / [Radarr](../radarr/README.md) / [Sonarr](../sonarr/README.md)
- [Autobrr](../autobrr/README.md)
- [Jellyfin](../jellyfin/README.md)
- [Plex](../plex/README.md)
- [qui](../qui/README.md)
