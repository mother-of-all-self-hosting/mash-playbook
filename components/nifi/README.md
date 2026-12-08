<!--
SPDX-FileCopyrightText: 2025 spatterlight
SPDX-FileCopyrightText: 2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Apache NiFi

The playbook can install and configure [Apache NiFi](https://nifi.apache.org/) for you.

Apache NiFi is an open-source, easy to use, powerful, and reliable system to process and distribute data.

See the project's [documentation](https://nifi.apache.org/components/) to learn what Apache NiFi does and why it might be useful to you.

For details about configuring the [Ansible role for Apache NiFi](https://github.com/mother-of-all-self-hosting/ansible-role-nifi), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-nifi/blob/main/docs/configuring-nifi.md) online
- 📁 `roles/galaxy/nifi/docs/configuring-nifi.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Prerequisites

To deploy Apache NiFi using this role it is necessary that:

1. The [community.general](https://github.com/ansible-collections/community.general) collection be installed. This is needed to support modifying XML configuration files.
2. The [community.crypto](https://github.com/ansible-collections/community.crypto) collection be installed. This is needed to create the self-signed HTTPS certificate for Apache NiFi.
3. The `keytool` program be available on the target host. This can be installed via `apt install default-jre` on Debian systems.

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# nifi                                                                 #
#                                                                      #
########################################################################

nifi_enabled: true

nifi_hostname: nifi.example.com

########################################################################
#                                                                      #
# /nifi                                                                #
#                                                                      #
########################################################################
```

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-nifi/blob/main/docs/configuring-nifi.md#adjusting-the-playbook-configuration) on the role's documentation for details about what to be added.

To integrate with Traefik, the custom Traefik `serversTransports` definition is required since Apache NiFi only supports listening via HTTPS. Because this "backend" certificate is self-signed, Traefik must be configured to skip verifying it:

```yaml
########################################################################
#                                                                      #
# traefik                                                              #
#                                                                      #
########################################################################

# Other Traefik configuration …

traefik_provider_configuration_extension_yaml: |
  http:
    serversTransports:
      {{ nifi_traefik_serverstransport }}:
        insecureSkipVerify: true

########################################################################
#                                                                      #
# /traefik                                                             #
#                                                                      #
########################################################################
```

## Usage

After running the command for installation, the Apache NiFi instance becomes available at the specified hostname like `https://nifi.example.com`.

To get started, open the URL with a web browser to log in to the instance with the administrator account.

## Versioning flows in Git

For new installations, use a Git-based Flow Registry Client built into NiFi 2.x. These clients store versioned flows directly in a repository hosted on a supported Git service, so there is no separate Registry service to deploy.

1. In NiFi, open **Controller Settings** → **Registry Clients** and add a client for your Git provider, such as [GitHubFlowRegistryClient](https://nifi.apache.org/components/org.apache.nifi.github.GitHubFlowRegistryClient/) or [GitLabFlowRegistryClient](https://nifi.apache.org/components/org.apache.nifi.gitlab.GitLabFlowRegistryClient/).
2. Edit the client's properties and configure the repository and credentials. Follow the selected client's documentation for repository access and authentication. The credentials need permission to write to the target repository to publish versions.
3. Right-click a process group and choose **Version** → **Start version control**. Select the Git-based client and destination, then save the first version. Confirm that the flow appears in the repository.

Apache has deprecated the standalone NiFi Registry and plans to remove it in NiFi 3.0. If you already use it, [migrate your versioned process groups](../nifi_registry/README.md#migrating-to-a-git-based-flow-registry-client) while you are still on NiFi 2.x.

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-nifi/blob/main/docs/configuring-nifi.md#troubleshooting) on the role's documentation for details.
