resource "aws_instance" "mongodb" {
  ami                    = local.ami_id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [local.mongodb_sg_id]
  subnet_id              = local.database_subnet_id

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}

resource "terraform_data" "mongodb" {
  triggers_replace = [
    aws_instance.mongodb.id
  ]

  provisioner "file" { #copies file
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection { #connecting the server
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.mongodb.private_ip
  }

  provisioner "remote-exe" { #execution
    inline = [
      "chmod +x /tmp/bootstrap",
      "sudo sh /tmp/bootstrap.sh mongodb"
    ]
  }
}

resource "aws_instance" "redis" {
  ami                    = local.ami_id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [local.redis_sg_id]
  subnet_id              = local.database_subnet_id

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-redis"
    }
  )
}

resource "terraform_data" "redis" {
  triggers_replace = [
    aws_instance.redis.id
  ]

  provisioner "file" { #copies file
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection { #connecting the server
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.redis.private_ip
  }

  provisioner "remote-exe" { #execution
    inline = [
      "chmod +x /tmp/bootstrap",
      "sudo sh /tmp/bootstrap.sh redis"
    ]
  }
}

resource "aws_instance" "mysql" {
  ami                    = local.ami_id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [local.mysql_sg_id]
  subnet_id              = local.database_subnet_id
  iam_instance_profile   = "Ec2RoleToFetchSSMParams"
  # manually create parameter with name of /roboshop/mysql/mysql_root_password, and its a securestring, and password is Roboshop@1, then run the script.
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mysql"
    }
  )
}

resource "terraform_data" "mysql" {
  triggers_replace = [
    aws_instance.mysql.id
  ]

  provisioner "file" { #copies file
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection { #connecting the server
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.mysql.private_ip
  }

  provisioner "remote-exe" { #execution
    inline = [
      "chmod +x /tmp/bootstrap",
      "sudo sh /tmp/bootstrap.sh mysql"
    ]
  }
}

resource "aws_instance" "rabbitmq" {
  ami                    = local.ami_id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [local.rabbitmq_sg_id]
  subnet_id              = local.database_subnet_id

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-rabbitmq"
    }
  )
}

resource "terraform_data" "rabbitmq" {
  triggers_replace = [
    aws_instance.rabbitmq.id
  ]

  provisioner "file" { #copies file
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection { #connecting the server
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.rabbitmq.private_ip
  }

  provisioner "remote-exe" { #execution
    inline = [
      "chmod +x /tmp/bootstrap",
      "sudo sh /tmp/bootstrap.sh rabbitmq"
    ]
  }
}
resource "aws_route53_record" "mongodb" {
  zone_id         = var.zone_id
  name            = "mongodb.${var.zone_name}"
  type            = "A"
  ttl             = 1
  records         = [aws_instance.mongodb.private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "redis" {
  zone_id         = var.zone_id
  name            = "redis.${var.zone_name}"
  type            = "A"
  ttl             = 1
  records         = [aws_instance.redis.private_ip]
  allow_overwrite = true

}

resource "aws_route53_record" "mysql" {
  zone_id         = var.zone_id
  name            = "mysql.${var.zone_name}"
  type            = "A"
  ttl             = 1
  records         = [aws_instance.mysql.private_ip]
  allow_overwrite = true

}

resource "aws_route53_record" "rabbitmq" {
  zone_id         = var.zone_id
  name            = "rabbitmq.${var.zone_name}"
  type            = "A"
  ttl             = 1
  records         = [aws_instance.rabbitmq.private_ip]
  allow_overwrite = true

}