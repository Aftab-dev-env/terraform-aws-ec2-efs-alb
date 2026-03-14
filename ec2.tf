data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*"]
  }
}

resource "aws_instance" "web1" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  security_groups = [aws_security_group.web_sg.name]

  user_data = <<-EOF
              #!/bin/bash
              yum install -y amazon-efs-utils httpd
              mkdir /var/www/html
              mount -t efs ${aws_efs_file_system.efs.id}:/ /var/www/html
              echo "Hello from EC2 Instance 1" > /var/www/html/index.html
              systemctl start httpd
              systemctl enable httpd
              EOF
}

resource "aws_instance" "web2" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  security_groups = [aws_security_group.web_sg.name]

  user_data = <<-EOF
              #!/bin/bash
              yum install -y amazon-efs-utils httpd
              mkdir /var/www/html
              mount -t efs ${aws_efs_file_system.efs.id}:/ /var/www/html
              echo "Hello from EC2 Instance 2" > /var/www/html/index.html
              systemctl start httpd
              systemctl enable httpd
              EOF
}