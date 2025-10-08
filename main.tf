provider "aws" {
  region = "ap-south-1"
}

# --- Security Group for Web Server ---
resource "aws_security_group" "web_sg" {
  name        = "webserver-sg"
  description = "Allow HTTP and SSH access"

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "webserver-sg"
  }
}


resource "aws_instance" "webserver" {
  ami           = "ami-0dee22c13ea7a9a67"   # Ubuntu 22.04 (for ap-south-1)
  instance_type = "t2.micro"
  key_name      = "rsakeym1"
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl enable apache2
              systemctl start apache2
              echo "<h1>Deployed via Jenkins + Terraform</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "Jenkins-Terraform-WebServer"
  }
}


output "instance_public_ip" {
  value = aws_instance.webserver.public_ip
  description = "Public IP of the web server"
}
