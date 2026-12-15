resource "aws_instance" "ec2" {
    ami = "ami-03db9d0d2480429f1"
    instance_type = "t3.micro"
    key_name = "vpc"
    vpc_security_group_ids = ["sg-00432135c600f3938"]
    tags = {
        Name = "terraform"
    }
}