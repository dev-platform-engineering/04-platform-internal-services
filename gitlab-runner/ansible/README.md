Create group_vars/gitlab_runner/vault.yml
---
vault_gitlab_runner_tokens:
  runner-general-01: "glrt-REPLACE_WITH_TOKEN_1"
  runner-docker-01: "glrt-REPLACE_WITH_TOKEN_2"
  runner-deploy-01: "glrt-REPLACE_WITH_TOKEN_3"

ansible-vault encrypt group_vars/gitlab_runner/vault.yml