<!--
SPDX-FileCopyrightText: 2025, 2026 spatterlight

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Apache NiFi Registry

Apache has [deprecated the standalone NiFi Registry](https://nifi.apache.org/projects/registry/#deprecation-notice) and plans to remove it in NiFi 3.0. For new installations, use [NiFi's Git-based Flow Registry Clients](https://github.com/mother-of-all-self-hosting/ansible-role-nifi/blob/main/docs/configuring-nifi.md#versioning-flows-in-git). For existing deployments, [migrate your flows](https://github.com/mother-of-all-self-hosting/ansible-role-nifi/blob/main/docs/configuring-nifi.md#migrating-to-a-git-based-flow-registry-client) while you are still on NiFi 2.x.

Apache NiFi Registry is a complementary application for [Apache NiFi](../nifi/README.md) that provides a central location for storing and managing versioned flows (and extension bundles) shared across one or more Apache NiFi instances.

See the project's [documentation](https://nifi.apache.org/docs/nifi-registry-docs/) to learn what Apache NiFi Registry does and why it might be useful to you.

For details about configuring the [Ansible role for Apache NiFi Registry](https://github.com/mother-of-all-self-hosting/ansible-role-nifi-registry), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-nifi-registry/blob/main/docs/configuring-nifi-registry.md) online
- 📁 `roles/galaxy/nifi_registry/docs/configuring-nifi-registry.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

If you still need the standalone Registry for an existing deployment, the following configuration enables it in your `vars.yml` when you re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# nifi-registry                                                        #
#                                                                      #
########################################################################

nifi_registry_enabled: true

nifi_registry_hostname: nifi-registry.example.com

# The credentials Traefik asks for before letting a request through to Apache NiFi Registry.
# Generate a password using `pwgen -s 32 1`, or some other way
nifi_registry_basic_auth_username: admin
nifi_registry_basic_auth_password: ""

########################################################################
#                                                                      #
# /nifi-registry                                                       #
#                                                                      #
########################################################################
```

Apache NiFi Registry has no login of its own, so the role protects it with HTTP basic authentication on Traefik. See [this section](https://github.com/mother-of-all-self-hosting/ansible-role-nifi-registry/blob/main/docs/configuring-nifi-registry.md#how-this-role-secures-apache-nifi-registry) on the role's documentation for details.

### Connecting Apache NiFi

If [Apache NiFi](../nifi/README.md) is enabled on the same server, the playbook automatically attaches it to the Apache NiFi Registry container network, so no additional network configuration is needed.

In Apache NiFi, open **Controller Settings** → **Registry Clients**, add a **NifiRegistryFlowRegistryClient**, and set its **URL** to `http://mash-nifi-registry:18080` (the value of `nifi_registry_identifier`, followed by port `18080`).

## Usage

After running the command for installation, the Apache NiFi Registry instance becomes available at the URL specified with `nifi_registry_hostname`. With the configuration above, the service is hosted at `https://nifi-registry.example.com`. Log in with the basic authentication credentials you configured.

## Troubleshooting

See [this section](https://github.com/mother-of-all-self-hosting/ansible-role-nifi-registry/blob/main/docs/configuring-nifi-registry.md#troubleshooting) on the role's documentation for details.

## Related services

- [Apache NiFi](../nifi/README.md) — An easy to use, powerful, and reliable system to process and distribute data
