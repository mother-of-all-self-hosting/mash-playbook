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
SPDX-FileCopyrightText: 2023 Nikita Chernyi
SPDX-FileCopyrightText: 2023 Pierre 'McFly' Marty
SPDX-FileCopyrightText: 2023 aine-etke
SPDX-FileCopyrightText: 2024, 2026 sudo-Tiz
SPDX-FileCopyrightText: 2024-2026 Suguru Hirahara

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Prometheus Node Exporter

The playbook can install and configure [Prometheus Node Exporter](https://github.com/prometheus/node_exporter) for you.

Prometheus Node Exporter is a Prometheus exporter for hardware and OS metrics exposed by *NIX kernels.

See the project's [documentation](https://github.com/prometheus/node_exporter/blob/master/README.md) to learn what Prometheus Node Exporter does and why it might be useful to you.

## Dependencies

This service requires the following other services:

- [Prometheus](../prometheus/README.md) — Metrics collection and alerting monitoring solution
- (optional) [Grafana](../grafana/README.md) — Web-based tool for visualizing your Prometheus metrics (time-series)
- (optional) [Traefik](../traefik/README.md) — Reverse-proxy server for exposing Prometheus Node Exporter

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# prometheus_node_exporter                                             #
#                                                                      #
########################################################################

prometheus_node_exporter_enabled: true

########################################################################
#                                                                      #
# /prometheus_node_exporter                                            #
#                                                                      #
########################################################################
```

## Usage

After running the command for installation, the Prometheus Node Exporter instance becomes available.

To integrate Prometheus Node Exporter with a [Prometheus](../prometheus/README.md) instance, see the [Integrating with Prometheus Node Exporter](https://github.com/mother-of-all-self-hosting/ansible-role-prometheus/blob/main/docs/configuring-prometheus.md#integrating-with-prometheus-node-exporter) section of the Prometheus role's documentation.

### Expose metrics internally

If Prometheus Node Exporter and Prometheus do not share a network (like Traefik), you can connect the Prometheus Node Exporter container network to Prometheus by adding the following configuration to your `vars.yml` file:

```yaml
prometheus_container_additional_networks_custom:
  - "{{ prometheus_node_exporter_container_network }}"
```

### Expose metrics publicly

If Prometheus Node Exporter metrics are not scraped from a local Prometheus instance, you can expose the metrics publicly so that a remote instance can fetch them.

When exposing metrics publicly, you should consider to set up [HTTP Basic Authentication](https://developer.mozilla.org/en-US/docs/Web/HTTP/Authentication) **or anyone would be able to read your metrics**.

To expose the metrics publicly, add the following configuration to your `vars.yml` file (adapt to your needs):

```yaml
mash_playbook_metrics_exposure_enabled: true
mash_playbook_metrics_exposure_hostname: mash.example.com
```

It will expose the metrics at `https://mash.example.com/metrics/mash-prometheus-node-exporter`.

To enable the HTTP Basic authentication, add the following configuration to your `vars.yml` file (adapt to your needs):

```yaml
prometheus_node_exporter_container_labels_traefik_metrics_middleware_basic_auth_enabled: true

# See https://doc.traefik.io/traefik/middlewares/http/basicauth/#users for details.
prometheus_node_exporter_container_labels_traefik_metrics_middleware_basic_auth_users: ""
```

## Related services

- [Grafana Alloy](../alloy/README.md) — Agent which ships local logs to Grafana Loki
- [Promtail](../promtail/README.md) — End-of-life log agent; migrate to Alloy
