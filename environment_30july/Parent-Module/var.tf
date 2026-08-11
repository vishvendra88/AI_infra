variable "rgs_dev" {
  type        = map(any)
  description = "Resource Group configuration for Dev environment"
}

variable "vnets_dev" {
  type        = map(any)
  description = "Virtual Networks configuration for Dev environment"
}

variable "subnets_dev" {
  type        = map(any)
  description = "Subnets configuration for Dev environment"
}

variable "nsgs_dev" {
  type        = map(any)
  description = "Network Security Groups configuration for Dev environment"
  default     = {}
}

variable "pips_dev" {
  type        = map(any)
  description = "Public IPs configuration for Dev environment"
  default     = {}
}

variable "nics_dev" {
  type        = map(any)
  description = "Network Interfaces configuration for Dev environment"
  default     = {}
}

variable "vms_dev" {
  type        = map(any)
  description = "Virtual Machines configuration for Dev environment"
  default     = {}
}

variable "bastions_dev" {
  type        = map(any)
  description = "Bastion Hosts configuration for Dev environment"
  default     = {}
}

variable "peerings_dev" {
  type        = map(any)
  description = "Virtual Network Peerings configuration for Dev environment"
  default     = {}
}
