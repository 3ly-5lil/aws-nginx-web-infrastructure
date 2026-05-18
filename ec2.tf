resource "aws_instance" "proj-nginx" {
  ami                        = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.proj-public.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.proj-web-server-sg.id]
  tags = {
    Name = "proj-nginx"
  }

  root_block_device {
    delete_on_termination = true

  }

  user_data = file("user_data.sh")
}

output "web_server_public_ip" {
  value       = aws_instance.proj-nginx.public_ip
  description = "Public IP of the NGINX web server"
}
