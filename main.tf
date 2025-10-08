provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "webserver" {
  ami           = "ami-0dee22c13ea7a9a67"  # Ubuntu 22.04
  instance_type = "t2.micro"
  key_name      = "rsakeym1.pem"

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl start apache2
              echo "<h1>Deployed via Jenkins + Terraform</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = "Jenkins-Terraform-WebServer"
  }
}

