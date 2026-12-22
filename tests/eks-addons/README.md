# EKS Addons

Configuration in this directory uses `terraform test` with mocked providers to check that addon versions are known during plan, including while the cluster has pending changes. It doesn't create any resources or need AWS credentials.

Mocked providers require Terraform 1.7 or later.

## Usage

To run the tests you need to execute:

```bash
$ terraform init
$ terraform test
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.59 |

## Providers

No providers.

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_eks"></a> [eks](#module\_eks) | ../.. | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_create"></a> [create](#input\_create) | Determines whether to create the cluster and its addons | `bool` | `true` | no |
| <a name="input_kubernetes_version"></a> [kubernetes\_version](#input\_kubernetes\_version) | Kubernetes version of the cluster | `string` | `"1.35"` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
