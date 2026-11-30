output "cluster_name" {
  value = aws_eks_cluster.shopops.name
}
output "ecr_urls" {
  value = { for k, r in aws_ecr_repository.svc : k => r.repository_url }
}