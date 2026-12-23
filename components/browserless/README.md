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
SPDX-FileCopyrightText: 2024 Tiz
SPDX-FileCopyrightText: 2024, 2025 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Browserless

The playbook can install and configure [Browserless](https://docs.browserless.io) for you.

Browserless allows to deploy headless browsers in Docker.

See the project's [documentation](https://docs.browserless.io/enterprise/quick-start) to learn what Browserless does and why it might be useful to you.

For details about configuring the [Ansible role for Browserless](https://github.com/mother-of-all-self-hosting/ansible-role-browserless), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-browserless/blob/main/docs/configuring-browserless.md) online
- 📁 `roles/galaxy/browserless/docs/configuring-browserless.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

>[!WARNING]
> Browserless is licensed under [Server Side Public License, v1](https://github.com/browserless/browserless/blob/main/LICENSE), and therefore non-free software. We do not encourage using Browserless.

## Dependencies

This service requires the following other services:

- (optional) [Traefik](../traefik/README.md) — Reverse-proxy server for exposing Browserless publicly

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# browserless                                                          #
#                                                                      #
########################################################################

browserless_enabled: true

########################################################################
#                                                                      #
# /browserless                                                         #
#                                                                      #
########################################################################
```

### Expose the instance publicly (optional)

By default, the Browserless instance is not exposed externally, as it is mainly intended to be used in the internal network.

>[!WARNING]
> Configure authentication before exposing Browserless publicly. By default, anyone who can reach the instance can use its API. Follow the role's guidance for [Browserless token authentication](https://github.com/mother-of-all-self-hosting/ansible-role-browserless/blob/main/docs/configuring-browserless.md#requiring-a-token-recommended) or [Traefik basic authentication](https://github.com/mother-of-all-self-hosting/ansible-role-browserless/blob/main/docs/configuring-browserless.md#exposing-the-instance-optional).

To expose it publicly, add the following configuration to your `vars.yml` file (adapt to your needs):

```yaml
# The hostname at which Browserless is served.
browserless_hostname: "browserless.example.com"
```

**Note**: hosting Browserless under a subpath (by configuring the `browserless_path_prefix` variable) does not seem to be possible due to Browserless's technical limitations.

## Usage

After running the command for installation, the Browserless instance becomes available internally to other services on the same network. If the service is exposed to the internet, it becomes available at the URL specified with `browserless_hostname`. With the configuration above, the service is hosted at `https://browserless.example.com`.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-browserless/blob/main/docs/configuring-browserless.md#troubleshooting) on the role's documentation for details.
