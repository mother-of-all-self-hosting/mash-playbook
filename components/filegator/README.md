<!--
SPDX-FileCopyrightText: 2020 Aaron Raimist
SPDX-FileCopyrightText: 2020 Chris van Dijk
SPDX-FileCopyrightText: 2020 Dominik Zajac
SPDX-FileCopyrightText: 2020 Mickaël Cornière
SPDX-FileCopyrightText: 2020-2024 MDAD project contributors
SPDX-FileCopyrightText: 2020-2025 Slavi Pantaleev
SPDX-FileCopyrightText: 2022 François Darveau
SPDX-FileCopyrightText: 2022 Julian Foad
SPDX-FileCopyrightText: 2022 Warren Bailey
SPDX-FileCopyrightText: 2023 Antonis Christofides
SPDX-FileCopyrightText: 2023 Felix Stupp
SPDX-FileCopyrightText: 2023 Gergely Horváth
SPDX-FileCopyrightText: 2023 Julian-Samuel Gebühr
SPDX-FileCopyrightText: 2023 Pierre 'McFly' Marty
SPDX-FileCopyrightText: 2023, 2024 MASH project contributors
SPDX-FileCopyrightText: 2024 Philipp Homann
SPDX-FileCopyrightText: 2024-2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# FileGator

The playbook can install and configure [FileGator](https://filegator.io/) for you.

FileGator is a free self-hosted web-based file manager.

See the project's [documentation](https://docs.filegator.io/) to learn what FileGator does and why it might be useful to you.

For details about configuring the [Ansible role for FileGator](https://radicle.network/nodes/progressiv.radicle.garden/rad%3AzBuFgpA5FBmUEcLEXHY9ZBVGpqDM), you can check them via:

- 🌐 [the role's documentation](https://radicle.network/nodes/progressiv.radicle.garden/rad%3AzBuFgpA5FBmUEcLEXHY9ZBVGpqDM/tree/docs/configuring-filegator.md) online
- 📁 `roles/galaxy/filegator/docs/configuring-filegator.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# filegator                                                            #
#                                                                      #
########################################################################

filegator_enabled: true

filegator_hostname: mash.example.com
filegator_path_prefix: /filegator

########################################################################
#                                                                      #
# /filegator                                                           #
#                                                                      #
########################################################################
```

### Set the password for the first administrator

You also need to set a password for the first administrator. Refer to [this section](https://radicle.network/nodes/progressiv.radicle.garden/rad:zBuFgpA5FBmUEcLEXHY9ZBVGpqDM/tree/docs/configuring-filegator.md#specify-the-password-for-the-first-administrator) on the role's documentation.

## Usage

After running the command for installation, the FileGator instance becomes available at the URL specified with `filegator_hostname` and `filegator_path_prefix`. With the configuration above, the service is hosted at `https://mash.example.com/filegator`.

To get started, open the URL with a web browser, and log in to the instance with the administrator account credentials. The default administrator username can be checked at <https://github.com/filegator/filegator/blob/master/README.md>.

## Troubleshooting

Refer to [this section](https://radicle.network/nodes/progressiv.radicle.garden/rad%3AzBuFgpA5FBmUEcLEXHY9ZBVGpqDM/tree/docs/configuring-filegator.md#troubleshooting) on the role's documentation for details.

## Related services

- [File Browser](../filebrowser/README.md) — Web-based file manager
- [FileBrowser Quantum](../filebrowser_quantum/README.md) — Web-based file manager
