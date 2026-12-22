variable "create" {
  description = "Determines whether to create the cluster and its addons"
  type        = bool
  default     = true
}

variable "kubernetes_version" {
  description = "Kubernetes version of the cluster"
  type        = string
  default     = "1.35"
}
