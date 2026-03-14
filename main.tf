# EC2 - Mumbai
resource "aws_instance" "mumbai_instance" {
  provider      = aws.mumbai
  ami           = data.aws_ami.amazon_linux_mumbai.id
  instance_type = var.instance_type

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install nginx1 -y
              systemctl start nginx
              systemctl enable nginx
              echo "<h1>Nginx from Mumbai Region</h1>" > /usr/share/nginx/html/index.html
              EOF

  tags = {
    Name = "Mumbai-Nginx"
  }
}

# EC2 - Virginia
resource "aws_instance" "virginia_instance" {
  provider      = aws.virginia
  ami           = data.aws_ami.amazon_linux_virginia.id
  instance_type = var.instance_type

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install nginx1 -y
              systemctl start nginx
              systemctl enable nginx
              echo "<h1>Nginx from Virginia Region</h1>" > /usr/share/nginx/html/index.html
              EOF

  tags = {
    Name = "Virginia-Nginx"
  }
}
