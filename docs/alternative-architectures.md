<!--
SPDX-FileCopyrightText: 2020 Horvath Gergely
SPDX-FileCopyrightText: 2020-2023 Slavi Pantaleev
SPDX-FileCopyrightText: 2024, 2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Alternative architectures

The playbook automatically determines the target server's architecture (the `mash_playbook_architecture` variable) to be one of the following:

- `amd64` (`x86_64`)
- `arm32`
- `arm64`

As stated in the [Prerequisites](prerequisites.md), currently only `amd64` is fully supported.

Some projects provide pre-built images for other architectures like `i386`, `ppc64le`, and `s390x`. Please consult the documentation of each service for details about the supported architectures.

If the image is not available for the specific architecture, [self-building](self-building.md) will need to be enabled. Not all components support self-building though, so your mileage may vary.
