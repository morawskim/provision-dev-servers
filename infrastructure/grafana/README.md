# Grafana and Terraform

A Terraform script to manage Grafana.

## Usage

1. Call `tofu init`
1. Call `TF_VAR_passphrase='yourPassphrase' GRAFANA_AUTH=yourToken GRAFANA_CLOUD_API_KEY=glc_yourCloudToken tofu apply -var-file=aws.tfvars`

`GRAFANA_AUTH` is a service account token (`glsa_...`) created in the stack panel (https://morawskim.grafana.net), not on grafana.com:

1. Go to Administration → Users and access → Service accounts.
1. Click "Add service account", e.g. `terraform`, with role Admin.
1. Open the service account and click "Add service account token".
1. Copy the `glsa_...` token - it is shown only once.

![Grafana service account](assets/grafana-service-account.png)

It is used to manage resources inside Grafana (folders, dashboards).

`GRAFANA_CLOUD_API_KEY` is a Grafana Cloud Access Policy token (`glc_...`, created in grafana.com → Security → Access Policies → "New access policy")
with scopes `stacks:read`, `accesspolicies:read`, `accesspolicies:write`.
Since provider 3.0 the variable is named `GRAFANA_CLOUD_ACCESS_POLICY_TOKEN`.

![Grafana Cloud access policies](assets/cloud-access-policies.png)

Some of these scopes (e.g. `stacks:read`) are not on the default list
when creating the access policy - add them manually in the "Additional scopes" section by searching for them.

Creating the access policy alone is not enough - after saving it, click "Add token" on the policy
to generate the `glc_...` token. The token is shown only once, so copy it right away.

## Integration with AWS CLoudWatch

[Centralize AWS observability with Grafana Cloud](https://grafana.com/blog/2023/08/29/centralize-aws-observability-with-grafana-cloud/)

## Outputs

1. Read the token for claude telemetry: `TF_VAR_passphrase='yourPassphrase' tofu output -raw claude_lenovo_telemetry_token`

## Sending telemetry via OpenTelemetry (OTLP)

The OTLP endpoint is not available from Terraform - the `grafana_cloud_stack` data source in provider 1.x
does not expose it. Get it from the grafana.com portal:

1. Select the stack `morawskim` in the left menu (GRAFANA CLOUD section).
1. On the "OpenTelemetry" tile click "Configure".
1. Copy the "OTLP Endpoint" (`https://otlp-gateway-prod-<region>.grafana.net/otlp`) and the "Instance ID".

![Grafana Cloud stack OpenTelemetry configuration](assets/stack-opentelemetry-configuration.png)

The OTLP gateway uses Basic Auth: the username is the Instance ID, the password is the `glc_...` token
(`tofu output -raw claude_lenovo_telemetry_token`). Prepare the header value:

```bash
echo -n "<INSTANCE_ID>:<glc_token>" | base64 -w0
```
