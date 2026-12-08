resource "aws_instance" "roboshop" {
  count                  = length(var.instances)
  ami                    = var.ami_id # left and right side names no need to be same.
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  #tfvars provides different variable values for each environment. 
  #while runing use these commands :
  # terraform init --help
  # terraform init -backend-config=dev/backend.tf
  # terraform plan -var-file=dev/dev.tfvars
  # terraform apply -var-file=dev/dev.tfvars -auto-approve
  # terraform destroy -var-file=dev/dev.tfvars -auto-approve

  # if you want to go another environment like prod you should use this reconfigure command , if you wnat to pointing for prod environmentuse this command. 
  # terraform init -reconfigure -backend=config=prod/backend.tf 
  # terraform plan -var-file=prod/prod.tfvars
  # terraform apply -var-file=prod/prod.tfvars -auto-approve
  # terraform destroy -var-file=prod/prod.tfvars -auto-approve

  tags = merge(
    var.common_tags,
    {
      Name        = "${var.project}-${var.instances[count.index]}-${var.environment}"
      Component   = var.instances[count.index]
      Environment = var.environment
    }
  )
}

resource "aws_security_group" "allow_all" {
  name        = "${var.project}-${var.sg_name}-${var.environment}"
  description = var.sg_description

  ingress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }
  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project}-${var.sg_name}-${var.environment}"
    }
  )
}

