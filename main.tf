resource "aws_instance" "ec2-demo" {
  ami           = var.ami
  instance_type = var.instance_type

  tags = {
    Name = "${var.project_name}-${var.environment}-ec2"
  }
}

