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
SPDX-FileCopyrightText: 2024 Tiz
SPDX-FileCopyrightText: 2024-2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# ONLYOFFICE Docs

The playbook can install and configure [ONLYOFFICE Docs](https://github.com/ONLYOFFICE/DocumentServer) for you.

ONLYOFFICE Docs is an online office suite comprising viewers and editors for texts, spreadsheets and presentations, compatible with Office Open XML formats: .docx, .xlsx, .pptx and enabling collaborative editing in real time.

See the project's [documentation](https://helpcenter.onlyoffice.com/docs) to learn what ONLYOFFICE Docs does and why it might be useful to you.

For details about configuring the [Ansible role for ONLYOFFICE Docs](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3kozTn4Kn5eJtgJQj1aCFUpqxW5Y), you can check them via:

- 🌐 [the role's documentation](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3kozTn4Kn5eJtgJQj1aCFUpqxW5Y/tree/docs/configuring-onlyoffice-docs.md) online
- 📁 `roles/galaxy/onlyoffice_docs/docs/configuring-onlyoffice-docs.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [MariaDB](../mariadb/README.md) / [Postgres](../postgres/README.md) database — ONLYOFFICE Docs will default to Postgres
- [Traefik](../traefik/README.md) reverse-proxy server
- (optional) [RabbitMQ](../rabbitmq/README.md)

>[!NOTE]
> To use an ONLYOFFICE Docs instance to edit office documents, it is necessary to integrate it with another software which functions as a data storage and manages access control for users. **You cannot edit the documents without such integrations.**

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# onlyoffice_docs                                                      #
#                                                                      #
########################################################################

onlyoffice_docs_enabled: true

onlyoffice_docs_hostname: onlyoffice.example.com

########################################################################
#                                                                      #
# /onlyoffice_docs                                                     #
#                                                                      #
########################################################################
```

### Select database to use (optional)

By default ONLYOFFICE Docs is configured to use Postgres, but you can choose MySQL (MariaDB). Refer to [this section](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3kozTn4Kn5eJtgJQj1aCFUpqxW5Y/tree/docs/configuring-onlyoffice-docs.md#specify-database-optional) on the role's documentation for details.

## Usage

After running the command for installation, the ONLYOFFICE Docs instance becomes available at the URL specified with `onlyoffice_docs_hostname`. With the configuration above, the service is hosted at `https://onlyoffice.example.com`.

### Integrating ONLYOFFICE Docs with FileBrowser Quantum (optional)

You can integrate ONLYOFFICE Docs with [FileBrowser Quantum](https://filebrowserquantum.com/) to edit office documents on the service. Refer to [this page](../filebrowser_quantum/README.md) for details about how to install FileBrowser Quantum.

To enable the integration, add the following configuration to your `vars.yml` file:

```yaml
filebrowser_quantum_config_integrations_office_url: "{{ onlyoffice_docs_scheme }}://{{ onlyoffice_docs_hostname }}"
filebrowser_quantum_config_integrations_office_internalurl: "http://{{ onlyoffice_docs_identifier }}:{{ onlyoffice_docs_container_http_port }}"
filebrowser_quantum_environment_variables_filebrowser_onlyoffice_secret: "{{ onlyoffice_docs_environment_variables_jwt_secret }}"
```

## Troubleshooting

Refer to [this section](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3kozTn4Kn5eJtgJQj1aCFUpqxW5Y/tree/docs/configuring-onlyoffice-docs.md#troubleshooting) on the role's documentation for details.

## Related services

- [Collabora Online Development Edition (CODE)](../collabora_online/README.md) — Development version of Collabora Online, which enables you to edit office documents with integrations
- [Euro-Office](../eurooffice/README.md) — Online office suite comprising viewers and editors
