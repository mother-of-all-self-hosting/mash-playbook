<!--
SPDX-FileCopyrightText: 2020 Horvath Gergely
SPDX-FileCopyrightText: 2020-2023 Slavi Pantaleev
SPDX-FileCopyrightText: 2024, 2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Alternative architectures

As stated in the [Prerequisites](prerequisites.md), currently only `amd64` (`x86_64`) is fully supported.

The playbook automatically determines the target server's architecture (the `mash_playbook_architecture` variable) to be one of the following:

- `amd64` (`x86_64`)
- `arm32`
- `arm64`

Some tools and container images can be built on the host or other measures can be used to install on that architecture.

>[!NOTE]
> Some services have stopped supporting the `arm32` architecture. Please consult the documentation of each service for details about the supported architectures.

## Implementation details

For `amd64`, prebuilt container images are used for all components.

For other architecture (`arm64`, `arm32`), components which have a prebuilt image make use of it. If the component is not available for the specific architecture, [self-building](self-building.md) will need to be enabled. Not all components support self-building though, so your mileage may vary.
