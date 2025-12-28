data "aws_key_pair" "web-key" {
  key_name = "new-ac"
}

resource "aws_instance" "web" {
  ami           = var.ami  # Replace with the desired AMI ID for your region
  instance_type = var.instance_type               # Replace with the desired instance type
  #key_name = data.aws_key_pair.web-key.key_name
  key_name               = aws_key_pair.ec2_key.key_name
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name = "MyEC2Instance"  # Replace with your desired instance name
    Environment = "dev"
  }
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              echo "<html><body><h1>Hello from Terraform EC2</h1></body></html>" > /var/www/html/index.html
              EOF
}