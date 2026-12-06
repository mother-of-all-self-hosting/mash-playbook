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

# Cinephage

The playbook can install and configure [Cinephage](https://github.com/Cinephage/Cinephage) for you.

Cinephage manages movies and TV shows in a single application: it searches indexers, sends releases to download clients, imports and renames the files, and fetches subtitles. It can also stream through `.strm` files and manage Live TV.

See the project's [documentation](https://docs.cinephage.net/) to learn what Cinephage does and why it might be useful to you.

For details about configuring the [Ansible role for Cinephage](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md) online
- 📁 `roles/galaxy/cinephage/docs/configuring-cinephage.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# cinephage                                                            #
#                                                                      #
########################################################################

cinephage_enabled: true

cinephage_hostname: cinephage.example.com

# Put a strong secret below, generated with `pwgen -s 64 1` or in another way
cinephage_environment_variables_better_auth_secret: ''

########################################################################
#                                                                      #
# /cinephage                                                           #
#                                                                      #
########################################################################
```

Cinephage uses the secret to sign sessions and encrypt the credentials it stores. Keep a copy of it: changing it later signs every user out and makes those credentials unreadable.

**Note**: hosting Cinephage under a subpath (by configuring the `cinephage_path_prefix` variable) does not seem to be possible due to Cinephage's technical limitations.

### Mounting your media library and downloads

To give Cinephage access to your media library and downloads, mount them into its container with `cinephage_container_additional_volumes_custom`. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md#mounting-additional-data-directories-optional) on the role's documentation for details.

## Usage

After running the command for installation, the Cinephage instance becomes available at the URL specified with `cinephage_hostname`. With the configuration above, the service is hosted at `https://cinephage.example.com`.

To get started, open the URL with a web browser to create the owner account. On its first start Cinephage downloads a browser it uses for solving captchas (about 1.3 GB), so this may take several minutes.

>[!IMPORTANT]
> Cinephage serves an unauthenticated setup page until its first account exists, so it is recommended to create the account immediately after the installation. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md#create-the-first-account-promptly) on the role's documentation for how to put it behind HTTP Basic authentication until then.

### Connecting to other services

Cinephage shares the container network of Traefik with the [qBittorrent](../qbittorrent/README.md), [Plex Media Server](../plex/README.md) and [Jellyfin](../jellyfin/README.md) instances installed by the playbook, so it can reach them by container name: `http://mash-qbittorrent:8080`, `http://mash-plex:32400` and `http://mash-jellyfin:8096`. They are reached without their path prefixes, as Traefik removes them before passing requests on.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md#troubleshooting) on the role's documentation for details.

## Related services

- [Jellyfin](../jellyfin/README.md)
- [Plex](../plex/README.md)
- [qBittorrent](../qbittorrent/README.md)
