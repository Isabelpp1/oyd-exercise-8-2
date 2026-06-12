output "ci_runner_role_arn" {
  description = "ARN of the IAM role assumed by GitHub Actions via OIDC"
  value       = aws_iam_role.ci_runner.arn
}

output "github_oidc_provider_arn" {
  description = "ARN of the GitHub Actions OIDC provider"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "db_password_secret_arn" {
  description = "ARN of the Secrets Manager secret holding the DB connection string"
  value       = aws_secretsmanager_secret.db_password.arn
}
