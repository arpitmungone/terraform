data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "tf_sg" {
  vpc_id = data.aws_vpc.default.id

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "terraform_sg"
  }
}

resource "aws_instance" "tf" {
  ami = var.ami
  instance_type = var.instance
  key_name = var.key
  vpc_security_group_ids = [aws_security_group.tf_sg.id]
  depends_on = [ aws_security_group.tf_sg ]
  user_data = file("/root/terraform/day-3/user_data.sh")
  tags = {
    Name = "tf.sg.instance"
  }
}