# n3t.uk Terraform Configuration for Authentik

This is the [Terraform][terraform] [configuration](terraform/) for the management of the [Authentik][authentik] service
within the n3t.uk Lab Environment. Specifically Authentik will be providing the centralised authentication and SSO
service, via [auth.n3t.uk][n3tuk-auth].

> [!TIP]
>
> This documentation provides a high-level overview of this Terraform configuration and the service. For more
> information and resources, please visit the [authentik.pages.n3t.uk][gh-pages] Pages site.

[terraform]: https://www.terraform.io/
[authentik]: https://goauthentik.io/
[n3tuk-auth]: https://auth.n3t.uk/
[gh-pages]: https://authentik.pages.n3t.uk/

<!-- terraform-docs-start -->
<!-- prettier-ignore-start -->

## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.15.8 |
| <a name="requirement_authentik"></a> [authentik](#requirement\_authentik) | 2026.5.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | 3.9.0 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | 5.10.1 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_authentik"></a> [authentik](#provider\_authentik) | 2026.5.0 |
| <a name="provider_random"></a> [random](#provider\_random) | 3.9.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [authentik_application.github_actions](https://registry.terraform.io/providers/goauthentik/authentik/2026.5.0/docs/resources/application) | resource |
| [authentik_provider_oauth2.github_actions](https://registry.terraform.io/providers/goauthentik/authentik/2026.5.0/docs/resources/provider_oauth2) | resource |
| [random_string.github_actions_client_secret](https://registry.terraform.io/providers/hashicorp/random/3.9.0/docs/resources/string) | resource |
| [random_uuid.github_actions_client_id](https://registry.terraform.io/providers/hashicorp/random/3.9.0/docs/resources/uuid) | resource |
| [authentik_certificate_key_pair.authentik_self_signed](https://registry.terraform.io/providers/goauthentik/authentik/2026.5.0/docs/data-sources/certificate_key_pair) | data source |
| [authentik_flow.default_authentication_flow](https://registry.terraform.io/providers/goauthentik/authentik/2026.5.0/docs/data-sources/flow) | data source |
| [authentik_flow.default_authorization_flow](https://registry.terraform.io/providers/goauthentik/authentik/2026.5.0/docs/data-sources/flow) | data source |
| [authentik_flow.default_invalidation_flow](https://registry.terraform.io/providers/goauthentik/authentik/2026.5.0/docs/data-sources/flow) | data source |

## Inputs

No inputs.

## Outputs

No outputs.

<!-- prettier-ignore-end -->
<!-- terraform-docs-end -->

## Authors

- Jonathan Wright <jon@than.io>
