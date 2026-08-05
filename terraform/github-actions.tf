resource "random_uuid" "github_actions_client_id" {}

resource "random_string" "github_actions_client_secret" {
  length = 64

  lower            = true
  upper            = true
  numeric          = true
  special          = true
  override_special = "#|+-="

  keepers = {
    uuid = random_uuid.github_actions_client_id.result
  }
}

resource "authentik_provider_oauth2" "github_actions" {
  name = "github-actions"

  authentication_flow = data.authentik_flow.default_authentication_flow.id
  authorization_flow  = data.authentik_flow.default_authorization_flow.id
  invalidation_flow   = data.authentik_flow.default_invalidation_flow.id

  client_id     = random_uuid.github_actions_client_id.result
  client_secret = random_string.github_actions_client_secret.result
  signing_key   = data.authentik_certificate_key_pair.authentik_self_signed.id
}

resource "authentik_application" "github_actions" {
  name = "GitHub Actions"
  slug = "github-actions"

  group            = "Source Control"
  meta_description = "GitHub Actions"
  meta_icon        = "https://assets.n3t.uk/icons/github-256x256.png"
  meta_launch_url  = "https://github.com/n3tuk"
  meta_publisher   = "GitHub"

  protocol_provider = authentik_provider_oauth2.github_actions.id
}
