<!--
SPDX-FileCopyrightText: 2022 MDAD project contributors
SPDX-FileCopyrightText: 2022, 2023 Julian-Samuel Gebühr
SPDX-FileCopyrightText: 2022-2024 Slavi Pantaleev
SPDX-FileCopyrightText: 2022-2025 Nikita Chernyi
SPDX-FileCopyrightText: 2024, 2025 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# BorgBackup

The playbook can install and configure [BorgBackup](https://www.borgbackup.org/) (short: Borg) with [borgmatic](https://torsion.org/borgmatic/) for you.

BorgBackup is a deduplicating backup program with optional compression and encryption. That means your daily incremental backups can be stored in a fraction of the space and is safe whether you store it at home or on a cloud service.

For details about configuring the [Ansible role for BorgBackup](https://github.com/mother-of-all-self-hosting/ansible-role-backup_borg), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-backup_borg/blob/main/docs/configuring-backup-borg.md) online
- 📁 `roles/galaxy/backup_borg/docs/configuring-backup-borg.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Restoring files and directories

The borgmatic container mounts the host `backup_borg_restore_path` directory at `/restore`. In a default MASH installation, this is `/mash/borg-backup/restored`. The backed-up `/mash` tree is mounted read-only in the container, so extract files to `/restore` rather than to their original paths.

List the available archives and extract the desired archive to `/restore` using the role's `borgmatic` wrapper (`backup_borg_bin_path` defaults to the `bin` directory under `backup_borg_base_path`):

```sh
/mash/borg-backup/bin/borgmatic repo-list
/mash/borg-backup/bin/borgmatic extract --archive ARCHIVE_NAME --destination /restore
```

Use `latest` instead of `ARCHIVE_NAME` to extract the latest archive, or pass one or more `--path` values to extract only selected files. On older borgmatic versions without the `repo-list` action, use `list` instead. Extracted files appear under `/mash/borg-backup/restored` on the host, usually with their archived directory hierarchy preserved. Inspect them before copying anything back to its live location. See the upstream [borgmatic extraction guide](https://torsion.org/borgmatic/how-to/extract-a-backup/) for repository selection and additional extraction options.

Database dumps require the appropriate database restore procedure rather than a file-only extraction. The next section describes restoring MariaDB archives made by the MySQL hook.

## Restoring MariaDB from archives made with the MySQL hook

MASH backs up its managed MariaDB databases with Borgmatic's `mariadb_databases` hook. For older archives made with `mysql_databases`, Borgmatic looks up the dump under that hook. [Borgmatic 1.8.2 release notes](https://projects.torsion.org/borgmatic-collective/borgmatic/releases/tag/1.8.2)

On the backup host, create a private `mariadb-legacy.yaml` in the role's `restored` directory (`backup_borg_restore_path`, mounted as `/restore`). Use the database name, hostname and port from the original backup configuration and credentials valid on the restore target. If its address has changed, set `restore_hostname` and, if needed, `restore_port`.

```yaml
<<: !include /etc/borgmatic.d/config.yaml
mysql_databases:
  - name: example
    hostname: mash-mariadb
    port: 3306
    username: root
    password: 'replace-with-the-restore-password'
    mysql_command: mariadb
```

Run the restore with the role's `borgmatic` wrapper (`backup_borg_bin_path` defaults to the `bin` directory under `backup_borg_base_path`). Choose the archive by name and add `--repository` if you have several repositories. Use the port recorded in the archive for `--original-port`. Omit that option if the archive has no recorded port.

```sh
/mash/borg-backup/bin/borgmatic --config /restore/mariadb-legacy.yaml restore --archive OLD_ARCHIVE --hook mysql_databases --data-source example --original-port 3306
```

Keep the restore configuration outside `/etc/borgmatic.d` so scheduled backups use only the generated configuration. Delete the temporary file containing the restore credentials when finished. To restore a newer MariaDB archive, omit `--config` to use the generated configuration and select `--hook mariadb_databases`.

## Related services

- [Borg UI](../borg_ui/README.md) — Unofficial web interface for BorgBackup
- [Duplicati](../duplicati/README.md) — Backup software that securely stores encrypted, incremental, compressed backups on local storage, cloud storage services and remote file servers
- [Rest Server](../restserver/README.md) — HTTP server that implements restic's REST backend API to backup data remotely
