variable "region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "access_key" {
  description = "Your existing EC2 key pair name"
  type        = string

}

variable "secret_key" {
  description = "Your existing EC2 key pair name"
  type        = string
}

variable "security_group_id" {
  description = "Your security_group_id EC2 key pair name"
  type        = string
}
variable "ami" {
  description = "Your security_group_id EC2 key pair name"
  type        = string
}

variable "frontend_image" {
  description = "Your backend_image name"
  type        = string
}

variable "backend_image" {
  description = "Your backend_image name"
  type        = string
}

variable "app_name" {
  description = "Your app_name name"
  type        = string
}