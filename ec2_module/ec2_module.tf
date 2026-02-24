

//ec2 instance
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}
variable "keyn" {type = string}
variable "sg_id" {type = string}
variable "varsub" {type = string}
variable "tagname" {
  type = string
}

resource "aws_instance" "myec2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  vpc_security_group_ids = [var.sg_id]
  subnet_id = "${var.varsub}"
  key_name = "${var.keyn}"

  tags = {
    Name = "${var.tagname}"
  }
}