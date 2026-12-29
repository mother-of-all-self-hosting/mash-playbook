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

To enable this service, add the following configuration to your `vars.yml` file:

```yaml
########################################################################
#                                                                      #
# cinephage                                                            #
#                                                                      #
########################################################################

cinephage_enabled: true

cinephage_hostname: cinephage.example.com

########################################################################
#                                                                      #
# /cinephage                                                           #
#                                                                      #
########################################################################
```

Give Cinephage a dedicated hostname. The role serves it at the root of that hostname.

### Set a random string

You also need to set a random string to the variable as below by adding the following configuration to your `vars.yml` file. The value can be generated with `pwgen -s 64 1` or in another way.

```yaml
cinephage_environment_variables_better_auth_secret: YOUR_SECRET_KEY_HERE
```

>[!WARNING]
> Keep a copy of the value in a safe place and do not change it later. Changing it signs every user out and makes the credentials stored by Cinephage unreadable.

### Mounting your media library and downloads

To give Cinephage access to your media library and downloads, mount them into its container with `cinephage_container_additional_volumes_custom`. Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md#mounting-additional-data-directories-optional) on the role's documentation for details.

### Protect the first-run setup

Cinephage lets anyone who can reach the setup wizard create the first administrator account. For a public hostname, enable temporary HTTP Basic authentication on the Traefik route before installing Cinephage:

```yaml
cinephage_container_labels_traefik_middleware_basic_auth_enabled: true
cinephage_container_labels_traefik_middleware_basic_auth_users: YOUR_HTPASSWD_LINE_HERE
```

Replace the placeholder with an `htpasswd` entry. See the role's [first-account instructions](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md#create-the-first-account-promptly). Keep any direct container port or alternate route private until you have created the administrator.

## Usage

Run the [installation](../../docs/installing.md), then open `https://cinephage.example.com` and create the administrator in the setup wizard. If you enabled temporary Basic Auth, remove the two Basic Auth settings from `vars.yml` after creating the administrator and run the installation again.

### Keeping login rate limits per client

By default, Cinephage treats requests through Traefik as coming from one address. You can set `TRUSTED_PROXY_ADDRESSES` to include Traefik's address on the shared container network in order to enable the rate limit per IP addresses by visitors.

You can find its address by logging in to the server with SSH and running the command below:

```sh
docker inspect --format '{{ (index .NetworkSettings.Networks "traefik").IPAddress }}' mash-traefik
```

>[!NOTE]
> Docker may assign a different address when Traefik restarts. This case Check it again then, update the setting and re-run the installation.

Add the following to `vars.yml`, or add the line to your existing `cinephage_environment_variables_additional_variables` value. Replace `192.0.2.10/32` with Traefik's address as a single-address CIDR. Keep the loopback entries because this setting replaces the defaults.

```yaml
cinephage_environment_variables_additional_variables: |
  TRUSTED_PROXY_ADDRESSES=127.0.0.0/8,::1/128,192.0.2.10/32
```

Re-run the [installation](../../docs/installing.md) to apply the setting. Clients with private addresses, such as those on your LAN, still share one limit.

### Connecting to other services

Cinephage shares the container network of Traefik with the [qBittorrent](../qbittorrent/README.md), [Plex Media Server](../plex/README.md) and [Jellyfin](../jellyfin/README.md) instances installed by the playbook, so it can reach them by container name: `http://mash-qbittorrent:8080`, `http://mash-plex:32400` and `http://mash-jellyfin:8096`. They are reached without their path prefixes, as Traefik removes them before passing requests on.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-cinephage/blob/main/docs/configuring-cinephage.md#troubleshooting) on the role's documentation for details.

## Related services

- [Jellyfin](../jellyfin/README.md)
- [Plex](../plex/README.md)
- [qBittorrent](../qbittorrent/README.md)
