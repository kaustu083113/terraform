variable "environment" {
  default = "development"
  #default = ""
  #default = "production"
  #default = "staging"
  #default = "testing"
  #default = "qa"
  #default = "kaustu"
}

resource "aws_instance" "myec2" {
    ami = "ami-00c39f71452c08778"
    instance_type = var.environment == "development" ? "t2.micro" :"m5.large" 
    #instance_type = var.environment == "" ? "t2.micro" :"m5.large" 
    #instance_type = var.environment != "development" ? "t2.micro" : "m5.large"
}