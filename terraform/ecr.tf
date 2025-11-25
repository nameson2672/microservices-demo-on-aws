# ecr.tf - Create ECR repositories for all container images

locals {
  repositories = [
    "api-service",
    "web-frontend",
    "worker-service",
    "auth-service",
    "notification-service",
    "payment-service",
    "analytics-service",
    "logging-service",
    "cache-service",
    "gateway-service"
  ]
}

resource "aws_ecr_repository" "repos" {
  for_each = toset(local.repositories)

  name                 = each.key
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Name        = each.key
    Environment = var.environment
  }
}

resource "aws_ecr_lifecycle_policy" "repos_policy" {
  for_each   = aws_ecr_repository.repos
  repository = each.value.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep last 10 images"
        selection = {
          tagStatus     = "tagged"
          tagPrefixList = ["v", "latest", "main", "develop"]
          countType     = "imageCountMoreThan"
          countNumber   = 10
        }
        action = {
          type = "expire"
        }
      },
      {
        rulePriority = 2
        description  = "Delete untagged images older than 7 days"
        selection = {
          tagStatus   = "untagged"
          countType   = "sinceImagePushed"
          countUnit   = "days"
          countNumber = 7
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}

output "ecr_repositories" {
  description = "Map of ECR repository names to URLs"
  value = {
    for k, v in aws_ecr_repository.repos : k => v.repository_url
  }
}
