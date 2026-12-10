<!--
SPDX-FileCopyrightText: 2023 - 2024 Slavi Pantaleev
SPDX-FileCopyrightText: 2024 - 2025 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Running `just` commands

This playbook supports running playbook commands via [`just`](https://github.com/casey/just) — a more modern command-runner alternative to `make`. It can be used to invoke `ansible-playbook` commands with less typing.

The `just` utility executes shortcut commands (called as "recipes"), which invoke `ansible-playbook`, [`ansible-galaxy`](https://docs.ansible.com/ansible/latest/cli/ansible-galaxy.html) or [`agru`](https://github.com/etkecc/agru) (depending on what is available in your system). The targets of the recipes are defined in [`justfile`](../justfile).

For some recipes such as `just update`, our `justfile` recommends installing `agru` (a faster alternative to `ansible-galaxy`) to speed up the process.

Here are some examples of shortcuts:

| Shortcut                                       | Result                                                                                                         |
|------------------------------------------------|----------------------------------------------------------------------------------------------------------------|
| `just roles`                                   | Install and update the Ansible roles (also done automatically before running the playbook)                     |
| `just update`                                  | Run `git pull` (to update the playbook) and install the Ansible roles                                          |
| `just install-all`                             | Run `ansible-playbook -i inventory/hosts setup.yml --tags=install-all,start`                                   |
| `just setup-all`                               | Run `ansible-playbook -i inventory/hosts setup.yml --tags=setup-all,start`                                     |
| `just install-all --ask-vault-pass`            | Run commands with additional arguments (`--ask-vault-pass` will be appended to the above installation command) |
| `just run-tags install-miniflux,start`         | Run specific playbook tags (here `install-miniflux` and `start`)                                               |
| `just install-service miniflux`                | Run `just run --tags=install-miniflux,start-group --extra-vars=group=miniflux` with even less typing           |
| `just list-services-all`                       | List all services supported by the playbook, with their descriptions                                           |
| `just list-services-own`                       | List only the services in use by your inventory                                                                |
| `just list-tags`                               | List the [playbook tags](playbook-tags.md) of the services in use by your inventory, one per line              |
| `just start-all`                               | (Re-)starts all services                                                                                       |
| `just stop-group postgres`                     | Stop only the Postgres service                                                                                 |

The names printed by `just list-services-all` and `just list-services-own` are the ones `just install-service` and `just setup-service` take. You can search them with `grep` (e.g. `just list-services-all | grep -i wiki`). Before installing a service which is not in use yet, enable it in your `vars.yml` by following its [documentation](supported-services.md).

While [our documentation on prerequisites](prerequisites.md) lists `just` as one of the requirements for installation, using `just` is optional. If you find it difficult to install it, do not find it useful, or want to prefer raw `ansible-playbook` commands for some reason, feel free to run all commands manually. For example, you can run `ansible-galaxy` directly to install the Ansible roles: `rm -rf roles/galaxy; ansible-galaxy install -r requirements.yml -p roles/galaxy/ --force`.

## Conditional service restart

If the role of a service is configured to track its change, running a `install-*` shortcut restarts the service conditionally; the service is restarted only if its configuration or container image changed between runs, or its Docker container uses an older image or configuration.

Here is a list of relevant shortcuts:

| Shortcut                       | Tags added by the recipe      | Restart behavior                               |
|--------------------------------|-------------------------------|------------------------------------------------|
| `just install-all`             | `install-all,start`           | Conditional                                    |
| `just install-service SERVICE` | `install-SERVICE,start-group` | Conditional——services in the specified group   |
| `just setup-all`               | `setup-all,start`             | Unconditional——every enabled service           |
| `just setup-service SERVICE`   | `setup-SERVICE,start-group`   | Unconditional——services in the specified group |
| `just start-all`               | `start-all`                   | Unconditional——every enabled service           |
| `just start-group GROUP`       | `start-group`                 | Unconditional——services in the specified group |

For raw `ansible-playbook` or `just run-tags` runs, conditional restart applies only when the selected tags include an `install-*` tag and no `setup-*` tag. Any other shortcuts restart targeted services unconditionally.

This behavior can be overridden with the `devture_systemd_service_manager_conditional_restart_enabled` variable. For example, you can force unconditional restarts during installation by running this command: `just install-all --extra-vars='devture_systemd_service_manager_conditional_restart_enabled=false'`

## Ansible roles and optimization

Before running the playbook (e.g. with `just install-all`), the `just` recipes prepare it for your inventory:

- They generate `requirements.yml`, `setup.yml` and `group_vars/mash_servers/` from the [components](../components), including only the components of the services enabled in your inventory (its `host_vars` and `group_vars`, as well as the playbook's own `group_vars`). This makes playbook runs faster.
- They install missing and outdated Ansible roles into `roles/galaxy`, and delete the roles of services which are no longer in use.

You can therefore run the playbook right after editing your `vars.yml` or updating the playbook, without running `just roles` first.

Only variables in `host_vars` and `group_vars` are taken into account. Services enabled only elsewhere (inline in the `hosts` file, or with `--extra-vars`) are left out, unless you include all roles (see below).

The inventory is `inventory/hosts`, unless the `ANSIBLE_INVENTORY` environment variable points to another inventory's hosts file (or directory). Until an inventory with variable files exists, all roles are included.

To include all roles regardless of your inventory, run `just optimize-disable`. To go back to including only the roles in use, run `just optimize-enable`.

### Roles you are working on

If you change a role in `roles/galaxy` (for example, while developing it), it is kept as it is instead of being updated or deleted, and a warning is printed. To replace it with the version pinned in `requirements.yml`, run `just roles --force`.

Roles which are symbolic links (for example, to your git checkout of the role) or contain a `.git` directory are never replaced or deleted, and neither are roles which the playbook does not know about.

## Difference between playbook tags and shortcuts

It is worth noting that `just` "recipes" are different from [playbook tags](playbook-tags.md). The recipes are shortcuts of commands defined in `justfile` and can be executed by the `just` program only, while the playbook tags are available for the raw `ansible-playbook` commands as well. Please be careful not to confuse them.

For example, these two commands are different:

- `just install-all`
- `ansible-playbook -i inventory/hosts setup.yml --tags=install-all`

The just recipe runs `start` tag after `install-all`, while the latter runs only `install-all` tag. The correct shortcut of the latter is `just run-tags install-all`.

Such kind of difference sometimes matters. For example, when you install a server into which you will import old data (refer to [this page](installing.md#installing-a-server-into-which-youll-import-old-data)), you are not supposed to run `just install-all` or `just setup-all`, because these commands start services immediately after installing components, which may prevent you from importing the data.
