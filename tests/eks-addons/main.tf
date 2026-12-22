module "eks" {
  source = "../.."

  create             = var.create
  name               = "ex-eks-addons"
  kubernetes_version = var.kubernetes_version

  create_iam_role   = false
  iam_role_arn      = "arn:aws:iam::123456789012:role/eks-cluster"
  create_kms_key    = false
  encryption_config = null
  enable_irsa       = false

  subnet_ids = ["subnet-12345678", "subnet-87654321"]

  addons = {
    kube-proxy = {}
  }
}
