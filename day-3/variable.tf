variable "ami" {
  default = "ami-03db9d0d2480429f1"
  description = "ami id"
  type = string
}

variable "instance" {
  default = "t3.micro"
}

variable "key" {
  default = "vpc"
}