<!--
SPDX-FileCopyrightText: 2023 Slavi Pantaleev
SPDX-FileCopyrightText: 2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Self-building

Many roles this playbook incorporates support creating (self-building) a Docker image of its service. It will make it possible to run the service if the upstream developers do not distribute a container image for your architecture.

For `amd64`, self-building is not required. For other architectures such as `arm64`, ready-made container images are used when available. If there is not a ready-made image for a specific architecture (or if you'd like to force self-building even if an image is available for your architecture), you can get self-building conducted on the host by adjusting the `*_self_build` variables provided by individual roles.

Self-building does not have to be enabled on its own. See the [Alternative Architectures](alternative-architectures.md) page for details.

Building images often takes time and requires a lot of computing resources. Some build tools also need to get installed by the playbook to assist building.

>[!NOTE]
>
> - Some services have stopped supporting `arm32` and cannot be enabled on that architecture without modifying or recreating `Dockerfile` (`Containerfile`) by yourself.
> - **Not all components support self-building yet**. Adding self-building support to other roles is welcome. Feel free to [contribute](./developer-documentation.md)!
