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

# HolyArrs

The playbook can install and configure [HolyArrs](https://holyarrs.com/) for you.

HolyArrs is a single app for shows, movies, music and downloads, which takes the place of [Sonarr](../sonarr/README.md), [Radarr](../radarr/README.md), [Lidarr](../lidarr/README.md), [Bazarr](../bazarr/README.md), [Prowlarr](../prowlarr/README.md) and [Seerr](../seerr/README.md). It finds titles, sends them to your download client, organizes the finished files into your library and lets others request what to add.

See the project's [documentation](https://docs.holyarrs.com/) to learn what HolyArrs does and why it might be useful to you.

For details about configuring the [Ansible role for HolyArrs](https://github.com/mother-of-all-self-hosting/ansible-role-holyarrs), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-holyarrs/blob/main/docs/configuring-holyarrs.md) online
- 📁 `roles/galaxy/holyarrs/docs/configuring-holyarrs.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

To enable this service, add the following configuration to your `vars.yml` file:

```yaml
########################################################################
#                                                                      #
# holyarrs                                                             #
#                                                                      #
########################################################################

holyarrs_enabled: true

holyarrs_hostname: mash.example.com
holyarrs_path_prefix: /holyarrs

########################################################################
#                                                                      #
# /holyarrs                                                            #
#                                                                      #
########################################################################
```

### Mounting your media library and downloads

To give HolyArrs access to your media library and downloads, mount them into its container with `holyarrs_container_additional_volumes_custom`. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-holyarrs/blob/main/docs/configuring-holyarrs.md#mounting-additional-data-directories-optional) on the role's documentation for details.

### Create the owner account at startup

Anyone who can reach a fresh HolyArrs instance can create its owner account. If the hostname is public, configure HolyArrs to create the account at startup before you install it.

On a new server, the user who runs HolyArrs does not exist yet. Create it first by running `just run-tags setup-system-user`.

On the server, create a file containing the owner password. Use at least eight characters, give ownership of the file to the user who runs HolyArrs (`mash` by default), and set its permissions to `0600`.

Add the following to `vars.yml` and replace the example host path with the path to your password file. If you already set either variable, add these entries to its existing value.

```yaml
holyarrs_container_additional_volumes_custom:
  - type: bind
    src: /path/on/the/host/holyarrs-owner-password
    dst: /run/secrets/holyarrs_owner
    options: readonly

holyarrs_environment_variables_additional_variables: |
  HOLYARRS_OWNER_NAME=admin
  HOLYARRS_OWNER_PASSWORD_FILE=/run/secrets/holyarrs_owner
```

See the [HolyArrs first-run documentation](https://docs.holyarrs.com/start/first-run/#start-without-the-wizard) for details. Then run the [installation](../../docs/installing.md).

HolyArrs reads the file only while there is no owner, but the container needs it to exist at every start. To delete it after the first start, remove these entries from `vars.yml` and re-run the installation first.

## Usage

After running the command for installation, the HolyArrs instance becomes available at the URL specified with `holyarrs_hostname` and `holyarrs_path_prefix`. With the configuration above, the service is hosted at `https://mash.example.com/holyarrs`.

To get started, open the URL with a web browser to log in to the instance.

### Connecting to other services

HolyArrs shares the container network of Traefik with the [qBittorrent](../qbittorrent/README.md), [Plex Media Server](../plex/README.md) and [Jellyfin](../jellyfin/README.md) instances installed by the playbook, so it can reach them by container name: `http://mash-qbittorrent:8080`, `http://mash-plex:32400` and `http://mash-jellyfin:8096`. They are reached without their path prefixes, as Traefik removes them before passing requests on.

The same goes for the [Sonarr](../sonarr/README.md), [Radarr](../radarr/README.md), [Lidarr](../lidarr/README.md), [Prowlarr](../prowlarr/README.md), [Bazarr](../bazarr/README.md) and [Seerr](../seerr/README.md) instances, if you import your setup from them. Bazarr and Seerr are reached without their path prefixes too. If a path prefix is set for Sonarr, Radarr, Lidarr or Prowlarr, append it to its URL, as they serve under it themselves.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-holyarrs/blob/main/docs/configuring-holyarrs.md#troubleshooting) on the role's documentation for details.

## Related services

- "* Arr" applications — [Bazarr](../bazarr/README.md) / [Lidarr](../lidarr/README.md) / [Prowlarr](../prowlarr/README.md) / [Radarr](../radarr/README.md) / [Sonarr](../sonarr/README.md)
- [Jellyfin](../jellyfin/README.md)
- [Plex](../plex/README.md)
- [qBittorrent](../qbittorrent/README.md)
- [Seerr](../seerr/README.md)
