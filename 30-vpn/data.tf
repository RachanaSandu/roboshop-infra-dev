data "aws_ami" "openvpn" {
  owners      = ["679593333241"]
  most_recent = true
# make sure in your system at openvpn connection app login and turn on taggle. 
  filter {
    name   = "name"
    values = ["OpenVPN Access server Community Image-8fbe3379_*"]
  }

  filter {
    name   = "root_device_type"
    values = ["ebs"]
  }

  filter {
    name   = "virtuaization_type"
    values = ["hvm"]
  }
}

data "aws_ssm_parameter" "vpn_sg_id" {
    name = "/${var.project}/${var.environment}/vpn_sg_id"
}

data "aws_ssm_parameter" "public_subnet_ids" {
    name = "/${var.project}/${var.environment}/public_subnet_ids"
}