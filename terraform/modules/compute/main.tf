resource "aws_security_group" "tf-app-sg" {
  name = "${var.env_name}-tf_app_sg"
  description = "Security group for the application"
  vpc_id = var.vpc_id

  tags = {
    Name = "${var.env_name}-tf_app_sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.tf-app-sg.id
  description = "Allow ssh from anywhere"
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 22
  ip_protocol = "tcp"
  to_port = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.tf-app-sg.id
  description = "Allow http from anywhere"
  cidr_ipv4 = "0.0.0.0/0"
  from_port = 80
  ip_protocol = "tcp"
  to_port = 80
}   

# resource "aws_security_group_egress_rule" "allow_all_outbound" {
# security_group_id = aws_security_group.tf-app-sg.id
#   description = "Allow all outbound traffic"
#   cidr_ipv4 = "0.0.0.0/0"

#   ip_protocol = "-1"
# }

resource "tls_private_key" "name" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "tf_aws_key_pair" {
  key_name   = "${var.env_name}-tf_app_key"
  public_key = tls_private_key.name.public_key_openssh
}

resource "local_sensitive_file" "tf_app_key" {
  content  = tls_private_key.name.private_key_pem
  filename = "${path.module}/${var.env_name}-tf_app_key.pem"
}

resource "aws_instance" "tf_app_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name = aws_key_pair.tf_aws_key_pair.key_name
  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.tf-app-sg.id]
  subnet_id = var.subnet_id
  tags = {
    Name = "${var.env_name}-tf_app_server"
  }
}
