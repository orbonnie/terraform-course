# resource "random_id" "random" {
#   byte_length = 2
#   count       = var.repo_count
# }

resource "github_repository" "mtc-repo" {
  for_each = toset(["dev", "prod"])
  name        = "mtc-repo-${each.key}"
  description = "Code for ${each.value} MTC app"
  visibility  = var.env == "prod" ? "public" : "private"
  auto_init   = true
}

# resource "github_repository_file" "readme" {
#   count               = var.repo_count
#   repository          = github_repository.mtc-repo[count.index].name
#   branch              = "main"
#   file                = "README.md"
#   content             = "# This ${var.env} repo is for infra devs"
#   overwrite_on_create = true
#   depends_on          = [github_repository.mtc-repo]
# }

# resource "github_repository_file" "index" {
#   count               = var.repo_count
#   repository          = github_repository.mtc-repo[count.index].name
#   branch              = "main"
#   file                = "index.html"
#   content             = "Hello Terraform!"
#   overwrite_on_create = true
#   depends_on          = [github_repository.mtc-repo]
# }

# output "repo_names" {
#   value       = { for i in github_repository.mtc-repo[*] : i.name => i.http_clone_url }
#   description = "Repo Names and URLs"
#   sensitive   = false
# }


