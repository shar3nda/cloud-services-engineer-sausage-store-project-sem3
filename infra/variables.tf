variable "cloud_id" {
  type = string
}
variable "folder_id" {
  type = string
}
variable "zone" {
  type = string
}

variable "ssh_public_key_dev" {
  type = string
}
variable "vm_dev_name" {
  type = string
}
variable "v4_cidr_block_dev" {
  type = string
}

variable "ssh_public_key_prod" {
  type = string
}
variable "vm_prod_name" {
  type = string
}
variable "v4_cidr_block_prod" {
  type = string
}

variable "platform_id" {
  type = string
}
variable "cores" {
  type = number
}
variable "memory" {
  type = number
}
variable "disk_type" {
  type = string
}
variable "disk_size" {
  type = number
}

variable "image_family" {
  type = string
}

variable "vpc_name" {
  type = string
}

variable "gitlab_host" {
  type = string
}
variable "gitlab_project_id" {
  type = string
}