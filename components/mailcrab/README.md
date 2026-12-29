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
SPDX-FileCopyrightText: 2024, 2025 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# MailCrab

The playbook can install and configure [MailCrab](https://github.com/tweedegolf/mailcrab) for you.

MailCrab is the SMTP server written in Rust, which catches any message sent to it and displays in a web interface instead of sending it to the outside of the internal network, making it possible to check messages without using an actual email address.

See the project's [documentation](https://github.com/tweedegolf/mailcrab/blob/main/README.md) to learn what MailCrab does and why it might be useful to you.

For details about configuring the [Ansible role for MailCrab](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3rh69mtu7bBk5K1WmAkVEBTy6NpW), you can check them via:

- 🌐 [the role's documentation](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3rh69mtu7bBk5K1WmAkVEBTy6NpW/tree/docs/configuring-mailcrab.md) online
- 📁 `roles/galaxy/mailcrab/docs/configuring-mailcrab.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Traefik](../traefik/README.md) reverse-proxy server

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# mailcrab                                                             #
#                                                                      #
########################################################################

mailcrab_enabled: true

mailcrab_hostname: mash.example.com
mailcrab_path_prefix: /mailcrab

########################################################################
#                                                                      #
# /mailcrab                                                            #
#                                                                      #
########################################################################
```

### Configuring HTTP Basic authentication

Since there does not exist an authentication system on the web interface, the HTTP Basic authentication on Traefik is enabled for the web interface by default, considering the nature of the service. Refer to [this section](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3rh69mtu7bBk5K1WmAkVEBTy6NpW/tree/docs/configuring-mailcrab.md#configuring-http-basic-authentication) on the role's documentation for details about how to set it up.

## Usage

After running the command for installation, the MailCrab instance becomes available at the URL specified with `mailcrab_hostname` and `mailcrab_path_prefix`. With the configuration above, the service is hosted at `https://mash.example.com/mailcrab`.

### Configuring SMTP server settings

To use MailCrab with other services of this playbook, you can configure the setting about the SMTP server to point it to `mash-mailcrab` with the port number `1025`. As MailCrab just works on the same network as those services do, you can set any random email address (even nonexistent one like `example@example.com` or `a@a.com`) to the service.

For example, you can get the [asciinema server](../asciinema_server/README.md) send logging in or user registration messages to MailCrab by adding the following configuration to your `vars.yml` file, so that the service will use the SMTP server instead of the default [exim-relay](../exim_relay/README.md) mailer:

```yaml
asciinema_server_mailer_enabled: true
asciinema_server_environment_variable_smtp_host: "{{ mailcrab_identifier }}"
asciinema_server_environment_variable_smtp_port: 1025
asciinema_server_environment_variable_mail_from_address: SET_ANY_EMAIL_ADDRESS_HERE
```

You can check the message sent by the asciinema server at `https://mailcrab.example.com`.

💡 Since the message is not sent to the outside of the internal Docker network, the chance of man-in-the-middle attacks is drastically reduced.

>[!NOTE]
> Messages are not stored in the persistent storage. They will disappear after the container was stopped or removed.

## Troubleshooting

Refer to [this section](https://radicle.network/nodes/progressiv.radicle.garden/rad%3Az3rh69mtu7bBk5K1WmAkVEBTy6NpW/tree/docs/configuring-mailcrab.md#troubleshooting) on the role's documentation for details.

## Related services

- [MailCatcher](../mailcatcher/README.md) — SMTP server which catches any message sent to it and displays in a web interface; drop-in replacement of MailCrab
- [Mailpit](../mailpit/README.md) — Email testing tool & API
