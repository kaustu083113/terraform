variable "env" {
  default = "production"
}

variable "region" {
  #default = "us-east-1"
  default = "ap-south-1"
}

resource "aws_instance" "kec2" {
    ami = "ami-00c39f71452c08778"
    instance_type = var.env == "production" && var.region == "us-east-1" ? "m5.large" : "t2.micro"
}