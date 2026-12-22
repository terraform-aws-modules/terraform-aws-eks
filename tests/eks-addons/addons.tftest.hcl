mock_provider "aws" {
  override_data {
    target = module.eks.data.aws_caller_identity.current
    values = {
      arn = "arn:aws:iam::123456789012:user/test"
    }
  }

  override_resource {
    target = module.eks.aws_eks_cluster.this
    values = {
      certificate_authority = [{ data = "Zm9v" }]
    }
  }

  override_data {
    target = module.eks.data.aws_eks_addon_version.this
    values = {
      version = "v1.0.0-eksbuild.1"
    }
  }
}

mock_provider "time" {}
mock_provider "tls" {}

run "create_disabled" {
  command = plan

  variables {
    create = false
  }

  assert {
    condition     = length(module.eks.cluster_addons) == 0
    error_message = "No addons are created when create = false"
  }
}

run "create" {}

run "kubernetes_version_upgrade" {
  command = plan

  variables {
    kubernetes_version = "1.36"
  }

  assert {
    condition     = module.eks.cluster_addons["kube-proxy"].addon_version == "v1.0.0-eksbuild.1"
    error_message = "addon_version must be known during plan while the cluster has pending changes"
  }
}

run "kubernetes_version_from_cluster" {
  command = plan

  variables {
    kubernetes_version = null
  }

  assert {
    condition     = module.eks.cluster_addons["kube-proxy"].addon_version == "v1.0.0-eksbuild.1"
    error_message = "Without kubernetes_version, the addon version lookup must use the cluster's version during plan"
  }
}
