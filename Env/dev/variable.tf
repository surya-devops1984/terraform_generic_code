variable "rgs" {}
variable "vnets" {}
variable "pip" {}
variable "nic" {}
variable "vm_linux" {}
variable "nsg" {}
variable "nsg_rule" {}
variable "subnet_nsg_map" {
  type        = map(string)
}