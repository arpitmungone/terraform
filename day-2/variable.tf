variable "ami" {
  default = "ami-03db9d0d2480429f1"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
    default = "vpc"
}

variable "vpc_security_group_ids" {
  default = "sg-031496bd66ff1b4bf"
}

variable "volume_size" {
  default = 10
}

variable "volume_type" {
  default = "gp3"
}