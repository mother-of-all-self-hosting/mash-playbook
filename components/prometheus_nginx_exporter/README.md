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
SPDX-FileCopyrightText: 2024 Tiz
SPDX-FileCopyrightText: 2024-2026 Suguru Hirahara
SPDX-FileCopyrightText: 2026 spatterlight

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Prometheus Nginx Exporter

The playbook can install and configure [Prometheus Nginx Exporter](https://github.com/nginx/nginx-prometheus-exporter) for you.

Prometheus Nginx Exporter reads the basic metrics of an [Nginx](../nginx/README.md) server from its [`stub_status`](https://nginx.org/en/docs/http/ngx_http_stub_status_module.html) page, and serves them to Prometheus.

See the project's [documentation](https://github.com/nginx/nginx-prometheus-exporter/blob/main/README.md) to learn what Prometheus Nginx Exporter does and why it might be useful to you.

For details about configuring the [Ansible role for Prometheus Nginx Exporter](https://github.com/mother-of-all-self-hosting/ansible-role-prometheus-nginx-exporter), you can check them via:

- 🌐 [the role's documentation](https://github.com/mother-of-all-self-hosting/ansible-role-prometheus-nginx-exporter/blob/main/docs/configuring-prometheus-nginx-exporter.md) online
- 📁 `roles/galaxy/prometheus_nginx_exporter/docs/configuring-prometheus-nginx-exporter.md` locally, if you have [fetched the Ansible roles](../../docs/installing.md)

## Dependencies

This service requires the following other services:

- [Prometheus](../prometheus/README.md) — Metrics collection and alerting monitoring solution
- (optional) [Grafana](../grafana/README.md) — Web-based tool for visualizing your Prometheus metrics (time-series)
- (optional) [Nginx](../nginx/README.md) — Web server whose metrics the exporter reads, unless you set another one
- (optional) [Traefik](../traefik/README.md) — Reverse-proxy server for exposing Prometheus Nginx Exporter

## Configuration

To enable this service, add the following configuration to your `vars.yml` file and re-run the [installation](../../docs/installing.md) process:

```yaml
########################################################################
#                                                                      #
# prometheus_nginx_exporter                                            #
#                                                                      #
########################################################################

prometheus_nginx_exporter_enabled: true

########################################################################
#                                                                      #
# /prometheus_nginx_exporter                                           #
#                                                                      #
########################################################################
```

### Set the Nginx server to read from

The exporter reads the metrics of an Nginx server from its `stub_status` page. To set the page's URL, add the following configuration to your `vars.yml` file (adapt to your needs):

```yaml
prometheus_nginx_exporter_nginx_scrape_uri: https://remote-nginx.example.com/stub_status
```

The Nginx server needs to serve the page at that URL. For direct connections, you have to set [Nginx access rules](https://nginx.org/en/docs/http/ngx_http_access_module.html) to allow only the exporter's server. If Nginx sees a reverse proxy's address as the client address, restrict access to the page at the proxy.

#### Using the Nginx installed by the playbook

If [Nginx](../nginx/README.md) is enabled as well, you do not need to set the URL, as the playbook wires the exporter to it automatically: the exporter joins Nginx's container network, starting the exporter starts Nginx too, and it reads `http://mash-nginx:8081/stub_status`.

Nginx does not serve that page by default. To make it serve the page in a server of its own, which Traefik does not expose, add the following configuration to your `vars.yml` file:

```yaml
nginx_configuration_extension: |
  server {
    listen 8081;

    location = /stub_status {
      stub_status;
    }
  }
```

If `nginx_configuration_extension` is already set in your `vars.yml` file, add the `server` block to its value instead, as setting the variable a second time replaces the first value.

## Usage

After running the command for installation, the Prometheus Nginx Exporter instance becomes available.

### Expose metrics internally

If Prometheus Nginx Exporter and Prometheus do not share a network (like Traefik), you can connect the Prometheus Nginx Exporter container network to Prometheus by adding the following configuration to your `vars.yml` file:

```yaml
prometheus_container_additional_networks_custom:
  - "{{ prometheus_nginx_exporter_container_network }}"
```

Once Prometheus can reach the exporter, add a scrape job for `mash-prometheus-nginx-exporter:9113` following [the Prometheus role's scrape configuration instructions](https://github.com/mother-of-all-self-hosting/ansible-role-prometheus/blob/main/docs/configuring-prometheus.md#scraping-other-exporter-services). Adjust the target if you changed the service prefix or the exporter port.

### Expose metrics publicly

If Prometheus Nginx Exporter metrics are not scraped from a local Prometheus instance, you can expose the metrics publicly so that a remote instance can fetch them.

When exposing metrics publicly, you should consider to set up [HTTP Basic Authentication](https://developer.mozilla.org/en-US/docs/Web/HTTP/Authentication) **or anyone would be able to read your metrics**.

To expose the metrics publicly, add the following configuration to your `vars.yml` file (adapt to your needs):

```yaml
mash_playbook_metrics_exposure_enabled: true
mash_playbook_metrics_exposure_hostname: mash.example.com
```

It will expose the metrics at `https://mash.example.com/metrics/mash-prometheus-nginx-exporter`.

To enable the HTTP Basic authentication, add the following configuration to your `vars.yml` file (adapt to your needs):

```yaml
prometheus_nginx_exporter_container_labels_traefik_metrics_middleware_basic_auth_enabled: true

# See https://doc.traefik.io/traefik/reference/routing-configuration/http/middlewares/basicauth/ for details.
prometheus_nginx_exporter_container_labels_traefik_metrics_middleware_basic_auth_users: ""
```

## Troubleshooting

Refer to [this section](https://github.com/mother-of-all-self-hosting/ansible-role-prometheus-nginx-exporter/blob/main/docs/configuring-prometheus-nginx-exporter.md#troubleshooting) on the role's documentation for details.

## Related services

- [Nginx](../nginx/README.md) — Web server, reverse proxy, load balancer and HTTP cache
- [Prometheus](../prometheus/README.md) — Metrics collection and alerting monitoring solution
