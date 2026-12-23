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

# GitLab

The playbook can install and configure [GitLab](https://about.gitlab.com/) for you.

GitLab is a complete DevOps platform: Git repository management, code reviews, issue tracking, CI/CD, a container registry and more, in a single application. See the project's [documentation](https://docs.gitlab.com/) to learn more.

For details about configuring the [Ansible role for GitLab](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md) online
- 📁 `roles/galaxy/gitlab/docs/configuring-gitlab.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

>[!NOTE]
> GitLab needs at least 4 GB of RAM (8 GB is recommended). Refer to [this page](https://docs.gitlab.com/install/requirements/) for details.

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server
- (optional) [Postgres](../postgres/README.md) database — GitLab will default to the Postgres server bundled in its container image if Postgres is not enabled
- (optional) [Valkey](../valkey/README.md) data-store; see [below](#configuring-valkey-optional) for details about installation
- (optional) [exim-relay](../exim_relay/README.md) mailer

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# gitlab                                                               #
#                                                                      #
########################################################################

gitlab_enabled: true

gitlab_hostname: gitlab.example.com

########################################################################
#                                                                      #
# /gitlab                                                              #
#                                                                      #
########################################################################
```

If [Postgres](../postgres/README.md) and [exim-relay](../exim_relay/README.md) are enabled on the playbook, GitLab is wired to them automatically. The playbook also creates the `amcheck` extension which GitLab requires in its database.

When GitLab uses the playbook-managed Postgres server, the playbook limits new installations and major upgrades of that server to versions supported by GitLab. An existing server stays on its current major version during a regular install. If it already runs a newer major version than GitLab supports, follow the role's [Postgres compatibility guidance](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md#matching-the-postgres-version) before relying on GitLab backups. Use a separate migration procedure for downgrades.

GitLab asks for a Postgres server allowing at least 400 connections (200 by default). As this setting applies to the whole Postgres server, the playbook does not raise it on its own. To raise it, add the following configuration to your `vars.yml` file:

```yaml
postgres_max_connections: 400
```

See [this section](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md#tuning-the-postgres-server) on the role's documentation for other settings GitLab recommends.

See [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md#adjusting-the-playbook-configuration) for other settings, such as the password for the `root` user, Git over SSH and the container registry.

### Configuring Valkey (optional)

GitLab uses the Redis server bundled in its container image by default. Optionally, it can use a [Valkey](../valkey/README.md) instance dedicated to GitLab instead (sharing a Valkey instance among services has security concerns and can cause data conflicts).

To create the dedicated instance, follow the steps below:

1. Adjust the `hosts` file
2. Create a new `vars.yml` file for the dedicated instance
3. Edit the existing `vars.yml` file for the main host

*Refer to [this page](../../docs/running-multiple-instances.md) for details about configuring multiple instances of Valkey on the same server.*

#### Adjust `hosts`

Add a supplementary host for GitLab to `inventory/hosts`. Replace `mash.example.com` with your hostname, and `YOUR_SERVER_IP_ADDRESS_HERE` with the host's IP address (the same for both, unless Valkey runs on another machine):

```ini
[mash_servers]
[mash_servers:children]
mash_example_com

[mash_example_com]
mash.example.com ansible_host=YOUR_SERVER_IP_ADDRESS_HERE
mash.example.com-gitlab-deps ansible_host=YOUR_SERVER_IP_ADDRESS_HERE
…
```

`mash_example_com` can be any string. If `[mash_example_com]` already has other entries, add the supplementary host to it.

#### Create `vars.yml` for the dedicated instance

Create `inventory/host_vars/mash.example.com-gitlab-deps/vars.yml` with the content below. Running the playbook then creates the `mash-gitlab-valkey` instance, with `/mash/gitlab-valkey` as its base directory.

```yaml
# This is vars.yml for the supplementary host of GitLab.

---

########################################################################
#                                                                      #
# Playbook                                                             #
#                                                                      #
########################################################################

# Put a strong secret below, generated with `pwgen -s 64 1` or in another way
mash_playbook_generic_secret_key: ''

# Override service names and directory path prefixes
mash_playbook_service_identifier_prefix: 'mash-gitlab-'
mash_playbook_service_base_directory_name_prefix: 'gitlab-'

########################################################################
#                                                                      #
# /Playbook                                                            #
#                                                                      #
########################################################################

########################################################################
#                                                                      #
# valkey                                                               #
#                                                                      #
########################################################################

valkey_enabled: true

########################################################################
#                                                                      #
# /valkey                                                              #
#                                                                      #
########################################################################
```

#### Edit the main `vars.yml` file

Add the following configuration to the main host's `vars.yml` file (`inventory/host_vars/mash.example.com/vars.yml`):

```yaml
########################################################################
#                                                                      #
# gitlab                                                               #
#                                                                      #
########################################################################

# Add the base configuration as specified above

# Point GitLab to the dedicated Valkey instance
gitlab_redis_hostname: mash-gitlab-valkey

# Connect GitLab to the dedicated Valkey instance's container network
gitlab_container_additional_networks_custom:
  - "mash-gitlab-valkey"

# Start GitLab after the dedicated Valkey instance
gitlab_systemd_required_services_list_custom:
  - "mash-gitlab-valkey.service"

########################################################################
#                                                                      #
# /gitlab                                                              #
#                                                                      #
########################################################################
```

## Installation

If you set up the dedicated Valkey instance, run the [installation](../../docs/installing.md) command for the supplementary host (`mash.example.com-gitlab-deps`) before the main host (`mash.example.com`). `just install-all` and `just setup-all` take care of this order (see [here](../../docs/running-multiple-instances.md#1-adjust-hosts)).

## Usage

After installation, GitLab becomes available at `gitlab_hostname` (`https://gitlab.example.com` with the configuration above). It reconfigures itself on every start, so it may take a few minutes to become reachable.

Log in with the username `root` (see [this section](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md#set-the-password-for-the-root-user-optional-recommended) on the role's documentation for its password).

>[!WARNING]
> By default, anyone can register an account, pending approval by an administrator. To disable sign-ups, go to the **Admin area** → **Settings** → **General** → **Sign-up restrictions** right after installing.

To run CI/CD jobs, set up [GitLab Runner](../gitlab_runner/README.md).

See the role's documentation for [backing up](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md#backing-up-gitlab) and [upgrading](https://github.com/mother-of-all-self-hosting/ansible-role-gitlab/blob/main/docs/configuring-gitlab.md#upgrading-gitlab) GitLab.

## Related services

- [Forgejo](../forgejo/README.md) — Software forge (Git hosting service, etc.)
- [Gitea](../gitea/README.md) — Software forge (Git hosting service, etc.)
- [GitLab Runner](../gitlab_runner/README.md) — Runner to use with GitLab CI/CD
- [Radicle node](../radicle_node/README.md) — Network daemon for the [Radicle](https://radicle.dev/) network, a peer-to-peer code collaboration stack built on Git
