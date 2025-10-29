resource "aws_instance" "ec2" {
  ami                    = var.instance_ami
  instance_type               = var.instance_type
  subnet_id = aws_subnet.public-subnet-1.id
  vpc_security_group_ids             = [aws_security_group.http-group.id, aws_security_group.ssh-group.id, aws_security_group.outbound-all.id]
  key_name                    = aws_key_pair.production.key_name
  tags = {
    resource_type = "instance"
    Name = "${var.tag}-ec2"
  }
  user_data = file("scripts/nginx.sh")

}

