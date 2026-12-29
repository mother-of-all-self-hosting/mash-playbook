<!--
SPDX-FileCopyrightText: 2025, 2026 MASH project contributors
SPDX-FileCopyrightText: 2025, 2026 Suguru Hirahara
SPDX-FileCopyrightText: 2026 spatterlight

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Wazuh

The playbook can install and configure [Wazuh](https://wazuh.com/) for you.

Wazuh is an open-source security platform providing unified SIEM, threat detection, and compliance monitoring. It runs as three containers: a manager (agent coordinator and event processing), an indexer (OpenSearch-based event storage), and a dashboard (web UI).

See the project's [documentation](https://documentation.wazuh.com/current/index.html) to learn what Wazuh does and why it might be useful to you.

For details about configuring the [Ansible role for Wazuh](https://github.com/mother-of-all-self-hosting/ansible-role-wazuh), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-wazuh/blob/main/docs/configuring-wazuh.md) online
- 📁 `roles/galaxy/wazuh/docs/configuring-wazuh.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Prerequisites

Deploying Wazuh requires two additional Ansible collections:

- [ansible.posix](https://github.com/ansible-collections/ansible.posix) — for setting `vm.max_map_count` (required by OpenSearch)
- [community.crypto](https://github.com/ansible-collections/community.crypto) — for creating the certificates that the Wazuh components use

Install them via:

```sh
ansible-galaxy collection install ansible.posix community.crypto
```

The [cryptography](https://cryptography.io/) Python library also needs to be available on the server. This can be installed via `apt install python3-cryptography` on Debian systems.

Wazuh requires at least 4 CPU cores, 8 GB of RAM and 50 GB of storage.

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# wazuh                                                                #
#                                                                      #
########################################################################

wazuh_enabled: true

wazuh_hostname: wazuh.example.com

# Generate with: pwgen -s 63 5 (add at least one of .,_+:@%^=~- to each)
wazuh_indexer_admin_password: ""
wazuh_indexer_kibanaserver_password: ""
wazuh_manager_indexer_password: ""
wazuh_manager_api_admin_password: ""
wazuh_manager_api_internal_client_password: ""

# The port that agents connect to
wazuh_manager_agent_https_host_bind_port: 1517

# The secret of the token that agents enroll with. Generate with: pwgen -s 16 1
wazuh_manager_enrollment_token_secret: ""

########################################################################
#                                                                      #
# /wazuh                                                               #
#                                                                      #
########################################################################
```

### Set a random string

You also need to set a random **32-byte string in base64** for encrypting the API keys saved in the AI assistant's settings. To do so, add the following configuration to your `vars.yml` file. The value can be generated with `openssl rand -base64 32` or in another way.

```yaml
wazuh_dashboard_ai_assistant_encryption_key: YOUR_SECRET_KEY_HERE
```

## Usage

After running the installation command, the Wazuh dashboard becomes available at the URL specified with `wazuh_hostname`. With the configuration above, the service is hosted at `https://wazuh.example.com`.

To get started, open the URL with a web browser to log in to the instance with the username `admin` and the password set to `wazuh_indexer_admin_password`.

## Upgrading from Wazuh 4.x

Wazuh 5.x cannot use the data of 4.x, so this is a new installation, and all agents need to be replaced with 5.x agents. The playbook stops if it finds data of 4.x. Refer to the [upgrade guide](https://github.com/mother-of-all-self-hosting/ansible-role-wazuh/blob/main/docs/configuring-wazuh.md#upgrading-from-wazuh-4x) for details.
